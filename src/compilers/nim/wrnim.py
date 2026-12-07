#!/usr/bin/env python3
"""Compile Nim through its C backend and the WROS Wasm toolchain."""

import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


def generated_sources(cache):
    """Accept C translation units emitted into this invocation's cache."""
    plan = json.loads((cache / "wros_entry.json").read_bytes())
    sources = [Path(command[0]) for command in plan["compile"]]
    if not sources or len(set(sources)) != len(sources) or plan["extraCmds"]:
        raise ValueError("unsupported Nim build plan")
    for source in sources:
        if (source.parent != cache or source.suffix != ".c"
                or source.is_symlink() or not source.is_file()):
            raise ValueError("Nim emitted a translation unit outside its build directory")
    if plan["link"] != [str(source) + ".o" for source in sources]:
        raise ValueError("external object files must be linked by the WROS compiler")
    return sources


def startup_archive(root, sdk, profile, source):
    from compiler import digest
    from portable_cc import prepare

    _, sysroot = prepare(sdk, language="c", profile=profile)
    library = root / "lib" / profile.triple / profile.flavor
    archive = library / "libnim_runtime.a"
    record = json.loads((library / "nim-runtime.json").read_bytes())
    if record.get("source_sha256") != digest(source):
        return source
    if record != dict(profile=profile.to_dict(), c_sysroot_sha256=digest(sysroot), archive_sha256=digest(archive),
                      source_sha256=digest(source)):
        raise ValueError("Nim startup archive does not match the selected WASIp1 sysroot")
    return archive


def link_freestanding(sdk, profile, args, library, work, inputs):
    """Link only guest objects, using compiler and C headers from the SDK."""
    from compiler import compiler_environment, digest, select_closure
    from guest_profile import Profile
    from imports import inspect
    import optional_isa
    from portable_cc import prepare

    header_profile = Profile(profile.address_bits, exceptions=profile.exceptions, mte=False)
    toolchain, receipt = prepare(sdk, language="c", profile=header_profile)
    clang = toolchain / "bin/clang"
    _, _, _, headers, resource = select_closure(
        [receipt], header_profile, digest(clang), toolchain)
    flags = ["--no-default-config", "--target=" + profile.triple,
             "--sysroot=" + str(headers), "-resource-dir=" + str(resource),
             "-fuse-ld=" + str(toolchain / "bin/wasm-ld"),
             *profile.llvm_feature_flags(),
             "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag",
             "-std=c17", "-O" + args.optimization, "-I", library, "-I", args.source.parent,
             "-ffreestanding", "-nostdlib", "-Wl,--entry=_start"]
    flags += optional_isa.flags(args, profile)
    if profile.threads and args.bulk_memory_opt is False:
        flags += ["-Wl,-mllvm,-wasm-scalar-bss", "-Wl,--undefined=__wros_scalar_zero_bss"]
    if profile.exceptions == "eh":
        flags += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false",
                  "-mllvm", "-wasm-enable-sjlj"]
    if args.g:
        flags.append("-g")
    staged = work / "guest.wasm"
    environment = compiler_environment(toolchain)
    environment["TMPDIR"] = str(work)
    # Clang may lower zeroing or copying composites to libcalls even in
    # freestanding mode. Build the SDK's scalar implementations for this ABI.
    memory_primitives = sdk / "install/scalar_memory.c"
    subprocess.run([clang, *flags, memory_primitives, *inputs, "-o", staged],
                   check=True, env=environment)
    memory = []
    exports = {}
    imports = inspect(staged.read_bytes(), memory_layouts=memory, defined_function_exports=exports)
    if imports or memory != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
        raise ValueError("freestanding Wasm must define the selected memory and have no imports")
    if exports.get("_start") != ([], []):
        raise ValueError("freestanding Nim requires an exported _start proc with signature () -> ()")
    return staged


