"""Operate a previously approved, signed, read-only Robot State observer.

Run with Python -I -B -S. Review does not enroll or execute anything. The
service never runs the deployer's approval printer or authorizes a restart
after a failed or indeterminate observation.
"""
import argparse
from contextlib import contextmanager
from dataclasses import dataclass, replace
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import secrets
import select
import signal
import stat
import sys
import threading
import time
import xml.etree.ElementTree as ET

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from robot_state.alarms import AlarmRelay
from robot_state.commission import Observer, DeploymentError, _digest, _receipt_object
from robot_state.deployment import sha256

SCHEMA = "wros-observer-service/1"
ROTATION = "wros-observer-rotation/1"
PATHS = ("deployer", "bundle", "policy_root", "runtime", "runtime_elf_signer",
         "elf_verifier", "cosign", "scratch_directory", "cgroup_parent", "driver_root")
CODE = ("__init__.py", "unattended.py", "commission.py", "alarms.py", "deployment.py",
        "state.py", "full.py", "registry.py", "models.py", "routes.json", "models.json")


def check(condition, reason):
    if not condition:
        raise DeploymentError(reason)


def encode(value):
    return json.dumps(value, sort_keys=True, allow_nan=False, separators=(",", ":")).encode("ascii")


def emit(event, **fields):
    print(encode(dict(event=event, **fields)).decode("ascii"), flush=True)


def absolute(name):
    check(type(name) is str and name.startswith("/") and str(Path(name)) == name
          and not name.startswith("//") and ".." not in Path(name).parts and "\0" not in name,
          "expected a normalized absolute path")
    return Path(name)


def private_read(path):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK | os.O_CLOEXEC)
    with os.fdopen(fd, "rb") as stream:
        st = os.fstat(fd)
        check(stat.S_ISREG(st.st_mode) and st.st_uid == os.geteuid() and st.st_nlink == 1
              and not st.st_mode & 0o077, f"private regular file required: {path}")
        return stream.read()


def positive(value):
    return type(value) is int and value > 0


@dataclass(frozen=True)
class Schedule:
    file: Path
    pin: str
    site: Observer
    state: Path
    approval: str
    manifest: str
    interval_ms: int
    keep: int
    boot: bool
    releases: tuple = ()
    quarantine: Path | None = None


@dataclass(frozen=True)
class Release:
    plan: Schedule
    activate: int
    expire: int
    signer: str


def load_rotation(path, raw, spec):
    """Only admit a finite, independently pinned list of staged releases."""
    check(set(spec) in ({"schema", "releases"}, {"schema", "releases", "recover_read_to"}) and isinstance(spec["releases"], list)
          and len(spec["releases"]) >= 2, "expected at least two reviewed releases")
    releases = []
    for entry in spec["releases"]:
        check(isinstance(entry, dict) and set(entry) ==
              {"plan", "pin", "activate_unix", "expire_unix", "signer_sha256"},
              "unexpected rotation release fields")
        plan = load(absolute(entry["plan"]), allow_rotation=False)
        check(plan.pin == entry["pin"] and _digest(entry["signer_sha256"]), "release pin mismatch")
        active, end = entry["activate_unix"], entry["expire_unix"]
        check(positive(active) and positive(end) and active < end, "invalid release window")
        if releases:
            prior = releases[-1]
            check(prior.activate < active <= prior.expire < end, "unordered or discontinuous release windows")
            # Only the staged release files, trust and digests may change.
            old = releases[0].plan
            check(replace(old.site, runtime=plan.site.runtime, bundle=plan.site.bundle,
                          policy_root=plan.site.policy_root, runtime_elf_signer=plan.site.runtime_elf_signer)
                  == plan.site and (old.state, old.interval_ms, old.keep, old.boot) ==
                  (plan.state, plan.interval_ms, plan.keep, plan.boot), "observer identity or operating policy changed")
        releases.append(Release(plan, active, end, entry["signer_sha256"]))
    for values in ([e.plan.approval for e in releases], [e.signer for e in releases],
                   [e.plan.file for e in releases]):
        check(len(set(values)) == len(releases), "duplicate rotation release")
    pin = hashlib.sha256(encode([ROTATION, str(path), hashlib.sha256(raw).hexdigest()])).hexdigest()
    quarantine = absolute(spec["recover_read_to"]) if "recover_read_to" in spec else None
    first = releases[0].plan
    if quarantine:
        check(first.boot and not any(quarantine.is_relative_to(p) or p.is_relative_to(quarantine)
                                      for p in (first.state, first.site.scratch_directory)),
              "recovery requires approved cold boot and independent quarantine")
    return replace(first, file=path, pin=pin, releases=tuple(releases), quarantine=quarantine)


