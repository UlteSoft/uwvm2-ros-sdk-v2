#!/usr/bin/env python3
"""Qualify plain wasm32 and ADM4 accesses to the same i32 with an installed WAT SDK."""
import argparse
import json
from pathlib import Path
import platform
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "cfamily"), str(HERE.parents[2] / "compilers/cc/policy")]
from sysroot_suite import add_vm_identity_options, capture, digest, module_policy, verified_vm, vm_elf_host
from wire import check_owner, check_reader, decode, expect

WORD = "0x10001234"
ENGINES = {"int": "uwvm_interpreter_only", "aot": "llvm_jit_only"}


def installed_tools(args):
    selection = args.wat_sdk / "selection.json"
    release = args.wat_sdk / "third-parties/wat-mte/release.json"
    sdk = json.loads(selection.read_bytes())
    wat = json.loads(release.read_bytes())
    vm = verified_vm(args)
    assembler_hash = digest(args.wrwat)
    expect("installed selection", (sdk["language"], sdk["mode"]), ("wat", "binary"))
    expect("wrwat host", vm_elf_host(args.wrwat), sdk["host"])
    expect("VM host", vm_elf_host(args.vm), sdk["host"])
    expect("wrwat release", (wat["host"], wat["binary_sha256"], wat["binary_bytes"]),
           (sdk["host"], assembler_hash, args.wrwat.stat().st_size))
    expect("selected wrwat", sdk["files"]["bin/wrwat"]["sha256"], assembler_hash)
    expect("selected VM", sdk["files"]["bin/uwvm2-ros"]["sha256"], vm["sha256"])
    return dict(sdk_commit=sdk["commit"], platform=sdk["platform"], host=sdk["host"], mode=sdk["mode"],
                selection_sha256=digest(selection), wrwat_release_sha256=digest(release),
                wrwat_sha256=assembler_hash, vm=vm)


def run_command(args, label, command):
    result = capture(command, args.work, label, args.timeout)
    result.update(stdout_sha256=digest(args.work / (label + ".out")),
                  stderr_sha256=digest(args.work / (label + ".err")))
    return result


def assemble(args, report, source, mode, bindings=()):
    label = source.stem
    wasm = args.work / (label + ".wasm")
    command = [args.wrwat, source, "--target", "wasm32", "--no-adm" if mode == "plain" else "--adm",
               "--mte" if mode == "mte" else "--no-mte", "--build-receipt", "-o", wasm, *bindings]
    stage = run_command(args, label, command)
    report["modules"][label] = stage
    expect(label + " assembly exit", stage.get("returncode"), 0)
    sidecar = wasm.with_suffix(".wasm.wros-wat.json")
    receipt = json.loads(sidecar.read_bytes())
    for field, wanted in (("target", "wasm32"), ("mte_requested", mode == "mte"),
                          ("assembler_sha256", report["tools"]["wrwat_sha256"]),
                          ("source_sha256", digest(source)), ("wasm_sha256", digest(wasm)),
                          ("authored_tag_writes", int(label == "mte-owner"))):
        expect(label + " receipt " + field, receipt[field], wanted)
    module = decode(wasm)
    stage.update(wasm_sha256=receipt["wasm_sha256"], receipt_sha256=digest(sidecar), decoded=module)
    return wasm, receipt, module


def reader_source(work, mode):
    tagged = mode == "mte"
    substitutions = {
        "@PREPARE_IMPORT@": '(import "app.masked" "prepare" (func $prepare (result i32)))' if tagged else "",
        "@PREPARE_CALL@": "(if (i32.ne (call $prepare) (local.get $word)) (then unreachable))" if tagged else "",
        "@MEMORY_TAG@": " (mte)" if tagged else "",
        "@MASKED_BASE@": "0x10000000" if tagged else "0",
    }
    wat = (HERE / "reader.wat.in").read_text()
    for token, value in substitutions.items():
        wat = wat.replace(token, value)
    path = work / (mode + "-reader.wat")
    path.write_text(wat)
    return path


