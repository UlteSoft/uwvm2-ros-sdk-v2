"""Build all 16 Flang-RT release profiles against an installed C-family SDK."""

import argparse
import itertools
from pathlib import Path
import subprocess
import tempfile

from build_runtime import build
from target import Profile
from guest_profile import CFAMILY_TARGETS
from portable_cc import prepare


def profiles():
    for (target, (_, adm_bits)), threads, exceptions in itertools.product(
            CFAMILY_TARGETS.items(), (False, True), ("eh", "noeh")):
        for memtag in (False, True) if adm_bits >= 4 else (False,):
            yield Profile.for_target(target, threads=threads, mte=memtag, exceptions=exceptions)


def build_sysroots(sdk, destination, jobs):
    sdk = sdk.resolve(strict=True)
    destination = destination.resolve()
    if destination.exists():
        raise ValueError("choose a fresh output directory for the complete sysroot matrix")
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".fortran-sysroots-") as scratch:
        root = Path(scratch) / "sysroots"
        for profile in profiles():
            print(profile.identity, flush=True)
            toolchain, receipt = prepare(sdk, language="cpp", profile=profile)
            build(argparse.Namespace(target=profile.target, core=profile.wasm_version,
                                    threads=profile.threads, eh=profile.exceptions == "eh", mte=profile.mte,
                                    toolchain=toolchain, sysroots=[receipt], jobs=jobs,
                                    output=root / "lib" / profile.triple / profile.flavor))
        root.rename(destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="SDK prefix with the C-family compiler and sysroots")
    parser.add_argument("--output", type=Path, required=True, help="new prefix for the Fortran library archives")
    parser.add_argument("--jobs", type=int, choices=range(1, 33), metavar="1..32", default=4)
    args = parser.parse_args()
    try:
        build_sysroots(args.sdk, args.output, args.jobs)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"build_sysroots: {error}\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
