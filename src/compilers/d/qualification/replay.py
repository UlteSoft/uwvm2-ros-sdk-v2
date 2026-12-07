"""Replay the synthetic D profile matrix with an installed SDK and VM."""
from __future__ import annotations

import argparse
from io import BytesIO
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys


HERE = Path(__file__).resolve().parent


CASES = {
    "wasm32": ("wasm32", 32, 0, False, False),
    "wasm64": ("wasm64", 64, 0, False, False),
    "adm16": ("wasm64_adm16", 64, 16, False, False),
    "adm16-mte": ("wasm64_adm16", 64, 16, True, False),
    "betterc-wasm32": ("wasm32", 32, 0, False, True),
    "betterc-adm16": ("wasm64_adm16", 64, 16, True, True),
    "betterc-adm2": ("wasm32_adm2", 32, 2, False, True),
    "betterc-adm4": ("wasm32_adm4", 32, 4, True, True),
    "betterc-adm8": ("wasm64_adm8", 64, 8, True, True),
}

THREAD_CASES = {f"threads-{abi}-{eh}": (abi, eh) for abi in ("wasm32", "wasm64", "adm16", "adm16-mte")
                for eh in ("eh", "noeh")}

def memory_geometry(body):
    from run_guest import read, uint

    flags = uint(body)
    adm = read(body, 1)[0] if flags & 0x10 else 0
    return (64 if flags & 4 else 32, adm, bool(flags & 0x20)), flags


def memory_type(image):
    from run_guest import read, uint
    stream = BytesIO(image)
    read(stream, 8)
    while kind := stream.read(1):
        count = uint(stream)
        if kind != b"\x05":
            stream.seek(count, 1)
            continue
        body = BytesIO(read(stream, count))
        if uint(body) == 1:
            return memory_geometry(body)[0]
        break
    raise ValueError("expected one declared guest memory")


def replay(sdk, vm, work, name, engines):
    from run_guest import require_entry, uint

    threaded = name in THREAD_CASES
    base, eh = THREAD_CASES.get(name, (name, None))
    target, width, adm, mte, betterc = CASES[base]
    betterc = threaded or betterc
    if eh is None:
        eh = "noeh" if betterc else "eh"
    profile = ["--target", target, "--mte" if mte else "--no-mte",
               "--memory64" if width == 64 else "--no-memory64"]
    source = HERE / ("betterc.d" if betterc else "guest.d")
    if threaded:
        source = HERE / "betterc_threads.d"
    build = [sys.executable, "-IB", sdk / "bin/wrd.py", *profile, "-I", HERE]
    if adm not in (0, 16):
        obj = work / (name + ".o")
        subprocess.run([*build, "-c", HERE / "guest.d", "-o", obj], cwd=work, check=True)
        content = obj.read_bytes()
        if not content.startswith(b"\0asm\x01\0\0\0") or b"linking" not in content:
            raise ValueError("expected a relocatable Wasm object")
    if betterc:
        build.extend(("--betterc", "--eh" if eh == "eh" else "--no-eh"))
    if threaded:
        build.extend(("--threads", "--shared-memory-pages", "128"))
    module = work / (name + ".wasm")
    subprocess.run([*build, source, "-o", module], cwd=work, check=True)
    image = module.read_bytes()
    entry = require_entry(image)
    imports, shared = entry if isinstance(entry, tuple) else (entry, None)
    if threaded:
        if not shared or ("wasi", "thread-spawn") not in imports:
            raise ValueError("expected a bounded shared memory and wasi.thread-spawn")
        body = BytesIO(shared)
        geometry, flags = memory_geometry(body)
        minimum, maximum = uint(body, width), uint(body, width)
        if flags & 3 != 3 or not 0 < minimum <= maximum or maximum != 128:
            raise ValueError("threaded guest has incorrect shared memory limits")
    else:
        geometry = memory_type(image)
        if betterc and imports:
            raise ValueError("serial BetterC guest imports a runtime")
    if geometry != (width, adm, mte):
        raise ValueError("linked guest differs from the requested ABI or runtime")
    runner = sdk / "tools/xmake/run_guest.py"
    flags = ["--core", "3.0", "--threads" if threaded else "--no-threads", "--eh" if eh == "eh" else "--no-eh",
             "--memory64" if width == 64 else "--no-memory64", "--mte" if mte else "--no-mte"]
    if adm:
        flags.append("--adm")
    if threaded or not betterc:
        flags.extend(("--query", "d-runtime"))
    env = os.environ.copy()
    if vm:
        env["WROS_VM"] = str(vm)
    digest = hashlib.sha256(image).hexdigest()
    for engine in engines:
        for mode in (("no", "unchecked", "checked") if mte else ("plain",)):
            args = [sys.executable, "-IB", runner, module, "--engine", engine, *flags, "--workdir", work]
            if mte:
                args.extend(("--memtag-mode", mode))
            result = subprocess.run(args, cwd=work, env=env, stdout=subprocess.PIPE, check=True)
            if not betterc and mte:
                match = re.fullmatch(rb"D guest 43 tags stack=(\d+) global=(\d+) heap=(\d+)\n", result.stdout)
                if not match or not all((int(tag) == 0 if mode == "no" else 1 <= int(tag) <= 15)
                                        for tag in match.groups()):
                    raise ValueError(f"{name}/{engine}/{mode} returned unexpected logical tags: {result.stdout!r}")
            elif result.stdout != (b"" if betterc else b"D guest 43\n"):
                raise ValueError(f"{name}/{engine}/{mode} returned unexpected output: {result.stdout!r}")
            print(name, engine, mode, digest, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--vm", type=Path, help="override the VM bundled with the selected SDK")
    parser.add_argument("--workdir", type=Path, required=True)
    all_cases = (*CASES, *THREAD_CASES)
    parser.add_argument("--case", choices=all_cases, action="append")
    parser.add_argument("--engine", choices=("int", "aot"), action="append")
    args = parser.parse_args()
    try:
        sdk = args.sdk.resolve(strict=True)
        sys.path.insert(0, str(sdk / "tools/xmake"))
        vm = args.vm.resolve(strict=True) if args.vm else None
        work = args.workdir.resolve(strict=True)
        for name in args.case or all_cases:
            replay(sdk, vm, work, name, args.engine or ("int", "aot"))
    except (OSError, ValueError, subprocess.SubprocessError) as error:
        parser.exit(1, f"D qualification: {error}\n")


if __name__ == "__main__":
    main()
