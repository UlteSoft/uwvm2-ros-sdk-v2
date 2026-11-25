#!/usr/bin/env python3
"""Qualify C ABI widths, memory import types, and direct fixed-width peer calls."""
import argparse
import itertools
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent), str(HERE.parent.parent)]
from sysroot_suite import SHARED_MEMORY_PAGES, capture, digest
import isolated

BASE = (SHARED_MEMORY_PAGES - 1) * 65536
WIDTHS, MODES = (32, 64), ("plain", "mte")
WIRE = {"wire_read": (["i64", "i32", "i32"], ["i32"]), "wire_write": (["i64", "i32", "i32", "i32"], ["i32"])}


def require(ok, why):
    if not ok:
        raise ValueError(why)


def save(path, value):
    path.write_text(json.dumps(value, indent=2) + "\n")


def assemble(args, name, source):
    wat, wasm = args.work / (name + ".wat"), args.work / (name + ".wasm")
    wat.write_text(source)
    result = capture([args.wat2wasm, "--enable-memory64", "--enable-threads", wat, "-o", wasm], args.work, name, 60)
    require(result.get("returncode") == 0, f"assembly failed: {args.work / (name + '.err')}")
    return wasm


def layout(bits):
    word = bits // 8
    return sum(value << (8 * index) for index, value in enumerate((word, word, word, 2 * word, word, word)))


def build(args, name, bits, mode, peer=None):
    from imports import inspect
    p = f"i{bits}"
    public = BASE if peer else BASE + 256
    wasm = args.work / (name + ".wasm")
    cmd = [args.cc_sdk / "bin/wrc", "--target", f"wasm{bits}", "--core", "3.0", "--std", "c17", "-O2",
           "--threads", "--shared-memory-pages", str(SHARED_MEMORY_PAGES), "--no-eh", "--reactor",
           "--mte" if mode == "mte" else "--no-mte", "--build-receipt",
           "-D", f"PUBLIC_BASE={public}", "-D", f"TEST_MTE={int(mode == 'mte')}", "-D", f"WITH_PEER={int(bool(peer))}"]
    if peer:
        cmd += ["--guest-import", "app.peer", peer, ",".join(WIRE)]
    result = capture([*cmd, HERE / "endpoint.c", "-o", wasm], args.work, name, 240)
    require(result.get("returncode") == 0, f"C build failed: {args.work / (name + '.err')}")
    receipt = json.loads(wasm.with_suffix(".wasm.wros-build.json").read_bytes())
    profile = receipt["profile"]
    require(receipt["artifact_sha256"] == digest(wasm) and (profile["address_bits"], profile["mte"], profile["threads"])
            == (bits, mode == "mte", True), f"{name}: incorrect build receipt")
    exports, memories = {}, []
    imports = inspect(wasm.read_bytes(), memory_types=memories, memory_limits=True, defined_function_exports=exports)
    limits, = [item["limits"] for item in imports if (item["kind"], item["module"], item["name"]) == (2, "env", "memory")]
    require(memories == [bits] and limits[0] == (7 if bits == 64 else 3) and
            0 < limits[1] < limits[2] == SHARED_MEMORY_PAGES, f"{name}: incorrect shared memory type or footprint")
    expected = {**WIRE, "layout": ([], ["i64"]), "native_pointer": ([p], [p]), "native_size": ([p], [p]),
                "native_span": ([p], ["i32"]), "prepare": ([], [p]), "native_read": ([p], ["i32"])}
    if peer:
        expected["peer_exchange"] = (["i64", "i32", "i32"], ["i32"])
        functions = {i["name"]: (i["params"], i["results"]) for i in imports if i["kind"] == 0 and i["module"] == "app.peer"}
        contract = {"sha256": digest(peer), "functions": {n: {"params": v[0], "results": v[1]} for n, v in WIRE.items()}}
        require(functions == WIRE and receipt.get("guest_imports") == {"app.peer": contract}, "peer import contract differs")
    require(all(exports.get(key) == sig for key, sig in expected.items()) and len(imports) == (3 if peer else 1),
            f"{name}: native or wire signatures differ")
    save(args.work / (name + ".evidence.json"), {**result, "artifact_sha256": digest(wasm), "imports": imports,
                                                 "exports": exports, "expected_layout": layout(bits)})
    return wasm


def pointer(bits, mode, policy, base):
    mask = (0xb << 28 if bits == 32 else 0xab << 56) if mode == "mte" and policy == "on" else 0
    return (base + 64) | mask


