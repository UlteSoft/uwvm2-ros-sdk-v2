#!/usr/bin/env python3
"""Submit the 24 release requests to each installed C-family frontend."""
import argparse
from collections import Counter
import itertools
import json
import os
from pathlib import Path
import re
import shutil
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from optional_isa_suite import LANGUAGES, memory_owner
from sysroot_suite import (SHARED_MEMORY_PAGES, add_vm_identity_options, capture, digest,
                           installed_frontend, release_inputs, release_targets, runtime_args, verified_vm, vm_elf_host)
from wasmtime_reference.adapter import WASMTIME_COMMIT, WASMTIME_VERSION, require, run_host, wasi_options


def write(path, record):
    path.write_text(json.dumps(record, indent=2, sort_keys=True) + "\n")


def check_fixture_imports(target, language, imports):
    pointer = f"i{target.bits}"
    suffix = "_wasm64" if target.bits == 64 else ""
    expected = {"fd_write" + suffix: ["i32", pointer, pointer, pointer]}
    if language in ("objc", "objcpp"):
        expected["clock_time_get" + suffix] = ["i32", "i64", pointer]
        if target.threads:
            expected["poll_oneoff" + suffix] = [pointer] * 4
            expected["sched_yield" + suffix] = []
    for item in imports:
        if item["kind"] == 2:
            # Target.inspect_guest already required the exact env.memory for this profile.
            continue
        name = item["name"]
        require(item["module"] == "wasi_snapshot_preview1" and item["kind"] == 0 and name in expected,
                f"unexpected or duplicate profile import {item}")
        require(item["params"] == expected.pop(name) and item["results"] == ["i32"],
                f"wrong profile import signature {item}")
    require(not expected, f"missing profile imports: {', '.join(sorted(expected))}")


