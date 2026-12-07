"""Measure unchanged Rust dependencies with the installed compiler and the same Wasm on both engines."""
import argparse
import hashlib
from itertools import product
import json
import math
import os
from pathlib import Path
import random
import re
import shutil
import statistics
import subprocess
import sys
from types import SimpleNamespace
import zlib

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "cfamily"))
from sysroot_suite import PERMISSIONS, SHARED_MEMORY_PAGES, Target, digest, installed_frontend, module_policy, runtime_args
from wasmtime_reference import adapter

CRATES = {
    "adler2": ("library/vendor/adler2-2.0.1", "2.0.1"),
    "miniz_oxide": ("library/vendor/miniz_oxide-0.8.9", "0.8.9"),
    "memchr": ("library/vendor/memchr-2.7.6", "2.7.6"),
    "libm": ("vendor/libm-0.2.15", "0.2.15"),
    "itoa": ("vendor/itoa-1.0.15", "1.0.15"),
}


def resources(work, upstream, clock="monotonic", repetitions=1):
    flags = []
    sources = {}
    for name, (relative, version) in CRATES.items():
        path = upstream / relative
        identity = json.loads((path / ".cargo_vcs_info.json").read_bytes())["git"]["sha1"]
        checksums = json.loads((path / ".cargo-checksum.json").read_bytes())["files"]
        for file, expected in checksums.items():
            if digest(path / file) != expected:
                raise ValueError(f"upstream Rust input has changed: {file}")
        sources[name] = {"version": version, "commit": identity, "receipt": digest(path / ".cargo-checksum.json")}
        flags.extend(("--library", name, path / "src/lib.rs"))
    source = work / "open_source.rs"
    shutil.copyfile(HERE / "open_source.rs", source)
    (work / "clock_id.rs").write_text({"monotonic": "1\n", "thread": "3\n"}[clock])
    (work / "repetitions.rs").write_text(f"{repetitions}\n")
    input_bytes = bytes(254 if index % 1501 in (17, 29) else (index * 983 + index // 19) % 231
                        for index in range(65536))
    (work / "input.bin").write_bytes(input_bytes)
    (work / "input.zlib").write_bytes(zlib.compress(input_bytes, level=6))
    def formatted_checksum(row):
        result = 0
        for index in range(1024):
            value = (index - 512) * 9_001_837_321_019 + row + index
            for byte in str(value).encode("ascii"):
                result = (result * 31 + byte) % (1 << 64)
        return result
    expected = {
        "memchr": (192, 192 * sum(index + 1 for index, char in enumerate(input_bytes) if char == 254)),
        "libm": (128, sum(math.floor((math.sin(x) + math.cos(x) + math.sqrt(x) + 2) * 1048576 + 0.5)
                          for x in ((index + row) / 128.0 for row in range(128) for index in range(512)))),
        "miniz_oxide": (128, 128 * len(input_bytes) + sum(input_bytes[(i * 137) % len(input_bytes)]
                                                       for i in range(128))),
        "itoa": (96, sum(map(formatted_checksum, range(96))) % (1 << 64)),
    }
    return source, flags, expected, sources


def parse_batch(lines, expected, tagged):
    tag, *lines = lines
    if tag != f"tagged={int(tagged)}" or len(lines) != len(expected):
        raise ValueError("guest produced the wrong memory tag or workload count")
    result = {}
    for line in lines:
        match = re.fullmatch(r"([a-z_]+) items=(\d+) checksum=([a-f0-9]{16}) ns=([1-9]\d*) start=(\d+) stop=(\d+)", line)
        if not match or match[1] in result or expected.get(match[1]) != (int(match[2]), int(match[3], 16)):
            raise ValueError("guest result differs from the independent workload oracle: " + line)
        if int(match[6]) - int(match[5]) != int(match[4]):
            raise ValueError("measured duration differs from the reported clock boundaries")
        result[match[1]] = int(match[4])
    return result


def parse_output(path, expected, tagged):
    return parse_batch(path.read_text().splitlines(), expected, tagged)


def capture(argv, path, timeout):
    path.mkdir()
    with (path / "stdout").open("wb") as stdout, (path / "stderr").open("wb") as stderr:
        try:
            return subprocess.run(argv, cwd=path, stdout=stdout, stderr=stderr, stdin=subprocess.DEVNULL,
                                  timeout=timeout, check=False).returncode
        except subprocess.TimeoutExpired:
            stderr.write(f"command timed out after {timeout}s\n".encode())
            return 124


def audit_opcodes(decoder, wasm, directory, target, args):
    if decoder is None:
        return None
    command = [decoder, wasm]
    if capture(command, directory / "decode", args.timeout):
        raise ValueError(f"Wasm decoder failed: {directory / 'decode/stderr'}")
    header = (directory / "decode/stdout").read_text().splitlines()[0]
    if not header.startswith(f"MODULE {wasm} "):
        raise ValueError("instruction inventory differs from the guest")
    counts = {name: int(count) for name, count in re.findall(r"\b([a-z_]+)=([0-9]+)\b", header)}
    if not args.simd and counts["simd_total"]:
        raise ValueError(f"disabled SIMD emitted instructions in {wasm}")
    if not args.bulk_memory and (counts["memory_copy"] or counts["memory_fill"]):
        raise ValueError(f"disabled bulk copy and fill emitted instructions in {wasm}")
    if bool(counts["memtag_total"]) != target.mte or bool(counts["thread_spawn_imports"]) != target.threads:
        raise ValueError(f"instruction or thread-spawn inventory disagrees with {target.name}")
    return counts


def command(vm, target, imports, owner, artifact, engine, checked, args):
    clock = getattr(args, "clock", "monotonic")
    permissions = PERMISSIONS | {"clock_time_get": [clock + "-clock"]}
    opts = runtime_args(vm, engine, target, imports, owner, artifact, thread_stack_mib=8, thread_storage_mib=64,
                        tag_checks=checked, llvm_policy=args.aot_policy, wasi_permissions=permissions)
    extra = module_policy(**{"parser.gc": args.gc, "parser.simd": args.simd,
                             "parser.relaxed-simd": args.simd,
                             "parser.reference-types": args.reference_types,
                             "parser.function-references": args.reference_types,
                             "parser.bulk-memory": args.bulk_memory or target.threads})
    if target.mte:
        extra += module_policy(**{"runtime.memtag-backend": "software"})
    return [*opts[:-2], *extra, *opts[-2:]]


def measure(args, artifacts, work, expected):
    sides = [(mode, engine) for mode in artifacts for engine in ("int", "aot")]
    if args.wasmtime:
        sides.extend((mode, "wasmtime") for mode in ("wasm32", "wasm64") if mode in artifacts)
    if args.previous_vm:
        sides.extend((mode, "previous-" + engine) for mode in ("adm16", "mte-checks-off", "mte")
                     if mode in artifacts for engine in ("int", "aot"))
    results = {}
    repetitions = args.samples + args.warmups
    in_guest = getattr(args, "repeat_in_guest", False)
    for i in range(1 if in_guest else repetitions):
        order = sides if i % 2 == 0 else list(reversed(sides))
        for mode, engine in order:
            target, artifact, imports, owner = artifacts[mode]
            output = work / f"{i:02}-{mode}-{engine}"
            vm = args.previous_vm if engine.startswith("previous-") else args.vm
            backend = "aot" if engine == "wasmtime" else engine.removeprefix("previous-")
            argv = command(vm, target, imports, owner, artifact, backend, mode == "mte", args)
            if args.aot_cache and engine.endswith("aot"):
                cache = work / "aot-cache" / (mode + "-" + engine)
                cache.mkdir(parents=True, exist_ok=True)
                position = argv.index("--runtime-llvm-jit-cache-path")
                argv[position:position + 2] = ["--runtime-llvm-jit-cache-path", "path", str(cache),
                                                "--runtime-llvm-jit-cache-seal-process"]
            if engine == "wasmtime":
                if target.threads and not args.wasmtime_feature_aware:
                    results[mode, engine] = {"unsupported": "this C API reference lacks WASI thread-spawn"}
                    continue
                output.mkdir()
                policy = adapter.wasi_options(argv, str(artifact))
                if args.wasmtime_feature_aware:
                    policy.extend(f"{name}={'on' if value else 'off'}" for name, value in (
                        ("simd", args.simd), ("bulk-memory", args.bulk_memory),
                        ("gc", args.gc), ("reference-types", args.reference_types),
                        ("thread-spawn", target.threads)))
                state = adapter.run_host(SimpleNamespace(host=args.wasmtime, timeout=args.timeout),
                                         target, artifact, owner, policy, output)
                status = state.get("guest_exit_code")
                (output / "command.json").write_text(json.dumps(state, default=str) + "\n")
            else:
                status = capture(argv, output, args.timeout)
                (output / "command.json").write_text(json.dumps(argv, default=str) + "\n")
            if status != 0:
                results[mode, engine] = {"failed": str(output), "exit": status}
                continue
            try:
                lines = (output / "stdout").read_text().splitlines()
                width = 1 + len(expected)
                count = repetitions if in_guest else 1
                if len(lines) != width * count:
                    raise ValueError("guest produced a different number of complete workload repetitions")
                samples = [parse_batch(lines[start:start + width], expected, target.mte)
                           for start in range(0, len(lines), width)]
                if engine == "wasmtime":
                    host = (output / "host.log").read_text()
                    clock = getattr(args, "clock", "monotonic")
                    ticks = [int(x) for x in re.findall(rf"^clock_{clock}_ns (\d+)$", host, re.M)]
                    intervals = {b - a for a, b in zip(ticks, ticks[1:])}
                    if (not all(set(ns.values()) <= intervals for ns in samples)
                            or (target.threads and "invoke wasi_thread_start" not in host)):
                        raise ValueError("reference clock or thread execution differs from the measured guest")
            except ValueError as error:
                results[mode, engine] = {"failed": str(output), "error": str(error)}
                continue
            if in_guest or i >= args.warmups:
                saved = results.setdefault((mode, engine), {})
                saved.setdefault("samples_ns", []).extend(samples[args.warmups:] if in_guest else samples)
    return results


def vm_identity(vm, receipt):
    values = {field: receipt[field] for field in ("commit", "tree", "sha256")}
    if (any(not re.fullmatch(r"[a-f0-9]{40}", values[field]) for field in ("commit", "tree"))
            or digest(vm) != values["sha256"]):
        raise ValueError("the VM differs from its source and binary receipt")
    return values


def run(args):
    sdk = args.sdk.resolve(strict=True)
    sys.path.insert(0, str(sdk / "install"))
    sys.path.insert(0, str(sdk / "src/compilers/rust"))
    from imports import inspect
    from profiles import select
    runner = sdk / "tools/xmake"
    sys.path.insert(0, str(runner))
    from run_guest import memory_owner, require_entry

    work = args.work.resolve()
    work.mkdir(parents=True, exist_ok=True)
    repetitions = args.samples + args.warmups if args.repeat_in_guest else 1
    source, libraries, oracle, upstream = resources(work, args.upstream.resolve(), args.clock, repetitions)
    provenance = installed_frontend(sdk, "rust", "wrrs")
    provenance["compiler_support_sha256"] = {name: digest(sdk / "src/compilers/rust" / name)
                                             for name in ("driver.py", "lower.py", "profiles.py")}
    runtime = vm_identity(args.vm, json.loads(args.vm_receipt.read_bytes()) if args.vm_receipt else
                         json.loads((sdk / "share/host-tools/origins.json").read_bytes())["uwvm2-ros"])
    previous = None
    if args.previous_vm:
        previous = vm_identity(args.previous_vm, json.loads(args.previous_vm_receipt.read_bytes()))
        if previous["commit"] == runtime["commit"] or previous["sha256"] == runtime["sha256"]:
            raise ValueError("the previous VM must be a different build from the current VM")
    if args.cpu is not None:
        os.sched_setaffinity(0, {args.cpu})
    artifacts = {}
    builds = {}
    for mode, abi in (("wasm32", "wasm32"), ("wasm64", "wasm64"),
                      ("adm16", "wasm64_adm16"), ("mte", "wasm64_adm16")):
        if args.mode and mode not in args.mode:
            continue
        mte = mode == "mte"
        profile = select(abi, mte=mte, eh=args.eh, threads=args.threads)
        target = Target(abi, profile)
        directory = work / mode
        directory.mkdir()
        wasm = directory / "guest.wasm"
        features = [] if args.unchanged_sdk else [
            "--" + ("" if value else "no-") + name for name, value in (
                ("simd", args.simd), ("bulk-memory", args.bulk_memory),
                ("reference-types", args.reference_types), ("gc", args.gc))]
        argv = [sdk / "bin/wrrs", "--target", abi, "--mte" if mte else "--no-mte",
                "--eh" if args.eh else "--no-eh", "--threads" if args.threads else "--no-threads",
                *features]
        if args.threads:
            argv.extend(("--shared-memory-pages", str(SHARED_MEMORY_PAGES)))
        if args.sysroot:
            argv.extend(("--sysroot", args.sysroot))
        argv.extend(("-O", "3", *libraries, source, "-o", wasm))
        if capture(argv, directory / "compile", args.timeout):
            raise ValueError(f"guest compilation failed: {directory / 'compile/stderr'}")
        artifact = wasm.read_bytes()
        imports = target.inspect_guest(inspect, artifact)
        owner = None
        if args.threads:
            owner = directory / "owner.wasm"
            _, memory = require_entry(artifact)
            owner.write_bytes(memory_owner(memory))
        builds[mode] = {"sha256": hashlib.sha256(artifact).hexdigest(), "imports": imports, "layout": target.layout,
                        "opcodes": audit_opcodes(args.decoder, wasm, directory, target, args)}
        artifacts[mode] = target, wasm, imports, owner
    if "mte" in artifacts:
        artifacts["mte-checks-off"] = artifacts["mte"]
    rows = measure(args, artifacts, work, oracle)
    controls = {}
    metrics = (("wasm32", "wasm32", "wasmtime"), ("wasm64", "wasm64", "wasmtime"),
               ("adm16", "wasm64", None), ("mte-checks-off", "adm16", None), ("mte", "adm16", None))
    for engine in ("int", "aot"):
        comparisons = list(metrics)
        if previous:
            comparisons.extend((mode, mode, "previous-" + engine) for mode in ("adm16", "mte-checks-off", "mte"))
        for numerator, denominator, reference in comparisons:
            current = rows.get((numerator, engine), {}).get("samples_ns", [])
            baseline = rows.get((denominator, reference or engine), {}).get("samples_ns", [])
            if len(current) == len(baseline) == args.samples:
                controls[f"{engine}:{numerator}/{reference or engine}:{denominator}"] = {
                    library: statistics.median(n[library] / d[library] for n, d in zip(current, baseline, strict=True))
                    for library in oracle}
    result = {"sdk": provenance, "vm": runtime, "previous_vm": previous,
              "wasmtime_sha256": digest(args.wasmtime) if args.wasmtime else None, "cpu": args.cpu,
              "config": {name: getattr(args, name) for name in (
                  "eh", "threads", "simd", "bulk_memory", "gc", "reference_types", "aot_policy", "aot_cache",
                  "clock", "repeat_in_guest")},
              "upstream": upstream, "builds": builds, "checksum": oracle,
              "observations": {"/".join(key): row for key, row in rows.items()}, "ratios": controls}
    (work / "summary.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({"config": result["config"], "ratios": controls}, indent=2))
    return 1 if any("failed" in result for result in rows.values()) else 0


def unavailable_configuration(args):
    if not args.reference_types:
        if args.gc:
            return "Wasm GC requires reference types"
        if args.eh:
            return "Wasm exception handling requires reference types"
    return None


def test_unavailable(args, reason):
    args.work.mkdir()
    source = args.work / "rejected.rs"
    artifact = args.work / "rejected.wasm"
    source.write_text("fn main() {}\n")
    command = [args.sdk / "bin/wrrs", "--target", "wasm32", "--no-mte",
               "--eh" if args.eh else "--no-eh", "--threads" if args.threads else "--no-threads",
               "--simd" if args.simd else "--no-simd",
               "--bulk-memory" if args.bulk_memory else "--no-bulk-memory",
               "--gc" if args.gc else "--no-gc", "--no-reference-types", source, "-o", artifact]
    stage = args.work / "compile"
    code = capture(command, stage, args.timeout)
    diagnostic = (stage / "stderr").read_text()
    if code != 0 and not artifact.exists() and reason in diagnostic:
        return {"status": "inapplicable", "reason": reason, "rejection_checked": True}
    return {"status": "failed", "error": f"compiler did not reject incompatible features: {stage}"}


def run_matrix(args):
    axes = ("eh", "threads", "simd", "bulk_memory", "gc", "reference_types")
    root = args.work.resolve()
    root.mkdir(parents=True)
    matrix = []
    cells = [dict(zip(axes, switches, strict=True)) for switches in product((False, True), repeat=len(axes))]
    random.Random(args.seed).shuffle(cells)
    index, count = args.shard
    selected = cells[index::count]
    (root / "order.json").write_text(json.dumps({"seed": args.seed, "shard": args.shard,
                                                "cells": selected}, indent=2) + "\n")
    for config in selected:
        name = "-".join(key if enabled else "no_" + key for key, enabled in config.items())
        cell = SimpleNamespace(**(vars(args) | config | {"work": root / name}))
        row = {"config": config}
        try:
            reason = unavailable_configuration(cell)
            if reason is None:
                row["status"] = "passed" if run(cell) == 0 else "failed"
            else:
                row.update(test_unavailable(cell, reason))
        except (OSError, KeyError, ValueError, subprocess.SubprocessError) as error:
            row.update(status="failed", error=str(error))
        row["directory"] = name
        matrix.append(row)
        (root / "matrix.json").write_text(json.dumps(matrix, indent=2) + "\n")
        print(json.dumps(row), flush=True)
    return int(any(row["status"] == "failed" for row in matrix))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("sdk", "vm", "upstream", "work"):
        parser.add_argument("--" + option, required=True, type=Path)
    parser.add_argument("--wasmtime", type=Path, help="reviewed Wasmtime C API host")
    parser.add_argument("--vm-receipt", type=Path, help="use an explicit VM source and binary receipt for a candidate")
    parser.add_argument("--previous-vm", type=Path, help="previous WROS VM with ADM and WasmMTE support")
    parser.add_argument("--previous-vm-receipt", type=Path, help="source and binary receipt for the comparison VM")
    parser.add_argument("--sysroot", type=Path, help="exact shared Rust/C runtime prefix under qualification")
    parser.add_argument("--mode", choices=("wasm32", "wasm64", "adm16", "mte"), action="append",
                        help="limit a diagnostic run to selected memory modes")
    parser.add_argument("--wasmtime-feature-aware", action="store_true", help="use the Rust WASI-threads reference")
    parser.add_argument("--decoder", type=Path, help="verify the linked Wasm instruction-family counts")
    parser.add_argument("--cpu", type=int)
    parser.add_argument("--samples", type=int, default=6)
    parser.add_argument("--warmups", type=int, default=1)
    parser.add_argument("--full-matrix", action="store_true", help="cross product of EH, threads and optional instructions")
    parser.add_argument("--seed", type=int, default=57424, help="repeatable order of feature combinations")
    parser.add_argument("--shard", metavar=("INDEX", "COUNT"), nargs=2, type=int, default=(0, 1),
                        help="select part of the shuffled matrix using a zero-based index")
    parser.add_argument("--aot-cache", action="store_true", help="reuse native code across samples of the same cell")
    parser.add_argument("--timeout", type=int, default=180)
    parser.add_argument("--aot-policy", choices=("balanced", "fast-compile"), default="balanced")
    parser.add_argument("--clock", choices=("monotonic", "thread"), default="monotonic",
                        help="measure elapsed time or guest runner CPU time per workload")
    parser.add_argument("--repeat-in-guest", action="store_true",
                        help="measure repeated workloads in one VM invocation per guest and engine")
    parser.add_argument("--unchanged-sdk", action="store_true", help="use the release before the ISA switches")
    for name, value in (("eh", True), ("threads", False), ("simd", True), ("bulk-memory", True), ("gc", True),
                        ("reference-types", True)):
        parser.add_argument("--" + name, action=argparse.BooleanOptionalAction, default=value)
    args = parser.parse_args()
    if (args.samples <= 0 or args.warmups < 0 or
            (args.unchanged_sdk and (args.full_matrix or not (args.simd and args.bulk_memory and args.gc)))):
        parser.error("choose positive samples and use the new SDK for independent ISA switches")
    index, count = args.shard
    if not 0 <= index < count <= 64 or (args.shard != (0, 1) and not args.full_matrix):
        parser.error("sharding requires a full matrix and 0 <= INDEX < COUNT <= 64")
    if bool(args.previous_vm) != bool(args.previous_vm_receipt):
        parser.error("supply both the previous VM and its receipt")
    if not args.full_matrix and (reason := unavailable_configuration(args)):
        parser.error(reason)
    raise SystemExit((run_matrix if args.full_matrix else run)(args))