def select_release(schedule, record, now=None):
    if not schedule.releases:
        return schedule, None
    if now is None:
        now = time.time_ns() // 1_000_000_000
    index = next((i for i in reversed(range(len(schedule.releases)))
                  if schedule.releases[i].activate <= now), None)
    check(index is not None and now < schedule.releases[index].expire, "no current reviewed release")
    last = record.get("generation", 0)
    check(type(last) is int and 0 <= last <= index + 1, "refusing rotation rollback")
    release = schedule.releases[index]
    check(sha256(release.plan.site.runtime_elf_signer) == release.signer, "publisher certificate changed")
    return release.plan, index + 1


def validate_enrollment(schedule):
    if not schedule.releases:
        validate_bundle(schedule)
        return
    for release in schedule.releases:
        check(sha256(release.plan.site.runtime_elf_signer) == release.signer, "publisher certificate changed")
        validate_bundle(release.plan)


def load(path, *, allow_rotation=True):
    raw = private_read(path)
    cfg = json.loads(raw, object_pairs_hook=_receipt_object)
    if allow_rotation and isinstance(cfg, dict) and cfg.get("schema") == ROTATION:
        return load_rotation(path, raw, cfg)
    keys = {"schema", "approval", "manifest_sha256", "state_directory", "interval_ms",
            "retain_successes", "start_on_boot", "alarm_socket", "alarm_uid", "alarm_timeout_ms",
            "profile", "hardware_id", "site_uid", "max_risk", "expected_startup_denials", *PATHS}
    check(isinstance(cfg, dict) and set(cfg) == keys and cfg["schema"] == SCHEMA,
          "unexpected observer service plan fields")
    check(_digest(cfg["approval"]) and _digest(cfg["manifest_sha256"]), "expected reviewed deployment digests")
    check(positive(cfg["interval_ms"]) and cfg["interval_ms"] <= int(threading.TIMEOUT_MAX) * 1000
          and positive(cfg["retain_successes"]) and type(cfg["start_on_boot"]) is bool,
          "explicit polling interval, retention and reboot decision required")
    denials = cfg["expected_startup_denials"]
    check(isinstance(denials, list) and all(type(x) is str for x in denials)
          and len(set(denials)) == len(denials), "invalid startup denials")
    check(type(cfg["profile"]) is str and type(cfg["hardware_id"]) is str and positive(cfg["site_uid"])
          and type(cfg["max_risk"]) is int and 0 <= cfg["max_risk"] <= 10, "invalid observer identity or risk")
    alarm = AlarmRelay(absolute(cfg["alarm_socket"]), cfg["alarm_uid"], cfg["alarm_timeout_ms"])
    site = Observer(**{k: absolute(cfg[k]) for k in PATHS}, profile=cfg["profile"], hardware_id=cfg["hardware_id"],
                    site_uid=cfg["site_uid"], max_risk=cfg["max_risk"], alarm=alarm,
                    expected_startup_denials=tuple(denials))
    sdk = {name: sha256(Path(__file__).with_name(name)) for name in CODE}
    pin = hashlib.sha256(encode([SCHEMA, str(path), hashlib.sha256(raw).hexdigest(), sdk])).hexdigest()
    return Schedule(path, pin, site, absolute(cfg["state_directory"]), cfg["approval"],
                    cfg["manifest_sha256"], cfg["interval_ms"], cfg["retain_successes"], cfg["start_on_boot"])


