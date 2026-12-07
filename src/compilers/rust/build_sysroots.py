#!/usr/bin/python3
"""Build the Rust WASIp1 standard libraries from the vendored release, offline."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

# Cargo builds host build scripts with upstream rustc and guest code with the
# SDK rustc that knows the extra WASI targets and marks IR for the SDK backend.
if __name__ == "__main__" and "WROS_GUEST_RUSTC" in os.environ:
    args = sys.argv[2:]
    compiler = os.environ["WROS_GUEST_RUSTC"] if "--target" in args else sys.argv[1]
    os.execv(compiler, [compiler, *args])

sys.path.insert(0, str(Path(__file__).resolve().parent))

from bundle import publish, verify_index
from lower import lower_rlib
from profiles import BASELINE_ISA, profile_dir, rust_flags, rust_target, select, matrix

HERE = Path(__file__).resolve().parent


def cargo_libraries(sdk, profile, rust_bin, work, jobs, *, isa=BASELINE_ISA):
    target = rust_target(profile)
    compiler = sdk / "bin/rustc"
    env = dict(os.environ, RUSTC=str(rust_bin / "rustc"), RUSTC_BOOTSTRAP="1",
               RUSTC_WRAPPER=str(Path(__file__).resolve()), RUSTC_WORKSPACE_WRAPPER="",
               WROS_GUEST_RUSTC=str(compiler), CARGO_NET_OFFLINE="true",
               CARGO_HOME=str(work / "cargo-home"), CARGO_TARGET_DIR=str(work / "cargo"),
               TMPDIR=str(work), TMP=str(work), TEMP=str(work),
               CARGO_ENCODED_RUSTFLAGS="\x1f".join(rust_flags(profile, internal=True, isa=isa)),
               CARGO_INCREMENTAL="0", SOURCE_DATE_EPOCH="1787011200", LC_ALL="C", TZ="UTC")
    # No location-dependent paths in the resulting library metadata.
    library = HERE / "upstream/library"
    env["CARGO_ENCODED_RUSTFLAGS"] += f"\x1f--remap-path-prefix={library}=/rustc/library"
    features = "compiler-builtins-mem"
    if profile.exceptions == "eh":
        features += ",panic-unwind"
    args = [rust_bin / "cargo", "build", "-p", "sysroot", "--target", target, "--release", "--lib",
            "--offline", "--locked", "--no-default-features", "--features", features,
            "--jobs", str(jobs), "--message-format=json-render-diagnostics"]
    result = subprocess.run(args, env=env, cwd=library, check=True, text=True, stdout=subprocess.PIPE)
    artifacts = {}
    for line in result.stdout.splitlines():
        record = json.loads(line)
        if record["reason"] != "compiler-artifact":
            continue
        names = record["filenames"]
        for name in names:
            path = Path(name)
            if path.suffix == ".rlib" and path.is_relative_to(work / "cargo" / target):
                if record["target"]["name"] != "sysroot":
                    artifacts[path.name] = path
    return artifacts


def build(sdk, profile, rust_bin, destination, scratch, jobs):
    with tempfile.TemporaryDirectory(prefix=profile.identity + "-", dir=scratch) as directory:
        work = Path(directory)
        artifacts = cargo_libraries(sdk, profile, rust_bin, work, jobs)
        output = work / "built"
        output.mkdir()
        for name, path in sorted(artifacts.items()):
            lower_rlib(sdk, profile, path, output / name, work, isa=BASELINE_ISA)
        publish(destination, sdk, profile, output, work)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True, help="prefix containing wrrs and the SDK Wasm backend")
    parser.add_argument("--rust-bin", type=Path, required=True, help="official Rust host compiler and Cargo")
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True, help="output root for lib/rust")
    parser.add_argument("--matrix", action="store_true", help="build every published Rust sysroot")
    parser.add_argument("--target", default="wasm64_adm16")
    for name, default in (("eh", True), ("threads", False), ("mte", None)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=default)
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    sdk, source = args.sdk.resolve(), args.rust_bin.resolve()
    work, output = args.work.resolve(), args.output.resolve()
    work.mkdir(parents=True, exist_ok=True)
    if args.matrix:
        for request, profile, error in matrix():
            if error:
                print("rejected", request, error, flush=True)
                continue
            build(sdk, profile, source, output, work, args.jobs)
        verify_index(output)
    else:
        profile = select(args.target, eh=args.eh, threads=args.threads, mte=args.mte)
        build(sdk, profile, source, output, work, args.jobs)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Rust sysroot: {error}")
