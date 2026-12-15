"""Review or run one signed, read-only observer produced by robot_state.deployment."""
import argparse
from dataclasses import dataclass
import json
import os
from pathlib import Path
import re
import stat
import subprocess
import sys
import xml.etree.ElementTree as ET

from .state import RobotState, ROUTES
from .alarms import AlarmRelay
from .deployment import sha256, _DENY_ONLY


class DeploymentError(RuntimeError):
    """The requested observation has no valid completion receipt."""


def _receipt_object(items):
    fields = {}
    for key, value in items:
        if key in fields:
            raise DeploymentError(f"duplicate audit field {key!r}")
        fields[key] = value
    return fields


def _digest(value):
    return isinstance(value, str) and re.fullmatch("[0-9a-f]{64}", value) is not None


def _integer(record, name, expected):
    # JSON booleans are not counters, even though True == 1 in Python.
    return type(record.get(name)) is int and record[name] == expected


def _check_startup_denials(warnings, expected):
    """Only accept the exact, independently reviewed list of denied static imports."""
    names = tuple(expected)
    if not isinstance(warnings, list) or len(set(names)) != len(names) or len(warnings) != len(names):
        raise DeploymentError("unexpected or missing deployment warnings")
    remaining = warnings.copy()
    for name in names:
        if name.removesuffix("_wasm64") not in _DENY_ONLY:
            raise DeploymentError("only explicitly denied startup imports may be acknowledged")
        warning = {
            "code": "SEC_WARN_EXPLICIT_DENY_LINKED", "vm": "main",
            "message": (f'"wasi_snapshot_preview1"."{name}" can link; calls are explicitly '
                        f'denied by "wasip1.startup.{name}"'),
        }
        if warning not in remaining:
            raise DeploymentError("deployment warning differs from the reviewed startup denial")
        remaining.remove(warning)


def verify_receipt(record, *, attempt, approval, profile, vm_digest, provider_digest, max_risk,
                   runtime_digest=None, engine=None, expected_startup_denials=()):
    """Check the one-shot evidence. Only trust a protected receipt paired with its own CLI exit."""
    route = RobotState(profile).route
    if (not isinstance(record, dict) or record.get("schema") != "wros-deploy/2"
            or not isinstance(attempt, str) or not re.fullmatch("[0-9a-f]{32}", attempt)
            or record.get("attempt_id") != attempt
            or not _digest(approval) or record.get("approval_sha256") != approval
            or not _digest(vm_digest) or not _digest(provider_digest)):
        raise DeploymentError("missing, stale or mismatched deployment receipt")
    if record.get("status") != "PASS" or record.get("stage") != "complete":
        raise DeploymentError(f"observer failed during {record.get('stage')}: {record.get('error')}")
    limits = record.get("cgroup")
    _check_startup_denials(record.get("security_warnings"), expected_startup_denials)
    if (record.get("dev_shm_present") is not False
            or record.get("run_shm_present") is not False or record.get("anti_ros1_ros2_bypass") is not True
            or not isinstance(limits, dict) or not _integer(limits, "memory_swap_max", 0)
            or type(limits.get("memory_max")) is not int or limits["memory_max"] <= 0):
        raise DeploymentError("observer isolation evidence does not match the deployment")
    if not _digest(record.get("manifest_sha256")) or not _digest(record.get("runtime_sha256")):
        raise DeploymentError("observer receipt lacks valid manifest or runtime digests")
    if runtime_digest is not None and record["runtime_sha256"] != runtime_digest:
        if not _digest(runtime_digest):
            raise DeploymentError("invalid independent runtime digest")
        raise DeploymentError(f"runtime digest mismatch for {attempt}: "
                              f"receipt={record['runtime_sha256']} sdk={runtime_digest}")
    vms, drivers = record.get("vms"), record.get("drivers")
    flags = ("supervised", "require_signed", "deployer_attestation_enforced", "runtime_elf_verified")
    if (record.get("deployment_id") != "observer" or any(record.get(key) is not True for key in flags)
            or type(max_risk) is not int or not 0 <= max_risk <= 10
            or not _integer(record, "max_risk_threshold", max_risk)
            or not _integer(record, "driver_elfs_verified", 1)
            or not _integer(record, "observations_verified", 1) or not isinstance(vms, list) or len(vms) != 1
            or not isinstance(drivers, list) or len(drivers) != 1):
        raise DeploymentError("incomplete signed observer supervision")
    vm, driver = vms[0], drivers[0]
    if (not isinstance(vm, dict) or vm.get("id") != "main" or not _integer(vm, "exit_code", 0)
            or vm.get("engine") not in ("interpreter", "aot") or (engine is not None and vm["engine"] != engine)
            or type(vm.get("max_effective_risk")) is not int or not 0 <= vm["max_effective_risk"] <= max_risk
            or type(vm.get("permissions_count")) is not int or vm["permissions_count"] <= 0
            or vm.get("seccomp_enforced") is not True or not _integer(vm, "unassessed_count", 0)
            or vm.get("wasm_sha256") != vm_digest or not isinstance(driver, dict)
            or driver.get("id") != "observer" or driver.get("vm") != "main"
            or driver.get("sha256") != provider_digest or driver.get("observation_delivered") is not True
            or driver.get("grant") != "driver/joint-state/" + route["key"]):
        raise DeploymentError("VM, driver, site contract or observation does not match approval")
    return record


