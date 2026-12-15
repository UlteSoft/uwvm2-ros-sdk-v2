"""Rebuild Lua WASIp1 interpreters offline from the audited Lua sources and a WROS C SDK."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(HERE), str(ROOT / "src/compilers/cc/policy")]
from compiler import compiler_environment, digest, make_command
from frontend import shared_memory_link_flags
from guest_profile import CFAMILY_TARGETS, Profile
from imports import inspect
import noeh
from portable_cc import prepare
import project

SOURCE = HERE / "upstream/src"
VERSION = "5.4.9"


def verify_sources():
    expected = {}
    index = HERE / "upstream.sha256"
    for line in index.read_text().splitlines():
        checksum, filename = line.split("  ", 1)
        expected[filename] = checksum
    upstream = HERE / "upstream"
    actual = {path.relative_to(upstream).as_posix(): digest(path) for path in upstream.rglob("*") if path.is_file()}
    if actual != expected or json.loads((HERE / "upstream.json").read_bytes())["tag"] != "v" + VERSION:
        raise ValueError("upstream Lua source inventory differs from its lock")
    return digest(index)


def build(sdk, profile, work, jobs, *, robot_state=False):
    tools, receipt = prepare(sdk, language="c", profile=profile)
    native_eh = profile.exceptions == "eh"
    cc, producer = make_command(tools, [receipt], profile, "c", ["-c"], verify=True, sjlj=native_eh)
    cc.remove("-c")  # The same compiler and target flags also drive the final link.
    cc.append("-Wno-unused-command-line-argument")
    env = dict(compiler_environment(tools), TMPDIR=str(work), SOURCE_DATE_EPOCH="0")
    flags = ["-std=gnu11", "-ffunction-sections", "-fdata-sections", '-DLUA_USER_H="wasip1.h"',
             "-D_WASI_EMULATED_PROCESS_CLOCKS", "-D_WASI_EMULATED_SIGNAL", f"-I{HERE}", f"-I{SOURCE}", f"-I{work}",
             f"-ffile-prefix-map={ROOT}=/wros/sdk", f"-ffile-prefix-map={work}=/wros/lua"]
    if robot_state:
        flags.append("-DWROS_ROBOT_STATE")
    sources = sorted(p for p in SOURCE.glob("*.c") if p.name not in ("lua.c", "luac.c"))
    sources.append(HERE / "entry.c")
    bootstrap = (HERE / "project_loader.lua").read_bytes()
    (work / "project_loader.inc").write_text(
        "static const char project_loader[] = {" + ",".join(map(str, bootstrap)) + "};\n")

    def compile(arguments, compiler=cc):
        subprocess.run([*compiler, *arguments], env=env, cwd=work, check=True)

    if not native_eh:
        flags.append("-DWRLUA_STATUS_UNWIND=1")
        # ldo.c includes setjmp.h even when its configurable LUAI_TRY and
        # LUAI_THROW macros use no jmp_buf. The Preview1 no-EH header rejects
        # inclusion itself. Keep the audited source untouched.
        original = SOURCE / "ldo.c"
        text = original.read_text()
        if text.count("#include <setjmp.h>") != 1:
            raise ValueError("unexpected upstream Lua exception configuration")
        (work / "ldo.c").write_text(text.replace("#include <setjmp.h>", "/* WRLUA_STATUS_UNWIND */"))
        sources[sources.index(original)] = work / "ldo.c"

    def obj(source):
        return work / (source.stem + ".o")

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        if native_eh:
            list(pool.map(lambda s: compile([*flags, "-O2", "-c", s, "-o", obj(s)]), sources))
        else:
            def lower(source):
                ir = work / (source.stem + ".ll")
                compile([*flags, "-O0", "-Xclang", "-disable-O0-optnone", "-fno-discard-value-names",
                         "-S", "-emit-llvm", source, "-o", ir])
                return ir.read_text()

            texts = list(pool.map(lower, sources))
            throwing = noeh.targets(texts)
            # The C frontend set sanitize_memtag and the target features on the
            # IR definitions. The IR driver cannot take the C sanitizer option.
            ir_cc = [flag for flag in cc if flag != "-fsanitize=memtag"]

            def finish(item):
                source, original = item
                if profile.mte and "\ndefine " in original and "sanitize_memtag" not in original:
                    raise ValueError(f"Lua IR is missing its MTE instrumentation attribute: {source.name}")
                ir = work / (source.stem + ".ll")
                ir.write_text(noeh.rewrite(original, throwing))
                compile(["-O2", "-c", ir, "-o", obj(source)], ir_cc)

            list(pool.map(finish, zip(sources, texts)))
            compile([*flags, "-O2", "-c", HERE / "status.c", "-o", work / "status.o"])
            sources.append(HERE / "status.c")
    objects = [obj(source) for source in sources]
    libraries = ["-lc-printscan-long-double", "-lwasi-emulated-process-clocks", "-lwasi-emulated-signal", "-lm"]
    if native_eh:
        libraries += ["-lsetjmp", "-lunwind"]
    memory = shared_memory_link_flags(profile, 1024, wasi_crt=True) if profile.threads else []

    def link(index):
        access = work / "project_read.o"
        compile([f"-DWRLUA_PROJECT_SEGMENT={index}", "-c", HERE / "project_read.S", "-o", access])
        linked = work / "lua.wasm"
        compile([*objects, access, *libraries, *memory, "-Wl,-z,stack-size=2097152",
                 "-Wl,--strip-all", "-Wl,--threads=1", "-o", linked])
        return linked.read_bytes()

    index = project.data_count(link(0))
    guest = project.add_project_segment(link(index), index)
    layouts, exports = [], {}
    imports = inspect(guest, memory_layouts=layouts, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or "_start" not in exports:
        raise ValueError(f"Lua module differs from requested memory or command ABI: {layouts}")
    allowed = {("env", "memory"), ("wasi", "thread-spawn")} if profile.threads else set()
    if robot_state:
        import runpy
        contract = HERE.parents[2] / "platform/robot_state/runtime_imports.py"
        allowed.update(runpy.run_path(str(contract))["session_imports"](imports))
    if any(row["module"] != "wasi_snapshot_preview1" and (row["module"], row["name"]) not in allowed
           for row in imports):
        raise ValueError("unexpected non-WASIp1 interpreter import")
    record = {key: producer[key] for key in ("profile", "compiler_sha256", "closure_sha256")}
    record.update(bytes=len(guest), sha256=hashlib.sha256(guest).hexdigest())
    return guest, record


def profiles(target):
    for threads in (False, True):
        for eh in ("eh", "noeh"):
            for mte in ((False, True) if CFAMILY_TARGETS[target][1] else (False,)):
                yield Profile.for_target(target, threads=threads, exceptions=eh, mte=mte)


def release(sdk, work, output, target, source_hash, jobs):
    width, adm_bits = CFAMILY_TARGETS[target]
    base = f"{target}-wasip1"
    dest = output / base / "wrlua"
    members = {}
    archive = work / f"{base}.tar.xz"
    with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT, preset=6) as tar:
        for profile in profiles(target):
            print(f"Building Lua {VERSION} for {profile.identity}", flush=True)
            with tempfile.TemporaryDirectory(dir=work) as directory:
                guest, record = build(sdk, profile, Path(directory), jobs)
            key = f"shared/{profile.triple}/{profile.flavor}/lua.wasm"
            members[key] = record
            item = tarfile.TarInfo(key)
            item.size = len(guest)
            item.mode = 0o644
            tar.addfile(item, io.BytesIO(guest))
    sha = digest(archive)
    name = f"wrlua-{VERSION}-{sha[:20]}.tar.xz"
    manifest = dict(schema=2, adm_bits=adm_bits, language="lua", version=VERSION, width=width, archive=name,
                    bytes=archive.stat().st_size, sha256=sha, source_index_sha256=source_hash, members=members)
    desc = work / f"{base}.json"
    desc.write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    dest.mkdir(parents=True, exist_ok=True)
    os.replace(archive, dest / name)
    os.replace(desc, dest / "release.json")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sdk", type=Path, required=True, help="installed production C SDK")
    p.add_argument("--work", type=Path, required=True)
    p.add_argument("--jobs", type=int, default=4, help="parallel C translation units")
    mode = p.add_mutually_exclusive_group(required=True)
    mode.add_argument("--output", type=Path, help="publish the three checked ABI archives below this package root")
    mode.add_argument("--single", type=Path, help="write one shared interpreter for the selected profile")
    p.add_argument("--target", choices=CFAMILY_TARGETS)
    for key in ("eh", "threads", "mte"):
        p.add_argument("--" + key, action=argparse.BooleanOptionalAction)
    p.add_argument("--robot-state", action="store_true",
                   help="link the read-only Guest session with its seven ROS imports")
    args = p.parse_args()
    if args.robot_state and not args.single:
        p.error("--robot-state requires a separate --single output")
    if args.jobs < 1 or (args.output and any(x is not None for x in (args.target, args.eh, args.mte, args.threads))):
        p.error("use positive --jobs and use profile switches with --single")
    sdk = args.sdk.resolve(strict=True)
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    source_hash = verify_sources()
    with tempfile.TemporaryDirectory(prefix="wrlua-", dir=work) as temporary:
        scratch = Path(temporary)
        if args.single:
            profile = Profile.for_target(args.target or "wasm64_adm16", threads=bool(args.threads),
                                         exceptions="noeh" if args.eh is False else "eh", mte=args.mte)
            guest, record = build(sdk, profile, scratch, args.jobs, robot_state=args.robot_state)
            pending = scratch / "result.wasm"
            pending.write_bytes(guest)
            args.single.parent.mkdir(parents=True, exist_ok=True)
            os.replace(pending, args.single)
            print(json.dumps(record, sort_keys=True))
        else:
            for target in CFAMILY_TARGETS:
                release(sdk, scratch, args.output.resolve(), target, source_hash, args.jobs)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Lua runtime build: {error}")
