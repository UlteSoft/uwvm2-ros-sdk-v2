#!/usr/bin/env python3
"""Select the matching Free Pascal compiler and compiled WASIp1 RTL."""
import argparse
import os
from pathlib import Path
import re


def main():
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    parser.add_argument("--target", default="wasm64_adm16", metavar="wasmN[_admM]",
                        help="select a pointer ABI (SDK default: wasm64_adm16)")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True,
                        help="select the RTL with standard WebAssembly exception handling (default: enabled)")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False,
                        help="select the WASIp1 threads RTL when available in this prefix")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction,
                        help="select memory-tag instrumentation")
    parser.add_argument("--wasm-ld", type=Path, help="path to the SDK wasm-ld used to link ADM memory")
    parser.add_argument("--version", action="store_true", help="show the Free Pascal version and guest CPU")
    args, native = parser.parse_known_args()
    if native[:1] == ["--"]:
        native.pop(0)
    sdk = Path(__file__).resolve().parent.parent
    base = sdk / "libexec/pascal"
    compiler = base / "ppcrosswasm32"
    if not args.version:
        match = re.fullmatch(r"wasm32(?:[-_]adm([1-9][0-9]?))?", args.target)
        if not match or (adm := int(match[1] or 0)) >= 32:
            parser.error(f"Pascal ABI {args.target} is unavailable in this compiler")
        if args.mte or (args.mte is None and adm >= 4):
            parser.error("Pascal MTE instrumentation is unavailable")
    if not compiler.is_file():
        parser.error(f"missing Free Pascal compiler at {compiler}")
    if args.version:
        os.execv(compiler, [str(compiler), "-n", "-iVTP"])
    target = "wasip1threads" if args.threads else "wasip1"
    exceptions = "wasmexceptions" if args.eh else "noexceptions"
    units = base / "units" / f"{target}-{exceptions}"
    if not (units / "system.ppu").is_file():
        parser.error(f"RTL profile {units.name} is unavailable in this prefix")
    if not native:
        parser.error("supply a Pascal source file or Free Pascal option")
    link = []
    if adm or args.wasm_ld:
        linker = (args.wasm_ld or sdk / "share/toolchains/portable/bin/wasm-ld").absolute()
        if linker.name != "wasm-ld" or not linker.is_file() or not os.access(linker, os.X_OK):
            parser.error(f"expected an executable SDK wasm-ld at {linker}")
        link.extend(("-Xe", f"-FD{linker.parent}", "-k--no-stack-first"))
        if adm:
            link.append(f"-k--memory-adm-bits={adm}")
    os.execv(compiler, [str(compiler), "-n", f"-T{target}", f"-CT{exceptions}", "-O1", f"-Fu{units}", *native, *link])


if __name__ == "__main__":
    main()
