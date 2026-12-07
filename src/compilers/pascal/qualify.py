#!/usr/bin/env python3
"""Compile the SDK Pascal fixture and execute it with the selected SDK VM."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import subprocess
import sys
from types import SimpleNamespace

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path[:0] = [str(ROOT / name) for name in ("src/qualification", "src/qualification/cfamily", "src/compilers/cc/policy")]
import imports
import isolated
import sysroot_suite as suite


def tags(data):
    reader = imports.Reader(data)
    imports.require_core(reader)
    count = 0
    while reader.position < len(reader.data):
        kind = reader.byte()
        body = reader.take(reader.uint())
        if kind == 13:
            count += imports.Reader(body).count()
    return count


def run_case(args, eh, threads):
    profile = "wasm32-wasip1" + ("-threads" if threads else "") + ("-eh" if eh else "-noeh")
    target = SimpleNamespace(name=profile, bits=32, eh=eh, threads=threads, mte=False, plain=True)
    directory = Path("/work") / profile
    directory.mkdir()
    fixture = HERE / ("core_smoke.pas" if args.system_only else "rtl_smoke.pas")
    guest = directory / fixture.with_suffix(".wasm").name
    linker_options = ["-Xe", "-XX", f"-FD{args.wasm_ld.parent}", "-k--no-stack-first"] if args.wasm_ld and not threads else []
    command = ["/sdk/bin/wrpascal", "--target", "wasm32", "--no-mte",
               "--eh" if eh else "--no-eh", "--threads" if threads else "--no-threads",
               *linker_options, f"-FE{directory}", f"-FU{directory}", f"-o{guest.name}", fixture]
    compilation = suite.capture(command, directory, "compile", 30)
    if compilation.get("returncode") != 0:
        return profile, {"compiled": compilation, "status": "compile-failed"}
    data = guest.read_bytes()
    layouts, exports = [], {}
    items = imports.inspect(data, memory_layouts=layouts, memory_limits=True, memory_details=True,
                            defined_function_exports=exports)
    tag_count = tags(data)
    if layouts != [(32, 0, False, 16)] or bool(tag_count) != eh or "_start" not in exports:
        raise ValueError(f"unexpected Pascal guest layout or exception encoding in {profile}")
    owner = None
    if threads:
        memory, = [i for i in items if i["kind"] == 2]
        if (memory["module"], memory["name"], memory["memory"]["shared"], *memory["limits"][1:]) != (
                "env", "memory", True, 512, 512):
            raise ValueError("expected the fixture's fixed shared env.memory")
        if "wasi_thread_start" not in exports or not any(i["module"] == "wasi" and i["name"] == "thread-spawn"
                                                        for i in items):
            raise ValueError("expected compiled WASIp1 thread entry and spawn")
        wat = directory / "owner.wat"
        owner = wat.with_suffix(".wasm")
        wat.write_text(suite.owner_wat(memory))
        subprocess.run(["wat2wasm", "--enable-threads", wat, "-o", owner], check=True)
    elif any(i["kind"] == 2 for i in items):
        raise ValueError("expected private locally defined wasm32 memory")

    expected = "pascal core 42\n" if args.system_only else "pascal rtl alpha beta 9\n"
    if eh:
        expected += "pascal core eh caught\n" if args.system_only else "pascal eh caught\n"
    if threads:
        expected += "pascal thread 42\n"
    policy = {**{i["name"]: [] for i in items if i["module"] == "wasi_snapshot_preview1"}, **suite.PERMISSIONS}
    result = {"compiled": compilation, "wasm_sha256": suite.digest(guest), "memory": layouts, "tags": tag_count,
              "imports": items, "expected_stdout": expected, "engines": {}}
    for engine in ("int", "aot"):
        code_budget = "268435456" if engine == "int" else "268435456:4194304:1048576,relocations=131072"
        case = {"threaded_profiles": {profile: {"code_budget": code_budget}}}
        command = suite.runtime_args(args.vm, engine, target, items, owner, guest, case=case, thread_stack_mib=8,
                                     thread_storage_mib=256, wasi_permissions=policy)
        run = suite.capture(command, directory, engine, args.timeout)
        stdout = (directory / f"{engine}.out").read_text(errors="replace")
        run["stdout"] = stdout
        run["stderr"] = (directory / f"{engine}.err").read_text(errors="replace")
        run["status"] = "pass" if run.get("returncode") == 0 and stdout == expected else "failed"
        result["engines"][engine] = run
        print(f"{profile} {engine} {run['status']}", flush=True)
    result["status"] = "pass" if all(run["status"] == "pass" for run in result["engines"].values()) else "execution-failed"
    return profile, result


def inside(args):
    environment = isolated.verify_offline_namespace()
    releases = json.loads((ROOT / "src/host-tools/releases.json").read_text())
    tool = releases["tools"]["uwvm2-ros"]
    compiler = Path("/sdk/libexec/pascal/ppcrosswasm32")
    host = suite.vm_elf_host(args.vm)
    vm_sha = suite.digest(args.vm)
    if host not in tool["hosts"] or vm_sha != tool["hosts"][host]["sha256"]:
        raise ValueError("VM differs from the SDK release lock")
    if suite.vm_elf_host(compiler) != host:
        raise ValueError("Free Pascal compiler and SDK VM use different Linux host ABIs")
    linker_sha = None
    if args.wasm_ld:
        linker_sha = suite.digest(args.wasm_ld)
        linker_catalog = json.loads((ROOT / f"bin/packages/{host}/wrcc/cc.json").read_text())["packages"]["wasm-ld"]
        if linker_sha != linker_catalog["sha256"] or suite.vm_elf_host(args.wasm_ld) != host:
            raise ValueError("wasm-ld differs from the SDK release lock")
    suite.SHARED_MEMORY_PAGES = 512
    threading = (False,) if args.private or args.system_only else (False, True)
    profiles = [(eh, threads) for threads in threading for eh in (False, True)]
    with ThreadPoolExecutor(max_workers=2) as workers:
        jobs = [workers.submit(run_case, args, *profile) for profile in profiles]
        results = dict(job.result() for job in jobs)
    fixture = "core_smoke.pas" if args.system_only else "rtl_smoke.pas"
    report = {"host": host, "vm": {"commit": tool["commit"], "sha256": vm_sha},
              "compiler_sha256": suite.digest(compiler), "wasm_ld_sha256": linker_sha,
              "fixture": fixture, "fixture_sha256": suite.digest(HERE / fixture),
              "environment": environment, "results": results}
    (Path("/work") / "qualification.json").write_text(json.dumps(report, indent=2) + "\n")
    return int(any(item["status"] != "pass" for item in results.values()))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler", required=True, type=Path)
    parser.add_argument("--rtl", required=True, type=Path)
    parser.add_argument("--vm", required=True, type=Path)
    parser.add_argument("--work", required=True, type=Path)
    parser.add_argument("--private", action="store_true", help="run the single-threaded RTLs")
    parser.add_argument("--system-only", action="store_true", help="run the smaller single-threaded System RTL fixture")
    parser.add_argument("--wasm-ld", type=Path, help="use the matching SDK wasm-ld for single-threaded fixtures")
    parser.add_argument("--timeout", type=int, default=60)
    parser.add_argument("--scope", action="store_true", help=argparse.SUPPRESS)
    parser.add_argument("--inside", action="store_true", help=argparse.SUPPRESS)
    args = parser.parse_args()
    if args.inside:
        return inside(args)
    work = args.work.resolve()
    if ROOT / ".tmp" not in work.parents:
        parser.error("place the work directory within the SDK checkout's .tmp")
    if not args.scope:
        return isolated.scope([sys.executable, "-I", "-B", __file__, *sys.argv[1:], "--scope"])
    work.mkdir(mode=0o700, parents=True)
    repo = Path("/checkout")
    paths = ("src/compilers/pascal", "src/qualification/isolated.py", "src/qualification/cfamily/sysroot_suite.py",
             "src/compilers/cc/policy/imports.py", "src/host-tools/releases.json")
    mounts = [(ROOT / path, repo / path) for path in paths]
    compiler, rtl, vm = (Path(p) for p in ("/sdk/libexec/pascal/ppcrosswasm32", "/sdk/libexec/pascal/units", "/sdk/bin/uwvm2-ros"))
    mounts.extend(((HERE / "wrpascal.py", "/sdk/bin/wrpascal"), (args.compiler, compiler), (args.rtl, rtl), (args.vm, vm)))
    options = ["--private"] if args.private else []
    if args.system_only:
        options += ["--system-only"]
    if args.wasm_ld:
        host = suite.vm_elf_host(args.vm)
        catalog = Path(f"bin/packages/{host}/wrcc/cc.json")
        linker = Path("/sdk/ld/wasm-ld")
        mounts.extend(((ROOT / catalog, repo / catalog), (args.wasm_ld, linker)))
        options.extend(("--wasm-ld", linker))
    command = ["/usr/bin/python3", "-I", "-B", repo / "src/compilers/pascal/qualify.py", "--inside",
               "--compiler", compiler, "--rtl", rtl, "--vm", vm, "--work", "/work", "--timeout", str(args.timeout), *options]
    session = SimpleNamespace(network="offline", vm=None, xmake=None, xmake_data=None, rust=None, command=command)
    return isolated.sandbox(session, work, readonly=mounts, strict_offline=True)


if __name__ == "__main__":
    raise SystemExit(main())
