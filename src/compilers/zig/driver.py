"""Compile a Zig project with the installed frontend, WROS LLVM and selected WASIp1 sysroot."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

SDK = Path(__file__).resolve().parents[3]


def companion_sdk(selection):
    """Resolve the C backend installed alongside this Zig selection."""
    c_sdk = SDK.parents[1] / "c/binary"
    companion = json.loads((c_sdk / "selection.json").read_bytes())
    if (selection["language"] != "zig" or selection["mode"] != "binary"
            or companion["language"] != "c" or companion["mode"] != "binary"
            or any(selection[key] != companion[key] for key in ("commit", "platform", "host"))):
        raise ValueError("Zig and its C backend must have the same SDK commit, platform and host")
    return c_sdk


def project_modules(platform, declared):
    """Build the Zig root module's named imports."""
    roots = SDK / "include/u2rosv2"
    modules = {"uwrosv2": roots / "universal/zig/root.zig"}
    if platform != "generic":
        modules[platform] = roots / "platform" / platform / "zig/root.zig"
    for item in declared:
        name, sep, value = item.partition("=")
        if (not sep or not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.-]*", name)
                or name in {*modules, "root", "std", "builtin"}):
            raise ValueError("expected a distinct Zig module name and file in --module NAME=FILE")
        module = Path(value).resolve(strict=True)
        if not module.is_file() or module.suffix != ".zig":
            raise ValueError("a Zig module root must be a .zig file")
        modules[name] = module
    return modules