def validate_bundle(schedule):
    site = schedule.site
    site._configuration()
    manifest = site.bundle / "deployment.xml"
    check(sha256(manifest) == schedule.manifest, "observer manifest changed")
    vm, driver = ET.parse(manifest).getroot()
    check(vm.get("id") == "main" and driver.get("id") == "observer"
          and vm.get("module") == "guest.wasm" and vm.get("recommendations") == "rights.xml"
          and driver.get("file") == "provider" and [e.tag for e in driver] == ["attachment"]
          and driver[0].get("vm") == "main" and driver[0].get("alias") == "joint-state",
          "expected one Robot State observation attachment")
    rights = ET.parse(site.bundle / "rights.xml").getroot()
    grant, = rights.findall("driver-resource")
    check(grant.attrib == dict(alias="joint-state", operation=driver[0].get("robot-state-route"), access="allow")
          and all(e.tag in {"interface", "driver-resource", "wasip1-startup", "wasip1-grant"} for e in rights),
          "expected only reviewed Robot State rights")
    check({e.get("name") for e in rights.findall("interface")} ==
          {"capability.open", "driver.connect", "driver.submit", "driver.result", "driver.disconnect"},
          "unexpected observer interface set")


def disk_directory(path):
    check(path.resolve(strict=True) == path and not any(
        path.is_relative_to(item) for item in ("/tmp", "/dev/shm", "/run/shm")), "use a private disk directory")
    dev = path.stat().st_dev
    device = f"{os.major(dev)}:{os.minor(dev)}"
    kinds = {line.split(" - ", 1)[1].split()[0] for line in Path("/proc/self/mountinfo").read_text().splitlines()
             if line.split()[2] == device}
    check(kinds and not kinds.intersection({"tmpfs", "ramfs", "devtmpfs", "hugetlbfs"}),
          "observer journal requires disk storage")


@contextmanager
def ownership(path, *, inspect_only=False):
    disk_directory(path)
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW | os.O_CLOEXEC)
    try:
        st = os.fstat(fd)
        check(st.st_uid == os.geteuid() and stat.S_IMODE(st.st_mode) == 0o700,
              "journal directory must be private and mode 0700")
        if inspect_only:
            yield fd
            return
        try:
            fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError as exc:
            raise DeploymentError("observer journal is busy") from exc
        yield fd
    finally:
        os.close(fd)


def check_scratch(schedule):
    # A dedicated scratch root belongs to this observer only. Do not
    # mistake an interrupted VM filesystem for a safe empty working area.
    # Never recursively erase it, including during incident resolution.
    with ownership(schedule.site.scratch_directory, inspect_only=True) as scratch:
        check(not os.listdir(scratch), "observer scratch contains unreviewed remnants")


def persist(fd, record):
    """Only publish a complete journal. A crash may leave one private staging file."""
    data = encode({"record": record, "sha256": hashlib.sha256(encode(record)).hexdigest()}) + b"\n"
    name = ".journal.next"
    with os.fdopen(os.open(name, os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW,
                           0o600, dir_fd=fd), "wb") as out:
        out.write(data)
        out.flush()
        os.fsync(out.fileno())
    os.replace(name, "journal.json", src_dir_fd=fd, dst_dir_fd=fd)
    os.fsync(fd)


def read_journal(schedule):
    envelope = json.loads(private_read(schedule.state / "journal.json"), object_pairs_hook=_receipt_object)
    record = envelope["record"]
    check(envelope["sha256"] == hashlib.sha256(encode(record)).hexdigest() and record["schema"] == SCHEMA
          and record["pin"] == schedule.pin, "journal does not match the reviewed plan or SDK")
    check(record["phase"] in ("ready", "pending", "blocked") and
          all(type(record[k]) is int and record[k] >= 0 for k in ("sequence", "passed", "resolved"))
          and record["sequence"] == record["passed"] + record["resolved"] + int(record["phase"] != "ready")
          and len(record["history"]) == min(record["passed"], schedule.keep),
          "inconsistent observer journal")
    if schedule.releases:
        generation = record.get("generation")
        check(type(generation) is int and 0 <= generation <= len(schedule.releases)
              and (generation > 0 or record["passed"] == 0), "missing rotation history")
    return record


def boot_id():
    return Path("/proc/sys/kernel/random/boot_id").read_text().strip()


def summary(record):
    latest = record["history"][-1]["receipt"]["attempt_id"] if record["history"] else None
    return dict(phase=record["phase"], sequence=record["sequence"], passed=record["passed"],
                resolved=record["resolved"], incident=record.get("incident"), last_verified_attempt=latest,
                **({"generation": record["generation"]} if "generation" in record else {}))