def exchange(args, name, src, dst, left, right, policy):
    values = {"P": f"i{src}", "Q": f"i{dst}", "OWNER": f"mem{dst}", "PAGES": SHARED_MEMORY_PAGES, "MEM_TYPE": "i64" if dst == 64 else "",
              "NATIVE_POINTER": pointer(src, left, policy, BASE), "DST_NATIVE_POINTER": pointer(dst, right, policy, BASE + 256),
              "SRC_LAYOUT": layout(src), "DST_LAYOUT": layout(dst), "DST_PUBLIC_LAST": BASE + 256 + 22,
              "DIRECT_CHECK": "(call $check (i32.eq (call $dst_native_read (local.get $p)) (i32.const 197)))" if src == dst else ""}
    source = re.sub(r"\b[A-Z_]+\b", lambda m: str(values.get(m[0], m[0])), (HERE / "exchange.wat.in").read_text())
    return assemble(args, name, source)


def run(args, name, engine, policy, wasm, libraries, flags=(), rejected=None, **fields):
    cmd = [args.vm, "--runtime-" + engine, "--runtime-compile-threads", "0", "--debug-fault-action", "exit",
           "--log-color", "disable", "--wasm-feature-wasm3", "--wasm-feature-enable-memory64", "--wasm-feature-enable-table64",
           "--wasm-feature-enable-threads"]
    cmd += (["--runtime-memtag-backend", "software", "--runtime-memtag-mode", "sync"] if policy == "on" else ["--runtime-disable-memtag"])
    if engine == "aot":
        cmd += ["--runtime-llvm-jit-cache-path", "disable"]
    for file, alias in libraries:
        cmd += ["--wasm-preload-library", file, alias]
    result = capture([*cmd, *flags, "--run", wasm], args.work, name, 90)
    log = (args.work / (name + ".err")).read_text(errors="replace")
    passed = (result.get("returncode") == 127 and rejected in log) if rejected else (result.get("returncode") == 0 and "[crash]" not in log)
    row = {**fields, **result, "engine": engine, "policy": policy, "case": name, "expected_diagnostic": rejected,
           "passed": passed and (args.work / (name + ".out")).stat().st_size == 0}
    print(name, "PASS" if row["passed"] else "FAIL", flush=True)
    return row


