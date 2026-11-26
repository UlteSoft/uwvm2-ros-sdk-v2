"""Launch the same SDK module on engines with compatible host and guest ABIs."""
from pathlib import Path
import re
import shutil
from types import SimpleNamespace

from sysroot_suite import capture, digest, runtime_args, vm_elf_host
from wasmtime_reference import adapter
from workloads import require

NATIVE_WASMTIME = {"linux-x86_64": "x86_64-unknown-linux-gnu", "linux-aarch64": "aarch64-unknown-linux-gnu"}
WASMTIME = ("wasmtime-host", "wasmtime-cli")
# The x86_64 static C API executable in the published C++ execution receipt
# predates the explicit backend marker. Its exact binary has native Cranelift provenance.
PUBLISHED_X86_CAPI = "bc2bf09adb4ed875e3f887c9be63e1033440b35153f54169472d19cbe2257dd5"
# This reviewed i686 C API build explicitly selected pulley32 in its engine configuration.
I686_PULLEY_CAPI = "4ca3401055f0fa91fff8a4db447988a660a6ad653db1e122800cc7c273cd7a53"


def references(args, directory, targets):
    tools = {}
    for name in WASMTIME:
        if not any(t.plain and (name == "wasmtime-host" or (t.bits == 32 and not t.threads)) for t in targets):
            continue
        option = getattr(args, name.replace("-", "_"))
        default = "qualification-host" if name == "wasmtime-host" else "wasmtime"
        path = option or shutil.which(default)
        info = tools[name] = {"native_cranelift_target": NATIVE_WASMTIME.get(args.host)}
        if path is None:
            info["reason"] = f"supply --{name} or install {default} on PATH"
            continue
        path = Path(path).resolve()
        info["path"] = str(path)
        try:
            info.update(elf_host=vm_elf_host(path), sha256=digest(path))
            if info["elf_host"] != args.host:
                info["reason"] = f"reference ELF is {info['elf_host']}, selected VM ELF is {args.host}"
                continue
            if name == "wasmtime-host" and args.host == "linux-i686" and info["sha256"] == I686_PULLEY_CAPI:
                info["verified_target"] = "pulley32"
            if name == "wasmtime-cli":
                info["probe"] = capture([*getattr(args, "exec_prefix", ()), path, "--version"],
                                        directory, name + "-version", args.run_timeout)
                info["version"] = (directory / (name + "-version.out")).read_text(errors="replace").strip()
                if (info["probe"].get("returncode") != 0 or not
                        re.fullmatch(r"wasmtime 42\.0\.1 \(6844a83b5[0-9a-f]* [\d-]+\)", info["version"])):
                    info["reason"] = "stock Wasmtime differs from the pinned 42.0.1 release"
        except (ValueError, OSError) as error:
            info["reason"] = str(error)
    return tools


def capability(args, name, target, imports):
    """Return a receipt when this reference cannot execute this guest."""
    require(target.plain and name in WASMTIME, "Wasmtime reference routing requires plain memory")
    if name == "wasmtime-cli":
        if target.bits == 64:
            return {"status": "unsupported", "reason": "stock WASIp1 lacks the SDK's _wasm64 imports",
                    "imports": [i["name"] for i in imports if i["name"].endswith("_wasm64")]}
        if target.threads:
            return {"status": "unsupported", "reason": "stock WASIp1 does not supply the guest's shared env.memory owner"}
    if name == "wasmtime-host" and any(i["module"] == "wasi" and i["name"] == "thread-spawn" for i in imports):
        return {"status": "unsupported", "reason": "the C API adapter has no wasi.thread-spawn binding"}
    if target.threads and args.references[name].get("verified_target") == "pulley32":
        return {"status": "unsupported", "reason": "the pinned Pulley32 adapter lacks the wasm_threads configuration for shared env.memory"}
    if "reason" in args.references[name]:
        return {"status": "unavailable", "reason": args.references[name]["reason"]}
    return None