def alert(schedule, reason):
    site = schedule.site
    try:
        return site.alarm.send("FAIL", profile=site.profile, hardware_id=site.hardware_id,
                               site_uid=site.site_uid, reason=reason)
    except (ValueError, OSError) as exc:
        print(f"ALARM_UNCONFIRMED {exc}", file=sys.stderr, flush=True)
        return None


class Handoff:
    """Capture acknowledgements for this attempt only."""
    def __init__(self, relay):
        self.relay = relay
        self.acks = {}

    def send(self, event, **fields):
        nonce = self.relay.send(event, **fields)
        self.acks[event] = nonce
        return nonce


def block(schedule, fd, record, reason, relay):
    record.update(phase="blocked", reason=reason)
    if "FAIL" not in relay.acks:
        relay.acks["FAIL"] = alert(schedule, reason)
    record["alarms"] = relay.acks
    persist(fd, record)
    emit("BLOCKED", **summary(record), reason=reason, alarms=relay.acks)


def sample(schedule, fd, record):
    check(record["phase"] == "ready", "unresolved observer incident")
    record.update(phase="pending", incident=secrets.token_hex(16), sequence=record["sequence"] + 1,
                  boot=boot_id(), started_ns=time.time_ns())
    persist(fd, record)
    relay = Handoff(schedule.site.alarm)
    try:
        check(load(schedule.file).pin == schedule.pin, "service plan or SDK changed")
        effective, generation = select_release(schedule, record)
        if generation and generation != record["generation"]:
            # Commit the high-water mark before first use, even on failure.
            record["generation"] = generation
            persist(fd, record)
            emit("ACTIVATING", generation=generation, approval=effective.approval,
                 signer=schedule.releases[generation-1].signer)
        validate_bundle(effective)
        check_scratch(schedule)
        site = replace(effective.site, alarm=relay)
        receipt = site.observe(effective.approval, schedule.state / "latest.json", deployment_stdout=sys.stderr)
        check_scratch(schedule)
        if generation:
            check(time.time_ns() < schedule.releases[generation-1].expire * 1_000_000_000,
                  "release expired before handoff")
        check(receipt["manifest_sha256"] == effective.manifest and "PROBE" in relay.acks
              and all(h["receipt"]["attempt_id"] != receipt["attempt_id"] for h in record["history"]),
              "unexpected manifest, missing alarm probe or duplicate attempt")
    except (DeploymentError, ValueError, TypeError, KeyError, OSError, ET.ParseError) as exc:
        block(schedule, fd, record, type(exc).__name__, relay)
        raise
    history = record["history"][-(schedule.keep - 1):] if schedule.keep > 1 else []
    history.append(dict(sequence=record["sequence"], boot=record["boot"], verified_ns=time.time_ns(),
                        probe=relay.acks["PROBE"], receipt=receipt,
                        **({"generation": generation} if generation else {})))
    record.update(phase="ready", passed=record["passed"] + 1, incident=None, history=history,
                  finished_clock_ns=time.clock_gettime_ns(time.CLOCK_BOOTTIME))
    persist(fd, record)
    emit("VERIFIED", **summary(record), boot=record["boot"], probe=relay.acks["PROBE"])


