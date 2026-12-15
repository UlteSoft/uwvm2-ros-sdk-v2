"""Rebuild Core 3.0 WASIp1 mruby interpreters and their release archives offline."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import io
import json
import os
import shutil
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
from guest_profile import CFAMILY_DEFAULT, CFAMILY_TARGETS, Profile
from imports import inspect
from portable_cc import prepare
import noeh
import ruby_project
import stdlib

UPSTREAM = HERE / "upstream"
VERSION = "4.0.0"


def verify_sources():
    lock = json.loads((HERE / "upstream.json").read_bytes())
    index = HERE / "upstream.sha256"
    expected = {name: sha for sha, name in (line.split("  ", 1) for line in index.read_text().splitlines())}
    for item in lock["local_source_modifications"]:
        if expected[item["path"]] != item["upstream_sha256"]:
            raise ValueError("unexpected upstream base for " + item["path"])
        expected[item["path"]] = item["modified_sha256"]
    actual = {p.relative_to(UPSTREAM).as_posix(): digest(p) for p in UPSTREAM.rglob("*") if p.is_file()}
    if lock["tag"] != VERSION or expected != actual:
        raise ValueError("mruby source inventory differs from the release lock")
    return digest(index)


def build(sdk, profile, work, header, jobs, *, robot_state=False):
    tools, receipt = prepare(sdk, language="c", profile=profile)
    native_eh = profile.exceptions == "eh"
    cc, producer = make_command(tools, [receipt], profile, "c", ["-c"], verify=True, sjlj=native_eh)
    cc.remove("-c")
    cc.append("-Wno-unused-command-line-argument")
    env = dict(compiler_environment(tools), TMPDIR=str(work), SOURCE_DATE_EPOCH="0")
    # Match mruby on general-purpose Unix hosts when loading a large Ruby source string.
    flags = ["-DMRB_STR_LENGTH_MAX=0", "-std=gnu11", "-ffunction-sections", "-fdata-sections", "-DMRB_USE_VM_SWITCH_DISPATCH",
             "-DYYSTACK_USE_ALLOCA=0", "-DMRB_UTF8_STRING", "-DMRB_USE_BIGINT", "-DMRB_NO_DEFAULT_RO_DATA_P",
             f"-I{UPSTREAM / 'include'}", f"-I{work / 'include'}", f"-I{header.parent}",
             f"-ffile-prefix-map={ROOT}=/wros/sdk", f"-ffile-prefix-map={work}=/wros/mruby"]
    if not native_eh:
        flags.append("-DMRB_WROS_STATUS_UNWIND")
    if robot_state:
        flags.append("-DWROS_ROBOT_STATE")
    sources = sorted((UPSTREAM / "src").glob("*.c"))
    for name in stdlib.GEMS:
        sources.extend(sorted((UPSTREAM / "mrbgems" / name / "src").glob("*.c")))
    sources += [UPSTREAM / "mrbgems/mruby-bigint/core/bigint.c",
                UPSTREAM / "mrbgems/mruby-compiler/core/codegen.c", UPSTREAM / "mrbgems/mruby-compiler/core/y.tab.c",
                HERE / "entry.c"]
    def invoke(arguments, compiler=cc):
        subprocess.run([*compiler, *arguments], cwd=work, env=env, check=True)

    def product(source, suffix):
        return work / ("-".join(source.relative_to(HERE).parts).removesuffix(".c") + suffix)

    with ThreadPoolExecutor(max_workers=jobs) as pool:
        def preprocess(source):
            out = product(source, ".pi")
            invoke([*flags, "-DMRB_PRESYM_SCANNING", "-E", "-P", source, "-o", out])
            return out
        pi = list(pool.map(preprocess, sources))
        subprocess.run(["ruby", HERE / "presym.rb", UPSTREAM, work, *pi], cwd=work, env=env, check=True)
        if native_eh:
            list(pool.map(lambda s: invoke([*flags, "-O2", "-c", s, "-o", product(s, ".o")]), sources))
        else:
            def lower(source):
                ir = product(source, ".ll")
                invoke([*flags, "-O0", "-Xclang", "-disable-O0-optnone", "-fno-discard-value-names",
                        "-S", "-emit-llvm", source, "-o", ir])
                return ir.read_text()
            texts = list(pool.map(lower, sources))
            throwing = noeh.targets(texts)
            ir_cc = [flag for flag in cc if flag != "-fsanitize=memtag"]
            def finish(item):
                source, original = item
                if profile.mte and "\ndefine " in original and "sanitize_memtag" not in original:
                    raise ValueError("mruby IR lacks MTE attributes: " + source.name)
                ir = product(source, ".ll")
                ir.write_text(noeh.rewrite(original, throwing))
                invoke(["-O2", "-c", ir, "-o", product(source, ".o")], ir_cc)
            list(pool.map(finish, zip(sources, texts)))
            status = HERE / "status.c"
            invoke([*flags, "-O2", "-c", status, "-o", product(status, ".o")])
            sources.append(status)
    objects = [product(s, ".o") for s in sources]
    libs = ["-lm", "-lc-printscan-long-double"]
    if native_eh:
        libs += ["-lsetjmp", "-lunwind"]
    if profile.threads:
        libs += shared_memory_link_flags(profile, 1024, wasi_crt=True)

    def link(index):
        access = work / "project_read.o"
        invoke([f"-DWRRUBY_PROJECT_SEGMENT={index}", "-c", HERE / "project_read.S", "-o", access])
        linked = work / "mruby.wasm"
        invoke([*objects, access, *libs, "-Wl,-z,stack-size=2097152",
                "-Wl,--strip-all", "-Wl,--threads=1", "-o", linked])
        return linked.read_bytes()

    index = ruby_project.data_count(link(0))
    guest = ruby_project.add_project_segment(link(index), index)
    layouts, exports = [], {}
    imports = inspect(guest, memory_layouts=layouts, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or "_start" not in exports:
        raise ValueError(f"mruby guest memory or WASIp1 command ABI differs: {layouts}")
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


def release(sdk, work, header, output, target, source_hash, jobs):
    width, adm_bits = CFAMILY_TARGETS[target]
    base = f"{target}-wasip1"
    dest = output / base / "wrruby"
    members = {}
    archive = work / f"{base}.tar.xz"
    with tarfile.open(archive, "w:xz", format=tarfile.USTAR_FORMAT, preset=6) as tar:
        for profile in profiles(target):
            print(f"Building mruby {VERSION} for {profile.identity}", flush=True)
            with tempfile.TemporaryDirectory(dir=work) as directory:
                guest, record = build(sdk, profile, Path(directory), header, jobs)
            key = f"shared/{profile.triple}/{profile.flavor}/mruby.wasm"
            members[key] = record
            item = tarfile.TarInfo(key)
            item.size = len(guest)
            item.mode = 0o644
            tar.addfile(item, io.BytesIO(guest))
    sha = digest(archive)
    name = f"wrruby-{VERSION}-{sha[:20]}.tar.xz"
    manifest = dict(schema=2, adm_bits=adm_bits, language="ruby", version=VERSION, width=width, archive=name,
                    bytes=archive.stat().st_size, sha256=sha, source_index_sha256=source_hash, members=members)
    dest.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=dest, prefix=".wrruby-") as directory:
        staged = Path(directory)
        shutil.move(archive, staged / name)
        (staged / "release.json").write_text(json.dumps(manifest, indent=2, sort_keys=True) + "\n")
        os.replace(staged / name, dest / name)
        os.replace(staged / "release.json", dest / "release.json")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sdk", type=Path, required=True, help="installed WROS C SDK")
    p.add_argument("--work", type=Path, required=True)
    p.add_argument("--jobs", type=int, default=4)
    mode = p.add_mutually_exclusive_group(required=True)
    mode.add_argument("--output", type=Path, help="produce the three ABI archives inside this package root")
    mode.add_argument("--single", type=Path, help="produce one interpreter")
    p.add_argument("--target", choices=CFAMILY_TARGETS)
    for key in ("eh", "threads", "mte"):
        p.add_argument("--" + key, action=argparse.BooleanOptionalAction)
    p.add_argument("--robot-state", action="store_true",
                   help="link the read-only Guest session with its seven ROS imports")
    args = p.parse_args()
    if args.robot_state and not args.single:
        p.error("--robot-state requires a separate --single output")
    if args.jobs < 1 or (args.output and any(x is not None for x in (args.target, args.eh, args.threads, args.mte))):
        p.error("use a positive --jobs value and use profile switches with --single")
    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    sdk = args.sdk.resolve(strict=True)
    source_hash = verify_sources()
    with tempfile.TemporaryDirectory(prefix="wrruby-", dir=work) as temporary:
        scratch = Path(temporary)
        header = stdlib.library(scratch, args.jobs)
        if args.single:
            target = scratch / "guest"
            target.mkdir()
            profile = Profile.for_target(args.target or CFAMILY_DEFAULT, threads=bool(args.threads),
                                         exceptions="noeh" if args.eh is False else "eh", mte=args.mte)
            guest, record = build(sdk, profile, target, header, args.jobs, robot_state=args.robot_state)
            args.single.parent.mkdir(parents=True, exist_ok=True)
            with tempfile.TemporaryDirectory(dir=args.single.parent, prefix=".wrruby-") as directory:
                image = Path(directory) / "mruby.wasm"
                image.write_bytes(guest)
                os.replace(image, args.single)
            print(json.dumps(record, sort_keys=True))
        else:
            for target in CFAMILY_TARGETS:
                release(sdk, scratch, header, args.output.resolve(), target, source_hash, args.jobs)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"mruby runtime build: {error}")