def wros_args(args, name, target, simd, imports, owner, guest, *, bulk_memory=True):
    engine = name.removesuffix("-disabled")
    require(engine in ("int", "aot"), f"unknown WROS engine: {name}")
    checked = name == engine
    argv = runtime_args(args.vm, engine, target, imports, owner, guest, thread_stack_mib=8, thread_storage_mib=64,
                        tag_checks=target.mte and checked,
                        llvm_policy=None if args.aot_policy == "vm-default" else args.aot_policy)
    flags = ["--log-color", "disable"]
    if not simd:
        flags += ["--wasm-policy-global", "parser.simd", "off", "--wasm-policy-global", "parser.relaxed-simd", "off"]
    if not bulk_memory:
        flags += ["--wasm-policy-global", "parser.bulk-memory", "off"]
    if target.mte:
        flags += ["--wasm-policy-global", "runtime.memtag-backend", "software", "--runtime-memtag-action", "crash"]
    argv[argv.index("--run"):argv.index("--run")] = flags
    return argv


def wasi_policy(argv):
    policy = []
    for i, token in enumerate(argv):
        if token == "--wasip1-single-interface":
            policy.append(f"{argv[i + 3]}={argv[i + 2]}")
        elif token == "--wasip1-single-grant":
            policy.append("grant=" + argv[i + 2])
    if "grant=args" in policy:
        policy.append("guest-argv0=" + str(argv[-1]))
    return policy


def external_command(args, name, target, simd, guest):
    tool = args.references[name]
    require(name == "wasmtime-cli" and target.plain and target.bits == 32 and not target.threads,
            "stock Wasmtime CLI requires a private plain wasm32 workload")
    # The explicit compilation target prevents a Pulley run from being credited as native Cranelift.
    return [tool["path"], "run", "--target", NATIVE_WASMTIME.get(args.host, "pulley32"), "-C", "compiler=cranelift",
            "-C", "parallel-compilation=n", "-O", "opt-level=2", "-W", "memory64=n", "-W", "threads=n",
            "-W", "exceptions=" + ("y" if target.eh else "n"), "-W", "simd=" + ("y" if simd else "n"),
            "-W", "relaxed-simd=" + ("y" if simd else "n"), guest]


def limitation(name, stderr):
    # Only recognized capability diagnostics qualify as unavailable. Traps, wrong results,
    # timeouts and unrelated compilation errors are failures with their original captures.
    patterns = {
        "wasmtime-cli": r"unknown import:?[^\n]+|target '[^']+' is not supported|Support for this target is disabled",
        "wasmtime-host": (r"error (?:native Cranelift target|execution-matrix compilation target) unavailable|"
                          r"error (?:unexpected import|unsupported WASIp1 import|only the denied profile is implemented for) [^\n]+"),
    }
    result = re.search(patterns.get(name, r"(?!)"), stderr, re.I)
    if result:
        reason = result.group()
        status = "unsupported" if re.search(r"import|denied profile", reason, re.I) else "unavailable"
        return {"status": status, "reason": reason}
    return None


