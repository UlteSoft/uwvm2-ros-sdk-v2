"""Journal and operator controls. The QEMU tests use the real CLI and real ELF files."""
import configparser
from contextlib import redirect_stdout
import io
import json
import os
from pathlib import Path
import shlex
import subprocess
import sys
import tempfile
import threading
import unittest
from unittest.mock import patch

from robot_state import unattended as service
from robot_state.deployment import write


class UnattendedTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        root = Path(temp.name)
        self.file = root / "service.json"
        self.state = root / "state"
        self.state.mkdir(mode=0o700)
        bundle = root / "test"
        bundle.mkdir()
        for name in ("guest.wasm", "provider"):
            (bundle / name).write_bytes(b"not an executable")
        profile = "tesla-optimus-site-full@1.0.0"
        write(bundle, profile, hardware_id="station-2", vm_uid=10011, driver_uid=10012, site_uid=10013,
              vm_memory_bytes=256 << 20, vm_pids=32, vm_cpu_micros=95000, driver_memory_bytes=192 << 20,
              driver_pids=16, driver_cpu_micros=70000, wire_codec=False, steady_clock=False)
        self.scratch = root / "scratch"
        self.scratch.mkdir(mode=0o700)
        self.config = dict.fromkeys(service.PATHS, str(bundle))
        self.config.update(scratch_directory=str(self.scratch), schema=service.SCHEMA, hardware_id="station-2", site_uid=10013, profile=profile,
                           max_risk=6, alarm_socket=str(root / "relay"), alarm_uid=10014, alarm_timeout_ms=None,
                           state_directory=str(self.state), interval_ms=20, retain_successes=2,
                           start_on_boot=False, expected_startup_denials=[], approval="a" * 64,
                           manifest_sha256=service.sha256(bundle / "deployment.xml"))
        self.save()
        self.schedule = service.load(self.file)
        self.stop = threading.Event()

    def save(self, **change):
        self.file.write_text(json.dumps(self.config | change))
        self.file.chmod(0o600)

    def run_action(self, action, incident=None):
        with service.ownership(self.state) as fd, redirect_stdout(io.StringIO()):
            service.operate(self.schedule, fd, action, self.stop, incident)

    def test_template_matches_cli_and_requires_site_approval(self):
        examples = Path(service.__file__).parent / "examples/unattended"
        template = json.loads((examples / "observer.json").read_bytes())
        self.assertEqual(template.keys(), self.config.keys())
        self.assertIsNone(template["alarm_timeout_ms"])
        self.assertIs(template["start_on_boot"], False)
        self.save(**template)
        with self.assertRaisesRegex(service.DeploymentError, "reviewed deployment digests"):
            service.load(self.file)
        unit = configparser.ConfigParser(interpolation=None)
        unit.read(examples / "wros-observer.service")
        cfg = unit["Service"]
        self.assertEqual(cfg["Restart"], "no")
        self.assertEqual(cfg["StandardInput"], "null")
        self.assertEqual(cfg["UMask"], "0077")
        self.assertEqual(cfg["KillMode"], "mixed")
        self.assertEqual(cfg["TimeoutStartSec"], "infinity")
        self.assertEqual(cfg["TimeoutStopSec"], "infinity")
        self.assertEqual(cfg["EnvironmentFile"], "/etc/wros/observer.pin")
        argv = shlex.split(cfg["ExecStart"])
        self.assertEqual(argv, ["/usr/bin/python3", "-IBS", "/opt/wros/sdk/platform/robot_state/unattended.py",
                                "run", "--plan", "/etc/wros/observer.json", "--pin", "$WROS_OBSERVER_PIN"])
        self.save()
        argv[0], argv[2], argv[5] = sys.executable, service.__file__, str(self.file)
        run = dict(stdin=subprocess.DEVNULL, capture_output=True, text=True)
        result = subprocess.run(argv[:3] + ["review"] + argv[4:6], check=True, **run)
        self.assertEqual(json.loads(result.stdout)["pin"], self.schedule.pin)
        self.assertEqual(list(self.state.iterdir()), [])
        argv[-1] = "0" * 64
        rejected = subprocess.run(argv, **run)
        self.assertNotEqual(rejected.returncode, 0)
        self.assertIn("operator service pin mismatch", rejected.stderr)
        self.assertEqual(list(self.state.iterdir()), [])

    def test_explicit_schedule_fields(self):
        for invalid in (dict(interval_ms=0), dict(interval_ms=True), dict(retain_successes=0),
                        dict(start_on_boot=1), dict(ignore_errors=True), dict(alarm_uid=False),
                        dict(approval="observer=" + "1"*64), dict(state_directory="../state")):
            self.save(**invalid)
            with self.subTest(invalid), self.assertRaises((ValueError, service.DeploymentError)):
                service.load(self.file)
        self.save(interval_ms=19)
        self.assertNotEqual(service.load(self.file).pin, self.schedule.pin)
        self.file.write_text('{"schema":1,"schema":2}')
        with self.assertRaisesRegex(service.DeploymentError, "duplicate"):
            service.load(self.file)

    def test_private_file_and_directory(self):
        self.file.chmod(0o644)
        with self.assertRaisesRegex(service.DeploymentError, "private"):
            service.load(self.file)
        self.state.chmod(0o750)
        with self.assertRaisesRegex(service.DeploymentError, "0700"):
            self.run_action("enable")

    def test_only_one_owner(self):
        with service.ownership(self.state):
            with self.assertRaisesRegex(service.DeploymentError, "busy"):
                self.run_action("enable")
        self.run_action("enable")
        with self.assertRaisesRegex(service.DeploymentError, "empty"):
            self.run_action("enable")

    def test_no_unapproved_boot(self):
        self.run_action("enable")
        with patch.object(service, "boot_id", return_value="another-boot"), patch.object(service, "sample") as sample:
            with self.assertRaisesRegex(service.DeploymentError, "cold start"):
                self.run_action("run")
            sample.assert_not_called()

    def test_reject_corrupt_or_missing_journal(self):
        with self.assertRaises(FileNotFoundError):
            self.run_action("run")
        self.run_action("enable")
        path = self.state / "journal.json"
        path.write_text(path.read_text().replace('"phase":"ready"', '"phase":"blocked"'))
        with self.assertRaisesRegex(service.DeploymentError, "does not match"):
            self.run_action("run")

    def test_interrupted_commit_never_promoted(self):
        self.run_action("enable")
        (self.state / ".journal.next").write_text('{"phase":"ready"}')
        with patch.object(service, "alert", return_value="mock-ack"), patch.object(service, "sample") as sample:
            with self.assertRaisesRegex(service.DeploymentError, "incomplete"):
                self.run_action("once")
            current = service.read_journal(self.schedule)
            self.assertEqual((current["phase"], current["passed"]), ("blocked", 0))
            with self.assertRaisesRegex(service.DeploymentError, "incident"):
                self.run_action("resolve", "stale")
            self.run_action("resolve", current["incident"])
            sample.assert_not_called()
        self.assertEqual(service.read_journal(self.schedule)["resolved"], 1)

    def test_cannot_pass_with_different_plan(self):
        self.run_action("enable")
        self.save(max_risk=7)
        with patch.object(service, "alert", return_value="mock-ack"), patch.object(service.Observer, "observe") as call:
            with self.assertRaisesRegex(service.DeploymentError, "plan or SDK changed"):
                self.run_action("once")
            call.assert_not_called()
        self.assertEqual(service.read_journal(self.schedule)["phase"], "blocked")

    def test_failed_persistence_prevents_start(self):
        self.run_action("enable")
        with patch.object(service.os, "fsync", side_effect=OSError("storage unavailable")), \
                patch.object(service.Observer, "observe") as call:
            with self.assertRaisesRegex(OSError, "storage unavailable"):
                self.run_action("once")
            call.assert_not_called()
        self.assertTrue((self.state / ".journal.next").exists())
        with patch.object(service, "alert", return_value="mock-ack"), self.assertRaisesRegex(
                service.DeploymentError, "incomplete"):
            self.run_action("once")

    def test_never_reuse_or_delete_interrupted_vm(self):
        remnant = self.scratch / "vm-remnant"
        remnant.mkdir()
        with self.assertRaisesRegex(service.DeploymentError, "remnants"):
            self.run_action("enable")
        remnant.rmdir()
        self.run_action("enable")
        remnant.mkdir()
        with patch.object(service, "alert", return_value="ack"), patch.object(service.Observer, "observe") as launch:
            with self.assertRaisesRegex(service.DeploymentError, "remnants"):
                self.run_action("once")
            launch.assert_not_called()
        blocked = service.read_journal(self.schedule)
        self.assertEqual(blocked["phase"], "blocked")
        with self.assertRaisesRegex(service.DeploymentError, "remnants"):
            self.run_action("resolve", blocked["incident"])
        self.assertEqual(service.read_journal(self.schedule), blocked)
        remnant.rename(self.scratch.parent / "retained")
        self.run_action("resolve", blocked["incident"])
        self.assertEqual(service.read_journal(self.schedule)["phase"], "ready")

    def test_status_flags_stale_staging_file(self):
        self.run_action("enable")
        orphan = self.state / ".journal.next"
        orphan.touch(mode=0o600)
        output = io.StringIO()
        with service.ownership(self.state, inspect_only=True) as fd, redirect_stdout(output):
            with self.assertRaisesRegex(service.DeploymentError, "needs review"):
                service.operate(self.schedule, fd, "status", self.stop)
        response = json.loads(output.getvalue())
        self.assertTrue(response["incomplete_commit"])
        self.assertFalse(response["writer_active"])
        self.assertIsNone(response["last_verified_unix_ns"])
        self.assertTrue(orphan.exists())

    def test_drain_wakes_wait_and_preserves_handlers(self):
        old = service.signal.getsignal(service.signal.SIGTERM)
        with service.drain_on_stop("run") as stop:
            self.assertFalse(stop.is_set())
            os.kill(os.getpid(), service.signal.SIGTERM)
            self.assertTrue(stop.wait(1))
        self.assertEqual(old, service.signal.getsignal(service.signal.SIGTERM))


if __name__ == "__main__":
    unittest.main()
