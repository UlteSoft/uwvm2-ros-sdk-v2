"""Rebuild the freestanding WAT reader from the common C decoder."""
import argparse
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
root = here.parents[4]
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--cc", type=Path, required=True, help="SDK compiler wrapper accepting TARGET then clang flags")
parser.add_argument("--work", type=Path, required=True)
parser.add_argument("--target", choices=("wasm32","wasm64","wasm64_adm16"), default="wasm32")
parser.add_argument("--session", action="store_true", help="include the full connect/poll/disconnect client")
parser.add_argument("--output", type=Path, required=True)
args = parser.parse_args()
with tempfile.TemporaryDirectory(dir=args.work) as folder:
    binary = Path(folder)/"projection.wasm"
    sources = [root/"platform/robot_state/projection.c"]
    exports = ["wros_state_read"]
    if args.session:
        sources.append(root/"platform/robot_state/session.c")
        exports += ["wros_guest_" + name for name in ("connect", "poll", "disconnect", "size", "byte", "read")]
    subprocess.run([args.cc, args.target, *("-Wl,--export=" + name for name in exports),
                    "-Wl,--strip-all", *sources, "-o", binary], check=True)
    # WABT cannot decode ADM/MTE flags. Preserve the original binary on that target.
    if args.target == "wasm64_adm16" or args.output.suffix == ".wasm":
        if args.output.suffix != ".wasm":
            parser.error("ADM16 requires a .wasm output")
        args.output.write_bytes(binary.read_bytes())
    else:
        result = subprocess.check_output(["wasm2wat", "--enable-memory64", "--generate-names", binary])
        note = b";; Linked session.c and projection.c. See session.h.\n" if args.session else b""
        args.output.write_bytes(note + b";; Generated from robot_state/projection.c by render.py. See projection.h.\n" + result)
