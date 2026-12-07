#!/usr/bin/env python3
"""Build the checked two-module example with installed wrwat and wroc or wrocxx."""
import argparse
import hashlib
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def receipt(module):
    return Path(str(module) + ".wros-build.json")


def build(args, work):
    tagged = args.target == "wasm64_adm16" and not args.no_mte
    mode = "--mte" if tagged else "--no-mte"
    features = ["--target", args.target, mode, *(["--threads"] if args.threads else [])]
    wat = [args.wrwat, *features]
    objc = [args.driver or ("wrocxx" if args.objcxx else "wroc"), *features,
            "--wasi-reactor", "--build-receipt", "-I", HERE]
    width = "i32" if args.target == "wasm32" else "i64"
    limits = width + " 128 256" + (" shared" if args.threads else "")
    if args.target == "wasm64_adm16":
        limits += " (adm 16)" + (" (mte)" if tagged else "")
    owner_wat = work / "pool.wat"
    owner_wat.write_text(f'(module (memory (export "memory") {limits}))\n')
    owner = work / "pool.wasm"
    subprocess.run([*wat, owner_wat, "-o", owner], check=True)

    def link(side, flags, destination):
        source = HERE / (side + ".m")
        if args.objcxx:
            cpp_source = work / (side + ".mm")
            shutil.copyfile(source, cpp_source)
            source = cpp_source
        subprocess.run([*objc, "--memory-import", "0", "app.pool", "memory", owner,
                        "--primary-layout", HERE / "regions.json", "app." + side,
                        *flags, source, "-o", destination], check=True)

    # An ordinary one-way application links its provider, then its consumer.
    # This example also calls back while both C stacks are live. Bootstrap
    # that function signature, then rebind both sides to the exact final bytes.
    stub = work / "callback.wat"
    stub.write_text(f'(module (func (export "right_callback") (param {width} {width} {width})))\n')
    stub_wasm = work / "callback.wasm"
    subprocess.run([*wat, stub, "-o", stub_wasm], check=True)
    left, right = work / "left.wasm", work / "right.wasm"
    names = ["left_text", "left_consume", "left_frame", "left_leaf", "left_pages"]
    if args.objcxx:
        names.extend(("left_new", "left_delete"))

    def provider(callback):
        exports = [item for name in names for item in ("--export", name)]
        link("left", ["--provide-allocator", *exports,
                      "--guest-import", "app.right", callback, "right_callback"], left)

    def consumer(close_group):
        pin = digest(receipt(left))
        check = ["--primary-layout-peer", "app.left", left, pin] if close_group else []
        link("right", ["--import-allocator", "app.left", left, pin, *check,
                       "--guest-import", "app.left", left, ",".join(names),
                       "--export", "right_callback", "--export", "right_run"], right)

    provider(stub_wasm)
    consumer(False)
    preliminary = digest(left), digest(right)
    provider(right)
    consumer(True)
    if preliminary != (digest(left), digest(right)):
        raise ValueError("callback relinking changed an approved guest binary")
    main = work / "run.wasm"
    subprocess.run([*wat, HERE / "run.wat", "--guest-import", "app.left", left, "_initialize",
                    "--guest-import", "app.right", right, "_initialize,right_run", "-o", main], check=True)
    for artifact in (owner, left, receipt(left), right, receipt(right), main):
        shutil.copyfile(artifact, args.output / artifact.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="new or existing empty build directory")
    parser.add_argument("--target", choices=("wasm32", "wasm64", "wasm64_adm16"), default="wasm64_adm16")
    parser.add_argument("--no-mte", action="store_true", help="use the untagged ADM16 sysroot")
    parser.add_argument("--threads", action="store_true", help="link the shared-memory profile for this serial example")
    parser.add_argument("--objcxx", action="store_true", help="also exchange C++ byte arrays with new[] and delete[]")
    parser.add_argument("--driver", help="path to installed wroc or wrocxx")
    parser.add_argument("--wrwat", default="wrwat", help="path to installed wrwat")
    args = parser.parse_args()
    args.output = args.output.resolve()
    args.output.mkdir(parents=True, exist_ok=True)
    if any(args.output.iterdir()):
        parser.error("select an empty output directory")
    with tempfile.TemporaryDirectory(dir=args.output) as directory:
        build(args, Path(directory))


if __name__ == "__main__":
    main()
