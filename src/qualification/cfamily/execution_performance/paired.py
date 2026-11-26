"""Measure the five C-family execution modes in the same round on each WROS engine."""
import argparse
from collections import Counter
import fcntl
import hashlib
import itertools
import json
import math
import os
from pathlib import Path
import platform
import resource
import shutil
import statistics
import sys
import tempfile

import profile_requests
from engines import WASMTIME, capability, references
from optional_isa_suite import LANGUAGES, TARGETS
from sysroot_suite import add_vm_identity_options, capture, digest, release_inputs, verified_vm, vm_elf_host
from wasmtime_reference.adapter import WASMTIME_COMMIT, WASMTIME_VERSION
from workloads import CFAMILY, HERE, NAMED_WORKLOADS, ROOT, decode, expected, public_inputs, require, sdk_identity

TARGET = {(t.image, t.eh, t.threads, t.mte): t for t in TARGETS}
MODES = {"plain32": ("wasm32", False), "plain64": ("wasm64", False),
         "adm16": ("wasm64_adm16", False), "checks-on": ("wasm64_adm16", True)}
RATIOS = {"adm16_over_plain64": ("adm16", "plain64"),
          "checks_off_over_adm16": ("checks-off", "adm16"), "checks_off_over_plain64": ("checks-off", "plain64"),
          "checks_on_over_adm16": ("checks-on", "adm16"), "checks_on_over_plain64": ("checks-on", "plain64"),
          "checks_on_over_checks_off": ("checks-on", "checks-off")}
PARITY = ("adm16_over_plain64", "checks_off_over_adm16", "checks_off_over_plain64")
LIMITS = ("checks_on_over_adm16", "checks_on_over_plain64")
ERRORS = (ValueError, OSError, KeyError, TypeError, IndexError)


