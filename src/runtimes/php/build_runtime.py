"""Build the upstream Zend embed archive and WASIp1 PHP command from SDK sources."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import sys

HERE = Path(__file__).resolve().parent

PORT = HERE / 'wasi'
EMULATED = ('signal', 'process-clocks', 'mman', 'getpid')
LIBS = ['-lwasi-emulated-' + name for name in EMULATED] + ['-lm']
DEFINES = ['-D_WASI_EMULATED_' + name.replace('-', '_').upper() for name in EMULATED]
ZEND_GENERATED = ('zend_vm_execute.h', 'zend_vm_opcodes.c', 'zend_vm_opcodes.h')


def digest(path):
    with path.open('rb') as source:
        return hashlib.file_digest(source, 'sha256').hexdigest()


def tree_digest(root):
    """Hash the names and contents of all regular source inputs in a directory."""
    result = hashlib.sha256()
    for path in sorted(p for p in root.rglob('*') if p.is_file() and '.git' not in p.relative_to(root).parts):
        result.update(path.relative_to(root).as_posix().encode() + b'\0')
        result.update(bytes.fromhex(digest(path)))
    return result.hexdigest()


def verify_php_sources(config):
    """Check the selected php.net release files and each recorded local change."""
    index = HERE / 'upstream.sha256'
    entries = [line.split('  ', 1) for line in index.read_text().splitlines()]
    expected = {name: value for value, name in entries}
    if len(expected) != len(entries) or len(expected) != config['selected_files']:
        raise ValueError('PHP release source inventory has an inconsistent file count')
    for name, change in config['local_source_modifications'].items():
        if expected.get(name) != change['upstream_sha256']:
            raise ValueError('unexpected upstream base for ' + name)
        expected[name] = change['modified_sha256']
    root = HERE / 'upstream'
    actual = {p.relative_to(root).as_posix() for p in root.rglob('*') if p.is_file()}
    if actual != expected.keys():
        raise ValueError('PHP release sources differ from the selected file inventory')
    for name, value in expected.items():
        if digest(root / name) != value:
            raise ValueError('PHP source differs from its release digest: ' + name)
    return digest(index)


def run(command, **kwargs):
    subprocess.run([str(item) for item in command], check=True, **kwargs)


def verify_image(template, profile, *, robot_state=False):
    """Verify the guest entry, memory ownership, tag ABI and project segment."""
    from imports import inspect
    from project import EMPTY, embed
    layouts, exports = [], {}
    imports = inspect(template, memory_layouts=layouts, memory_details=True, defined_function_exports=exports)
    if (layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or
            exports.get('_start') != ([], []) or embed(template, EMPTY) != template):
        raise ValueError('PHP interpreter disagrees with its declared guest profile')
    owners = []
    allowed = set()
    if robot_state:
        import runpy
        allowed = runpy.run_path(str(HERE.parents[2] / "platform/robot_state/runtime_imports.py"))["session_imports"](imports)
    for item in imports:
        if (item["module"], item["name"]) in allowed and item["kind"] == 0:
            continue
        name = (item['module'], item['name'])
        if profile.threads and name == ('env', 'memory') and item['kind'] == 2:
            owners.append(item['memory'])
        elif not (item['kind'] == 0 and (name[0] == 'wasi_snapshot_preview1' or
                                       (profile.threads and name == ('wasi', 'thread-spawn')))):
            raise ValueError(f'unexpected PHP guest import {name}')
    if profile.threads:
        if (len(owners) != 1 or not owners[0]['shared'] or owners[0]['maximum'] is None or
                exports.get('wasi_thread_start') != (['i32', 'i32'], [])):
            raise ValueError('threaded PHP requires bounded shared memory and the WASI thread entry')
    elif 'wasi_thread_start' in exports:
        raise ValueError('single-thread PHP image contains a WASI thread entry')


def build(args):
    sdk = args.cc_sdk.resolve()
    # The installed policy authenticates the host compiler against its published
    # guest sysroots using the prefix that owns both files.
    sys.path.insert(0, str(sdk / 'install'))
    from compiler import make_command
    from frontend import shared_memory_link_flags
    from guest_profile import CFAMILY_DEFAULT, Profile
    from portable_cc import prepare

    profile = Profile.for_target(args.target or CFAMILY_DEFAULT, mte=args.mte, threads=args.threads,
                                 exceptions='eh' if args.eh else 'noeh')
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    source, objects = work / 'source', work / 'build'
    objects.mkdir(exist_ok=True)
    config = json.loads((HERE / 'upstream.json').read_bytes())
    upstream_index = verify_php_sources(config)
    toolchain, receipt = prepare(sdk, profile=profile, language='c')

    def command(arguments):
        return make_command(toolchain, [receipt], profile, 'c', arguments, verify=True, sjlj=args.eh)[0]

    cc = command(['-c'])
    cc.remove('-c')
    # Asyncify models exceptions using Binaryen's try/catch IR. Compile the
    # private objects in that form, then lower their live cleanup handlers
    # to standard try_table/throw_ref after transforming the continuations.
    if args.eh and profile.mte:
        cc = ['-wasm-use-legacy-eh=true' if flag == '-wasm-use-legacy-eh=false' else flag for flag in cc]
    cc += ['-Wno-unused-command-line-argument', '-ffile-prefix-map=' + str(work) + '=/wros/php',
           '-ffile-prefix-map=' + str(HERE) + '=/wros/php-sdk',
           '-Wno-deprecated-non-prototype', '-mno-tail-call', '-fno-optimize-sibling-calls']
    flags = ['-D_GNU_SOURCE', '-DWROS_ASYNCIFY_FIBERS', '-I' + str(PORT / 'asyncify'), '-I' + str(PORT / 'network/include'),
             '-include', str(PORT / 'network/include/uwvm_network.h'), *DEFINES]
    if profile.mte:
        flags.append('-DWROS_FIBER_MEMTAG')
    env = dict(os.environ, SOURCE_DATE_EPOCH='0', PHP_UNAME='WASI ' + profile.triple,
               PHP_BUILD_SYSTEM='WROS WASIp1', PHP_BUILD_ARCH='wasm' + str(profile.address_bits), CC=shlex.join(cc),
               AR=str(toolchain / 'bin/llvm-ar'), RANLIB=shlex.join([str(toolchain / 'bin/llvm-ar'), 's']),
               CFLAGS='-O1 -g0 -ffunction-sections -fdata-sections', CPPFLAGS=shlex.join(flags),
               LDFLAGS='-Wl,-z,stack-size=8388608 -Wl,--threads=1', LIBS=shlex.join(LIBS),
               ac_cv_func_fnmatch_works='yes', ac_cv_func_mmap_fixed_mapped='yes', ac_cv_c_bigendian='no',
               ac_cv_func_mmap_anon='yes', ac_cv_func_posix_getpwuid_r='no')
    env['PATH'] = str(toolchain / 'bin') + ':' + env['PATH']
    libc_source = HERE.parents[1] / 'compilers/cc/wasi-libc'
    closure = {'profile': profile.to_dict(), 'upstream': config['commit'],
               'upstream_index_sha256': upstream_index, 'source_lock_sha256': digest(HERE / 'upstream.json'),
               'port_sha256': tree_digest(PORT), 'entry_sha256': digest(HERE / 'entry.c'),
               'project_inputs': {name: digest(HERE / name) for name in
                                  ('project.c', 'project.h', 'project.py', 'project_read.S')},
               'build_recipe_sha256': digest(Path(__file__)), 'libc_recipe_sha256': digest(HERE / 'asyncify_libc.py'),
               'libc_source_sha256': tree_digest(libc_source),
               'scalar_memory_sha256': digest(libc_source.parent / 'policy/scalar_memory.c'),
               'clang_sha256': digest(toolchain / 'bin/clang'), 'linker_sha256': digest(toolchain / 'bin/wasm-ld'),
               'sibling_calls': False, 'translate_cleanup_eh': bool(args.eh and profile.mte)}
    archive = objects / 'libs/libphp.a'
    if args.phase in ('archive', 'all'):
        stamp = work / 'configuration.json'
        if source.exists():
            if not stamp.is_file() or json.loads(stamp.read_bytes()) != closure:
                raise ValueError('choose a separate build directory for this compiler and profile')
        else:
            shutil.copytree(HERE / 'upstream', source)
            stamp.write_text(json.dumps(closure, indent=2) + '\n')
        if not (objects / 'Makefile').exists():
            run(['../source/configure', '--prefix=/usr', '--host=wasm%d-unknown-wasi' % profile.address_bits,
                 '--build=' + subprocess.check_output([source / 'build/config.guess'], text=True).strip(),
                 '--disable-all', '--enable-embed=static', '--disable-cli', '--disable-cgi', '--disable-phpdbg',
                 '--disable-opcache', '--disable-zend-signals', '--without-pear', '--without-iconv',
                 '--without-pcre-jit'], cwd=objects, env=env)
        # The release already has its matching Zend dispatch tables. A developer's host PHP
        # may use another opcode version. Suppress only the host generator.
        for name in ZEND_GENERATED:
            upstream, copy = HERE / 'upstream/Zend' / name, source / 'Zend' / name
            if digest(upstream) != digest(copy):
                shutil.copyfile(upstream, copy)
        run(['make', 'PHP=', '-j' + str(args.jobs), 'all'], cwd=objects, env=env)
        closure['archive_sha256'] = digest(archive)
        (work / 'archive-receipt.json').write_text(json.dumps(closure, indent=2) + '\n')
    if args.phase == 'link':
        recorded = json.loads((work / 'archive-receipt.json').read_bytes())
        if any(recorded.get(k) != v for k, v in closure.items()) or recorded['archive_sha256'] != digest(archive):
            raise ValueError('PHP archive does not match the requested compiler and ABI')
    if args.phase == 'archive':
        return
    if not args.wasm_opt:
        raise ValueError('--wasm-opt is required to lower PHP fibers in the linked command')
    # Each assembled stack-pointer operation has an explicit Wasm address width.
    asyncify = PORT / 'asyncify'
    sources = [asyncify / name for name in ('wasm/setjmp.c', 'wasm/fiber.c', 'runtime.c', 'ucontext.c')]
    machine = asyncify / ('wasm64' if profile.address_bits == 64 else 'wasm')
    sources += [machine / 'setjmp_core.S', machine / 'machine_core.S']
    sources += sorted((PORT / 'network/source').glob('*.c'))
    includes = [objects, objects / 'main', objects / 'Zend', source, source / 'main', source / 'Zend',
                source / 'TSRM', source / 'sapi/embed']
    if args.robot_state:
        root = HERE.parents[2]
        state = root / "platform/robot_state"
        flags = [*flags, "-DWROS_ROBOT_STATE"]
        sources.extend([state / "projection.c", state / "session.c",
                        root / "include/u2rosv2/platform/robot_state/php/guest.c"])
    objects_out = []
    for filename in [HERE / 'entry.c', HERE / 'project.c', *sources]:
        obj = work / (filename.name + '.o')
        options = flags if filename.suffix != '.S' else []
        run([*cc, '-O1', *options, *['-I' + str(p) for p in includes], '-c', filename, '-o', obj], env=env)
        objects_out.append(str(obj))
    sys.path.insert(0, str(HERE))
    from asyncify_libc import build as build_libc
    resource = Path(next(option.partition('=')[2] for option in cc if option.startswith('-resource-dir=')))
    libc = build_libc(work, libc_source, profile, toolchain, resource, args.jobs)
    from project import data_count, reserve_project
    linked = work / 'php.before-asyncify.wasm'
    reader = work / 'project_read.o'
    shared = shared_memory_link_flags(profile, 4096, wasi_crt=True) if profile.threads else []

    def link(segment):
        run([*cc, '-DWRPHP_PROJECT_SEGMENT=' + str(segment), '-c', HERE / 'project_read.S',
             '-o', reader], env=env)
        run(command([*objects_out, str(reader), str(archive), str(libc), *LIBS, *shared,
                     '-Wl,-z,stack-size=16777216', '-Wl,--threads=1', '-o', str(linked)]), env=env)
        return linked.read_bytes()

    index = data_count(link(0))
    linked.write_bytes(reserve_project(link(index), index))
    out = work / 'php.wasm'
    pending = work / 'php.asyncify.pending.wasm'
    # Preview1 host calls are synchronous. PHP's own asyncify.* calls still
    # suspend inside the guest. Keep pre-existing addresses and memarg offsets
    # intact on masked memories by running only the continuation transform.
    passes = ['--asyncify', '--pass-arg=asyncify-ignore-imports']
    if closure['translate_cleanup_eh']:
        passes.append('--translate-to-new-eh')
    if profile.adm_bits:
        passes[:0] = ['--optimize-level', '1']
    else:
        passes.append('-O1')
    run([args.wasm_opt, linked, *passes, '--disable-compact-imports',
         '--skip-pass=memory-packing', '-o', pending], env=env)
    verify_image(pending.read_bytes(), profile, robot_state=args.robot_state)
    os.replace(pending, out)
    closure.update(archive_sha256=digest(archive), asyncify_libc_sha256=digest(libc), wasm_sha256=digest(out), wasm_opt_sha256=digest(args.wasm_opt))
    (work / 'build-receipt.json').write_text(json.dumps(closure, indent=2) + '\n')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cc-sdk', type=Path, required=True)
    parser.add_argument('--work', type=Path, required=True, help='dedicated source and build directory')
    parser.add_argument('--target', help='guest ABI (default from the installed C SDK)')
    parser.add_argument('--jobs', type=int, default=2)
    parser.add_argument('--eh', action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument('--mte', action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument('--threads', action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument('--wasm-opt', type=Path)
    parser.add_argument('--phase', choices=('archive', 'link', 'all'), default='all')
    parser.add_argument("--robot-state", action="store_true", help="statically link the read-only observer module")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    build(args)


if __name__ == '__main__':
    main()