def matrix(args):
    sources = [args.abi] if args.abi else WIDTHS
    targets = [args.memory] if args.memory else WIDTHS
    pairs = [tuple(args.pair.split("-"))] if args.pair else list(itertools.product(MODES, repeat=2))
    engines = [args.engine] if args.engine else ("int", "aot")
    policies = [args.policy] if args.policy else ("on", "off")
    owners = {}
    for bits in set(sources) | set(targets):
        width = "i64 " if bits == 64 else ""
        owners[bits] = assemble(args, f"owner{bits}", f'(module (memory (export "memory") {width}{SHARED_MEMORY_PAGES} {SHARED_MEMORY_PAGES} shared))')
    for dst, right in itertools.product(targets, sorted({pair[1] for pair in pairs})):
        peer = build(args, f"provider-{dst}-{right}", dst, right)
        for src, left in itertools.product(sources, sorted(left for left, r in pairs if r == right)):
            cohort = f"{src}-{dst}-{left}-{right}"
            caller = build(args, "caller-" + cohort, src, left, peer)
            # The typed import declarations and compiler-produced bodies remain untouched.
            libs = [(owners[bits], f"mem{bits}") for bits in sorted({src, dst})] + [(peer, "app.peer"), (caller, "src")]
            bind_memory = ["--wasm-reset-import", "app.peer", "env", "memory", f"mem{dst}", "memory",
                           "--wasm-reset-import", "src", "env", "memory", f"mem{src}", "memory"]
            for policy in policies:
                adapted = exchange(args, "adapter-" + cohort + "-" + policy, src, dst, left, right, policy)
                for engine in engines:
                    yield run(args, f"exchange-{cohort}-{policy}-{engine}", engine, policy, adapted, libs, bind_memory,
                              abi=src, memory=dst, source_mte=left, peer_mte=right, operation="exchange",
                              native_shared_dereference=src == dst, fixed_width_c_to_c=True)

        # One exact link failure per incompatible C surface, for each engine. These
        # are independent of codegen and execution policy; use one selected profile.
        if right != sorted({pair[1] for pair in pairs})[0]:
            continue
        foreign = next(bits for bits in WIDTHS if bits != dst)
        if foreign not in sources:
            continue
        p = f"i{foreign}"
        for fn, signature in (("native_pointer", f"(param {p}) (result {p})"),
                              ("native_size", f"(param {p}) (result {p})"), ("native_span", f"(param {p}) (result i32)")):
            wat = f'(module (import "app.peer" "{fn}" (func {signature})) (func (export "_start")))'
            adapter = assemble(args, f"reject-{dst}-{fn}", wat)
            for engine in engines:
                yield run(args, f"reject-{dst}-{fn}-{engine}", engine, policies[0], adapter,
                          [(owners[dst], "env"), (peer, "app.peer")], rejected=f'imported function "app.peer.{fn}" has a type mismatch.',
                          abi=foreign, memory=dst, operation="native-signature-rejection")
        empty = assemble(args, f"empty-{dst}", '(module (func (export "_start")))')
        for engine in engines:
            yield run(args, f"reject-{dst}-memory-{engine}", engine, policies[0], empty, [(owners[foreign], "env"), (peer, "app.peer")],
                      rejected='imported memory "env.memory" has a type mismatch.', abi=dst, memory=foreign,
                      operation="native-memory-rejection")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ("cc-sdk", "vm", "work"):
        parser.add_argument("--" + key, type=Path, required=True)
    parser.add_argument("--wat2wasm", type=Path, default=Path("/usr/bin/wat2wasm"))
    parser.add_argument("--abi", type=int, choices=WIDTHS)
    parser.add_argument("--memory", type=int, choices=WIDTHS)
    parser.add_argument("--pair", choices=["-".join(x) for x in itertools.product(MODES, repeat=2)])
    parser.add_argument("--engine", choices=("int", "aot"))
    parser.add_argument("--policy", choices=("on", "off"))
    parser.add_argument("--isolate", action="store_true")
    parser.add_argument("--scope", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("--inside", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    args.cc_sdk, args.vm, args.work, args.wat2wasm = (p.resolve() for p in (args.cc_sdk, args.vm, args.work, args.wat2wasm))
    if args.isolate:
        if not args.scope:
            return isolated.scope(["/usr/bin/python3", "-I", "-B", str(Path(__file__).resolve()), "--scope", *sys.argv[1:]])
        require(isolated.ROOT / ".tmp" in args.work.parents, "isolated work must be below the SDK checkout's .tmp")
        args.work.mkdir(parents=True, exist_ok=True)
        q = Path("/checkout/src/qualification")
        cmd = ["/usr/bin/python3", "-I", "-B", str(q / "cfamily/memory_abi/run.py"), "--inside", "--cc-sdk", "/sdk",
               "--wat2wasm", "/tools/wat2wasm", "--vm", "/opt/tools/bin/uwvm2-ros", "--work", "/work/results"]
        for key in ("abi", "memory", "pair", "engine", "policy"):
            if getattr(args, key) is not None:
                cmd.extend(["--" + key, str(getattr(args, key))])
        namespace = argparse.Namespace(command=cmd, network="offline", vm=args.vm, rust=None, xmake=None, xmake_data=None)
        return isolated.sandbox(namespace, args.work, readonly=[(HERE.parent.parent, q), (args.cc_sdk, "/sdk"),
                                (args.wat2wasm, "/tools/wat2wasm")], strict_offline=True)
    isolation = isolated.verify_offline_namespace() if args.inside else None
    require(not args.work.exists() or not any(args.work.iterdir()), "select an empty result directory")
    args.work.mkdir(exist_ok=True, parents=True)
    sys.path.insert(0, str(args.cc_sdk / "install"))
    save(args.work / "inputs.json", {"vm": digest(args.vm), "wrc": digest(args.cc_sdk / "bin/wrc"),
                                    "wat2wasm": digest(args.wat2wasm), "isolation": isolation,
                                    "sources": {n: digest(HERE / n) for n in ("endpoint.c", "exchange.wat.in", "run.py")}})
    rows = []
    with (args.work / "results.jsonl").open("x") as log:
        for row in matrix(args):
            print(json.dumps(row), file=log, flush=True)
            rows.append(row)
    passed = sum(r["passed"] for r in rows)
    save(args.work / "summary.json", {"total": len(rows), "passed": passed})
    return int(passed != len(rows) or not rows)


if __name__ == "__main__":
    raise SystemExit(main())
