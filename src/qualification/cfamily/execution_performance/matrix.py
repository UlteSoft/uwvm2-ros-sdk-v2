#!/usr/bin/env python3
"""Build production SDK workloads and compare paired, in-guest execution times on one Linux host."""
import argparse
from collections import Counter
import itertools
import json
import os
from pathlib import Path
import platform
import re
import resource
import statistics
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent)]
from engines import NATIVE_WASMTIME, WASMTIME, capability, observation, references
from optional_isa_suite import LANGUAGES, TARGETS
from sysroot_suite import add_vm_identity_options, digest, release_inputs, verified_vm, vm_elf_host
from workloads import NAMED_WORKLOADS, ROOT, build, expected, public_inputs, require, sdk_identity, select_workloads

HOSTS = ("linux-x86_64", "linux-i686", "linux-aarch64", "linux-arm", "linux-armhf")


def selected(args):
    for host, language, target, simd in itertools.product(
            [args.host] if args.host else HOSTS, args.workloads, TARGETS, (False, True)):
        if args.profile and args.profile != target.name:
            continue
        if args.width and args.width != target.bits:
            continue
        if args.adm_bits is not None and args.adm_bits != target.profile.adm_bits:
            continue
        if any(value is not None and (value == "on") != setting for value, setting in
               ((args.eh, target.eh), (args.threads, target.threads), (args.mte, target.mte), (args.simd, simd))):
            continue
        yield host, language, target, simd


def cell_key(host, language, target, simd, workload):
    memory = f"plain-wasm{target.bits}" if target.plain else ("adm16-mte" if target.mte else "adm16-no-mte")
    return {"host": host, "language": language, "workload": workload.name, "profile": target.name,
            "guest_bits": target.bits, "adm_bits": target.profile.adm_bits, "memory": memory,
            "eh": target.eh, "threads": target.threads, "mte": target.mte, "simd": simd}


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n")


def spread(values):
    lower, _, upper = statistics.quantiles(values, n=4, method="inclusive")
    return {"n": len(values), "min": min(values), "q1": lower, "median": statistics.median(values),
            "q3": upper, "max": max(values)}


def observe(args, artifact, name, simd, directory, *, timed=False):
    row, target, guest, owner = artifact
    return observation(args, row, name, target, simd, guest, owner, directory, timed=timed)


