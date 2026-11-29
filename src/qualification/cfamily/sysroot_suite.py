#!/usr/bin/env python3
"""Compile library tests with installed WROS frontends and run each Wasm on both u2ros engines."""
import argparse
import hashlib
import itertools
import json
import os
import re
import subprocess
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from dataclasses import dataclass
from functools import cache
from pathlib import Path
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from guest_profile import Profile

HERE = Path(__file__).resolve().parent
PERMISSIONS = {
    "args_get": ["args"], "args_sizes_get": ["args"],
    "environ_get": ["environ"], "environ_sizes_get": ["environ"],
    "poll_oneoff": [],
    "proc_exit": ["proc-exit"],
    "clock_time_get": ["monotonic-clock"],
    "clock_res_get": ["monotonic-resolution"],
    "sched_yield": ["sched-yield"],
    "fd_write": ["stdout.write", "stderr.write"],
    "fd_fdstat_get": ["stdio.metadata"],
    "fd_fdstat_set_flags": [],
    "fd_close": [], "fd_seek": [], "fd_read": [], "fd_pread": [],
    "fd_prestat_get": [], "fd_prestat_dir_name": [], "path_open": [],
}
SHARED_MEMORY_PAGES = 128
MAX_LLVM_IR_INSTRUCTIONS = 4194304
MAX_LLVM_BASIC_BLOCKS = 1048576
DEFAULT_ELF_RELOCATIONS = 65536
RELOCATION_CHARGE_BYTES = 512
ELF_HOSTS = {(2, 62, 0): "linux-x86_64", (1, 3, 0): "linux-i686", (2, 183, 0): "linux-aarch64",
             (1, 40, 0): "linux-arm", (1, 40, 0x200): "linux-arm", (1, 40, 0x400): "linux-armhf"}


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def vm_elf_host(path):
    """Select native code budgets using the VM binary, including the ARM float ABI."""
    with Path(path).open("rb") as stream:
        header = stream.read(64)
    if len(header) < 52 or header[:4] != b"\x7fELF" or header[5:7] != b"\x01\x01":
        raise ValueError(f"expected a little-endian Linux VM executable: {path}")
    machine = int.from_bytes(header[18:20], "little")
    float_abi = int.from_bytes(header[36:40], "little") & 0x600 if machine == 40 else 0
    return ELF_HOSTS.get((header[4], machine, float_abi))


def installed_frontend(root, language, driver):
    """Identify the installed selection. The install process has its own evidence."""
    selection = root / "selection.json"
    record = json.loads(selection.read_bytes())
    name = "bin/" + driver
    sha = digest(root / name)
    if (record["language"] != language or record["platform"] != "generic" or
            record["mode"] not in ("binary", "source") or not re.fullmatch("[0-9a-f]{40}", record["commit"])
            or record["host"] != vm_elf_host(root / name) or sha != record["files"][name]["sha256"]):
        raise ValueError(f"invalid installed {language} frontend or selection: {root}")
    return {**{k: record[k] for k in ("commit", "host", "language", "platform", "mode")},
            "root": str(root), "selection_sha256": digest(selection), "frontend_sha256": sha,
            "imports_reader_sha256": digest(root / "install/imports.py"),
            "artifact_reader_sha256": digest(root / "install/artifacts.py")}


def add_vm_identity_options(parser):
    parser.add_argument("--vm-receipt", type=Path, help="VM build receipt or installed share/host-tools/origins.json")
    parser.add_argument("--vm-target", type=Path, default=HERE.parent.parent.parent / "document/qualification/runtime-qualification.json",
                        help="reviewed matrix pin with vm_commit and vm_tree")


