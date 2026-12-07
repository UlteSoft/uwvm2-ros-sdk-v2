"""Build the official MoonBit C runtime against each SDK WASIp1 sysroot."""

import argparse
import errno
import json
from pathlib import Path
import subprocess
import tempfile

from wrmoonbit import (RECORD, RUNTIME, RUNTIME_UNITS, options, runtime_archive,
                      runtime_record, select_c_policy)


def profiles(targets):
    from guest_profile import Profile, cfamily_pointer_abi

    for target in targets:
        for threads in (False, True):
            for exceptions in ("eh", "noeh"):
                for mte in (False, True) if cfamily_pointer_abi(target)[1] >= 4 else (False,):
                    yield Profile.for_target(target, threads=threads, exceptions=exceptions, mte=mte)


def build(sdk, moon_home, root, profile):
    from compiler import compiler_environment, make_command
    from portable_cc import prepare

    tools, receipt = prepare(sdk, language="c", profile=profile)
    destination = root / "lib" / profile.triple / profile.flavor
    if destination.exists():
        return runtime_archive(root, moon_home, profile, receipt)
    destination.parent.mkdir(parents=True, exist_ok=True)
    command, _ = make_command(tools, (receipt,), profile, "c", [*options(moon_home, "2"), "-c"], sjlj=False)
    with tempfile.TemporaryDirectory(dir=destination.parent, prefix=".moonbit-rt-") as scratch:
        work = Path(scratch)
        package = work / "package"
        package.mkdir()
        env = dict(compiler_environment(tools), TMPDIR=str(work))
        objects = []
        for name in RUNTIME_UNITS:
            source = moon_home / "lib/runtime" / name
            output = work / source.with_suffix(".o").name
            subprocess.run([*command, source, "-o", output], env=env, check=True)
            objects.append(output)
        archive = package / RUNTIME
        subprocess.run([tools / "bin/llvm-ar", "rcsD", archive, *objects], env=env, check=True)
        record = runtime_record(moon_home, profile, receipt, archive)
        (package / RECORD).write_text(json.dumps(record, indent=2, sort_keys=True) + "\n")
        try:
            package.rename(destination)
        except OSError as error:
            if error.errno not in (errno.EEXIST, errno.ENOTEMPTY):
                raise
            return runtime_archive(root, moon_home, profile, receipt)
    return destination / RUNTIME


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--moon-home", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--target", action="append", metavar="wasmN[_admM]")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction)
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction)
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction)
    args = parser.parse_args()
    try:
        sdk = args.sdk.resolve(strict=True)
        select_c_policy(sdk)
        from guest_profile import CFAMILY_TARGETS

        moon_home = args.moon_home.resolve(strict=True)
        chosen = (args.threads, args.eh, args.mte)
        selected = []
        for profile in profiles(args.target or CFAMILY_TARGETS):
            actual = (profile.threads, profile.exceptions == "eh", profile.mte)
            if all(expected is None or value == expected for value, expected in zip(actual, chosen)):
                selected.append(profile)
        if not selected:
            raise ValueError("no runtime profile matches the selected ABI and features")
        for profile in selected:
            print(build(sdk, moon_home, args.output.resolve(), profile), flush=True)
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"MoonBit runtime build: {error}\n")


if __name__ == "__main__":
    main()