def cell(args, row, out, target, expected):
    language, image, eh, threads, mte = (row[k] for k in ("language", "image", "eh", "threads", "mte"))
    _, driver, suffix, standard = LANGUAGES[language]
    guest = out / "guest.wasm"
    receipt = guest.with_suffix(".wasm.wros-build.json")
    source = args.work / "sources" / ("profile_request" + suffix)
    bits = 32 if image == "wasm32" else 64
    argv = [args.sdks[language] / "bin" / driver, "--target", image, "--core", "3.0", "--std", standard, "-O2",
            "--eh" if eh else "--no-eh", "--threads" if threads else "--no-threads",
            "--mte" if mte else "--no-mte", "--build-receipt", "--reactor", "-D", f"PROFILE_BITS={bits}",
            "-D", f"PROFILE_ADM={int(image == 'wasm64_adm16')}", "-D", f"PROFILE_MTE={int(mte)}"]
    if threads:
        argv += ["--shared-memory-pages", str(SHARED_MEMORY_PAGES)]
    result = row["compile"] = capture([*argv, source, "-o", guest], out, "compile", args.timeout)
    result.update(stdout_sha256=digest(out / "compile.out"), stderr_sha256=digest(out / "compile.err"))
    if target is None:
        reason = "WasmMTE instrumentation requires an ADM ABI with at least four ignored bits"
        emitted = sorted(p.name for p in out.iterdir() if p.name not in ("compile.out", "compile.err"))
        result.update(expected_diagnostic=reason, emitted=emitted)
        require(result.get("returncode") == 1 and reason in (out / "compile.err").read_text(errors="replace")
                and not emitted, "plain + MTE must fail at profile selection without an artifact or receipt")
        return "expected-rejection"
    require(result.get("returncode") == 0, "frontend failed")
    linked = json.loads(receipt.read_bytes())
    result.update(wasm_sha256=digest(guest), receipt_sha256=digest(receipt))
    require(linked["format"] == "wros-build-receipt" and linked["profile"] == target.profile.to_dict() and
            linked["language"] == language and linked.get("shared_memory_pages") == (SHARED_MEMORY_PAGES if threads else None) and
            linked["compiler_sha256"] == args.sdk_ids[language]["frontend_sha256"] and
            linked["artifact_sha256"] == result["wasm_sha256"] and
            re.fullmatch("[0-9a-f]{64}", linked["sysroot_sha256"]), "build receipt differs")
    result["sysroot_sha256"] = linked["sysroot_sha256"]
    if language in ("objc", "objcpp"):
        installed = args.sdks[language] / "share/uwros/objc" / target.profile.triple / target.profile.flavor / "runtime.json"
        runtime = json.loads(installed.read_bytes())
        result["objc_runtime_sha256"] = digest(installed)
        require(result["objc_runtime_sha256"] == linked["objc_runtime_sha256"] and
                runtime["format"] == "uwros-gnustep-guest-v2" and runtime["profile"] == linked["profile"] and
                runtime["sysroot_sha256"] == linked["sysroot_sha256"], "installed Objective-C runtime receipt differs")
    imports = target.inspect_guest(args.inspect, guest.read_bytes())
    row.update(profile=target.name, imports=imports, oracle="scalar Python byte model")
    check_fixture_imports(target, language, imports)
    owner = memory_owner(out, target, imports, args.uleb, args.inspect) if threads else None
    if owner:
        row["owner_sha256"] = digest(owner)
    if args.build_only:
        return "built"
    for engine in ("int", "aot"):
        argv = runtime_args(args.vm, engine, target, imports, owner, guest, thread_spawn=False,
                            wasi_permissions={"fd_write": ["stdout.write"], "clock_time_get": [],
                                              "poll_oneoff": [], "sched_yield": []})
        if mte:
            argv[1:1] = ["--wasm-policy-global", "runtime.memtag-backend", "software"]
        observed = row["runs"][engine] = capture(argv, out, engine, args.timeout)
        observed.update(wasm_sha256=digest(guest), stdout_sha256=digest(out / (engine + ".out")),
                        stderr_sha256=digest(out / (engine + ".err")))
        observed["agrees"] = (observed.get("returncode") == 0 and (out / (engine + ".out")).read_bytes() == expected
                              and observed["wasm_sha256"] == result["wasm_sha256"])
    if target.plain:
        # Reuse the identical imports, grants and original guest argv[0].
        policy = wasi_options(argv, str(guest))
        external = out / "wasmtime"
        external.mkdir()
        ref = row["runs"]["wasmtime"] = run_host(args, target, guest, owner, policy, external)
        log = external / "host.log"
        ref["host_calls"] = [line for line in log.read_text().splitlines() if line.startswith("call ")] if log.exists() else []
        ref["wasm_sha256"] = digest(guest)
        ref["agrees"] = (ref.get("guest_exit_code") == 0 and (external / "stdout").read_bytes() == expected
                         and ref["wasm_sha256"] == result["wasm_sha256"]
                         and all(row["runs"][engine]["stderr_sha256"] == ref["stderr_sha256"] for engine in ("int", "aot")))
    else:
        row["external_engine"] = "Wasmtime lacks per-memory ADM; independent Python oracle compared to each VM output"
    require(all(r["agrees"] for r in row["runs"].values()), "engine result differs from expected bytes or status")
    return "executed"


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for option in ("cc-sdk", "cxx-sdk", "objc-sdk", "objcpp-sdk", "vm", "host", "work"):
        p.add_argument("--" + option, type=lambda v: Path(v).resolve(), required=option == "work",
                       help="Wasmtime C API adapter" if option == "host" else None)
    p.add_argument("--host-sha256", help="trusted digest of the Wasmtime C API adapter")
    p.add_argument("--language", choices=LANGUAGES, action="append")
    p.add_argument("--build-only", action="store_true")
    p.add_argument("--timeout", type=int, default=180)
    add_vm_identity_options(p)
    args = p.parse_args()
    languages = sorted(set(args.language or LANGUAGES))
    args.sdks = {lang: getattr(args, LANGUAGES[lang][0]) for lang in languages}
    if not all(args.sdks.values()) or args.timeout <= 0 or (args.work.exists() and any(args.work.iterdir())):
        p.error("supply every selected SDK, a positive timeout and a fresh work directory")
    if not args.build_only and not (args.vm and args.host and args.host_sha256 == digest(args.host)):
        p.error("execution needs --vm, --host and its matching --host-sha256")
    args.sdk_ids = {l: installed_frontend(root, l, LANGUAGES[l][1]) for l, root in args.sdks.items()}
    require(len({(x["commit"], x["host"], x["mode"], x["imports_reader_sha256"], x["artifact_reader_sha256"])
                 for x in args.sdk_ids.values()}) == 1, "SDK selections must have one host, mode, revision and reader")
    sys.path.insert(0, str(next(iter(args.sdks.values())) / "install"))
    from artifacts import uleb
    from imports import inspect
    args.uleb, args.inspect = uleb, inspect
    profiles = {(t.image, t.eh, t.threads, t.mte): t for t in release_targets()}
    args.work.mkdir(parents=True, exist_ok=True)
    scratch = args.work / ".tmp"
    scratch.mkdir()
    os.environ.update(TMPDIR=str(scratch), TEMP=str(scratch), TMP=str(scratch), LC_ALL="C", TZ="UTC")
    sources = args.work / "sources"
    sources.mkdir()
    for lang in languages:
        shutil.copyfile(HERE / "profile_request.c", sources / ("profile_request" + LANGUAGES[lang][2]))
    expected = {bits: bytes((i*i + bits + 17) & 255 for i in reversed(range(32))) for bits in (32, 64)}
    for bits, data in expected.items():
        (args.work / f"expected-{bits}.bin").write_bytes(data)
    meta = dict(sdks=args.sdk_ids, profiles=release_inputs(), vm=None if args.build_only else verified_vm(args),
                wasmtime=None if args.build_only else dict(version=WASMTIME_VERSION, commit=WASMTIME_COMMIT,
                                                          adapter_sha256=digest(args.host), elf_host=vm_elf_host(args.host),
                                                          source_sha256=digest(HERE / "wasmtime_reference/host.cpp"),
                                                          driver_sha256=digest(HERE / "wasmtime_reference/adapter.py")),
                runner_machine=os.uname().machine,
                expected_sha256={w: digest(args.work / f"expected-{w}.bin") for w in expected},
                runner_sha256=digest(Path(__file__)), source_sha256=digest(HERE / "profile_request.c"),
                runtime_runner_sha256=digest(HERE / "sysroot_suite.py"))
    if meta["vm"]:
        meta["vm"]["elf_host"] = vm_elf_host(args.vm)
    write(args.work / "inputs.json", meta)
    counts = Counter()
    with (args.work / "results.jsonl").open("x") as log:
        for language, image, eh, threads, mte in itertools.product(languages, ("wasm32", "wasm64", "wasm64_adm16"),
                                                                   (False, True), (False, True), (False, True)):
            target = profiles.get((image, eh, threads, mte))
            require((target is None) == (mte and image != "wasm64_adm16"), "incorrect release plan")
            out = args.work / language / f"{image}-eh{int(eh)}-threads{int(threads)}-mte{int(mte)}"
            out.mkdir(parents=True)
            row = dict(language=language, image=image, eh=eh, threads=threads, mte=mte, runs={},
                       directory=str(out.relative_to(args.work)), expected="build" if target else "reject")
            try:
                row["outcome"] = cell(args, row, out, target, expected[32 if image == "wasm32" else 64])
            except (OSError, ValueError, KeyError, IndexError, TypeError) as exc:
                row.update(outcome="failed", reason=str(exc))
            counts[row["outcome"]] += 1
            write(out / "result.json", row)
            print(json.dumps(row), file=log, flush=True)
    write(args.work / "summary.json", dict(planned=24 * len(languages), outcomes=counts))
    return int(bool(counts["failed"]))


if __name__ == "__main__":
    raise SystemExit(main())