def verified_vm(args):
    """Bind the actual executable to the exact revision selected for this matrix."""
    target = json.loads(args.vm_target.read_bytes())
    receipt = args.vm_receipt or args.vm.parent / "receipt.json"
    if args.vm_receipt is None and not receipt.exists():
        receipt = args.vm.parent.parent / "share/host-tools/origins.json"
    raw = receipt.read_bytes()
    record = json.loads(raw)
    record = record.get("uwvm2-ros", record)
    vm_hash = digest(args.vm)
    if (not all(re.fullmatch("[0-9a-f]{40}", target[field]) for field in ("vm_tree", "vm_commit"))
            or (record.get("commit"), record.get("tree")) != (target["vm_commit"], target["vm_tree"])
            or record.get("vm_sha256", record.get("sha256")) != vm_hash):
        raise ValueError("VM executable or build receipt differs from the accepted matrix revision")
    return {"commit": record["commit"], "tree": record["tree"], "sha256": vm_hash,
            "receipt_sha256": hashlib.sha256(raw).hexdigest()}


@dataclass(frozen=True)
class Target:
    image: str
    profile: "Profile"

    @property
    def name(self):
        return self.profile.identity

    @property
    def bits(self):
        return self.profile.address_bits

    @property
    def threads(self):
        return self.profile.threads

    @property
    def mte(self):
        return self.profile.mte

    @property
    def eh(self):
        return self.profile.exceptions == "eh"

    @property
    def layout(self):
        return self.bits, self.profile.adm_bits, self.mte, 16

    @property
    def plain(self):
        return self.profile.adm_bits == 0 and not self.mte

    def inspect_guest(self, inspect, data):
        layouts, exports = [], {}
        imports = inspect(data, memory_layouts=layouts, memory_limits=True, memory_details=True,
                          defined_memory_exports=exports)
        if layouts != [self.layout]:
            raise ValueError(f"{self.name}: expected memory layout {self.layout}, observed {layouts}")
        if self.threads:
            self.shared_import(imports)
        elif any(item["kind"] == 2 for item in imports) or any(m["shared"] for m in exports.values()):
            raise ValueError(f"{self.name}: expected private, locally defined memory")
        return imports

    def shared_import(self, imports):
        memories = [item for item in imports if item["kind"] == 2]
        if len(memories) != 1:
            raise ValueError(f"{self.name}: expected one imported shared memory")
        memory, = memories
        flags, low, high = memory["limits"]
        detail = memory["memory"]
        expected_flags = (3 | (4 if self.bits == 64 else 0)
                          | (0x10 if self.profile.adm_bits else 0) | (0x20 if self.mte else 0))
        if ((memory["module"], memory["name"], memory["index"]) != ("env", "memory", 0)
                or flags != expected_flags or not 0 < low <= high == SHARED_MEMORY_PAGES
                or detail != dict(width=self.bits, adm_bits=self.profile.adm_bits, tagged=self.mte,
                                  page_shift=16, shared=True, minimum=low, maximum=high)):
            raise ValueError(f"{self.name}: unexpected shared memory import {memory}")
        return memory


def compiler_source():
    return Path(os.environ.get("WROS_QUALIFICATION_CC", HERE.parents[1] / "compilers/cc")).resolve()


@cache
def release_catalog():
    """Read the producer's release plan without importing the toolchain into the runner."""
    cc = compiler_source()
    inventory = subprocess.check_output([sys.executable, "-I", "-B", cc / "rebuild.py", "--list-profiles"])
    sys.path.insert(0, str(cc / "policy"))
    try:
        import guest_profile as policy
    finally:
        sys.path.pop(0)
    if digest(Path(policy.__file__)) != digest(cc / "policy/guest_profile.py"):
        raise ValueError("loaded C-family policy differs from the profile producer")
    images = {layout: name for name, layout in policy.CFAMILY_TARGETS.items()}
    targets = []
    for record in json.loads(inventory):
        profile = policy.Profile.from_receipt(record)
        if profile.to_dict() != record:
            raise ValueError("release profile differs from its producer receipt")
        targets.append(Target(images[profile.address_bits, profile.adm_bits], profile))
    default = policy.Profile.for_target(policy.CFAMILY_DEFAULT)
    layouts = (("wasm32", False), ("wasm64", False), ("wasm64_adm16", False), ("wasm64_adm16", True))
    required = {(image, mte, threads, eh) for (image, mte), threads, eh in
                itertools.product(layouts, (False, True), (False, True))}
    observed = {(t.image, t.mte, t.threads, t.eh) for t in targets if t.profile.wasm_version == "3.0"}
    if len(targets) != len(required) or observed != required or default not in [t.profile for t in targets]:
        raise ValueError("producer must enumerate the 16 distinct Core 3.0 C-family release profiles")
    provenance = {"default": default.identity, "inventory_sha256": hashlib.sha256(inventory).hexdigest(),
                  "producer_sha256": digest(cc / "rebuild.py"), "guest_profile_sha256": digest(Path(policy.__file__))}
    return tuple(targets), provenance