@dataclass(frozen=True)
class Observer:
    """Local deployment paths and expected site inventory, independent of guest address width."""
    deployer: Path
    bundle: Path
    policy_root: Path
    runtime: Path
    runtime_elf_signer: Path
    elf_verifier: Path
    cosign: Path
    scratch_directory: Path
    cgroup_parent: Path
    driver_root: Path
    profile: str
    hardware_id: str
    site_uid: int
    max_risk: int
    alarm: AlarmRelay | None = None
    expected_startup_denials: tuple[str, ...] = ()

    def _configuration(self):
        if type(self.max_risk) is not int or not 0 <= self.max_risk <= 10:
            raise ValueError("risk must be set by the operator in the range 0..10")
        route = RobotState(self.profile).route
        xml = self.bundle / "deployment.xml"
        document = ET.parse(xml).getroot()
        if (document.tag != "deployment" or document.get("id") != "observer"
                or [item.tag for item in document] != ["vm", "driver"]):
            raise DeploymentError("expected a single observer bundle")
        vm, provider = document
        if self.expected_startup_denials:
            if vm.get("recommendations") != "rights.xml":
                raise DeploymentError("startup denials must be recorded in the reviewed rights.xml")
            recommendations = ET.parse(self.bundle / "rights.xml").getroot()
            denied = [op.get("name") for op in recommendations.findall("wasip1-startup")
                      if op.get("expose") == "deny"]
            expected = self.expected_startup_denials
            if (len(set(expected)) != len(expected) or any(
                    name.removesuffix("_wasm64") not in _DENY_ONLY for name in expected)
                    or len(expected) != len(denied) or set(expected) != set(denied)):
                raise DeploymentError("reviewed startup denials differ from rights.xml")
        attachment = provider.find("attachment")
        if (provider.get("hardware-id") != self.hardware_id or vm.get("robot-state-version") != self.profile
                or attachment is None or attachment.get("robot-state-route") != route["key"]
                or attachment.get("contract-sha256") != route["sha256"]
                or attachment.get("robot-state-peer-uid") != str(self.site_uid)):
            raise DeploymentError("hardware, profile or site UID differs from the expected inventory")
        cmd = [self.deployer, "deploy", xml, "--require-signed", "--max-risk", str(self.max_risk)]
        for key in ("policy_root", "runtime", "runtime_elf_signer", "elf_verifier", "cosign",
                    "scratch_directory", "cgroup_parent", "driver_root"):
            cmd.extend(["--" + key.replace("_", "-"), getattr(self, key)])
        if any(isinstance(path, Path) and not path.is_absolute() for path in cmd):
            raise ValueError("deployment paths must be absolute")
        return cmd, vm.attrib["sha256"], provider.attrib["sha256"], vm.attrib["engine"]

    def review(self):
        """Print the effective grants and approval digest. Never approves or starts the observer."""
        cmd, _, _, _ = self._configuration()
        subprocess.run([*cmd, "--print-approval"], check=True, stdin=subprocess.DEVNULL)

    def observe(self, approval, audit_output, *, deployment_stdout=None):
        """Launch with a separately approved digest. Do not convert review output into consent."""
        if not re.fullmatch("[0-9a-f]{64}", approval) or not audit_output.is_absolute():
            raise ValueError("expected a SHA-256 approval and absolute audit path")
        attempts = []
        inventory = dict(profile=self.profile, hardware_id=self.hardware_id, site_uid=self.site_uid)
        if self.alarm is not None:
            try:
                self.alarm.send("PROBE", **inventory)
            except (OSError, ValueError) as exc:
                raise DeploymentError(f"alarm relay unavailable, observer not started: {exc}") from exc
        try:
            return self._launch(approval, audit_output, attempts, deployment_stdout)
        except (ValueError, OSError, KeyError, ET.ParseError, DeploymentError, KeyboardInterrupt) as exc:
            if self.alarm is not None:
                current = attempts[0] if len(attempts) == 1 else None
                try:
                    event = self.alarm.send("FAIL", **inventory, attempt_id=current,
                                            reason=type(exc).__name__)
                except (OSError, ValueError) as relay_error:
                    raise DeploymentError(f"{exc}; alarm delivery unconfirmed: {relay_error}") from exc
                print("INFO local alarm acknowledged", event, file=sys.stderr, flush=True)
            raise

    def _launch(self, approval, audit_output, attempts, deployment_stdout=None):
        cmd, vm, provider, engine = self._configuration()
        cmd.extend(["--confirm-manifest", "observer=" + approval, "--audit-output", audit_output])
        with subprocess.Popen(cmd, stdin=subprocess.DEVNULL, stdout=deployment_stdout, stderr=subprocess.PIPE) as child:
            try:
                for line in child.stderr:
                    print(line.decode(errors="replace").rstrip("\n"), file=sys.stderr, flush=True)
                    match = re.fullmatch(rb"INFO deployment attempt ([0-9a-f]{32})\n", line)
                    if match:
                        attempts.append(match[1].decode("ascii"))
                status = child.wait()
            except BaseException:
                child.terminate()
                raise
        if status != 0 or len(attempts) != 1:
            raise DeploymentError(f"observer exited with status {status}, attempts {attempts}")
        with os.fdopen(os.open(audit_output, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), "rb") as stream:
            info = os.fstat(stream.fileno())
            if (not stat.S_ISREG(info.st_mode) or info.st_uid != os.geteuid() or info.st_nlink != 1
                    or info.st_mode & 0o077):
                raise DeploymentError("expected a private audit file owned by the deployment operator")
            record = json.load(stream, object_pairs_hook=_receipt_object)
            return verify_receipt(record, attempt=attempts[0], approval=approval, profile=self.profile,
                                  vm_digest=vm, provider_digest=provider, max_risk=self.max_risk,
                                  runtime_digest=sha256(self.runtime), engine=engine,
                                  expected_startup_denials=self.expected_startup_denials)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("deployer", "bundle", "policy-root", "runtime", "runtime-elf-signer", "elf-verifier",
                 "cosign", "scratch-directory", "cgroup-parent", "driver-root"):
        parser.add_argument("--" + name, type=Path, required=True)
    parser.add_argument("--profile", choices=sorted(ROUTES), required=True)
    parser.add_argument("--hardware-id", required=True)
    parser.add_argument("--site-uid", type=int, required=True)
    parser.add_argument("--max-risk", type=int, required=True)
    parser.add_argument("--expect-startup-deny", dest="expected_startup_denials", action="append", default=[],
                        help="acknowledge one reviewed deny-only static import, repeat for each expected warning")
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--review", action="store_true")
    mode.add_argument("--approval", help="operator-approved digest for observer, without observer=")
    parser.add_argument("--audit-output", type=Path)
    parser.add_argument("--alarm-socket", type=Path, help="trusted local Unix SEQPACKET relay")
    parser.add_argument("--alarm-uid", type=int, help="UID of the receiving relay process")
    parser.add_argument("--alarm-timeout-ms", type=int, help="optional site budget for a relay operation")
    options = vars(parser.parse_args())
    options["expected_startup_denials"] = tuple(options["expected_startup_denials"])
    endpoint, uid, budget = (options.pop(key) for key in ("alarm_socket", "alarm_uid", "alarm_timeout_ms"))
    if (endpoint is None) != (uid is None) or (endpoint is None and budget is not None):
        parser.error("--alarm-socket and --alarm-uid must be configured together")
    if endpoint is not None:
        try:
            options["alarm"] = AlarmRelay(endpoint, uid, budget)
        except ValueError as exc:
            parser.error(str(exc))
    review, approval, audit = (options.pop(name) for name in ("review", "approval", "audit_output"))
    if review == bool(audit):
        parser.error("--audit-output must be supplied for execution only")
    site = Observer(**options)
    try:
        if review:
            site.review()
        else:
            result = site.observe(approval, audit)
            print("Verified observation", result["attempt_id"], site.hardware_id, site.profile)
    except (ValueError, OSError, KeyError, ET.ParseError, DeploymentError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"observer: {exc}\n")


if __name__ == "__main__":
    main()