def timed_comparison(args, out, simd, variants, metrics, *, mte=False):
    """Measure each variant once per round. Every ratio uses two observations from that round."""
    sides = tuple(variants)
    samples = []
    for index in range(args.samples):
        offset = (index // 2) % len(sides)
        order = sides[offset:] + sides[:offset]
        if index % 2:
            order = order[::-1]
        sample = {"order": order, "runs": {}}
        samples.append(sample)
        for side in order:
            artifact, name = variants[side]
            directory = out / f"pair-{index + 1:02d}" / side
            run = sample["runs"][side] = observe(args, artifact, name, simd, directory, timed=True)
            if run["status"] != "pass":
                return {"status": run["status"], "reason": f"{side}: " + run["reason"], "samples": samples}
            if name in WASMTIME and not run["native_backend_verified"]:
                return {"status": "failed", "reason": f"{side}: native backend changed after warmup", "samples": samples}
        for metric, (numerator, denominator) in metrics.items():
            sample[metric] = sample["runs"][numerator]["guest_ns"] / sample["runs"][denominator]["guest_ns"]
    result = {"status": "measured", "samples": samples,
              "guest_nanoseconds": {side: spread([s["runs"][side]["guest_ns"] for s in samples]) for side in sides}}
    for metric in metrics:
        result[metric] = spread([s[metric] for s in samples])
    if mte:
        result["within_1_5_target"] = {metric: result[metric]["median"] <= 1.5 for metric in metrics}
    return result


def plain_timings(args, artifact, simd, out):
    row = artifact[0]
    for name in WASMTIME:
        checks = row["correctness"][name]
        if checks["status"] != "pass":
            result = {"status": checks["status"], "reason": checks["reason"]}
        elif args.host not in NATIVE_WASMTIME:
            result = {"status": "unavailable", "reason": "Wasmtime has no native Cranelift backend for this host"}
        elif not checks["native_backend_verified"]:
            result = {"status": "unavailable", "reason": "Wasmtime adapter lacks a verified native Cranelift backend"}
        else:
            variants = {engine: (artifact, engine) for engine in ("int", "aot", name)}
            metrics = {"int_over_reference": ("int", name), "aot_over_reference": ("aot", name)}
            result = timed_comparison(args, out / name, simd, variants, metrics)
        row["comparisons"][name] = result


def tagged_timings(args, tagged, control, simd, out):
    row, control_row = tagged[0], control[0]
    control_row["correctness"] = {}
    for engine in ("int", "aot"):
        disabled = engine + "-disabled"
        disabled_check = row["correctness"][disabled] = observe(args, tagged, disabled, simd, out / "correctness" / disabled)
        control_check = control_row["correctness"][engine] = observe(args, control, engine, simd, out / "control" / engine)
        name = engine + "-mte"
        for check in (disabled_check, control_check):
            if check["status"] != "pass":
                row["comparisons"][name] = {"status": check["status"], "reason": check["reason"]}
                break
        else:
            variants = {"tagged-checked": (tagged, engine), "tagged-disabled": (tagged, disabled), "no-mte": (control, engine)}
            metrics = {"checked_over_disabled": ("tagged-checked", "tagged-disabled"),
                       "disabled_over_no_mte": ("tagged-disabled", "no-mte"),
                       "checked_over_no_mte": ("tagged-checked", "no-mte")}
            row["comparisons"][name] = timed_comparison(args, out / name, simd, variants, metrics, mte=True)


def functional_status(row, target):
    checks = row["correctness"]
    control = row.get("no_mte_control", {}).get("correctness", {})
    if any(check["status"] == "failed" for check in (*checks.values(), *control.values())):
        return "failed"
    required = [check for name, check in checks.items() if name not in WASMTIME]
    if any(check["status"] != "pass" for check in (*required, *control.values())):
        return "unavailable"
    if target.plain and not any(checks[name]["status"] == "pass" for name in WASMTIME):
        return "unavailable"
    return "pass"


def timing_status(comparisons, target):
    if any(r["status"] == "failed" for r in comparisons.values()):
        return "failed"
    if any(not all(r.get("within_1_5_target", {}).values()) for r in comparisons.values()):
        return "mte-target-exceeded"
    enough = all if target.mte else any
    if enough(r["status"] == "measured" for r in comparisons.values()):
        return "measured"
    return "unavailable"


def workload_artifact(args, row, target, simd, inspect, uleb):
    language = row["language"]
    key = (row["host"], language, target, simd)
    if key not in args.artifacts:
        out = args.work / language / target.name / ("simd-on" if simd else "simd-off")
        out.mkdir(parents=True, exist_ok=True)
        build_record = {"language": language}
        try:
            guest, owner = build(args, build_record, out, target, simd, inspect, uleb)
        finally:
            row.update(build_record)
        args.artifacts[key] = build_record, guest, owner
    build_record, guest, owner = args.artifacts[key]
    row.update(build_record)
    return row, target, guest, owner


def run_cell(args, host, language, target, simd, inspect, uleb):
    workload = args.workloads[language]
    row = cell_key(host, language, target, simd, workload)
    out = args.work / language / target.name / ("simd-on" if simd else "simd-off")
    out.mkdir(parents=True, exist_ok=True)
    row.update(directory=str(out.relative_to(args.work)), expected=expected(language, workload), correctness={}, comparisons={},
               correctness_status="not-run", timing_status="not-run" if args.measure else "not-requested")
    try:
        artifact = workload_artifact(args, row, target, simd, inspect, uleb)
        for name in ("int", "aot", *(WASMTIME if target.plain else ())):
            limit = capability(args, name, target, row["imports"]) if name in WASMTIME else None
            row["correctness"][name] = limit or observe(args, artifact, name, simd, out / "correctness" / name)
        row["correctness_status"] = functional_status(row, target)
        if args.measure and target.plain and row["correctness_status"] == "unavailable":
            row["timing_status"] = "unavailable"
        if args.measure and row["correctness_status"] == "pass":
            if target.plain:
                plain_timings(args, artifact, simd, out)
            elif target.mte:
                control = next(t for t in TARGETS if (t.image, t.threads, t.eh, t.mte) ==
                               (target.image, target.threads, target.eh, False))
                record = row["no_mte_control"] = cell_key(host, language, control, simd, workload)
                record["expected"] = row["expected"]
                control_artifact = workload_artifact(args, record, control, simd, inspect, uleb)
                tagged_timings(args, artifact, control_artifact, simd, out)
                row["correctness_status"] = functional_status(row, target)
            row["timing_status"] = timing_status(row["comparisons"], target) if row["comparisons"] else "not-applicable"
        if "failed" in (row["correctness_status"], row["timing_status"]):
            row["status"] = "failed"
        elif row["correctness_status"] != "pass" or row["timing_status"] == "unavailable":
            row["status"] = "comparison-open"
        elif row["timing_status"] in ("not-requested", "not-applicable"):
            row["status"] = "correctness-pass"
        else:
            row["status"] = row["timing_status"]
    except (OSError, ValueError, KeyError, TypeError) as error:
        if row["correctness_status"] == "not-run":
            row["correctness_status"] = "failed"
        else:
            row["timing_status"] = "failed"
        row.update(status="failed", reason=str(error))
    write_json(out / "result.json", row)
    return row


def can_execute_natively(host, python_host):
    if host == python_host:
        return True
    # A 64-bit kernel may run the 32-bit ABI directly. The engines must still agree on their ELF host.
    if python_host == "linux-x86_64" and host == "linux-i686":
        return True
    return python_host in ("linux-arm", "linux-armhf", "linux-aarch64") and host in ("linux-arm", "linux-armhf")


def run(args, entries):
    args.work.mkdir(parents=True, exist_ok=True)
    require(not any(args.work.iterdir()), f"choose an empty --work directory: {args.work}")
    scratch = args.work / "tmp"
    scratch.mkdir()
    for key in ("TMPDIR", "TEMP", "TMP"):
        os.environ[key] = str(scratch)
    tempfile.tempdir = str(scratch)
    os.environ["XDG_CACHE_HOME"] = str(scratch / "cache")
    os.environ["PYTHONDONTWRITEBYTECODE"] = "1"
    args.vm_target = args.vm_target.resolve()
    if args.vm_receipt:
        args.vm_receipt = args.vm_receipt.resolve()
    os.chdir(args.work)
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    vm = verified_vm(args)
    require(vm_elf_host(args.vm) == args.host, "selected host differs from the actual VM ELF")
    python_host = vm_elf_host(Path("/proc/self/exe"))
    kernel = platform.uname()
    if args.environment != "user-qemu":
        require(can_execute_natively(args.host, python_host), "VM ABI differs from the running system; use --environment user-qemu for diagnostics")
        kernel_hosts = {"x86_64": "linux-x86_64", "i686": "linux-i686", "i386": "linux-i686",
                        "aarch64": "linux-aarch64", "arm64": "linux-aarch64"}
        kernel_host = kernel_hosts.get(kernel.machine, "linux-arm" if kernel.machine.startswith("armv") else None)
        require(can_execute_natively(args.host, kernel_host), "VM ABI differs from kernel architecture; use --environment user-qemu for diagnostics")
    affinity = sorted(os.sched_getaffinity(0))
    cpu = affinity[0] if args.cpu is None else args.cpu
    require(cpu in affinity, f"logical CPU {cpu} outside allowed affinity {affinity}")
    os.sched_setaffinity(0, {cpu})
    langs = sorted({entry[1] for entry in entries})
    args.sdk_receipts = {lang: sdk_identity(args.sdks[lang], lang) for lang in langs}
    args.artifacts = {}
    reader = args.sdks[langs[0]] / "install"
    sys.path.insert(0, str(reader))
    from imports import inspect
    from artifacts import uleb
    args.measure = not (args.correctness_only or args.environment == "user-qemu")
    args.references = references(args, args.work, {target for _, _, target, _ in entries})
    modules = (HERE / "matrix.py", HERE / "workloads.py", HERE / "engines.py", HERE / "native-wasmtime-host.cpp",
               HERE.parent / "sysroot_suite.py",
               HERE.parent / "optional_isa_suite.py", HERE.parent / "wasmtime_reference/adapter.py")
    cpuinfo = Path("/proc/cpuinfo").read_text().split("\n\n")
    cpu_record = next((block for block in cpuinfo if re.search(rf"^processor\s*:\s*{cpu}$", block, re.M)), "")
    meta = {"format": 2, "release_profiles": release_inputs(), "command": sys.argv, "host": args.host, "environment": args.environment,
            "kernel": kernel._asdict(), "controller_elf_host": python_host, "logical_cpu": cpu,
            "cpuinfo": cpu_record, "mode": "timed" if args.measure else "correctness-only", "aot_policy": args.aot_policy,
            "vm": vm, "decoder": {"path": str(args.decoder), "sha256": digest(args.decoder)},
            "sdks": args.sdk_receipts, "references": args.references,
            "runner_sources": {str(p.relative_to(ROOT)): digest(p) for p in modules},
            "c_api_host_source_sha256": digest(HERE.parent / "wasmtime_reference/host.cpp"),
            "import_reader": str(reader), "inputs": {lang: public_inputs(lang, args.workloads[lang]) for lang in langs},
            "expected": {lang: expected(lang, args.workloads[lang]) for lang in langs}, "planned": len(entries)}
    if args.measure:
        meta["samples_per_pair"] = args.samples
    if args.isolation_receipt:
        meta["isolation_receipt"] = {"path": str(args.isolation_receipt), "sha256": digest(args.isolation_receipt)}
    write_json(args.work / "inputs.json", meta)
    statuses, reference_statuses, by_memory = Counter(), Counter(), {}
    with (args.work / "results.jsonl").open("x") as results:
        for host, language, target, simd in entries:
            row = run_cell(args, host, language, target, simd, inspect, uleb)
            results.write(json.dumps(row) + "\n")
            results.flush()
            statuses[row["status"]] += 1
            group = by_memory.setdefault(row["memory"], {"correctness": Counter(), "timing": Counter()})
            group["correctness"][row["correctness_status"]] += 1
            group["timing"][row["timing_status"]] += 1
            for name, record in row["comparisons"].items():
                reference_statuses[name + "/" + record["status"]] += 1
            print(row["directory"], row["status"], flush=True)
    summary = {"planned": len(entries), "completed": sum(statuses.values()), "status": dict(statuses),
               "by_memory": by_memory, "comparisons": dict(reference_statuses), "inputs_sha256": digest(args.work / "inputs.json"),
               "results_sha256": digest(args.work / "results.jsonl")}
    write_json(args.work / "summary.json", summary)
    if statuses["failed"] or statuses["mte-target-exceeded"]:
        return 1
    return 77 if statuses["comparison-open"] else 0


def main():
    if "--full-matrix" in sys.argv[1:]:
        import paired
        return paired.main(sys.modules[__name__])
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--list", action="store_true", help="write the selected plan as JSONL without building or running")
    parser.add_argument("--host", choices=HOSTS)
    parser.add_argument("--language", choices=LANGUAGES)
    parser.add_argument("--workload", choices=NAMED_WORKLOADS, help="select a named workload (C defaults to lz4)")
    parser.add_argument("--aot-policy", choices=("balanced", "vm-default"), default="balanced",
                        help="choose vm-default to use the selected VM's own AOT strategy")
    parser.add_argument("--profile", choices=[t.name for t in TARGETS])
    parser.add_argument("--width", type=int, choices=(32, 64))
    parser.add_argument("--adm-bits", type=int, choices=(0, 16))
    for name in ("eh", "threads", "mte", "simd"):
        parser.add_argument("--" + name, choices=("on", "off"))
    for flag in ("cc-sdk", "cxx-sdk", "objc-sdk", "objcpp-sdk", "vm", "decoder", "wasmtime-host",
                 "wasmtime-cli", "isolation-receipt", "work"):
        parser.add_argument("--" + flag, type=lambda path: Path(path).resolve())
    parser.add_argument("--wavm", metavar="FILE", help=argparse.SUPPRESS)  # Legacy packed-v1 invocation compatibility.
    add_vm_identity_options(parser)
    parser.add_argument("--environment", choices=("native", "system-qemu", "user-qemu"), default="native",
                        help="system-qemu runs both engine ELFs inside the same booted system; user-qemu is diagnostic")
    parser.add_argument("--cpu", type=int, help="logical CPU shared by all engines, defaults to the first permitted CPU")
    parser.add_argument("--correctness-only", action="store_true")
    parser.add_argument("--samples", type=int, default=10, help="even number of alternating paired samples")
    parser.add_argument("--compile-timeout", type=int, default=240)
    parser.add_argument("--run-timeout", type=int, default=180)
    args = parser.parse_args()
    args.workloads = select_workloads(args.language, args.workload)
    if not args.list:
        if args.vm is None or args.decoder is None:
            parser.error("execution requires --vm and --decoder")
        args.host = args.host or vm_elf_host(args.vm)
        if args.host not in HOSTS:
            parser.error("unrecognized VM ELF architecture")
    entries = list(selected(args))
    if not entries:
        parser.error("the supplied selectors describe no matrix cells")
    if args.list:
        for host, language, target, simd in entries:
            print(json.dumps(cell_key(host, language, target, simd, args.workloads[language])))
        return 0
    if min(args.run_timeout, args.compile_timeout) <= 0 or (
            not args.correctness_only and args.environment != "user-qemu" and (args.samples < 2 or args.samples % 2)):
        parser.error("choose an even sample count >= 2 and positive timeouts")
    args.sdks = {lang: getattr(args, LANGUAGES[lang][0]) for _, lang, _, _ in entries}
    if any(path is None for path in args.sdks.values()):
        parser.error("supply the installed binary SDK root for each selected language")
    if args.work is None:
        base = ROOT / ".tmp"
        base.mkdir(exist_ok=True)
        args.work = Path(tempfile.mkdtemp(prefix="cfamily-execution-", dir=base))
    print("Evidence directory", args.work, flush=True)
    return run(args, entries)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, KeyError, TypeError) as exc:
        sys.exit(f"execution matrix: {exc}")