def release_targets():
    return release_catalog()[0]


def release_inputs():
    return release_catalog()[1]


def owner_wat(memory):
    detail = memory["memory"]
    width = "i64 " if detail["width"] == 64 else ""
    shared = " shared" if detail["shared"] else ""
    adm = f' (adm {detail["adm_bits"]})' if detail["adm_bits"] else ""
    tag = " (mte)" if detail["tagged"] else ""
    return f'(module (memory (export "memory") {width}{detail["minimum"]} {detail["maximum"]}{shared}{adm}{tag}))\n'


def owner_command(wrwat, directory, target):
    return [wrwat, directory / "owner.wat", "--target", target.image, "--core", target.profile.wasm_version,
            "--threads", "--mte" if target.mte else "--no-mte", "-o", directory / "owner.wasm"]


def check_owner(inspect, data, memory):
    exports = {}
    layouts = []
    imports = inspect(data, defined_memory_exports=exports, memory_layouts=layouts)
    if imports or len(layouts) != 1 or exports != {"memory": memory["memory"]}:
        raise ValueError("owner must define and export the exact imported memory")


def check_code_budget(code, label, *, interpreter=False):
    fields = code.split(":") if isinstance(code, str) else []
    maxima = (2 * sys.maxsize,) if interpreter else (2 * sys.maxsize, MAX_LLVM_IR_INSTRUCTIONS, MAX_LLVM_BASIC_BLOCKS)
    if not 1 <= len(fields) <= len(maxima):
        raise ValueError(f"{label}: expected a code byte limit" if interpreter else f"{label}: expected CODE[:INSTRUCTIONS[:BLOCKS]]")
    for field, maximum in zip(fields, maxima):
        digits = field.lstrip("0")
        if (not re.fullmatch(r"[0-9]+", digits) or len(digits) > len(str(maximum))
                or int(digits) > maximum):
            raise ValueError(f"{label}: expected a decimal count in 1..{maximum}, got {field!r}")


def thread_code_budget(limits, host, engine):
    return limits.get("code_budget_by_host", {}).get(host, {}).get(engine, limits.get("code_budget", "67108864"))