def recover_read(schedule, fd, record):
    """Reconcile a pre-authorized interrupted read on a different kernel boot.

    Do not repeat an old attempt. Ambiguity, unacknowledged alerts and
    archive errors leave the journal blocked for manual handling.
    """
    path = schedule.state
    raw = private_read(path / "latest.json")
    receipt = json.loads(raw, object_pairs_hook=_receipt_object)
    prior = record.get("generation", 0)
    check(0 < prior <= len(schedule.releases) and isinstance(receipt, dict)
          and receipt.get("schema") == "wros-deploy/2" and receipt.get("status") == "STARTED"
          and receipt.get("stage") == "supervision" and isinstance(receipt.get("attempt_id"), str)
          and re.fullmatch("[a-f0-9]{32}", receipt["attempt_id"])
          and receipt.get("approval_sha256") == schedule.releases[prior - 1].plan.approval
          and record["started_ns"] // 1_000_000 <= receipt["started_unix_ms"] <= time.time_ns() // 1_000_000
          and all(h["receipt"]["attempt_id"] != receipt["attempt_id"] for h in record["history"]),
          "cannot reconcile interrupted observation")
    current, _ = select_release(schedule, record)
    validate_bundle(current)
    check(not any(p.is_dir() for p in current.site.cgroup_parent.iterdir()), "workload group still populated")
    incident = record["incident"]
    check(isinstance(incident, str) and re.fullmatch("[a-f0-9]{32}", incident), "invalid incident")
    archive = schedule.quarantine
    with ownership(archive) as dest, ownership(current.site.scratch_directory) as src:
        names = os.listdir(src)
        check(len(names) == 1 and re.fullmatch("vm-[a-f0-9]{32}", names[0])
              and stat.S_ISDIR(os.stat(names[0], dir_fd=src, follow_symlinks=False).st_mode)
              and os.fstat(src).st_dev == os.fstat(dest).st_dev, "unexpected interrupted workspace")
        # The site must have acknowledged the interruption before proceeding.
        check(record["alarms"].get("FAIL"), "recovery alarm not acknowledged")
        os.mkdir(incident, 0o700, dir_fd=dest)
        os.fsync(dest)
        with ownership(archive / incident) as box:
            for name, data in (("latest.json", raw), ("journal.json", private_read(path / "journal.json"))):
                with os.fdopen(os.open(name, os.O_CREAT | os.O_EXCL | os.O_NOFOLLOW | os.O_WRONLY,
                                       0o600, dir_fd=box), "wb") as out:
                    out.write(data)
                    out.flush()
                    os.fsync(out.fileno())
            os.fsync(box)
            os.rename(names[0], names[0], src_dir_fd=src, dst_dir_fd=box)
            os.fsync(box)
            os.fsync(src)
            check(not os.listdir(src), "unexpected scratch changes")
    record.update(phase="ready", resolved=record["resolved"] + 1,
                  last_resolution=dict(incident=incident, at_ns=time.time_ns(), reason=record.pop("reason"),
                                       alarms=record.pop("alarms"), archived_attempt=receipt["attempt_id"],
                                       previous_boot=record["boot"]), incident=None, boot=boot_id())
    record.pop("finished_clock_ns", None)
    persist(fd, record)
    emit("RECOVERED_READ", **summary(record), archived_attempt=receipt["attempt_id"], archive=incident)


