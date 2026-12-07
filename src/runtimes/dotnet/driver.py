#!/usr/bin/env python3
"""Compile a managed program to a Core WASIp1 command with the selected WROS SDK."""

import argparse
import json
from pathlib import Path
import subprocess
import sys


FRONTENDS = {"wrcs.py": ("csharp", (".cs",)), "wrfs.py": ("fsharp", (".fs", ".fsi")),
             "wrvb.py": ("visual-basic", (".vb",))}
SDK = Path(__file__).resolve().parents[1]


def compile_guest(args, name):
    language, extensions = FRONTENDS[name]
    if args.threads or not args.eh:
        raise ValueError("the published Mono profiles require single-threaded Wasm EH")
    if args.mte and args.target != "wasm64_adm16":
        raise ValueError("Mono MTE requires --target wasm64_adm16")
    if args.memory64 is False and args.target != "wasm32":
        raise ValueError("the selected 64-bit ABI requires --memory64")
    if args.output.suffix != ".wasm":
        raise ValueError("the output filename must end in .wasm")
    sources = [path.resolve(strict=True) for path in args.sources]
    if any(not path.is_file() or path.suffix.lower() not in extensions for path in sources):
        raise ValueError("the selected compiler accepts " + " or ".join(extensions) + " source files")
    if len(set(sources)) != len(sources):
        raise ValueError("a source file was specified more than once")
    c_sdk = SDK.parents[1] / "c/binary"
    selection = json.loads((SDK / "selection.json").read_bytes())
    c = json.loads((c_sdk / "selection.json").read_bytes())
    runtime = SDK / "src/runtimes/dotnet"
    sys.path.insert(0, str(runtime))
    from install_assets import HOST_RIDS, host_tools, official_name

    if (selection["platform"] != args.platform or selection["host"] not in HOST_RIDS
            or selection["language"] != language or selection["mode"] != "binary"
            or c["language"] != "c" or c["mode"] != "binary"
            or any(c[key] != selection[key] for key in ("platform", "host", "commit"))):
        raise ValueError("the managed selection and its companion C SDK must have the same commit, platform and host")
    home = SDK / "share/toolchains/dotnet"
    host = selection["host"]
    official = json.loads((runtime / official_name(host)).read_bytes())
    if official["host"] != host:
        raise ValueError("the Mono host distribution differs from the selected host")
    mte = args.target == "wasm64_adm16" if args.mte is None else args.mte
    command = [sys.executable, "-IB", runtime / "build_wasip1.py", "--language", language, "--host", host,
               "--platform", selection["platform"], "--managed-sdk", SDK,
               "--target", args.target, "--mte" if mte else "--no-mte", "--c-sdk", c_sdk,
               "--dotnet-sdk", home / "sdk", "--illink", home / "illink/tools/net/illink.dll",
               "--host-icu", home / "host-libs"]
    if args.target != "wasm32":
        flavor = "core3.0-eh-" + ("mte" if mte else "nomte")
        if args.target == "wasm64_adm16":
            flavor += "-adm16"
        cross_libraries, _ = host_tools(home / "sdk", host)
        command.extend(("--native-runtime", SDK / "lib/dotnet/wasm64-wasip1" / flavor,
                        "--managed-runtime", SDK / "lib/dotnet/managed64",
                        "--mono-aot-compiler", home / "bin/mono-aot-cross",
                        "--mono-aot-libraries", cross_libraries))
    for reference in args.reference:
        command.extend(("--reference", reference.resolve(strict=True)))
    return subprocess.run([*command, "-o", args.output.resolve(), "--", *sources]).returncode


def main():
    name = Path(sys.argv[0]).name
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16")
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--core", choices=("3.0",), default="3.0")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True)
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    parser.add_argument("-O", choices=("2",), default="2", help="WROS optimization level (2)")
    parser.add_argument("--reference", type=Path, action="append", default=[], metavar="ASSEMBLY.dll")
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("sources", nargs="+", type=Path, metavar="SOURCE")
    args = parser.parse_args()
    if name not in FRONTENDS:
        parser.error("invoke the installed wrcs.py, wrfs.py or wrvb.py frontend")
    try:
        return compile_guest(args, name)
    except (OSError, ValueError, KeyError) as error:
        parser.exit(1, f"{name}: {error}\n")


if __name__ == "__main__":
    sys.exit(main())