def execute(args, plain, masked, reader, mode, checks, engine):
    label = f"{mode}-{checks}-{engine}"
    tagged = mode == "mte"
    command = [args.vm, "--log-color", "disable", "--log-verbose", "--debug-fault-action", "exit", "--runtime-" + engine]
    command += module_policy(**{"parser.baseline": "wasm3", "parser.adm": True, "parser.memtag": tagged,
                                "runtime.memtag-checks": checks})
    if tagged:
        command += ["--wasm-policy-single", "app.masked", "runtime.memtag-backend", "software",
                    "--runtime-memtag-mode", "sync", "--runtime-memtag-action", "crash"]
    if engine == "aot":
        command += ["--runtime-llvm-jit-cache-path", "disable", *module_policy(**{"runtime.llvm.policy": "fast-compile"})]
    command += ["--wasm-set-main-module-name", "app.reader", "--wasm-preload-library", plain, "app.plain",
                "--wasm-preload-library", masked, "app.masked", "--wasm-set-start-func", "0", WORD, "--run", reader]
    result = run_command(args, label, command)
    stderr = (args.work / (label + ".err")).read_text(errors="replace")
    markers = ("compiler=" + ENGINES[engine] + ",", "Begin running the WASM program.", "Total WASM execution time:")
    passed = (result.get("returncode") == 0 and (args.work / (label + ".out")).stat().st_size == 0
              and all(marker in stderr for marker in markers)
              and not any(marker in stderr for marker in ("[error]", "[fatal]", "[crash]")))
    print(label, "passed" if passed else "failed", flush=True)
    return dict(result, passed=passed, reader_sha256=digest(reader), masked_owner_sha256=digest(masked))


def qualify(args, report):
    report["tools"] = installed_tools(args)
    plain, receipt, module = assemble(args, report, HERE / "plain-owner.wat", "plain")
    check_owner(module, receipt, "plain")
    for mode in ("adm", "mte"):
        masked, receipt, module = assemble(args, report, HERE / (mode + "-owner.wat"), mode)
        check_owner(module, receipt, mode)
        bindings = ["--guest-import", "app.plain", plain, "copy_record",
                    "--memory-import", "0", "app.plain", "linear", plain,
                    "--memory-import", "1", "app.masked", "linear", masked]
        if mode == "mte":
            bindings += ["--guest-import", "app.masked", masked, "prepare"]
        reader, receipt, module = assemble(args, report, reader_source(args.work, mode), mode, bindings)
        check_reader(module, receipt, mode, digest(plain), digest(masked))
        for checks in (("on", "off") if mode == "mte" else ("off",)):
            for engine in ENGINES:
                report["runs"][f"{mode}-{checks}-{engine}"] = execute(args, plain, masked, reader, mode, checks, engine)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--wat-sdk", type=Path, required=True, help="installed WAT binary selection directory")
    parser.add_argument("--work", type=Path, required=True, help="new directory for modules, receipts and logs")
    parser.add_argument("--timeout", type=int, default=120, help="seconds per assembler or VM invocation")
    add_vm_identity_options(parser)
    args = parser.parse_args()
    args.wat_sdk, args.work = args.wat_sdk.resolve(), args.work.resolve()
    args.wrwat, args.vm = args.wat_sdk / "bin/wrwat", args.wat_sdk / "bin/uwvm2-ros"
    if args.timeout < 1:
        parser.error("--timeout must be positive")
    try:
        args.work.mkdir(parents=True)
    except FileExistsError:
        parser.error("--work must name a new directory")
    sources = ("run.py", "wire.py", "plain-owner.wat", "adm-owner.wat", "mte-owner.wat", "reader.wat.in")
    report = dict(runner_machine=platform.machine(), input_word=WORD, sources={n: digest(HERE / n) for n in sources},
                  modules={}, runs={})
    try:
        qualify(args, report)
    except (OSError, ValueError, KeyError) as exc:
        report["error"] = str(exc)
        print(exc, file=sys.stderr)
    report["passed_runs"] = sum(run["passed"] for run in report["runs"].values())
    report["passed"] = "error" not in report and len(report["runs"]) == report["passed_runs"] == 6
    (args.work / "summary.json").write_text(json.dumps(report, indent=2) + "\n")
    return 0 if report["passed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
