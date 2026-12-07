"""Build a Nim WASIp1 startup archive for each of the 16 SDK profiles."""

import argparse
from itertools import product
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def build(sdk, destination, entry):
    sys.path.insert(0, str(sdk / "install"))
    from compiler import digest
    from guest_profile import CFAMILY_TARGETS, Profile
    from portable_cc import prepare

    if destination.exists():
        raise ValueError("choose a new prefix for the Nim sysroot archives")
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".nim-sysroots-") as scratch:
        work = Path(scratch)
        stage = work / "ready"
        env = dict(os.environ, TMPDIR=scratch)
        for (target, (_, adm)), threads, eh in product(CFAMILY_TARGETS.items(), (False, True), (False, True)):
            for mte in (False, True) if adm >= 4 else (False,):
                profile = Profile.for_target(target, threads=threads, mte=mte, exceptions="eh" if eh else "noeh")
                tools, sysroot = prepare(sdk, language="c", profile=profile)
                library = stage / "lib" / profile.triple / profile.flavor
                library.mkdir(parents=True)
                obj, archive = work / "entry.o", library / "libnim_runtime.a"
                flags = ["--target", target, "--eh" if eh else "--no-eh", "--sjlj" if eh else "--no-sjlj",
                         "--threads" if threads else "--no-threads", "--mte" if mte else "--no-mte",
                         "-mno-simd128", "-mno-bulk-memory-opt"]
                subprocess.run([sdk / "bin/wrc", *flags, "-O2", "-c", entry, "-o", obj], env=env, check=True)
                subprocess.run([tools / "bin/llvm-ar", "rcsD", archive, obj], env=env, check=True)
                record = dict(profile=profile.to_dict(), c_sysroot_sha256=digest(sysroot), archive_sha256=digest(archive),
                              source_sha256=digest(entry))
                (library / "nim-runtime.json").write_text(json.dumps(record, indent=2, sort_keys=True) + "\n")
                print(profile.identity, flush=True)
        stage.rename(destination)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--c-sdk", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    entry = Path(__file__).resolve().parent / "runtime/entry.c"
    try:
        build(args.c_sdk.resolve(strict=True), args.output.resolve(), entry)
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"Nim runtime build: {error}\n")


if __name__ == "__main__":
    main()
