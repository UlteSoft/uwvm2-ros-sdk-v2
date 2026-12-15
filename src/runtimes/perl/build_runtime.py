"""Build the Perl core WASIp1 command with the released WROS compiler and measured target layout."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from build_host import verify_source
from configure_wasip1 import HERE, configure
from core_modules import target_modules, write_header


def core_sources(source):
    """Read the core translation unit list maintained in upstream Makefile.SH."""
    data = (source / "Makefile.SH").read_text()
    match = re.search(r"^c_base = \\\n(.*?)\n    \$(?:\(mallocsrc\))", data, re.M | re.S)
    if not match:
        raise ValueError("Perl changed the core source list")
    names = match[1].replace("\\", "").split()
    if not names or len(set(names)) != len(names) or any(not re.fullmatch(r"[a-z_0-9]+\.c", name) for name in names):
        raise ValueError("unexpected entries in the Perl core source list")
    return names


def build(sdk, profile, host, work, output, jobs, wasm_opt=None, *, robot_state=False):
    needs_continuations = profile.exceptions == "noeh"
    if needs_continuations and (wasm_opt is None or profile.threads):
        raise ValueError("serial no-EH Perl requires the SDK's ADM-capable Binaryen wasm-opt")
    release = verify_source()
    host_receipt = json.loads((host / "source.json").read_bytes())
    if host_receipt["commit"] != release["commit"] or set(host_receipt["files"]) != {"miniperl", "generate_uudmap"}:
        raise ValueError("Perl host tools must come from the same release as the interpreter")
    for name, digest in host_receipt["files"].items():
        with (host / name).open("rb") as file:
            if hashlib.file_digest(file, "sha256").hexdigest() != digest:
                raise ValueError("unverified Perl host tool: " + name)
    target, cc, libs, env, producer = configure(sdk, profile, work)
    subprocess.run([host / "generate_uudmap", "uudmap.h", "bitcount.h", "mg_data.h"], cwd=target, check=True, env=env)
    # The release Git export records the complete object ID. Expose it to Perl's
    # own version generator without relying on a developer checkout.
    meta = work / "git-version"
    meta.mkdir(exist_ok=True)
    (meta / "lib").mkdir(exist_ok=True)
    for name in ("Configure", "make_patchnum.pl"):
        shutil.copyfile(HERE / "upstream" / name, meta / name)
    if not (meta / "perl.c").exists():
        (meta / "perl.c").symlink_to(HERE / "upstream/perl.c")
    (meta / ".git_patch").write_text(f"{release['commit']}||{release['tag']}|tag: {release['tag']}\n")
    subprocess.run([host / "miniperl", "-I" + str(HERE / "upstream/lib"), "make_patchnum.pl"],
                   cwd=meta, check=True, env=env)
    shutil.copyfile(meta / "git_version.h", target / "git_version.h")
    files = [target / name for name in core_sources(HERE / "upstream") + ["miniperlmain.c"]]
    # Translate the release's XS with its own ParseXS and target typemap. Only
    # the resulting C is compiled and linked into the guest.
    upstream = HERE / "upstream"
    modules = target_modules(upstream, target, work, host, env)
    include_dirs = []
    extension_flags = {}
    extensions = [("ext/mro", "mro")]
    if profile.threads:
        from thread_modules import EXTENSIONS, generate
        thread_sources, include_dirs = generate(upstream, target, work, env)
        modules.extend(thread_sources)
        for name, directory, module in EXTENSIONS:
            declaration = (upstream / directory / module).read_text()
            version = re.search(r"""^our \$VERSION\s*=\s*(['"]?)([0-9][0-9._]*)\1;""", declaration, re.M)
            if version is None:
                raise ValueError(f"no XS version declared in {module}")
            extension_flags[target / (name + ".c")] = ["-UPERL_CORE", "-DPERL_EXT",
                                                       "-I" + str(upstream / directory),
                                                       f'-DVERSION="{version[2]}"', f'-DXS_VERSION="{version[2]}"']
            extensions.append((directory, name))
    write_header(upstream, target / "wros_perl_core.h", modules)
    parse_xs = upstream / "dist/ExtUtils-ParseXS/lib"
    for directory, name in extensions:
        output_c = target / (name + ".c")
        subprocess.run(["perl", "-I" + str(parse_xs), parse_xs / "ExtUtils/xsubpp",
                        "-nolinenumbers", "-typemap", upstream / "lib/ExtUtils/typemap",
                        "-output", output_c, name + ".xs"], cwd=upstream / directory, env=env, check=True)
        files.append(output_c)
    files.append(HERE / "project.c")
    if robot_state:
        # miniperl has a static builtin table. Extend only the private copy.
        root = HERE.parents[2]
        session = root / "platform/robot_state"
        main = target / "miniperlmain.c"
        text = main.read_text()
        hook = '    newXS("mro::bootstrap", boot_mro, __FILE__);'
        if text.count(hook) != 1:
            raise ValueError("unrecognized Perl extension registry")
        staged = work / "miniperlmain.c"
        staged.write_text(text.replace(hook, hook + '\n    XS(boot_WrosGuest);\n    newXS("WrosGuest::bootstrap", boot_WrosGuest, __FILE__);'))
        files[files.index(main)] = staged
        files.extend([session / "session.c", session / "projection.c",
                      root / "include/u2rosv2/platform/robot_state/perl/guest.c"])
    flags = ["-std=gnu11", "-O2", "-DPERL_CORE", "-DNO_ENV_ARRAY_IN_MAIN", "-fwrapv", "-fno-strict-aliasing",
             "-ffunction-sections", "-fdata-sections", "-DWROS_PERL_PROJECT", "-I" + str(HERE),
             "-I" + str(target), "-I" + str(upstream), *("-I" + str(p) for p in include_dirs)]
    objects = work / "objects"
    objects.mkdir(exist_ok=True)

    def compile_one(path):
        output = objects / (path.stem + ".o")
        rename = ["-Dmain=wros_perl_main"] if path.name == "miniperlmain.c" else []
        subprocess.run([*cc, *flags, *rename, *extension_flags.get(path, ()), "-c", path, "-o", output],
                       check=True, env=env, cwd=work)
        return output

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        obj = list(pool.map(compile_one, files))
    continuation_receipt = None
    if needs_continuations:
        from continuations import build_support
        support, libraries, continuation_receipt = build_support(work, profile, cc, env, jobs, wasm_opt)
        obj.extend(support)
        libs = [*libraries, "-lm"]
    linked = work / "perl.wasm"
    from project import EMPTY, data_count, embed, reserve
    from frontend import shared_memory_link_flags
    shared = shared_memory_link_flags(profile, 4096, wasi_crt=True) if profile.threads else []

    def link(index):
        reader = objects / "project_read.o"
        subprocess.run([*cc, f"-DWROS_PERL_PROJECT_SEGMENT={index}", "-c", HERE / "project_read.S", "-o", reader],
                       check=True, cwd=work, env=env)
        subprocess.run([*cc, *obj, reader, *libs, *shared, "-Wl,-z,stack-size=2097152", "-Wl,--gc-sections",
                        "-Wl,--error-limit=0", "-o", linked], check=True, cwd=work, env=env)
        return linked.read_bytes()

    index = data_count(link(0))
    data = reserve(link(index), index)
    if needs_continuations:
        linked.write_bytes(data)
        lowered = work / "perl.noeh.wasm"
        subprocess.run([wasm_opt, linked, "--optimize-level", "1", "--asyncify", "--pass-arg=asyncify-ignore-imports",
                        "--disable-compact-imports", "--skip-pass=memory-packing", "-o", lowered], env=env, check=True)
        data = lowered.read_bytes()
        index = data_count(data) - 1
        if embed(data, EMPTY) != data:
            raise ValueError("Perl continuation lowering changed the project data slot")
    from imports import inspect
    layouts, exports = [], {}
    imports = inspect(data, memory_layouts=layouts, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or "_start" not in exports:
        raise ValueError(f"Perl command has a different memory or entry point: {layouts}")
    extra_imports = {(row["module"], row["name"]) for row in imports if row["module"] != "wasi_snapshot_preview1"}
    if robot_state:
        import runpy
        extra_imports.difference_update(runpy.run_path(str(root / "platform/robot_state/runtime_imports.py"))["session_imports"](imports))
    if extra_imports != ({("env", "memory"), ("wasi", "thread-spawn")} if profile.threads else set()):
        raise ValueError(f"Perl command introduced an unexpected host import set: {extra_imports}")
    if profile.threads and "wasi_thread_start" not in exports:
        raise ValueError("Perl command has no WASI thread entry point")
    if any(row["name"].startswith("sock_") for row in imports):
        raise ValueError("Perl command introduced a socket import")
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(data)
    digest = hashlib.sha256(data).hexdigest()
    sources = ("build_runtime.py", "build_host.py", "configure_wasip1.py", "core_modules.py", "project.py",
               "project.c", "project.h", "project_read.S", "upstream.json", "upstream.git-blobs", "cross.json",
               "cross.git-blobs")
    receipt = dict(upstream=release["commit"], profile=profile.to_dict(), compiler=producer["compiler_sha256"],
                   closure_sha256=producer["closure_sha256"], sha256=digest, imports=imports, bytes=len(data),
                   project_segment=index, sources={name: hashlib.sha256((HERE / name).read_bytes()).hexdigest()
                                                   for name in sources})
    if continuation_receipt is not None:
        receipt["continuations"] = continuation_receipt
    if profile.threads:
        receipt["sources"]["thread_modules.py"] = hashlib.sha256((HERE / "thread_modules.py").read_bytes()).hexdigest()
    output.with_suffix(".json").write_text(json.dumps(receipt, sort_keys=True, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(dict(upstream=release["commit"], profile=profile.identity, sha256=digest, bytes=len(data))))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ("sdk", "work", "host-tools", "output"):
        parser.add_argument("--" + key, type=Path, required=True)
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--wasm-opt", type=Path, help="SDK Binaryen wasm-opt for no-EH continuation lowering")
    parser.add_argument("--robot-state", action="store_true", help="statically link the read-only observer XS module")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from guest_profile import Profile

    build(sdk, Profile.for_target(args.target, threads=args.threads, exceptions="eh" if args.eh else "noeh", mte=args.mte),
          args.host_tools.resolve(strict=True), args.work.resolve(), args.output.resolve(), args.jobs,
          args.wasm_opt.resolve(strict=True) if args.wasm_opt else None, robot_state=args.robot_state)