def observation(args, row, name, target, simd, guest, owner, directory, *, timed=False):
    directory.mkdir(parents=True)
    receipt = {"directory": str(directory.relative_to(args.work)), "engine": name}
    try:
        receipt["wasm_sha256"] = digest(guest)
        require(receipt["wasm_sha256"] == row["wasm_sha256"], "guest changed between executions")
        if owner:
            receipt["owner_sha256"] = digest(owner)
            require(receipt["owner_sha256"] == row["owner_sha256"], "shared owner changed between executions")
        policy_argv = wros_args(args, "aot" if name in WASMTIME else name, target, simd, row["imports"], owner, guest,
                                bulk_memory=row.get("vm_bulk_memory", {}).get("enabled", True))
        prefix = getattr(args, "exec_prefix", ())
        if name == "wasmtime-host":
            options = SimpleNamespace(host=args.references[name]["path"], timeout=args.run_timeout, prefix=prefix)
            proc = adapter.run_host(options, target, guest, owner, wasi_policy(policy_argv), directory)
            receipt.update(proc)
            stdout, stderr = directory / "stdout", directory / "stderr"
            report = directory / "host.log"
            detail = report.read_text(errors="replace") if report.is_file() else ""
            code = proc.get("guest_exit_code") if proc.get("host_returncode") == 0 else None
            # Once _start has begun even an adapter error represents an execution failure.
            unsupported = limitation(name, detail) if not proc["start_invoked"] else None
            if target.threads and not proc["start_invoked"] and "timeout_seconds" not in proc:
                diagnostic = "the wasm_threads feature is not supported on this compiler configuration"
                if diagnostic in stderr.read_text(errors="replace"):
                    unsupported = {"status": "unsupported", "reason": diagnostic}
        else:
            argv = external_command(args, name, target, simd, guest) if name == "wasmtime-cli" else policy_argv
            proc = capture([*prefix, *argv], directory, "process", args.run_timeout)
            receipt.update(proc)
            stdout, stderr = directory / "process.out", directory / "process.err"
            detail = stderr.read_text(errors="replace")
            code = proc.get("returncode")
            unsupported = limitation(name, detail) if code is not None and code > 0 else None
        receipt.update(stdout_sha256=digest(stdout), stderr_sha256=digest(stderr))
        if code != 0:
            if unsupported:
                return {**receipt, **unsupported}
            return {**receipt, "status": "failed", "reason": "timeout, trap, nonzero exit or setup failure",
                    "diagnostic": detail[-1500:]}
        expected = row["expected"]
        lead = args.workloads[row["language"]].preamble
        label = "{language} workload={workload}".format(**expected)
        pattern = rb"mte=(\d+)\n" + re.escape((lead + label).encode()) + rb" items=(\d+) checksum=([0-9a-f]{16})"
        if args.measure:
            pattern += rb" ns=([1-9]\d*)"
        match = re.fullmatch(pattern + rb"\n", stdout.read_bytes())
        require(match is not None, "guest stdout differs from the workload output protocol")
        tag, items, checksum = int(match[1]), int(match[2]), match[3].decode("ascii")
        receipt.update(tag=tag, items=items, checksum=checksum)
        require(items == expected["items"] and checksum == expected["checksum"],
                f"guest items={items} checksum={checksum} differs from the independent oracle")
        require(0 <= tag < 16 and bool(tag) == target.mte, "guest witness differs from the declared memory's tag storage")
        if name == "wasmtime-host":
            marker = f"execution-matrix native-cranelift {NATIVE_WASMTIME.get(args.host)}"
            receipt["native_backend_verified"] = (
                (args.host in NATIVE_WASMTIME and marker in stderr.read_text(errors="replace").splitlines()) or
                (args.host == "linux-x86_64" and args.references[name]["sha256"] == PUBLISHED_X86_CAPI))
        elif name == "wasmtime-cli":
            receipt["native_backend_verified"] = args.host in NATIVE_WASMTIME
        if name in WASMTIME:
            if receipt["native_backend_verified"]:
                receipt["backend"] = {"compiler": "Cranelift", "target": NATIVE_WASMTIME[args.host]}
            elif (args.references[name].get("verified_target") == "pulley32" or name == "wasmtime-cli" or
                  (args.host in ("linux-i686", "linux-arm", "linux-armhf") and
                   "execution-matrix pulley pulley32" in stderr.read_text(errors="replace").splitlines())):
                receipt["backend"] = {"compiler": "Pulley", "target": "pulley32"}
        if timed:
            ns = int(match[4])
            if name == "wasmtime-host":
                clocks = re.findall(r"^clock_monotonic_ns (\d+)$", detail, re.M)
                require(any(int(end) - int(start) == ns for start, end in zip(clocks, clocks[1:])),
                        "C API host clock log differs from guest duration")
            receipt["guest_ns"] = ns
        return {**receipt, "status": "pass"}
    except (OSError, ValueError, KeyError) as error:
        return {**receipt, "status": "failed", "reason": str(error)}