def validate_thread_budgets(cases):
    threaded = {target.name for target in release_targets() if target.threads}
    for case in cases:
        overrides = case.get("threaded_profiles", {})
        if not isinstance(overrides, dict):
            raise ValueError(f"{case['path']}: threaded_profiles must be a profile map")
        for profile, limits in overrides.items():
            label = f"{case['path']} ({profile})"
            if profile not in threaded or not isinstance(limits, dict) or not limits:
                raise ValueError(f"{label}: invalid threaded profile or empty limits")
            if limits.keys() - {"code_budget", "code_budget_by_host", "aot_stack_mib", "aot_relocations_by_host"}:
                raise ValueError(f"{label}: unknown threaded budget field")
            if "aot_stack_mib" in limits:
                stack = limits["aot_stack_mib"]
                if type(stack) is not int or not 0 < stack * 1024**2 <= 2 * sys.maxsize:
                    raise ValueError(f"{label}: expected a positive finite AOT stack size in MiB")
            if "code_budget" in limits:
                check_code_budget(limits["code_budget"], label)
            if "code_budget_by_host" in limits:
                hosts = limits["code_budget_by_host"]
                if not isinstance(hosts, dict) or not hosts or hosts.keys() - set(ELF_HOSTS.values()):
                    raise ValueError(f"{label}: expected code budgets keyed by Linux VM host")
                for host, engines in hosts.items():
                    if not isinstance(engines, dict) or not engines or engines.keys() - {"int", "aot"}:
                        raise ValueError(f"{label} {host}: expected code budgets keyed by engine")
                    for engine, code in engines.items():
                        check_code_budget(code, f"{label} {host}/{engine}", interpreter=engine == "int")
            if "aot_relocations_by_host" in limits:
                counts = limits["aot_relocations_by_host"]
                if not isinstance(counts, dict) or not counts or counts.keys() - set(ELF_HOSTS.values()):
                    raise ValueError(f"{label}: expected relocation counts keyed by Linux VM host")
                for host, count in counts.items():
                    code_bytes = int(thread_code_budget(limits, host, "aot").split(":")[0].lstrip("0"))
                    maximum = max(DEFAULT_ELF_RELOCATIONS, code_bytes // RELOCATION_CHARGE_BYTES)
                    if type(count) is not int or not 0 < count <= maximum:
                        raise ValueError(f"{label} {host}: expected an AOT relocation count in 1..{maximum}")


def capture(command, directory, name, timeout):
    argv = list(map(str, command))
    output, errors = directory / (name + ".out"), directory / (name + ".err")
    with output.open("wb") as stdout, errors.open("wb") as stderr:
        try:
            proc = subprocess.run(argv, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr, timeout=timeout)
            result = {"returncode": proc.returncode}
        except subprocess.TimeoutExpired:
            result = {"timeout_seconds": timeout}
    return {**result, "argv": argv}


def module_policy(**settings):
    flags = []
    for key, value in settings.items():
        if isinstance(value, bool):
            value = "on" if value else "off"
        flags.extend(("--wasm-policy-global", key, value))
    return flags


def objc_runtime_parameters(target, language):
    """Preview1 imports retained by GNUstep's lock paths. Each returns an i32 errno."""
    if language not in ("objc", "objcpp"):
        return {}
    pointer = f"i{target.bits}"
    suffix = "_wasm64" if target.bits == 64 else ""
    parameters = {"clock_time_get" + suffix: ["i32", "i64", pointer]}
    if target.threads:
        parameters["poll_oneoff" + suffix] = [pointer] * 4
        parameters["sched_yield" + suffix] = []
    return parameters


def runtime_args(vm, engine, target, imports, owner, wasm, *, case=None, thread_stack_mib=1, thread_storage_mib=16,
                 tag_checks=None, llvm_policy="fast-compile", wasi_permissions=None, thread_spawn=True):
    case = case or {}
    cmd = [vm, "--runtime-" + engine, "--runtime-compile-threads", "0", "--debug-fault-action", "exit"]
    cmd += module_policy(**{"parser.baseline": "wasm3", "parser.threads": target.threads,
                           "parser.exceptions": target.eh, "parser.memory64": target.bits == 64,
                           "parser.table64": target.bits == 64, "parser.adm": not target.plain,
                           "parser.memtag": target.mte,
                           "runtime.memtag-checks": target.mte if tag_checks is None else tag_checks})
    if target.mte:
        cmd += ["--runtime-memtag-mode", "sync"]
    if engine == "aot":
        cmd += ["--runtime-llvm-jit-cache-path", "disable"]
        if llvm_policy is not None:
            cmd += module_policy(**{"runtime.llvm.policy": llvm_policy})
    cmd += ["--wasm-set-main-module-name", "main", "--wasip1-single-create", "main",
            "--wasip1-single-enable", "main", "--wasip1-single-hide-host-api", "main",
            "--wasip1-single-noinherit-system-environment", "main"]
    if target.threads and thread_spawn:
        profile = case.get("threaded_profiles", {}).get(target.name, {})
        host = None
        if "code_budget_by_host" in profile or (engine == "aot" and "aot_relocations_by_host" in profile):
            host = vm_elf_host(vm)
        code_budget = thread_code_budget(profile, host, engine)
        thread_stack_mib = case.get("thread_stack_mib", thread_stack_mib)
        thread_storage_mib = case.get("thread_storage_mib", thread_storage_mib)
        if engine == "aot":
            thread_stack_mib = profile.get("aot_stack_mib", thread_stack_mib)
            if "aot_relocations_by_host" in profile:
                count = profile["aot_relocations_by_host"].get(host)
                if count is not None:
                    code_budget += f",relocations={count}"
        cmd += ["--wasi-threads", "4", "16", str(thread_stack_mib * 1024**2), str(thread_storage_mib * 1024**2),
                code_budget, str(SHARED_MEMORY_PAGES * 65536),
                "--wasithread-single-create", "main", "--wasithread-single-enable", "main",
                "--wasithread-single-interface", "main", "thread-spawn", "allow",
                "--wasithread-single-limit", "main", "max-extra-threads", "4",
                "--wasithread-single-limit", "main", "max-spawns", "16"]
    if target.threads:
        cmd += ["--wasm-preload-library", owner, "env"]
    permissions_by_name = PERMISSIONS if wasi_permissions is None else wasi_permissions
    grants = set()
    for item in imports:
        key = item["module"], item["name"]
        if target.threads and key in (("env", "memory"), ("wasi", "thread-spawn")):
            continue
        if key[0] != "wasi_snapshot_preview1":
            raise ValueError(f"unexpected host import {key}")
        name = key[1].removesuffix("_wasm64")
        permissions = permissions_by_name[name]
        if name == "poll_oneoff" and case.get("realtime_sleep"):
            # wasi-libc sleep(1) submits one relative CLOCK_REALTIME timer per call.
            permissions = ["realtime-timer"]
            cmd += ["--wasip1-single-limit", "main", "poll-subscriptions", "1",
                    "--wasip1-single-limit", "main", "poll.total-calls", "4",
                    "--enable-warning", "host_limited_wasip1." + key[1]]
        cmd += ["--wasip1-single-interface", "main", key[1], "allow" if permissions else "deny"]
        grants.update(permissions)
    for grant in sorted(grants):
        cmd += ["--wasip1-single-grant", "main", grant]
    return cmd + ["--run", wasm]


def missing_link_symbol(stderr, symbol):
    diagnostics = [line for line in stderr.splitlines() if re.search(r"\berror:", line, re.I)]
    return (len(diagnostics) == 2
            and re.fullmatch(r"wasm-ld: error: .+\.o: undefined symbol: " + re.escape(symbol), diagnostics[0]) is not None
            and diagnostics[1] == "clang: error: linker command failed with exit code 1 (use -v to see invocation)")


def check_case(args, case, target, inspect):
    path = Path(case["path"])
    posix = case["family"] == "Open POSIX"
    cxx = case.get("language") == "cpp" or case["family"] == "libc++"
    source = (args.compiler_sources if posix and "sdk_case" not in case else HERE) / path
    out = args.work / target.name / case["family"] / path.parent.name / path.name
    out.mkdir(parents=True, exist_ok=True)
    row = {"profile": target.name, "family": case["family"], "source": path.as_posix(),
           "source_sha256": digest(source), "runs": {}}
    wasm = out / "guest.wasm"
    sdk = args.cxx_sdk if cxx else args.cc_sdk
    cmd = [sdk / "bin" / ("wrcc" if cxx else "wrc"), "--target", target.image,
           "--core", "3.0", "--std", "c++20" if cxx else "c17", "-O1",
           "--mte" if target.mte else "--no-mte", "--eh" if target.eh else "--no-eh",
           "--threads" if target.threads else "--no-threads", "--build-receipt"]
    if target.threads:
        cmd += ["--shared-memory-pages", str(SHARED_MEMORY_PAGES)]
    sources = [source]
    if "units" in case:
        project = HERE / "upstream" / case["family"]
        sources.extend(project / unit for unit in case["units"])
        for include in case["includes"]:
            cmd.extend(("-I", project / include))
        defines = list(case.get("defines", []))
        if not target.eh:
            defines.extend(case.get("noeh_defines", []))
        for define in defines:
            cmd.extend(("-D", define))
        inc = None
    elif posix:
        cmd += ["-D", "_POSIX_C_SOURCE=200809L", "-D", "_WASI_EMULATED_SIGNAL",
                "-lwasi-emulated-signal", "-lwasi-emulated-getpid"]
        inc = args.compiler_sources / "wasi-libc/test/open-posix-test-suite/include"
    elif case["family"] == "libc-test":
        inc = HERE / "upstream/libc-test/src/common"
        sources += [inc / name for name in ("print.c", "path.c", "rand.c", "utf8.c")]
        cmd += ["-D", "_GNU_SOURCE"]
    elif cxx:
        if "ADDITIONAL_COMPILE_FLAGS(has-fconstexpr-steps): -fconstexpr-steps=20000000" in source.read_text():
            cmd += ["--constexpr-steps", "20000000"]
        inc = HERE / "upstream/llvm/libcxx/test/support"
    else:
        inc = args.compiler_sources / "llvm-project/compiler-rt/lib/builtins"
    if inc is not None:
        cmd.extend(("-I", inc))
    row["compile"] = capture(cmd + [*sources, "-o", wasm], out, "compile", args.compile_timeout)
    if row["compile"].get("returncode") != 0:
        row["status"] = "compile-timeout" if "timeout_seconds" in row["compile"] else "compile-failed"
        symbol = case.get("unavailable_link_symbol")
        if (symbol and row["compile"].get("returncode") == 1
                and missing_link_symbol((out / "compile.err").read_text(errors="replace"), symbol)):
            row["missing_link_symbol"] = symbol
        return row
    receipt = json.loads((out / "guest.wasm.wros-build.json").read_bytes())
    row["wasm_sha256"] = digest(wasm)
    if (row["wasm_sha256"] != receipt["artifact_sha256"] or receipt["profile"] != target.profile.to_dict()
            or receipt["language"] != ("cpp" if cxx else "c")):
        raise ValueError("compiler receipt artifact, language or sysroot profile mismatch")
    row["sysroot_sha256"] = receipt["sysroot_sha256"]
    row["compiler_sha256"] = receipt["compiler_sha256"]
    row["decode"] = capture([args.decoder, wasm], out, "decode", args.compile_timeout)
    if row["decode"].get("returncode") != 0:
        row["status"] = "decode-failed"
        return row
    header = (out / "decode.out").read_text().splitlines()[0]
    counts = dict((k, int(v)) for k, v in re.findall(r" (memtag_total|threads_total|shared_memories|thread_spawn_imports|eh_total|tags)=(\d+)", header))
    row["opcodes"] = counts
    try:
        imports = target.inspect_guest(inspect, wasm.read_bytes())
    except ValueError as error:
        row.update(status="feature-mismatch", error=str(error))
        return row
    row["imports"] = imports
    if case.get("realtime_sleep"):
        poll_name = "poll_oneoff_wasm64" if target.bits == 64 else "poll_oneoff"
        if not any(i["module"] == "wasi_snapshot_preview1" and i["name"] == poll_name for i in imports):
            row["status"] = "missing-required-import"
            return row
    if (len(counts) != 6 or (not target.mte and counts["memtag_total"])
            or (not target.eh and (counts["eh_total"] or counts["tags"]))
            or (not target.threads and (counts["threads_total"] or counts["shared_memories"] or counts["thread_spawn_imports"]))
            or (target.threads and counts["shared_memories"] != 1)):
        row["status"] = "feature-mismatch"
        return row
    owner = None
    if target.threads:
        memory = target.shared_import(imports)
        owner = out / "owner.wasm"
        (out / "owner.wat").write_text(owner_wat(memory))
        build = capture(owner_command(args.wrwat, out, target), out, "owner", args.compile_timeout)
        row["memory_owner"] = build
        if build.get("returncode") != 0:
            row["status"] = "owner-timeout" if "timeout_seconds" in build else "owner-failed"
            return row
        check_owner(inspect, owner.read_bytes(), memory)
        build["sha256"] = digest(owner)
    row["status"] = "linked"
    for engine in ("int", "aot"):
        argv = runtime_args(args.vm, engine, target, imports, owner, wasm, case=case)
        run = capture(argv, out, engine, args.run_timeout)
        status = run.get("returncode")
        stdout = (out / (engine + ".out")).read_bytes()
        output = stdout.decode(errors="replace")
        if case.get("realtime_sleep"):
            stderr = (out / (engine + ".err")).read_text(errors="replace")
            diagnostic = re.search(r"\[(host_(?:denied|limited)_wasip1\.poll_oneoff(?:_wasm64)?)\]", stderr)
            if diagnostic:
                run["poll_policy_diagnostic"] = diagnostic[1]
        if "timeout_seconds" in run:
            verdict = "timeout"
        elif (target.threads and status == 126 and re.search(
                r"^uwvm: \[error\] WASI Threads [^\n]* exceeded a preparation resource limit \(per-child-storage=",
                (out / (engine + ".err")).read_text(errors="replace"), re.M)):
            verdict = "runtime-budget-rejected"
        elif status == 0 and "poll_policy_diagnostic" in run:
            verdict = "poll-policy-rejected"
        elif status == 0 and "pass_stdout_line" in case and case["pass_stdout_line"] not in output.splitlines():
            verdict = "output-mismatch"
        elif status == 0 and "expected_stdout" in case:
            expected = HERE / "upstream" / case["family"] / case["expected_stdout"]
            verdict = "pass" if stdout == expected.read_bytes() else "output-mismatch"
        elif status == 0 and "upstream_skip_stdout" in case:
            verdict = "upstream-skip" if stdout == case["upstream_skip_stdout"].encode() else "output-mismatch"
        elif "units" not in case and ((status == 0 and re.search(r"\bskipped\b", output, re.I))
                                      or (posix and status in (4, 5))):
            verdict = "upstream-skip"
        elif posix and status == 2:
            verdict = "upstream-unresolved"
        else:
            verdict = "pass" if status == 0 else "failed"
        row["runs"][engine] = {**run, "status": verdict}
    return row


def qualification_outcome(case, row):
    if row["status"] == "compile-failed" and "missing_link_symbol" in row:
        return "dependency-unavailable"
    if row["status"] != "linked" or row["runs"].keys() != {"int", "aot"}:
        return "failed"
    if "upstream_skip_stdout" in case and all(run["status"] == "upstream-skip" and run.get("returncode") == 0
                                              for run in row["runs"].values()):
        return "upstream-skip"
    if all(run["status"] == "pass" for run in row["runs"].values()):
        return "pass"
    return "failed"


def main():
    p = argparse.ArgumentParser(description=__doc__)
    for name in ("cc-sdk", "cxx-sdk", "compiler-sources", "vm", "wrwat", "decoder", "work"):
        p.add_argument("--" + name, required=True, type=lambda s: Path(s).resolve())
    p.add_argument("--suite", choices=("sysroot", "external"), default="sysroot")
    profiles = release_targets()
    p.add_argument("--case", action="append", metavar="SOURCE", help="select an exact manifest path (repeatable)")
    p.add_argument("--profile", action="append", choices=[t.name for t in profiles], help="select a profile (repeatable)")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--compile-timeout", type=int, default=180)
    p.add_argument("--run-timeout", type=int, default=180)
    add_vm_identity_options(p)
    args = p.parse_args()
    if min(args.jobs, args.compile_timeout, args.run_timeout) < 1:
        p.error("jobs and timeouts must be positive")
    vm = verified_vm(args)
    if args.work.exists() and any(args.work.iterdir()):
        p.error("choose an empty results directory to preserve previous evidence")
    manifest_file = HERE / ("external-libraries.json" if args.suite == "external" else "cases.json")
    manifest = json.loads(manifest_file.read_bytes())
    unknown = set(args.case or ()) - {c["path"] for c in manifest["cases"]}
    if unknown:
        p.error("unknown manifest path: " + ", ".join(sorted(unknown)))
    cases = [c for c in manifest["cases"] if not args.case or c["path"] in args.case]
    targets = [t for t in profiles if not args.profile or t.name in args.profile]
    entries = [(c, t) for c in cases for t in targets if t.threads or c["family"] != "Open POSIX"]
    if not entries:
        p.error("no selected case applies to the selected profiles")
    args.work.mkdir(parents=True, exist_ok=True)
    validate_thread_budgets(manifest["cases"])
    if args.suite == "external":
        upstream_hashes = {name: repo["git_blobs"] for name, repo in manifest["upstreams"].items()}
    else:
        upstream_hashes = {"llvm": manifest["llvm_git_blobs"], "libc-test": manifest["libc_test_git_blobs"]}
    for project, hashes in upstream_hashes.items():
        for rel, expected in hashes.items():
            data = (HERE / "upstream" / project / rel).read_bytes()
            if hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest() != expected:
                raise ValueError(f"upstream source digest mismatch: {rel}")
    sys.path.insert(0, str(args.cc_sdk / "install"))
    from imports import inspect
    meta = {"vm": vm, "release_profiles": release_inputs(), "vm_sha256": vm["sha256"], "decoder_sha256": digest(args.decoder), "wrwat_sha256": digest(args.wrwat),
            "cc_sha256": digest(args.cc_sdk / "bin/wrc"), "cxx_sha256": digest(args.cxx_sdk / "bin/wrcc"),
            "runner_sha256": digest(Path(__file__)), "manifest_sha256": digest(manifest_file),
            "upstreams": manifest["upstreams"], "planned_builds": len(entries), "distinct_sources": len({c["path"] for c, t in entries})}
    if args.case or args.profile:
        meta["selection"] = {"sources": sorted({c["path"] for c, t in entries}), "profiles": sorted({t.name for c, t in entries})}
    (args.work / "inputs.json").write_text(json.dumps(meta, indent=2) + "\n")
    builds, runs, outcomes = Counter(), Counter(), Counter()
    with (args.work / "results.jsonl").open("x") as log, ThreadPoolExecutor(max_workers=args.jobs) as pool:
        tasks = {pool.submit(check_case, args, c, t, inspect): (c, t) for c, t in entries}
        for index, task in enumerate(as_completed(tasks), 1):
            case, target = tasks[task]
            try:
                row = task.result()
            except Exception as exc:
                row = {"profile": target.name, "family": case["family"], "source": case["path"],
                       "status": "harness-error", "error": repr(exc), "runs": {}}
            if "sdk_case" in case:
                row["sdk_case"] = case["sdk_case"]
            row["vm"] = vm
            row["qualification"] = qualification_outcome(case, row)
            outcomes[row["qualification"]] += 1
            print(json.dumps(row, separators=(",", ":")), file=log, flush=True)
            builds[row["status"]] += 1
            runs.update(r["status"] for r in row["runs"].values())
            if index % 100 == 0:
                print(index, len(entries), dict(builds), dict(runs), flush=True)
    exit_code = 0
    if outcomes["failed"]:
        exit_code = 1
    elif outcomes["pass"] != len(entries):
        exit_code = 77
    summary = {**meta, "builds": dict(builds), "executions": dict(runs),
               "qualification": dict(outcomes), "exit_code": exit_code}
    (args.work / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary), flush=True)
    return exit_code


if __name__ == "__main__":
    sys.exit(main())
