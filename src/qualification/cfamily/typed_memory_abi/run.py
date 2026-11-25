#!/usr/bin/env python3
"""Compile typed memory endpoints with installed frontends and exercise real module imports."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import itertools
import json
import os
from pathlib import Path
import re
import shutil
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from optional_isa_suite import LANGUAGES
from sysroot_suite import (add_vm_identity_options, capture, digest, installed_frontend,
                           module_policy, objc_runtime_parameters, owner_wat, release_inputs,
                           release_targets, verified_vm)

FIELDS = ("small", "wide", "masked", "tagged")
IMPORTED_FIELDS = ("wide", "small", "tagged", "masked")
LEFT_FUNCTIONS = ("write_views", "read_views", "advance", "pages", "grow_small", "native_pointer", "native_read")
RIGHT_FUNCTIONS = ("write_views", "read_views", "pointer_rules", "pages", "grow_wide", "native_pointer", "native_read", "convert")
SLICE_PEER = {"c": "cpp", "cpp": "c"}


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def save(path, record):
    path.write_text(json.dumps(record, indent=2, sort_keys=True) + "\n")


def geometry(width, adm=0, tagged=False, shared=False, low=1, high=2):
    return dict(width=width, adm_bits=adm, tagged=tagged, shared=shared,
                page_shift=16, minimum=low, maximum=high)


def primary(target):
    return geometry(target.bits, target.profile.adm_bits, target.mte, target.threads, 128, 132)


def secondary(target):
    return {field: geometry(32 if field == "small" else 64, 16 if field in ("masked", "tagged") else 0,
                            field == "tagged", target.threads) for field in FIELDS}


def command(args, language, target):
    _, driver, _, standard = LANGUAGES[language]
    return [args.sdks[language] / "bin" / driver, "--target", target.image, "--core", "3.0", "--std", standard,
            "--threads" if target.threads else "--no-threads", "--eh" if target.eh else "--no-eh",
            "--mte" if target.mte else "--no-mte", "-O2"]


def stage(args, row, out, label, argv, *, reject=None):
    result = capture(argv, out, label, args.compile_timeout)
    result.update(stdout_sha256=digest(out / (label + ".out")), stderr_sha256=digest(out / (label + ".err")))
    row["stages"][label] = result
    if reject:
        result["expected_diagnostic"] = reject
        text = (out / (label + ".err")).read_text(errors="replace")
        expected = result.get("returncode") == 1 and re.search(reject, text, re.MULTILINE) is not None
        result["status"] = "expected-rejection" if expected else "failed"
    else:
        result["status"] = "passed" if result.get("returncode") == 0 else "failed"
    require(result["status"] != "failed", f"{label}: see {out / (label + '.err')}")


def build(args, row, out, label, language, target, source, options=()):
    output = out / (label + ".wasm")
    stage(args, row, out, label, [*command(args, language, target), "--reactor", "--build-receipt",
                                  *options, source, "-o", output])
    receipt = output.with_suffix(".wasm.wros-build.json")
    record = json.loads(receipt.read_bytes())
    require((record["profile"], record["language"], record["compiler_sha256"], record["artifact_sha256"])
            == (target.profile.to_dict(), language, args.sdk_ids[language]["frontend_sha256"], digest(output)),
            f"{label}: wrong driver, profile or module in build receipt")
    row["stages"][label].update(receipt_sha256=digest(receipt), wasm_sha256=record["artifact_sha256"],
                                sysroot_sha256=record["sysroot_sha256"])
    if language in ("objc", "objcpp"):
        require(re.fullmatch("[0-9a-f]{64}", record["objc_runtime_sha256"]), "missing GNUstep runtime receipt")
        row["stages"][label]["objc_runtime_sha256"] = record["objc_runtime_sha256"]
    return output, record


def assemble(args, row, out, label, source, shared):
    wat, wasm = out / (label + ".wat"), out / (label + ".wasm")
    wat.write_text(source)
    flags = ["--threads"] if shared else []
    stage(args, row, out, label, [args.wrwat, wat, "--target", "wasm64_adm16", "--core", "3.0",
                                  *flags, "--build-receipt", "-o", wasm])
    row["stages"][label].update(wat_sha256=digest(wat), wasm_sha256=digest(wasm))
    return wasm


def heap(args, row, out, label, detail):
    wasm = assemble(args, row, out, label, owner_wat({"memory": detail}), detail["shared"])
    exports = {}
    require(not args.inspect(wasm.read_bytes(), defined_memory_exports=exports) and exports == {"memory": detail},
            f"{label}: heap owner differs from its requested type")
    return wasm


def memory_options(bindings):
    options = []
    contracts = []
    for index, module, field, provider, detail in bindings:
        options += ["--memory-import", str(index), module, field, provider]
        contracts.append(dict(index=index, module=module, name=field, sha256=digest(provider), memory=detail))
    return options, contracts


def memory_imports(contracts):
    return [dict(kind=2, index=c["index"], module=c["module"], name=c["name"], memory=c["memory"])
            for c in contracts]


def endpoint(args, row, out, language, target, source, role, bindings):
    options, contracts = memory_options(bindings)
    options += ["-D", f"PROVIDER={int(role == 'left')}", "-D", f"PRIMARY_BITS={target.bits}", "-D",
                f"PLAIN_FLAGS={2 if target.threads else 0}", "-D", f"TAG_FLAGS={3 if target.threads else 1}"]
    wasm, receipt = build(args, row, out, role, language, target, source, options)
    defined, functions, layouts = {}, {}, []
    imports = args.inspect(wasm.read_bytes(), memory_layouts=layouts, memory_details=True,
                           defined_memory_exports=defined, defined_function_exports=functions)
    memories = secondary(target)
    ordered = [primary(target)] + [memories[n] for n in (FIELDS if role == "left" else IMPORTED_FIELDS)]
    require([i for i in imports if i["kind"] == 2] == memory_imports(contracts) and
            receipt.get("memory_imports") == contracts and
            defined == (memories if role == "left" else {}) and
            layouts == [(m["width"], m["adm_bits"], m["tagged"], m["page_shift"]) for m in ordered],
            f"{role}: final memory indices, export types or provider receipts differ")
    expected_runtime = [dict(module="wasi_snapshot_preview1", name=name, kind=0, params=params, results=["i32"])
                        for name, params in objc_runtime_parameters(target, language).items()]
    runtime = [i for i in imports if i["kind"] != 2]
    require(len(runtime) == len(expected_runtime) and all(i in runtime for i in expected_runtime),
            f"{role}: expected runtime imports {expected_runtime}, observed {runtime}")
    word = f"i{target.bits}"
    signatures = {"advance": (["i64", "i32"], ["i64"]), "pointer_rules": (["i64"], ["i32"]),
                  "grow_small": ([], ["i32"]), "grow_wide": ([], ["i64"]),
                  "native_pointer": (["i32"], [word]), "native_read": ([word], ["i32"])}
    require(all(functions.get(k) == v for k, v in signatures.items()), f"{role}: incorrect exported pointer carrier")
    row["stages"][role].update(memory_imports=contracts, defined_memories=defined, functions=functions,
                               wasip1_imports=runtime)
    return wasm, functions, runtime


def selected_entries(args, wasm, names):
    data = wasm.read_bytes()
    function_count = sum(i["kind"] == 0 for i in args.inspect(data))
    entries = {}
    for start, _, _, body in args.sections(data):
        if data[start] == 7:
            for _ in range(body.count()):
                name, kind, index = body.name(), body.byte(), body.uint()
                if kind == 0 and name in names and index >= function_count:
                    entries[name] = index - function_count
    require(set(entries) == set(names), "missing local entry export")
    return entries


def execute(args, row, out, name, engine, target, libs, main, entry, *,
            exit_code=0, diagnostic=None, reader_checks=None, wasip1_imports=()):
    label = name + "-" + engine
    cmd = [args.vm, "--runtime-" + engine, "--runtime-compile-threads", "0", "--debug-fault-action", "exit",
           "--log-color", "disable", "--runtime-memtag-mode", "sync", "--runtime-memtag-action", "crash"]
    # Every graph has a tagged secondary owner, independent of either primary ABI.
    cmd += module_policy(**{"parser.baseline": "wasm3", "parser.memory64": True, "parser.table64": True,
                           "parser.adm": True, "parser.memtag": True, "parser.threads": target.threads,
                           "parser.exceptions": target.eh, "runtime.memtag-backend": "software"})
    if reader_checks is not None:
        cmd += module_policy(**{"parser.multi-memory": True, "runtime.memtag-checks": True})
        cmd += ["--wasm-set-main-module-name", "app.reader", "--wasm-policy-single", "app.reader",
                "runtime.memtag-checks", reader_checks]
    if engine == "aot":
        cmd += ["--runtime-llvm-jit-cache-path", "disable"]
    if wasip1_imports:
        # The uncontended exchange needs the linked lock interfaces and performs no host operations.
        cmd += ["--warning-as-error", "all_host_denied_wasip1"]
        for alias, imports in wasip1_imports:
            cmd += ["--wasip1-single-create", alias, "--wasip1-single-enable", alias]
            for item in imports:
                cmd += ["--wasip1-single-interface", alias, item["name"], "deny"]
    for alias, path in libs.items():
        cmd += ["--wasm-preload-library", path, alias]
    result = capture([*cmd, "--wasm-set-start-func", str(entry), "--run", main], out, label, args.run_timeout)
    stderr = (out / (label + ".err")).read_text(errors="replace")
    ok = result.get("returncode") == exit_code and (out / (label + ".out")).stat().st_size == 0
    if diagnostic:
        ok = ok and diagnostic in stderr
        if exit_code == 120:
            ok = ok and "  Exit status: 120" in stderr and "  Backend: " + ("LLVM" if engine == "aot" else "interpreter") in stderr
    else:
        ok = ok and not any(s in stderr for s in ("[crash]", "[error]", "[fatal]"))
    row["runs"][label] = dict(result, expected_exit=exit_code, expected_diagnostic=diagnostic,
                              status=("expected-rejection" if diagnostic else "executed") if ok else "failed",
                              stdout_sha256=digest(out / (label + ".out")), stderr_sha256=digest(out / (label + ".err")))


def diagnostics(args, row, out, language, target):
    source = out / ("diagnostics" + LANGUAGES[language][2])
    shutil.copyfile(HERE / "diagnostics.c", source)
    controls = {
        "WRONG_PRIMARY": ("-c", r"error: memory zero pointer must match the selected WebAssembly ABI"),
        "DYNAMIC_INDEX": (
            "-c",
            r"error: (?:expected a constant linear memory index in 0\.\.65535|"
            r"argument to '__builtin_wasm_memory_size32' must be a constant integer)$",
        ),
        "IMPLICIT_OWNER": ("-c", r"error: .*(?:address space|cannot initialize return object of type|cannot convert.*return)"),
        "MISSING_OWNER": ("--reactor", r"wasm-ld: error: no definition or import for linear memory 1"),
        "UNTAGGED_OWNER": ("--reactor", r"wasm-ld: error: memory 1 conflicts with its pointer or tag requirements"),
    }
    for key, (phase, pattern) in controls.items():
        output = out / (key + (".o" if phase == "-c" else ".wasm"))
        stage(args, row, out, key, [*command(args, language, target), phase, "-D", key, source, "-o", output], reject=pattern)
        require(not output.exists(), f"{key}: rejected input produced an artifact")


def signature_control(args, row, out, target, provider):
    """Compare the SDK's final-link check with the VM's numeric function type check."""
    source = HERE / "diagnostics.c"
    binding = ["--guest-import", "app.signature", provider, "native_pointer"]
    other_width = 32 if target.bits == 64 else 64
    invalid = out / "wrong-signature.wasm"
    stage(args, row, out, "reject-sdk-signature",
          [*command(args, "c", args.controller_profile), "--reactor", *binding, "-D", f"SIGNATURE_BITS={other_width}",
           source, "-o", invalid], reject=r"unauthorized import or signature app\.signature\.native_pointer")
    require(not invalid.exists(), "SDK approved an incompatible native pointer carrier")
    if args.build_only:
        return
    main, _ = build(args, row, out, "signature", "c", args.controller_profile, source,
                    [*binding, "-D", f"SIGNATURE_BITS={target.bits}"])
    shim = assemble(args, row, out, "wrong-carrier",
                    f'(module (func (export "native_pointer") (param i32) (result i{other_width}) i{other_width}.const 0))\n',
                    False)
    entry = selected_entries(args, main, ("_start",))["_start"]
    for engine in args.engines:
        execute(args, row, out, "reject-vm-signature", engine, target, {"app.signature": shim}, main, entry,
                exit_code=127, diagnostic='imported function "app.signature.native_pointer" has a type mismatch.')


def exchange(args, row, out, language, left, right):
    source = out / ("endpoint" + LANGUAGES[language][2])
    shutil.copyfile(HERE / "endpoint.c", source)
    same = left == right
    left_heap = heap(args, row, out, "heap-left", primary(left))
    right_heap = left_heap if same else heap(args, row, out, "heap-right", primary(right))
    right_alias = "app.heapl" if same else "app.heapr"
    left_wasm, left_exports, left_runtime = endpoint(
        args, row, out, language, left, source, "left", [(0, "app.heapl", "memory", left_heap, primary(left))])
    bounds = [(0, right_alias, "memory", right_heap, primary(right))]
    for index, field in enumerate(IMPORTED_FIELDS, 1):
        bounds.append((index, "app.left", field, left_wasm, secondary(left)[field]))
    right_wasm, right_exports, right_runtime = endpoint(args, row, out, language, right, source, "right", bounds)
    if same:
        signature_control(args, row, out, left, left_wasm)
        # Keep the field name but supply an owner with the wrong ignored-bit count.
        mismatch = '(module (memory (export "masked") i64 1 2' + (' shared' if left.threads else '') + '))\n'
        bad = assemble(args, row, out, "wrong-secondary", mismatch, left.threads)
        rejected = out / "wrong-binding.wasm"
        options = ["-D", "PROVIDER=0", "-D", f"PRIMARY_BITS={right.bits}", "-D",
                   f"PLAIN_FLAGS={2 if right.threads else 0}", "-D", f"TAG_FLAGS={3 if right.threads else 1}"]
        for index, alias, field, path, _ in bounds:
            options += ["--memory-import", str(index), alias, field, bad if field == "masked" else path]
        stage(args, row, out, "reject-sdk-secondary",
              [*command(args, language, right), "--reactor", *options, source, "-o", rejected],
              reject="linked memory import differs from the selected provider at index 4")
        require(not rejected.exists(), "SDK published a rejected memory binding")
    peers = [("app.left", left_wasm, left_exports, LEFT_FUNCTIONS),
             ("app.right", right_wasm, right_exports, RIGHT_FUNCTIONS)]
    options = ["-D", f"LEFT_BITS={left.bits}", "-D", f"RIGHT_BITS={right.bits}", "-D", f"SAME_PRIMARY={int(same)}"]
    expected = {}
    for alias, wasm, exports, selected in peers:
        options.extend(["--guest-import", alias, wasm, ",".join(selected)])
        expected[alias] = dict(sha256=digest(wasm), functions={
            key: {"params": exports[key][0], "results": exports[key][1]} for key in selected})
    main, receipt = build(args, row, out, "controller", "c", args.controller_profile, HERE / "controller.c", options)
    imports = args.inspect(main.read_bytes())
    expected_calls = {(alias, key): sig for alias, contract in expected.items() for key, sig in contract["functions"].items()}
    observed_calls = {(i["module"], i["name"]): {"params": i["params"], "results": i["results"]}
                      for i in imports if i["kind"] == 0}
    require(len(imports) == len(expected_calls) and observed_calls == expected_calls and
            receipt["guest_imports"] == expected, "controller import types or provider digests differ")
    entries = selected_entries(args, main, ("_start", "reject_metadata", "reject_narrow"))
    row["stages"]["controller"].update(entries=entries, guest_imports=expected)
    row["compiled"] = True
    if args.build_only:
        return
    libs = {"app.heapl": left_heap, right_alias: right_heap, "app.left": left_wasm, "app.right": right_wasm}
    endpoints = (("app.left", left_runtime), ("app.right", right_runtime))
    wasip1 = [(alias, imports) for alias, imports in endpoints if imports]
    for engine in args.engines:
        execute(args, row, out, "exchange", engine, right, libs, main, entries["_start"], wasip1_imports=wasip1)
        for entry in ("reject_metadata", "reject_narrow"):
            execute(args, row, out, entry, engine, right, libs, main, entries[entry],
                    exit_code=120, diagnostic="uwvm: [crash] unreachable", wasip1_imports=wasip1)
    if not same:
        # An identical i64 function carrier cannot establish primary memory compatibility.
        wrong = libs | {right_alias: left_heap}
        for engine in args.engines:
            execute(args, row, out, "reject-primary-layout", engine, right, wrong, main, entries["_start"],
                    exit_code=127, diagnostic=f'imported memory "{right_alias}.memory" has a type mismatch.',
                    wasip1_imports=wasip1)
        return
    # Instantiate the already linked modules against independent, valid alternate owners.
    # Core subtyping accepts a higher minimum and a tighter maximum. The SDK binds exact bytes at build time.
    for label, low, high, accepted in (("compatible-limits", 129, 131, True), ("smaller-min", 127, 132, False),
                                       ("larger-max", 128, 133, False)):
        other = heap(args, row, out, label, dict(primary(right), minimum=low, maximum=high))
        for engine in args.engines:
            execute(args, row, out, label, engine, right, libs | {right_alias: other}, main, entries["_start"],
                    exit_code=0 if accepted else 127,
                    diagnostic=None if accepted else f'imported memory "{right_alias}.memory" has a type mismatch.',
                    wasip1_imports=wasip1)


def shared_struct(args, row, out, language, left, right):
    pool = heap(args, row, out, "pool", primary(left))
    reader_heap = heap(args, row, out, "reader-heap", primary(right))
    publisher_language = SLICE_PEER[language]
    row["peer_language"] = publisher_language
    signatures = {"publish": ([], ["i64"]), "sample_at": (["i32"], ["i64"]),
                  "checked_read": (["i64", "i32"], ["i32"])}

    source = out / ("publisher" + LANGUAGES[publisher_language][2])
    shutil.copyfile(HERE / "shared_slice.c", source)
    options, contracts = memory_options([(0, "app.pool", "memory", pool, primary(left))])
    publisher, receipt = build(args, row, out, "publisher", publisher_language, left, source,
                               [*options, "-D", "PUBLISHER=1"])
    exports = {}
    imports = args.inspect(publisher.read_bytes(), memory_details=True, defined_function_exports=exports)
    require(imports == memory_imports(contracts) and receipt.get("memory_imports") == contracts and
            all(exports.get(k) == v for k, v in signatures.items()), "publisher memory or function ABI differs")
    row["stages"]["publisher"].update(memory_imports=contracts, functions=signatures)

    source = out / ("reader" + LANGUAGES[language][2])
    shutil.copyfile(HERE / "shared_slice.c", source)
    options, contracts = memory_options([(0, "app.heap", "memory", reader_heap, primary(right)),
                                         (1, "app.pool", "memory", pool, primary(left))])
    reader, receipt = build(args, row, out, "reader", language, right, source,
                            [*options, "-D", "PUBLISHER=0", "--guest-import", "app.publisher", publisher,
                             ",".join(signatures)])
    imports = args.inspect(reader.read_bytes(), memory_details=True)
    calls = {name: dict(params=p, results=r) for name, (p, r) in signatures.items()}
    guest = {"app.publisher": dict(sha256=digest(publisher), functions=calls)}
    require([i for i in imports if i["kind"] == 2] == memory_imports(contracts) and
            receipt.get("memory_imports") == contracts and receipt.get("guest_imports") == guest and
            len(imports) == len(contracts) + len(calls) and
            all(dict(kind=0, module="app.publisher", name=k, **v) in imports for k, v in calls.items()),
            "reader memory, function ABI or provider digest differs")
    entry = selected_entries(args, reader, ("_start",))["_start"]
    row["stages"]["reader"].update(memory_imports=contracts, guest_imports=guest, entry=entry)
    row["compiled"] = True
    if not args.build_only:
        libs = {"app.pool": pool, "app.heap": reader_heap, "app.publisher": publisher}
        for engine, checks in itertools.product(args.engines, ("on", "off")):
            execute(args, row, out, "reader-checks-" + checks, engine, right, libs, reader, entry,
                    reader_checks=checks)


def run_row(args, item):
    kind, language, left, right = item
    out = args.work / language / kind / right.name
    if left:
        out /= left.name
    out.mkdir(parents=True)
    row = dict(kind=kind, language=language, profile=right.name, peer_profile=left.name if left else None,
               directory=str(out.relative_to(args.work)), stages={}, runs={})
    try:
        if kind == "diagnostics":
            diagnostics(args, row, out, language, right)
            row["status"] = "expected-rejections"
        else:
            run = shared_struct if kind == "shared-struct" else exchange
            run(args, row, out, language, left, right)
            row["status"] = "compiled-only" if args.build_only else "executed"
            if any(r["status"] == "failed" for r in row["runs"].values()):
                row["status"] = "failed"
    except (OSError, ValueError, TypeError, KeyError) as exc:
        row.update(status="failed", error=str(exc))
    save(out / "result.json", row)
    return row


def main():
    profiles = release_targets()
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ("cc-sdk", "cxx-sdk", "objc-sdk", "objcpp-sdk", "wrwat", "vm", "work"):
        parser.add_argument("--" + key, type=lambda p: Path(p).resolve(), required=key == "work")
    parser.add_argument("--language", choices=LANGUAGES, action="append")
    parser.add_argument("--suite", choices=("diagnostics", "exchange", "shared-struct", "all"), default="all")
    for key in ("profile", "peer-profile"):
        parser.add_argument("--" + key, choices=[p.name for p in profiles], action="append")
    parser.add_argument("--engine", choices=("int", "aot"), action="append")
    parser.add_argument("--build-only", action="store_true", help="record compiler results without launching a VM")
    parser.add_argument("--jobs", type=int, default=2)
    parser.add_argument("--compile-timeout", type=int, default=240)
    parser.add_argument("--run-timeout", type=int, default=90)
    add_vm_identity_options(parser)
    args = parser.parse_args()
    args.engines = sorted(set(args.engine or ("int", "aot")))
    languages = sorted(set(args.language or (SLICE_PEER if args.suite == "shared-struct" else LANGUAGES)))
    sdks = set(languages)
    if args.suite == "shared-struct":
        if not sdks.issubset(SLICE_PEER):
            parser.error("shared-struct readers use --language c or --language cpp")
        sdks.update(SLICE_PEER)
    if args.suite != "diagnostics":
        sdks.add("c")
        if not args.wrwat or (not args.build_only and not args.vm):
            parser.error("module exchange requires --wrwat and, for execution, --vm")
    args.sdks = {lang: getattr(args, LANGUAGES[lang][0]) for lang in sorted(sdks)}
    if not all(args.sdks.values()) or min(args.jobs, args.compile_timeout, args.run_timeout) < 1:
        parser.error("supply every selected SDK and positive job and timeout counts")
    if args.work.exists() and any(args.work.iterdir()):
        parser.error("choose a new results directory")
    selected = [p for p in profiles if not args.profile or p.name in args.profile]
    peers = [p for p in profiles if not args.peer_profile or p.name in args.peer_profile]
    plan = []
    for lang, right in itertools.product(languages, selected):
        if args.suite in ("diagnostics", "all"):
            plan.append(("diagnostics", lang, None, right))
        if args.suite in ("exchange", "all"):
            plan.extend(("exchange", lang, left, right) for left in peers
                        if (left.threads, left.eh) == (right.threads, right.eh))
    if args.suite in ("exchange", "all") and not any(item[0] == "exchange" for item in plan):
        parser.error("no matching EH/threads pair")
    if args.suite in ("shared-struct", "all"):
        targets = {p.mte: p for p in profiles if p.image == "wasm64_adm16" and p.threads and not p.eh}
        publisher, reader = targets[True], targets[False]
        if publisher in peers and reader in selected:
            plan.extend(("shared-struct", lang, publisher, reader) for lang in languages
                        if lang in SLICE_PEER and (args.suite == "shared-struct" or SLICE_PEER[lang] in languages))
        if not plan:
            parser.error("shared-struct uses a threaded no-EH wasm64_adm16 reader and an MTE-enabled publisher")
    args.sdk_ids = {lang: installed_frontend(root, lang, LANGUAGES[lang][1]) for lang, root in args.sdks.items()}
    require(len({(v["commit"], v["host"], v["mode"]) for v in args.sdk_ids.values()}) == 1,
            "use selections from one SDK revision, host and installation mode")
    args.controller_profile, = [p for p in profiles if p.image == "wasm32" and not p.eh and not p.threads]
    sys.path.insert(0, str(next(iter(args.sdks.values())) / "install"))
    from artifacts import sections
    from imports import inspect
    args.inspect, args.sections = inspect, sections
    vm = verified_vm(args) if args.suite != "diagnostics" and not args.build_only else None
    args.work.mkdir(parents=True, exist_ok=True)
    scratch = args.work / ".tmp"
    scratch.mkdir()
    os.environ.update(TMPDIR=str(scratch), TEMP=str(scratch), TMP=str(scratch), LC_ALL="C", TZ="UTC")
    meta = dict(suite=args.suite, build_only=args.build_only, vm=vm, release_profiles=release_inputs(), sdks=args.sdk_ids,
                wrwat_sha256=digest(args.wrwat) if args.wrwat else None,
                sources={name: digest(HERE / name) for name in
                         ("run.py", "endpoint.c", "controller.c", "diagnostics.c", "shared_slice.c")},
                planned=dict(Counter(x[0] for x in plan)), engines=args.engines if vm else [])
    save(args.work / "inputs.json", meta)
    status, stages, runs = Counter(), Counter(), Counter()
    with (args.work / "results.jsonl").open("x") as log, ThreadPoolExecutor(max_workers=args.jobs) as pool:
        for row in pool.map(lambda item: run_row(args, item), plan):
            print(json.dumps(row), file=log, flush=True)
            status[row["status"]] += 1
            stages.update(s["status"] for s in row["stages"].values())
            runs.update(r["status"] for r in row["runs"].values())
            print(row["language"], row["profile"], row["kind"], row["peer_profile"], row["status"], flush=True)
    save(args.work / "summary.json", dict(meta, outcomes=status, build_stages=stages, vm_invocations=runs))
    return int(bool(status["failed"]))


if __name__ == "__main__":
    raise SystemExit(main())