def build(args):
    source = args.source.resolve(strict=True)
    output = args.output.resolve()
    if not source.is_file() or source.suffix != ".nim" or output.suffix != ".wasm":
        raise ValueError("expected a Nim input and a .wasm output")

    sdk = args.c_sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    from guest_profile import Profile

    profile = Profile.for_target(args.target, threads=args.threads,
                                 mte=args.mte, exceptions="eh" if args.eh else "noeh")
    if args.freestanding and (args.shared_memory_pages is not None or args.sysroots):
        raise ValueError("--freestanding is incompatible with --shared-memory-pages and --sysroots")
    runtime = args.nim_toolchain / "runtime"
    library = (args.nim_toolchain / "lib").resolve(strict=True)
    lower = args.nim_toolchain / "bin/wrnim-lower"
    compiler = sdk / "bin/wrc"

    with tempfile.TemporaryDirectory(prefix=".wrnim-", dir=output.parent) as temporary:
        work = Path(temporary)
        entry = work / "wros_entry.nim"
        entry.write_text("include " + json.dumps(str(source), ensure_ascii=False) + "\n",
                         encoding="utf-8")
        shutil.copyfile(runtime / "panicoverride.nim", work / "panicoverride.nim")
        nim_sdk = args.nim_toolchain.resolve().parents[2]
        for extra_dir in [nim_sdk / "include/u2rosv2/universal/nim",
                          *([] if not args.platform or args.platform == "generic"
                            else [nim_sdk / "include/u2rosv2/platform" / args.platform / "nim"])]:
            if extra_dir.is_dir():
                for nf in sorted(extra_dir.glob("*.nim")):
                    dst = work / nf.name
                    if not dst.exists():
                        shutil.copyfile(nf, dst)
        cache = work / "generated"
        cache.mkdir()
        exceptions = "setjmp" if profile.exceptions == "eh" else "goto"
        subprocess.run([lower, f"wasm{profile.address_bits}", library, work,
                        source.parent, cache, entry, exceptions,
                        "on" if profile.threads else "off"], check=True)

        inputs = generated_sources(cache)
        if args.freestanding:
            guest = link_freestanding(sdk, profile, args, library, work, inputs)
            guest.replace(output)
            return

        flags = ["--target", profile.target, "--std", "c17", "-O" + args.optimization,
                 "--mte" if profile.mte else "--no-mte",
                 "--eh" if profile.exceptions == "eh" else "--no-eh",
                 "--sjlj" if profile.exceptions == "eh" else "--no-sjlj",
                 "--threads" if profile.threads else "--no-threads",
                 "-I", library, "-I", source.parent]
        if args.platform and args.platform != "generic":
            flags.extend(("--platform", args.platform))
        for feature, setting in (("simd128", args.simd128), ("bulk-memory-opt", args.bulk_memory_opt)):
            if setting is not None:
                flags.append(("-m" if setting else "-mno-") + feature)
        if args.shared_memory_pages is not None:
            flags.extend(("--shared-memory-pages", str(args.shared_memory_pages)))
        if args.sysroots:
            flags.extend(("--toolchain", sdk / "share/toolchains/portable"))
            for receipt in args.sysroots:
                flags.extend(("--sysroots", receipt))
        if args.g:
            flags.append("-g")
        startup = runtime / "entry.c"
        if args.runtime_root is not None:
            if args.sysroots:
                raise ValueError("a prebuilt Nim startup archive requires the bundled C sysroot")
            startup = startup_archive(args.runtime_root.resolve(strict=True), sdk, profile, startup)
        subprocess.run([compiler, *flags, startup, *inputs,
                        "-o", output], check=True)


def main():
    prefix = Path(__file__).resolve().parents[1]
    c_prefix = prefix if (prefix / "bin/wrc").is_file() else prefix.parent.parent / "c/binary"
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("--c-sdk", type=Path, default=c_prefix,
                        help="SDK prefix containing the WROS C compiler and sysroots")
    parser.add_argument("--nim-toolchain", type=Path, default=prefix / "share/toolchains/nim",
                        help="Nim frontend, standard-library sources and WROS runtime directory")
    parser.add_argument("--runtime-root", type=Path,
                        help="prefix containing the prebuilt Nim WASIp1 startup archives")
    parser.add_argument("--target", default="wasm64_adm16", metavar="ABI",
                        help="wasm32, wasm64, or wasmN_admM (default: wasm64_adm16)")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--freestanding", action="store_true",
                        help="link an explicit _start proc without WASIp1 runtime archives or imports")
    parser.add_argument("--sysroots", action="append", type=Path, metavar="RECEIPT",
                        help="use an exact custom WASIp1 sysroot build receipt")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    for feature in ("simd128", "bulk-memory-opt"):
        option = parser.add_mutually_exclusive_group()
        key = feature.replace("-", "_")
        option.add_argument("-m" + feature, dest=key, action="store_true", default=None)
        option.add_argument("-mno-" + feature, dest=key, action="store_false")
    parser.add_argument("--shared-memory-pages", type=int,
                        help="import a bounded shared env.memory for WASIp1 threads")
    parser.add_argument("-O", dest="optimization", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    try:
        args = parser.parse_args()
        if args.runtime_root is None and not args.sysroots:
            default_runtime = prefix / "lib/wasm64-wasip1/core3.0-eh-mte-adm16/nim-runtime.json"
            if default_runtime.is_file():
                args.runtime_root = prefix
        build(args)
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"{parser.prog}: {exc}\n")


if __name__ == "__main__":
    main()
