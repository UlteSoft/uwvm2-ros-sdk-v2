#!/usr/bin/env python3
"""Compile Nim through its C backend and the WROS WASIp1 toolchain."""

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
        cache = work / "generated"
        cache.mkdir()
        exceptions = "setjmp" if profile.exceptions == "eh" else "goto"
        subprocess.run([lower, f"wasm{profile.address_bits}", library, work,
                        source.parent, cache, entry, exceptions,
                        "on" if profile.threads else "off"], check=True)

        flags = ["--target", profile.target, "--std", "c17", "-O" + args.optimization,
                 "--mte" if profile.mte else "--no-mte",
                 "--eh" if profile.exceptions == "eh" else "--no-eh",
                 "--sjlj" if profile.exceptions == "eh" else "--no-sjlj",
                 "--threads" if profile.threads else "--no-threads",
                 "-I", library, "-I", source.parent]
        if args.shared_memory_pages is not None:
            flags.extend(("--shared-memory-pages", str(args.shared_memory_pages)))
        if args.g:
            flags.append("-g")
        subprocess.run([compiler, *flags, runtime / "entry.c", *generated_sources(cache),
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
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"),
                        default="wasm64_adm16")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--shared-memory-pages", type=int,
                        help="import a bounded shared env.memory for WASIp1 threads")
    parser.add_argument("-O", dest="optimization", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    try:
        build(parser.parse_args())
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"{parser.prog}: {exc}\n")


if __name__ == "__main__":
    main()