def audit_command(data, profile, contract, shared_pages, maximum, hosted):
    """Check the actual memory declaration, command entry and every host import."""
    from imports import inspect
    from src.compilers.odin.bindings import WASI_SIGNATURES

    allowed = {(contract["module"], item["name"]): (item["wasm_signature"]["parameters"], item["wasm_signature"]["results"])
               for item in contract["operations"]}
    sel_file = SDK / "selection.json"
    if sel_file.is_file():
        plat = json.loads(sel_file.read_bytes()).get("platform", "generic")
        if plat != "generic":
            ext_mod = f"uwvm_ros_v2.platform_extension.{plat}.v1"
            for fn in ("version", "profile"):
                allowed[ext_mod, fn] = ([], ["i32"])
            for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                       "feedback.submit", "feedback.take", "command.submit", "command.result",
                       "rt.compute", "rt.validate"):
                allowed[ext_mod, fn] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
    if hosted:
        types = {"p": f"i{profile.address_bits}", "i": "i32", "l": "i64"}
        suffix = "_wasm64" if profile.address_bits == 64 else ""
        for name, params in WASI_SIGNATURES.items():
            allowed["wasi_snapshot_preview1", name + suffix] = (
                [types[ch] for ch in params], [] if name == "proc_exit" else ["i32"])
    if profile.threads and hosted:
        allowed["wasi", "thread-spawn"] = (["i32"], ["i32"])
    layouts, owned, exports = [], [], {}
    rows = inspect(data, memory_layouts=layouts, memory_details=True, owned_memories=owned, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or exports.get("_start") != ([], []):
        raise ValueError("linked Zig command has an unexpected memory ABI or _start signature")
    shared = False
    for row in rows:
        key = (row["module"], row["name"])
        if row["kind"] == 2 and key == ("env", "memory") and shared_pages is not None:
            memory = row["memory"]
            if (row["index"] != 0 or not memory["shared"] or memory["maximum"] != shared_pages
                    or not 0 < memory["minimum"] <= shared_pages):
                raise ValueError("unexpected shared Zig memory limits")
            shared = True
        elif row["kind"] != 0 or allowed.get(key) != (row.get("params"), row.get("results")):
            raise ValueError(f"unauthorized Zig import or signature {key[0]}.{key[1]}")
    if shared != (shared_pages is not None) or not shared and (len(owned) != 1 or maximum is not None and owned != [(0, maximum)]):
        raise ValueError("linked Zig memory owner or page limit differs from the requested profile")


def build(args):
    selection = json.loads((SDK / "selection.json").read_bytes())
    c_sdk = companion_sdk(selection)
    if args.platform not in (None, selection["platform"]):
        raise ValueError("the requested Zig platform must match the installed selection")
    sys.path.insert(0, str(c_sdk / "install"))
    sys.path.insert(0, str(SDK))
    from compiler import compiler_environment, make_command
    from frontend import owned_memory_link_flags, shared_memory_link_flags
    from guest_profile import Profile
    from portable_cc import prepare

    source = args.source.resolve(strict=True)
    out = args.output.absolute()
    if not source.is_file() or source.suffix != ".zig" or out.suffix != ".wasm" or out.resolve() == source:
        raise ValueError("supply one Zig root source and a separate .wasm output")
    profile = Profile.for_target(args.target, "3.0" if args.core == "3.0" else "1.0", args.threads, args.mte,
                                 ("eh" if args.eh else "noeh") if args.eh is not None else None)
    memory64 = profile.memory64_enabled(args.memory64)
    if args.shared_memory_pages is not None and not profile.threads:
        raise ValueError("--shared-memory-pages requires --threads")
    address_space = 1 << (profile.address_bits - profile.adm_bits)
    if address_space < 65536:
        raise ValueError("the selected ABI cannot address one Wasm page")
    shared_pages = args.shared_memory_pages
    if profile.threads and shared_pages is None:
        # The hosted runner permits four workers. Zig reserves a 16 MiB stack
        # per worker by default, in addition to the application's data and heap.
        shared_pages = min(256 if args.freestanding else 2048, address_space // 65536)
    shared = shared_memory_link_flags(profile, shared_pages, wasi_crt=not args.freestanding)
    maximum = args.max_memory_pages
    if args.freestanding and maximum is None and not profile.threads:
        maximum = min(256, address_space // 65536)
    memory_bounds = owned_memory_link_flags(profile, maximum, shared_pages, [], False)
    tools = c_sdk / "share/toolchains/portable"
    if args.freestanding:
        cc = [tools / "bin/clang", "--no-default-config", "--target=" + profile.triple,
              "-fuse-ld=" + str(tools / "bin/wasm-ld"), *profile.llvm_feature_flags(),
              "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag"]
        if profile.exceptions == "eh":
            cc += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"]
        else:
            cc.append("-fno-exceptions")
    else:
        tools, receipt = prepare(c_sdk, language="c", profile=profile)
        cc, _ = make_command(tools, (receipt,), profile, "c", ["-c"], verify=True)
        cc.remove("-c")
    modules = project_modules(selection["platform"], args.module)
    arch = f"wasm{profile.address_bits}"
    runtime = "freestanding" if args.freestanding else "wasi"
    zig_home = SDK / "share/toolchains/zig"
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out.parent, prefix=".wrzig-") as scratch:
        work = Path(scratch)
        raw, marked, obj, image = (work / name for name in ("source.bc", "marked.bc", "zig.o", "application.wasm"))
        env = dict(compiler_environment(tools), TMPDIR=str(work), TMP=str(work), TEMP=str(work),
                   ZIG_GLOBAL_CACHE_DIR=str(work / "global"), ZIG_LOCAL_CACHE_DIR=str(work / "local"))

        def run(command):
            subprocess.run(command, cwd=work, env=env, check=True)

        front = [SDK / "bin/wrzig", "--wros-emit-bitcode", "--zig-lib-dir", zig_home / "lib",
                 "--cache-dir", work / "local", "--global-cache-dir", work / "global",
                 "-fllvm", "-fno-libllvm", "-fno-emit-bin", "-femit-llvm-bc=" + str(raw), "-fno-compiler-rt",
                 "-fno-stack-protector", "-fno-error-tracing", "-target", arch + "-" + runtime,
                 "-O", "Debug" if args.O == "0" else "ReleaseSafe"]
        if not args.freestanding:
            front.append("-lc")
        if profile.threads:
            front.extend(("-fno-single-threaded", "-mcpu=baseline+atomics+bulk_memory"))
        else:
            front.append("-fsingle-threaded")
        for name in modules:
            front.extend(("--dep", name))
        run([*front, "-Mroot=" + str(source), *(f"-M{name}={path}" for name, path in modules.items())])
        run([zig_home / "bin/wros-zig-mte", str(profile.address_bits), str(profile.adm_bits),
             "on" if profile.mte else "off", "threads" if profile.threads else "single", runtime, raw, marked])
        lower = [flag for flag in cc if flag not in ("-fsanitize=memtag", "-fno-sanitize=memtag")]
        opt = "-O" + args.O
        run([*lower, opt, "-Qunused-arguments", "-Wno-override-module", "-x", "ir", "-c", marked, "-o", obj])
        objects = [obj]
        link = [*cc, opt, "--no-wasm-opt", "-Qunused-arguments", "-Wl,--fatal-warnings", *shared, *memory_bounds]
        if profile.threads and not args.freestanding:
            futex = work / "wasi_threads.o"
            run([*cc, opt, "-Qunused-arguments", "-ffunction-sections", "-c",
                 Path(__file__).with_name("wasi_threads.c"), "-o", futex])
            objects.append(futex)
        if args.freestanding:
            primitives = work / "memory.o"
            run([*cc, opt, "-Qunused-arguments", "-ffreestanding", "-fno-builtin", "-ffunction-sections",
                 "-c", Path(__file__).with_name("memory.c"), "-o", primitives])
            objects.append(primitives)
            stack = min(65536, address_space // 2)
            link.extend(("-nostdlib", f"-Wl,--no-entry,--export=_start,--stack-first,-z,stack-size={stack}"))
        if not args.g:
            link.append("-Wl,--strip-debug")
        run([*link, *objects, "-o", image])
        contract = json.loads((c_sdk / "share/abi/ros.json").read_bytes())
        audit_command(image.read_bytes(), profile, contract, shared_pages, maximum, not args.freestanding)
        os.replace(image, out)
    if args.run:
        command = [sys.executable, "-IB", SDK / "tools/xmake/run_guest.py", out, "--engine", args.run,
                   "--core", args.core, "--threads" if profile.threads else "--no-threads",
                   "--eh" if profile.exceptions == "eh" else "--no-eh", "--mte" if profile.mte else "--no-mte",
                   "--memory64" if memory64 else "--no-memory64", "--query", "zig-runtime"]
        if profile.adm_bits:
            command.append("--adm")
        if args.memtag_mode is not None:
            command.extend(("--memtag-mode", args.memtag_mode))
        for permission in args.query:
            command.extend(("--query", permission))
        subprocess.run(command, check=True)


def main():
    parser = argparse.ArgumentParser(prog="wrzig", description=__doc__)
    parser.add_argument("--version", action="version", version="wrzig 0.16.0 (WROS LLVM)")
    parser.add_argument("--platform")
    parser.add_argument("--target", default="wasm64_adm16", metavar="wasmN[_admM]")
    parser.add_argument("--core", choices=("3.0", "mvp"), default="3.0")
    for name in ("mte", "eh", "memory64", "threads"):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=False if name == "threads" else None)
    parser.add_argument("--freestanding", action="store_true", help="supply an exported _start instead of a WASIp1 main")
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("--max-memory-pages", type=int)
    parser.add_argument("--module", action="append", default=[], metavar="NAME=FILE")
    parser.add_argument("--run", choices=("int", "aot"), help="execute the compiled command in the installed WROS VM")
    parser.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"))
    parser.add_argument("--query", action="append", default=[], choices=("abi", "realtime-clock", "monotonic-clock"))
    parser.add_argument("-O", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("source", type=Path)
    try:
        args = parser.parse_args()
        if not args.run and (args.memtag_mode or args.query):
            parser.error("--memtag-mode and --query require --run")
        build(args)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"wrzig: {exc}\n")


if __name__ == "__main__":
    main()
