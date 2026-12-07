#!/usr/bin/env python3
"""Compile an Odin file or package to a WROS Wasm command or relocatable object."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "src/compilers/odin" if HERE.name == "bin" else HERE))
from bindings import guest_bindings


def default_sdk():
    for prefix in (HERE, *HERE.parents):
        if (prefix / "selection.json").is_file() or (prefix / "src/compilers/cc/policy/guest_profile.py").is_file():
            return prefix
    return HERE.parent


def audit(path, profile, imports, max_pages):
    from imports import inspect

    layouts, memories, exports = [], {}, {}
    rows = inspect(path.read_bytes(), memory_layouts=layouts, defined_memory_exports=memories,
                   defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
        raise ValueError("linked Odin memory differs from the requested pointer ABI or MTE mode")
    memory = memories.get("memory", {})
    if (memory.get("shared") is not False or exports.get("_start") != ([], [])
            or max_pages is not None and memory["maximum"] != max_pages):
        raise ValueError("linked Odin command has an unexpected entry, memory ownership or page limit")
    for row in rows:
        key = (row["module"], row["name"])
        if row["kind"] != 0 or imports.get(key) != (row.get("params"), row.get("results")):
            raise ValueError("unsupported import or signature: " + ".".join(key))


def build(args):
    sdk = args.sdk.resolve(strict=True)
    c_sdk = sdk
    selection = sdk / "selection.json"
    if selection.is_file():
        odin_selection = json.loads(selection.read_bytes())
        c_sdk = sdk.parents[1] / "c/binary"
        cc_selection = json.loads((c_sdk / "selection.json").read_bytes())
        if (odin_selection["language"] != "odin" or odin_selection["mode"] != "binary" or
                cc_selection["language"] != "c" or cc_selection["mode"] != "binary" or
                any(odin_selection[key] != cc_selection[key] for key in ("platform", "host", "commit"))):
            raise ValueError("Odin and its companion C SDK must select the same commit, platform and host")
    policy = c_sdk / "install"
    if not (policy / "guest_profile.py").is_file():
        policy = c_sdk / "src/compilers/cc/policy"
    sys.path.insert(0, str(policy))
    from compiler import compiler_environment, make_command
    from portable_cc import prepare
    from guest_profile import Profile

    if args.threads:
        raise ValueError("this Odin runtime supports single-threaded WASIp1 only")
    if args.require_qualified:
        raise ValueError("Odin has no independently qualified release profile")
    profile = Profile.for_target(args.target, "1.0" if args.core == "mvp" else args.core,
                                 threads=False, mte=args.mte,
                                 exceptions=None if args.eh is None else ("eh" if args.eh else "noeh"))
    profile.memory64_enabled(args.memory64)
    sources = [path.resolve(strict=True) for path in args.source]
    if len(sources) != len(set(sources)):
        raise ValueError("duplicate Odin source")
    source = sources[0]
    if len(sources) > 1:
        directory = source.parent
        if (any(path.parent != directory or path.suffix != ".odin" or not path.is_file() for path in sources)
                or set(directory.glob("*.odin")) != set(sources)):
            raise ValueError("pass a package directory or all .odin files in the same directory")
        source = directory
    output = args.output.absolute()
    if not (source.is_dir() or source.is_file() and source.suffix == ".odin"):
        raise ValueError("expected an Odin source file or package directory")
    if output.suffix != (".o" if args.compile_only else ".wasm"):
        raise ValueError("expected a .o output for -c or a .wasm output for a command")
    if args.compile_only and (args.max_memory_pages is not None or args.stack_bytes is not None):
        raise ValueError("stack size and memory limits apply at final link")
    usable = profile.address_bits - profile.adm_bits
    if profile.mte and profile.address_bits == 64:
        usable = min(usable, 48)
    capacity = 1 << usable
    if not args.compile_only and capacity < 65536:
        raise ValueError("the selected address domain cannot fit a 64 KiB Wasm page; use -c for object output")
    max_bytes = capacity
    if args.max_memory_pages is not None:
        if not 1 <= args.max_memory_pages <= min(capacity, (1 << 63) - 1) // 65536:
            raise ValueError("memory page limit exceeds the selected pointer domain or linker range")
        max_bytes = 65536 * args.max_memory_pages
    stack = min(65536, max_bytes // 2) if args.stack_bytes is None else args.stack_bytes
    if not args.compile_only and (not 0 < stack <= min(max_bytes, (1 << 63) - 1) or stack % 16):
        raise ValueError("stack size must be positive, 16-byte aligned and fit in the selected memory")
    if args.platform and (sdk / "selection.json").exists():
        if json.loads((sdk / "selection.json").read_bytes())["platform"] != args.platform:
            raise ValueError("platform differs from the installed SDK selection")

    odin = (args.odin_toolchain or sdk / "share/toolchains/odin").resolve(strict=True)
    tools = (args.toolchain or c_sdk / "share/toolchains/portable").resolve(strict=True)
    clang = tools / "bin/clang"
    linker = tools / "bin/wasm-ld"
    collections = []
    for option in args.collection:
        name, separator, value = option.partition("=")
        if (not separator or not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", name)
                or name in {"wros", "base", "core"} or not Path(value).is_dir()):
            raise ValueError("expected --collection NAME=DIRECTORY")
        collections.append(f"-collection:{name}={Path(value).resolve(strict=True)}")

    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent, prefix=".wrodin-") as scratch:
        work = Path(scratch)
        env = dict(compiler_environment(tools), TMPDIR=scratch, TMP=scratch, TEMP=scratch, ODIN_ROOT=str(odin))
        private = odin / "hostlib"
        launcher = []
        if private.is_dir() or (selection.is_file() and os.environ.get("WROS_OFFLINE_HOST_FALLBACK") != "1"):
            loaders = list(private.glob("ld-linux*.so.*"))
            if len(loaders) != 1 or not os.access(loaders[0], os.X_OK):
                raise ValueError("expected one executable ELF loader in the Odin host library directory")
            launcher = [loaders[0], "--inhibit-cache", "--library-path", private]

        def run(*command):
            subprocess.run(command, cwd=work, env=env, check=True)

        collection = work / "collections"
        sel_platform = args.platform or (json.loads(selection.read_bytes())["platform"] if selection.is_file() else "generic")
        allowed = guest_bindings(sdk if (sdk / "share/abi/ros.json").is_file() or not selection.is_file() else c_sdk,
                                 collection, profile.address_bits, sel_platform, sdk)
        ir = work / "ir"
        ir.mkdir()
        target_os = "freestanding" if args.freestanding else "wasi"
        run(*launcher, odin / "bin/odin", "build", source, *(["-file"] if source.is_file() else []),
            f"-target:{target_os}_wasm{profile.address_bits}", "-build-mode:llvm-ir", "-use-single-module", "-ignore-unused-defineables",
            *(["-no-entry-point"] if args.freestanding or args.compile_only else []),
            *(["-no-crt", "-no-rtti"] if args.freestanding else ["-define:WROS_WASI_LIBC=true"]), "-o:none", *(["-debug"] if args.debug else []),
            f"-collection:wros={collection}", *collections, f"-define:WROS_ADM_BITS={profile.adm_bits}",
            "-define:WROS_MTE=" + ("true" if profile.mte else "false"), "-out:" + str(ir))
        units = list(ir.glob("*.ll"))
        if len(units) != 1:
            raise ValueError("Odin must emit one LLVM module for the entire package")
        if profile.exceptions == "noeh":
            # Odin has no language-level throw/catch; under --no-eh every definition
            # is nounwind so strict WasmMTE stack-owner release accepts non-EH builds.
            ir_text = units[0].read_text(encoding="utf-8")
            ir_text = re.sub(
                r"^(define\b[^\n]*?\))(\s*(?:(?:unnamed_addr|local_unnamed_addr|addrspace\(\d+\))\s*)*)((?:#\d+|align\s+\d+|!dbg\s+!\d+|\{))",
                lambda m: m.group(0) if "nounwind" in m.group(0) else f"{m.group(1)}{m.group(2)} nounwind {m.group(3)}",
                ir_text,
                flags=re.MULTILINE,
            )
            units[0].write_text(ir_text, encoding="utf-8")
        bitcode, obj = work / "guest.bc", work / "guest.o"
        marker = odin / "bin/wros-odin-prepare-ir"
        run(*launcher, marker, str(profile.address_bits), str(profile.adm_bits),
            "on" if profile.mte else "off", "object" if args.compile_only else "command", units[0], bitcode, profile.exceptions)
        optimization = "-O" + args.optimization
        if args.freestanding:
            cc = [clang, "--no-default-config", "--target=" + profile.triple, *profile.llvm_feature_flags(),
                  "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag"]
            if profile.exceptions == "eh":
                cc += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"]
        else:
            tools, receipt = prepare(tools.parents[2], language="c", profile=profile)
            cc, _ = make_command(tools, [receipt], profile, "c", ["-c"], sjlj=False)
            cc.remove("-c")
        # The IR helper marks all Odin definitions and records the ADM width.
        # Clang's C sanitizer option applies only to source compilation and linking.
        ir_cc = [arg for arg in cc if arg not in ("-fsanitize=memtag", "-fno-sanitize=memtag")]
        backend = [*ir_cc, optimization, "-Qunused-arguments", "-Wno-override-module", "-x", "ir", "-c"]
        if profile.mte:
            # Scalar optimization can hoist the data field of a stack slice.
            # Restore live call arguments immediately before Wasm stack tagging.
            optimized = work / "optimized.bc"
            run(*backend, "-emit-llvm", bitcode, "-o", optimized)
            bitcode = work / "live-slices.bc"
            run(*launcher, marker, "--live-slices", optimized, bitcode)
            backend += ["-Xclang", "-disable-llvm-passes"]
        run(*backend, bitcode, "-o", obj)
        if args.compile_only:
            os.replace(obj, output)
            return
        result = work / "guest.wasm"
        limits = [f"-Wl,--max-memory={max_bytes}"] if args.max_memory_pages is not None else []
        flags = ["-Qunused-arguments", "--no-wasm-opt", "-Wl,--fatal-warnings,--entry=_start,--export-memory,--stack-first",
                 f"-Wl,-z,stack-size={stack}", *limits]
        if args.freestanding:
            scalar = work / "scalar.o"
            run(*cc, optimization, "-ffreestanding", "-c", policy / "scalar_memory.c", "-o", scalar)
            run(*cc, "-nostdlib", "-fuse-ld=" + str(linker), *flags, obj, scalar, "-o", result)
        else:
            command, _ = make_command(tools, [receipt], profile, "c",
                                      ["-nostartfiles", *flags, str(obj), "-o", str(result)], sjlj=False)
            run(*command)
        audit(result, profile, {} if args.freestanding else allowed, args.max_memory_pages)
        os.replace(result, output)


def main():
    parser = argparse.ArgumentParser(prog="wrodin", description=__doc__)
    parser.add_argument("source", type=Path, nargs="+", help="Odin package directory, source file, or complete list of sibling files")
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("--target", default="wasm64_adm16", metavar="wasmN[_admM]")
    parser.add_argument("--core", choices=("mvp", "1.0", "2.0", "3.0"), default="3.0")
    for axis in ("mte", "memory64", "eh", "threads"):
        parser.add_argument("--" + axis, action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("-c", "--compile-only", action="store_true")
    parser.add_argument("-g", "--debug", action="store_true")
    parser.add_argument("-O", dest="optimization", choices=list("0123sz"), default="2")
    parser.add_argument("--freestanding", action="store_true", help="use a freestanding package with an explicit _start and no imports")
    parser.add_argument("--stack-bytes", type=int)
    parser.add_argument("--max-memory-pages", type=int)
    parser.add_argument("--collection", action="append", default=[], metavar="NAME=DIRECTORY")
    parser.add_argument("--sdk", type=Path, default=default_sdk(), help="installed SDK prefix or SDK source checkout")
    parser.add_argument("--toolchain", type=Path, help="patched WROS Clang/wasm-ld prefix")
    parser.add_argument("--odin-toolchain", type=Path, help="Odin frontend, IR helper and base/core collection prefix")
    parser.add_argument("--platform")
    parser.add_argument("--require-qualified", action="store_true")
    try:
        build(parser.parse_args())
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"wrodin: {error}\n")


if __name__ == "__main__":
    main()
