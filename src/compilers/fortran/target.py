"""Resolve the common SDK profile for Fortran compilation and runtime builds."""
import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
SDK = HERE.parents[2]
SELECTION = SDK / "selection.json"
CXX_SDK = SDK
if SELECTION.is_file() and json.loads(SELECTION.read_bytes())["language"] == "fortran":
    CXX_SDK = SDK.parent.parent / "cpp/binary"
POLICY = CXX_SDK / "install"
if not (POLICY / "guest_profile.py").is_file():
    POLICY = HERE.parent / "cc/policy"
sys.path.insert(0, str(POLICY))

from guest_profile import CFAMILY_DEFAULT, Profile


def arguments(parser):
    parser.add_argument("--target", default=CFAMILY_DEFAULT,
                        help="wasm32, wasm64 or wasmN_admM (default: wasm64_adm16)")
    parser.add_argument("--core", choices=("mvp", "3.0"), default="3.0")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--toolchain", type=Path)
    parser.add_argument("--sysroots", action="append", type=Path)


def resolve(args, *, freestanding=False):
    profile = Profile.for_target(args.target, "1.0" if args.core == "mvp" else args.core,
                                 args.threads, args.mte,
                                 None if args.eh is None else "eh" if args.eh else "noeh")
    if freestanding:
        if args.toolchain is None or args.sysroots is not None:
            raise ValueError("--freestanding requires --toolchain and accepts no sysroot")
        args.toolchain = args.toolchain.resolve(strict=True)
        return profile
    if (args.toolchain is None) != (args.sysroots is None):
        raise ValueError("select --toolchain and --sysroots together")
    if args.toolchain is None:
        from portable_cc import prepare
        args.toolchain, receipt = prepare(CXX_SDK, language="cpp", profile=profile)
        args.sysroots = [receipt]
    args.toolchain = args.toolchain.resolve(strict=True)
    args.sysroots = [path.resolve(strict=True) for path in args.sysroots]
    return profile