def operate(schedule, fd, action, stop, incident=None):
    path = schedule.state
    if action == "enable":
        check(not os.listdir(fd), "enrollment requires an empty private journal directory")
        validate_enrollment(schedule)
        if schedule.quarantine:
            with ownership(schedule.quarantine) as archive:
                check(os.fstat(archive).st_dev == schedule.site.scratch_directory.stat().st_dev,
                      "scratch and quarantine must be on the same disk")
        check_scratch(schedule)
        record = dict(schema=SCHEMA, phase="ready", pin=schedule.pin, sequence=0, passed=0,
                      resolved=0, history=[], boot=boot_id(), incident=None)
        if schedule.releases:
            record["generation"] = 0
        persist(fd, record)
        emit("ENROLLED", **summary(record))
        return
    record = read_journal(schedule)
    if action == "status":
        try:
            fcntl.flock(fd, fcntl.LOCK_SH | fcntl.LOCK_NB)
            busy = False
        except BlockingIOError:
            busy = True
        incomplete = not busy and any(name in os.listdir(fd) for name in (".journal.next", ".interrupted"))
        last = record["history"][-1] if record["history"] else None
        emit("STATUS", **summary(record), boot=record["boot"], current_boot=boot_id(), writer_active=busy,
             alarms=record.get("alarms"), incomplete_commit=incomplete, reason=record.get("reason"),
             last_verified_unix_ns=last["verified_ns"] if last else None,
             last_verified_boot=last["boot"] if last else None)
        check(not incomplete and (record["phase"] == "ready" or (busy and record["phase"] == "pending")),
              "observer needs review")
        return
    if os.path.lexists(path / ".journal.next"):
        # A previous writer died during a durable transition. Never promote
        # this file or infer success from the deployer's last receipt.
        os.replace(".journal.next", ".interrupted", src_dir_fd=fd, dst_dir_fd=fd)
        os.fsync(fd)
    if os.path.lexists(path / ".interrupted"):
        if record["phase"] == "ready":
            record.update(sequence=record["sequence"] + 1, incident=secrets.token_hex(16), phase="pending")
        elif record["phase"] == "blocked":
            os.unlink(".interrupted", dir_fd=fd)
            os.fsync(fd)
    if record["phase"] == "pending":
        recoverable = (action == "run" and schedule.quarantine and record.get("boot") != boot_id()
                       and not os.path.lexists(path / ".interrupted") and record.get("started_ns"))
        block(schedule, fd, record, "interrupted", Handoff(schedule.site.alarm))
        if not recoverable:
            raise DeploymentError("incomplete observer handoff requires operator review")
        recover_read(schedule, fd, record)
    if action == "resolve":
        check(incident and record["phase"] == "blocked" and incident == record["incident"],
              "supply the current blocked incident after independent review")
        effective, _ = select_release(schedule, record)
        validate_bundle(effective)
        check_scratch(schedule)
        check(not os.path.lexists(path / ".interrupted"), "interruption marker remains")
        record.update(phase="ready", resolved=record["resolved"] + 1,
                      last_resolution=dict(incident=incident, at_ns=time.time_ns(), reason=record.pop("reason"),
                                           alarms=record.pop("alarms")), incident=None, boot=boot_id())
        record.pop("finished_clock_ns", None)
        persist(fd, record)
        emit("RESOLVED", **summary(record))
        return
    check(record["phase"] == "ready", "observer blocked pending operator review")
    check(schedule.boot or record["boot"] == boot_id(), "no cold start authority")
    while not stop.is_set():
        if "finished_clock_ns" in record and record["boot"] == boot_id():
            due = record["finished_clock_ns"] + schedule.interval_ms * 1_000_000
            remaining = (due - time.clock_gettime_ns(time.CLOCK_BOOTTIME)) / 1e9
            if remaining > 0 and stop.wait(remaining):
                break
        if stop.is_set():
            break
        sample(schedule, fd, record)
        if action == "once":
            return
    emit("STOPPED", **summary(record))


class Drain:
    """Wake the main loop on SIGTERM without taking a lock in a signal handler."""
    def __init__(self):
        self.requested = False
        self.reader, self.writer = os.pipe2(os.O_NONBLOCK | os.O_CLOEXEC)

    def request(self, *_):
        self.requested = True
        try:
            os.write(self.writer, b"x")
        except BlockingIOError:
            pass

    def is_set(self):
        return self.requested

    def wait(self, seconds):
        return self.requested or bool(select.select([self.reader], [], [], seconds)[0])

    def close(self):
        os.close(self.reader)
        os.close(self.writer)


@contextmanager
def drain_on_stop(action):
    stop = Drain()
    handlers = {}
    try:
        if action in ("run", "once"):
            for sig in (signal.SIGINT, signal.SIGTERM):
                handlers[sig] = signal.signal(sig, stop.request)
        yield stop
    finally:
        for sig, handler in handlers.items():
            signal.signal(sig, handler)
        stop.close()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("review", "enable", "status", "once", "run", "resolve"))
    parser.add_argument("--plan", required=True)
    parser.add_argument("--pin", help="independently reviewed service pin")
    parser.add_argument("--incident", help="exact incident ID required for manual resolution")
    args = parser.parse_args()
    if (args.action == "resolve") != bool(args.incident) or (args.action == "review") != (args.pin is None):
        parser.error("review takes no pin, other commands require --pin, only resolve takes --incident")
    try:
        args.plan = absolute(args.plan)
        schedule = load(args.plan)
        if args.action == "review":
            validate_enrollment(schedule)
            plan = json.loads(private_read(args.plan))
            check(load(args.plan).pin == schedule.pin, "plan changed during review")
            emit("REVIEW", pin=schedule.pin, plan=plan)
            return
        check(_digest(args.pin) and schedule.pin == args.pin, "operator service pin mismatch")
        with drain_on_stop(args.action) as stop, ownership(schedule.state, inspect_only=args.action == "status") as fd:
            operate(schedule, fd, args.action, stop, args.incident)
    except (DeploymentError, ValueError, TypeError, OSError, KeyError, IndexError, ET.ParseError) as exc:
        parser.exit(1, f"observer service: {exc}\n")


if __name__ == "__main__":
    main()