def fingerprint(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def atomic(path, data):
    temporary = path.with_suffix(path.suffix + ".new")
    with temporary.open("w") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    temporary.replace(path)


def save(path, value):
    atomic(path, json.dumps(value, sort_keys=True, indent=2) + "\n")


def read(path):
    return json.loads(path.read_bytes())


def spread(values):
    data = sorted(values)
    n = len(data)
    lo, _, hi = statistics.quantiles(data, n=4, method="inclusive") if n > 1 else data * 3
    # Exact binomial order-statistic interval assuming independent rounds. Small
    # samples can only support the actual coverage reported for [min,max].
    k, tails = 1, 1
    while k < n // 2 and 2 * (tails + math.comb(n, k)) / 2**n <= 0.05:
        tails += math.comb(n, k)
        k += 1
    return {"n": n, "min": data[0], "q1": lo, "median": statistics.median(data), "q3": hi, "max": data[-1],
            "median_interval": [data[k - 1], data[n - k]], "interval_coverage": 1 - 2 * tails / 2**n}


def parse(hosts):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--full-matrix", action="store_true", required=True)
    p.add_argument("--list", action="store_true")
    p.add_argument("--host", choices=hosts)
    p.add_argument("--language", choices=LANGUAGES, action="append")
    p.add_argument("--workload", choices=NAMED_WORKLOADS, action="append")
    p.add_argument("--engine", choices=("aot", "int"), action="append")
    p.add_argument("--width", type=int, choices=(32, 64), help="limit guest widths, retaining all wasm64 controls")
    for flag in ("eh", "threads", "simd", "bulk"):
        p.add_argument("--" + flag, choices=("on", "off"))
    for flag in ("cc-sdk", "cxx-sdk", "objc-sdk", "objcpp-sdk", "vm", "decoder", "wasmtime-host",
                 "wasmtime-cli", "isolation-receipt", "work", "qemu", "frozen-production"):
        p.add_argument("--" + flag, type=lambda value: Path(value).resolve())
    p.add_argument("--frozen-side", choices=("official", "candidate"), default="candidate")
    p.add_argument("--qemu-arg", action="append", default=[], help="repeat for each QEMU user-mode argument")
    p.add_argument("--environment", choices=("native", "system-qemu", "user-qemu"), default="native")
    p.add_argument("--wasmtime-host-sha256")
    p.add_argument("--aot-policy", choices=("balanced", "vm-default"), default="balanced")
    p.add_argument("--cpu", type=int)
    p.add_argument("--samples", type=int, default=10)
    p.add_argument("--warmups", type=int, default=1)
    p.add_argument("--overhead-target", type=float, default=1.30)
    p.add_argument("--parity-tolerance", type=float, help="optional relative tolerance around 1 for the three baselines")
    p.add_argument("--compile-timeout", type=int, default=360)
    p.add_argument("--run-timeout", type=int, default=300)
    p.add_argument("--skip-rejections", action="store_true", help="omit the separate frontend feature-rejection probes")
    p.add_argument("--resume", action="store_true")
    p.add_argument("--retry-failed", action="store_true", help="with --resume, retry failed/open cells in a new attempt")
    p.add_argument("--runner-revision", help="source revision of a runner staged without its Git metadata")
    add_vm_identity_options(p)
    a = p.parse_args()
    a.engines = tuple(dict.fromkeys(a.engine or ("aot", "int")))
    a.names = [n for n, (lang, _) in NAMED_WORKLOADS.items()
               if (not a.workload or n in a.workload) and (not a.language or lang in a.language)]
    a.languages = sorted({NAMED_WORKLOADS[n][0] for n in a.names})
    a.sdks = {lang: getattr(a, LANGUAGES[lang][0]) for lang in a.languages}
    if not a.names:
        p.error("no workload matches the requested frontend(s)")
    if not a.list:
        if not (a.vm and a.decoder and a.work and all(a.sdks.values())):
            p.error("supply --vm, --decoder, --work and a binary SDK for each selected frontend")
        a.host = a.host or vm_elf_host(a.vm)
        if a.host not in hosts or (a.qemu is None) != (a.environment != "user-qemu") or (a.qemu_arg and not a.qemu):
            p.error("use --qemu with --environment user-qemu, and select a supported VM ELF")
        if a.environment == "system-qemu" and not a.isolation_receipt:
            p.error("supply the system-QEMU launcher receipt with --isolation-receipt")
        if a.samples < 2 or a.samples % 2 or min(a.warmups, a.run_timeout, a.compile_timeout) < 1:
            p.error("use an even number of rounds >= 2 and positive warmups/timeouts")
        if not math.isfinite(a.overhead_target) or a.overhead_target <= 0 or (a.parity_tolerance is not None and
                (not math.isfinite(a.parity_tolerance) or a.parity_tolerance < 0)):
            p.error("invalid performance target or parity tolerance")
        if a.retry_failed and not a.resume:
            p.error("--retry-failed requires --resume")
        if any(a.work.is_relative_to(root) for root in ("/tmp", "/dev/shm")):
            p.error("place evidence and scratch on the project volume")
    return a


def variants(value):
    return (False, True) if value is None else (value == "on",)


def plan(a):
    hosts = (a.host,) if a.host else a.host_choices
    for host in hosts:
        if not a.skip_rejections:
            for lang, image, eh, threads in itertools.product(a.languages, ("wasm32", "wasm64"),
                                                              variants(a.eh), variants(a.threads)):
                if a.width and image != f"wasm{a.width}":
                    continue
                key = f"reject/{lang}/{image}-eh{int(eh)}-threads{int(threads)}-mte1"
                yield dict(key=key, kind="rejection", host=host, language=lang, image=image, eh=eh, threads=threads, mte=True)
        for name, eh, threads, simd, bulk in itertools.product(a.names, variants(a.eh), variants(a.threads),
                                                               variants(a.simd), variants(a.bulk)):
            group = f"{name}/eh{int(eh)}-threads{int(threads)}-simd{int(simd)}-bulk{int(bulk)}"
            for engine in a.engines:
                profiles = {mode: TARGET[image, eh, threads, mte].name for mode, (image, mte) in MODES.items()
                            if not a.width or TARGET[image, eh, threads, mte].bits == a.width}
                yield dict(key=f"timing/{group}/{engine}", kind="timing", host=host, group=group, engine=engine,
                           language=NAMED_WORKLOADS[name][0], workload=name, eh=eh, threads=threads, simd=simd,
                           bulk=bulk, widths=[a.width] if a.width else [32, 64], profiles=profiles)


def setup(a, matrix, entries, probe):
    a.measure, a.timeout = True, a.compile_timeout
    a.vm_target = a.vm_target.resolve()
    a.vm_receipt = a.vm_receipt.resolve() if a.vm_receipt else None
    vm = verified_vm(a)
    require(vm_elf_host(a.vm) == a.host, "VM ELF and requested host differ")
    controller = vm_elf_host(Path("/proc/self/exe"))
    kernel = platform.uname()
    if a.environment != "user-qemu":
        kernel_hosts = {"x86_64": "linux-x86_64", "i386": "linux-i686", "i686": "linux-i686",
                        "aarch64": "linux-aarch64", "arm64": "linux-aarch64"}
        kernel_host = kernel_hosts.get(kernel.machine, "linux-arm" if kernel.machine.startswith("armv") else None)
        require(matrix.can_execute_natively(a.host, controller) and matrix.can_execute_natively(a.host, kernel_host),
                "host ELF, controller and kernel ABIs differ; use the matching QEMU execution environment")
    affinity = sorted(os.sched_getaffinity(0))
    cpu = affinity[0] if a.cpu is None else a.cpu
    require(cpu in affinity, "selected logical CPU is outside the allowed affinity")
    os.sched_setaffinity(0, {cpu})
    a.exec_prefix = [str(a.qemu), *a.qemu_arg] if a.qemu else []
    execution = {"kind": a.environment, "vm_elf_host": a.host, "controller_elf_host": controller,
                 "kernel": kernel._asdict(), "cpu": cpu, "prefix": a.exec_prefix}
    if a.qemu:
        version = capture([a.qemu, "--version"], probe, "qemu-version", a.run_timeout)
        require(version.get("returncode") == 0, "QEMU version probe failed")
        execution.update(qemu_sha256=digest(a.qemu), qemu_version=(probe / "qemu-version.out").read_text().strip())
    if a.isolation_receipt:
        execution["isolation_receipt"] = {"path": str(a.isolation_receipt), "sha256": digest(a.isolation_receipt)}
    a.sdk_receipts = {lang: sdk_identity(path, lang) for lang, path in a.sdks.items()}
    require(len({sdk["commit"] for sdk in a.sdk_receipts.values()}) == 1, "SDK selections have different source commits")
    a.references = references(a, probe, {t for t in TARGETS if not a.width or t.bits == a.width})
    if a.wasmtime_host_sha256:
        require(a.references["wasmtime-host"].get("sha256") == a.wasmtime_host_sha256, "Wasmtime C API SHA-256 differs")
    a.frozen = None
    frozen = None
    if a.frozen_production:
        summary = a.frozen_production / "summary.json"
        a.frozen = read(summary)
        require(a.frozen["complete"] and a.frozen["sdk"] in {sdk["commit"] for sdk in a.sdk_receipts.values()} and
                a.frozen["results_sha256"] == digest(a.frozen_production / "results.jsonl"),
                "frozen guest producer report is incomplete or its SDK or result digest differs")
        frozen = {"path": str(summary), "sha256": digest(summary), "side": a.frozen_side,
                  "compiler": a.frozen["compiler"], "producer_host": a.frozen["host"]}
    sources = (HERE / "paired.py", HERE / "matrix.py", HERE / "workloads.py", HERE / "engines.py",
               CFAMILY / "profile_requests.py", CFAMILY / "profile_request.c", CFAMILY / "sysroot_suite.py",
               CFAMILY / "optional_isa_suite.py", CFAMILY / "wasmtime_reference/adapter.py",
               HERE / "native-wasmtime-host.cpp", CFAMILY / "wasmtime_reference/host.cpp")
    return {"format": 3, "runner_revision": a.runner_revision, "runner_sources": {str(p.relative_to(ROOT)): digest(p) for p in sources},
            "vm": vm, "decoder": {"path": str(a.decoder), "sha256": digest(a.decoder)}, "sdks": a.sdk_receipts,
            "execution": execution, "profiles": release_inputs(), "aot_policy": a.aot_policy, "frozen_production": frozen,
            "sources": {n: public_inputs(*NAMED_WORKLOADS[n]) for n in a.names}, "references": a.references,
            "wasmtime_version": WASMTIME_VERSION, "wasmtime_commit": WASMTIME_COMMIT, "plan_sha256": fingerprint(entries),
            "samples": a.samples, "warmups": a.warmups, "overhead_target": a.overhead_target,
            "parity_tolerance": a.parity_tolerance, "run_timeout": a.run_timeout, "compile_timeout": a.compile_timeout}


def frozen_artifact(a, row, out, target, simd, inspect):
    key = f"production/{row['language']}/{target.name}/simd-{'on' if simd else 'off'}"
    bulk_key = key + "/bulk-" + ("on" if a.bulk_opt else "off")
    if bulk_key in a.frozen["rows"]:
        key = bulk_key
    entry = a.frozen["rows"][key]
    if entry["optional_isa"]["bulk_memory_opt"] is not a.bulk_opt:
        return None
    require(entry["status"] == "pass" and entry["expected"] == row["expected"] and
            entry["profile_receipt"] == target.profile.to_dict() and
            all(entry["optional_isa"][k] is simd for k in ("simd128", "relaxed_simd")), "frozen guest metadata differs")
    choice = entry[a.frozen_side]
    guest = a.frozen_production / choice["wasm"]
    owner = a.frozen_production / entry["owner"] if entry["owner"] else None
    public = a.frozen_production / entry["public_build_receipt"]
    require(digest(guest) == choice["wasm_sha256"] and digest(public) == entry["public_build_receipt_sha256"] and
            target.inspect_guest(inspect, guest.read_bytes()) == entry["imports"], "frozen guest or receipt differs")
    require((owner is not None) == target.threads, "frozen shared owner is missing or unexpected")
    if owner:
        require(digest(owner) == entry["owner_sha256"], "frozen shared owner changed")
        row["owner_sha256"] = entry["owner_sha256"]
    row.update(wasm_sha256=choice["wasm_sha256"], imports=entry["imports"], sdk_profile=entry["profile_receipt"],
               optional_isa=entry["optional_isa"], sysroot_sha256=entry["sysroot_sha256"],
               objc_runtime_sha256=entry["objc_runtime_sha256"], receipt_sha256=digest(public),
               build_replay={"side": a.frozen_side, "producer_host": a.frozen["host"], "entry": key,
                             "compiler_sha256": (read(public)["compiler_sha256"] if a.frozen_side == "official"
                                                 else a.frozen["compiler"]["files"]["clang"])})
    decode(a, row, out, guest, target, simd, a.bulk_opt)
    return guest, owner


def artifacts(a, matrix, cell, base, inspect, uleb):
    lang, workload = NAMED_WORKLOADS[cell["workload"]]
    a.workloads, a.bulk_opt = {lang: workload}, cell["bulk"]
    result = {}
    for mode, (image, tagged) in MODES.items():
        t = TARGET[image, cell["eh"], cell["threads"], tagged]
        if t.bits not in cell["widths"]:
            continue
        out = base / mode
        out.mkdir(parents=True, exist_ok=True)
        row = matrix.cell_key(a.host, lang, t, cell["simd"], workload) | {"expected": expected(lang, workload)}
        record = out / "artifact.json"
        try:
            if record.is_file():
                row = read(record)
                guest = Path(row["guest"])
                owner = Path(row["owner"]) if row["owner"] else None
                require(row["inputs_sha256"] == a.input_sha and digest(guest) == row["wasm_sha256"] and
                        (not owner or digest(owner) == row["owner_sha256"]), "cached build identity differs")
            else:
                if a.frozen and lang in ("objc", "objcpp"):
                    selected = frozen_artifact(a, row, out, t, cell["simd"], inspect)
                    if selected is None and a.frozen_side == "candidate":
                        result[mode] = {"status": "unavailable", "reason": "frozen candidate lacks requested bulk lowering"}
                        continue
                else:
                    selected = None
                guest, owner = selected or matrix.build(a, row, out, t, cell["simd"], inspect, uleb)
                require(row["optional_isa"]["bulk_memory_opt"] is a.bulk_opt, "wrong bulk lowering in build receipt")
                row.update(inputs_sha256=a.input_sha, guest=str(guest), owner=str(owner) if owner else None)
                save(record, row)
            result[mode] = (row, t, guest, owner)
        except ERRORS as exc:
            result[mode] = {"status": "failed", "reason": str(exc), "build": row}
    if "checks-on" in result:
        result["checks-off"] = result["checks-on"]
    return result


def same_toggle(on, off):
    argv = on["argv"].copy()
    at = argv.index("runtime.memtag-checks") + 1
    require(argv[at] == "on" and off["argv"][at] == "off", "incorrect runtime memtag toggle")
    argv[at] = "off"
    require(argv == off["argv"] and on["wasm_sha256"] == off["wasm_sha256"] and
            on.get("owner_sha256") == off.get("owner_sha256"), "runtime-off/on pair changed another input")


def measure(a, matrix, cell, builds, out):
    engine, simd = cell["engine"], cell["simd"]
    sides, problems, warmed, backend = {}, {}, {}, {}
    metrics = {name: pair for name, pair in RATIOS.items() if pair[0] in builds}
    for side, build in builds.items():
        if isinstance(build, dict):
            problems[side] = build
        else:
            sides[side] = (build, engine + "-disabled" if side == "checks-off" else engine)
        if side in ("plain32", "plain64"):
            for name in WASMTIME:
                label = side + "-" + name
                if isinstance(build, dict):
                    problems[label] = {"status": "unavailable", "reason": "plain module unavailable"}
                    continue
                row, target, *_ = build
                exclusion = capability(a, name, target, row["imports"])
                if exclusion:
                    problems[label] = exclusion
                else:
                    sides[label] = (build, name)
                metrics[side + "_over_" + name] = (side, label)
    for warmup in range(a.warmups):
        for side, (artifact, name) in sides.items():
            if side in problems:
                continue
            run = matrix.observe(a, artifact, name, simd, out / "warmup" / str(warmup + 1) / side, timed=True)
            warmed.setdefault(side, []).append(run)
            if run["status"] != "pass":
                problems[side] = run
            elif name in WASMTIME:
                if run.get("backend") is None:
                    problems[side] = {"status": "unavailable", "reason": "reference ran but its backend was unverified"}
                elif side in backend and backend[side] != run["backend"]:
                    problems[side] = {"status": "failed", "reason": "Wasmtime backend changed during warmup"}
                else:
                    backend[side] = run["backend"]
    if {"checks-on", "checks-off"} <= sides.keys() - problems.keys():
        same_toggle(warmed["checks-on"][-1], warmed["checks-off"][-1])
    active = tuple(s for s in sides if s not in problems)
    times = {s: [] for s in active}
    ratios = {k: [] for k in metrics}
    raw = out / "pairs.jsonl"
    with raw.open("x") as log:
        for index in range(a.samples if active else 0):
            pos = (index // 2) % len(active)
            order = active[pos:] + active[:pos]
            if index % 2:
                order = order[::-1]
            runs, paired = {}, {}
            for side in order:
                if side in problems:
                    continue
                artifact, name = sides[side]
                run = runs[side] = matrix.observe(a, artifact, name, simd, out / f"pair-{index + 1:02d}" / side, timed=True)
                if run["status"] != "pass":
                    problems[side] = run
                elif name in WASMTIME and run.get("backend") != backend[side]:
                    problems[side] = {"status": "failed", "reason": "Wasmtime backend differs from warmup"}
                else:
                    times[side].append(run["guest_ns"])
            if {"checks-on", "checks-off"} <= runs.keys() - problems.keys():
                same_toggle(runs["checks-on"], runs["checks-off"])
            for metric, (num, den) in metrics.items():
                if {num, den} <= runs.keys() - problems.keys():
                    paired[metric] = runs[num]["guest_ns"] / runs[den]["guest_ns"]
                    ratios[metric].append(paired[metric])
            print(json.dumps({"round": index + 1, "order": list(runs), "runs": runs, "ratios": paired}), file=log, flush=True)
    absolute = {side: spread(values) for side, values in times.items() if values}
    comparisons = {key: spread(values) for key, values in ratios.items() if values}
    targets = {k: comparisons[k]["median"] <= a.overhead_target for k in LIMITS
               if k in comparisons and comparisons[k]["n"] == a.samples}
    parity = {k: abs(comparisons[k]["median"] - 1) <= a.parity_tolerance for k in PARITY
              if a.parity_tolerance is not None and k in comparisons and comparisons[k]["n"] == a.samples}
    qualified = {s for s, data in absolute.items() if data["n"] == a.samples and s not in problems}
    missing_ref = [p for p in ("plain32", "plain64") if p in builds and
                   not any(p + "-" + name in qualified for name in WASMTIME)]
    wros_complete = builds.keys() <= qualified
    failed = any(p["status"] == "failed" for p in problems.values())
    return {"status": "failed" if failed else "open" if not wros_complete or missing_ref else "measured",
            "wros_timing_complete": wros_complete, "references_open": missing_ref, "environment": a.environment,
            "overhead_target": a.overhead_target, "target_met": targets,
            "target_status": ("exceeded" if False in targets.values() else "met" if len(targets) == len(LIMITS)
                              else "open" if "plain64" in builds else "not-applicable"),
            "parity_tolerance": a.parity_tolerance, "parity_within_tolerance": parity,
            "guest_ns": absolute, "paired_ratios": comparisons, "backends": backend, "warmups": warmed,
            "problems": problems, "samples_requested": a.samples, "pairs": str(raw.relative_to(a.work)),
            "pairs_sha256": digest(raw),
            "artifacts": {k: {"sha256": v[0]["wasm_sha256"], "owner_sha256": v[0].get("owner_sha256"),
                               "receipt": str((a.work / "builds" / cell["group"] /
                                               ("checks-on" if k == "checks-off" else k) / "artifact.json").relative_to(a.work))}
                          for k, v in builds.items() if not isinstance(v, dict)}}


def run_cell(a, matrix, cell, directory, inspect, uleb):
    directory.mkdir(parents=True, exist_ok=True)
    attempt = 1
    while (directory / f"attempt-{attempt}").exists():
        attempt += 1
    out = directory / f"attempt-{attempt}"
    out.mkdir()
    result = dict(cell, inputs_sha256=a.input_sha, attempt=attempt, environment=a.environment)
    try:
        if cell["kind"] == "rejection":
            result["runs"] = {}
            outcome = profile_requests.cell(a, result, out, None, None)
            require(outcome == "expected-rejection", "unexpected frontend disposition")
            result.update(status="feature-rejected", timing_status="not-applicable", samples=0)
        else:
            artifacts_dir = a.work / "builds" / cell["group"]
            built = artifacts(a, matrix, cell, artifacts_dir, inspect, uleb)
            result.update(measure(a, matrix, cell, built, out))
    except ERRORS as exc:
        result.update(status="failed", reason=str(exc))
    save(out / "result.json", result)
    save(directory / "result.json", result)
    return result


def summary(a, rows, planned):
    status = Counter(row["status"] for row in rows)
    targets = Counter(row["target_status"] for row in rows if "target_status" in row)
    listing = a.work / "results.jsonl"
    atomic(listing, "".join(json.dumps(row) + "\n" for row in rows))
    info = {"format": 3, "planned": planned, "completed": len(rows), "pending": planned - len(rows),
            "status": status, "target_status": targets, "inputs_sha256": a.input_sha,
            "results_sha256": digest(listing), "wros_cells_measured": sum(r.get("wros_timing_complete", False) for r in rows)}
    save(a.work / "summary.json", info)
    return 1 if status["failed"] or targets["exceeded"] else 77 if status["open"] or info["pending"] else 0


def run(a, matrix, entries):
    scratch = a.work / ".tmp"
    scratch.mkdir(exist_ok=True)
    for name in ("TMPDIR", "TMP", "TEMP"):
        os.environ[name] = str(scratch)
    os.environ.update(XDG_CACHE_HOME=str(scratch / "cache"), PYTHONDONTWRITEBYTECODE="1")
    tempfile.tempdir = str(scratch)
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    previous = a.work / "inputs.json"
    require(a.resume == previous.is_file(), "use --resume for an existing run, or use a fresh work directory")
    require(a.resume or not (set(p.name for p in a.work.iterdir()) - {".lock", ".tmp"}), "work directory must be fresh")
    meta = setup(a, matrix, entries, scratch)
    identity = fingerprint(meta)
    if previous.is_file():
        saved = read(previous)
        require(saved["identity"] == identity and fingerprint(saved["inputs"]) == identity,
                "resume inputs differ in source, binaries, options, isolation or plan; choose another --work directory")
    else:
        save(previous, {"format": 3, "identity": identity, "command": sys.argv, "inputs": meta})
    a.input_sha = digest(previous)
    sys.path.insert(0, str(a.sdks[a.languages[0]] / "install"))
    from imports import inspect
    from artifacts import uleb
    if not a.skip_rejections:
        sources = a.work / "sources"
        sources.mkdir(exist_ok=True)
        for lang in a.languages:
            shutil.copyfile(CFAMILY / "profile_request.c", sources / ("profile_request" + LANGUAGES[lang][2]))
    rows = {}
    for cell in entries:
        directory = a.work / "cells" / cell["key"]
        file = directory / "result.json"
        if file.exists():
            row = read(file)
            require(row["inputs_sha256"] == a.input_sha and all(row[k] == v for k, v in cell.items()),
                    "persisted cell belongs to different inputs")
            if "pairs" in row:
                require(digest(a.work / row["pairs"]) == row["pairs_sha256"], "persisted timing samples changed")
            if not (a.retry_failed and row["status"] in ("failed", "open")):
                rows[cell["key"]] = row
    summary(a, rows.values(), len(entries))
    for cell in entries:
        if cell["key"] in rows:
            continue
        row = run_cell(a, matrix, cell, a.work / "cells" / cell["key"], inspect, uleb)
        rows[cell["key"]] = row
        summary(a, rows.values(), len(entries))
        print(cell["key"], row["status"], row.get("target_status", ""), flush=True)
    return summary(a, rows.values(), len(entries))


def main(matrix):
    args = parse(matrix.HOSTS)
    args.host_choices = matrix.HOSTS
    entries = list(plan(args))
    if args.list:
        for entry in entries:
            print(json.dumps(entry))
        return 0
    args.work.mkdir(parents=True, exist_ok=True)
    with (args.work / ".lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        return run(args, matrix, entries)
