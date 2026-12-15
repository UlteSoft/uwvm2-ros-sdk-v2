"""Rotation, interruption, and final-recipient durability checks."""
from contextlib import redirect_stdout
import io
import json
import os
from pathlib import Path
import tempfile
import threading
import time
import unittest
from unittest.mock import patch

from robot_state import delivery
from robot_state import unattended as svc
from robot_state.deployment import write


class Rotation(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        for part in ("state", "scratch", "archive", "cg", "outbox", "recipient"):
            (self.root / part).mkdir(mode=0o700)
        self.path = self.root / "catalog"
        self.spec = dict(schema=svc.ROTATION, recover_read_to=str(self.root/"archive"), releases=[])
        self.now = int(time.time())
        for n in (1, 2):
            folder = self.root / str(n)
            folder.mkdir()
            for name in ("guest.wasm", "provider", "publisher.pem"):
                (folder / name).write_bytes(str(n).encode())
            profile = "tesla-optimus-site-full@1.0.0"
            write(folder, profile, hardware_id="site", vm_uid=10011, driver_uid=10012, site_uid=10013,
                  vm_memory_bytes=256 << 20, vm_pids=32, vm_cpu_micros=95000, driver_memory_bytes=192 << 20,
                  driver_pids=16, driver_cpu_micros=70000, wire_codec=False, steady_clock=False)
            cfg = dict.fromkeys(svc.PATHS, str(self.root))
            cfg.update(bundle=str(folder), runtime_elf_signer=str(folder / "publisher.pem"),
                       schema=svc.SCHEMA, profile=profile, hardware_id="site", site_uid=10013, max_risk=6,
                       expected_startup_denials=[], cgroup_parent=str(self.root/"cg"),
                       scratch_directory=str(self.root/"scratch"), state_directory=str(self.root/"state"),
                       alarm_socket=str(self.root/"relay"), alarm_uid=10014, alarm_timeout_ms=None,
                       interval_ms=100, retain_successes=3, start_on_boot=True, approval=str(n)*64,
                       manifest_sha256=svc.sha256(folder / "deployment.xml"))
            file = folder / "plan.json"
            file.write_text(json.dumps(cfg))
            file.chmod(0o600)
            self.spec["releases"].append(dict(plan=str(file), pin=svc.load(file).pin,
                signer_sha256=svc.sha256(folder/"publisher.pem"),
                activate_unix=self.now-300+n*200, expire_unix=self.now+n*200))
        self.save()
        self.schedule = svc.load(self.path)

    def save(self):
        self.path.write_text(json.dumps(self.spec))
        self.path.chmod(0o600)

    def test_window_edges_no_fallback(self):
        for delta, expected in ((0, 1), (99, 1), (100, 2), (399, 2)):
            self.assertEqual(svc.select_release(self.schedule, {}, self.now+delta)[1], expected)
        for delta in (-101, 400):
            with self.assertRaises(svc.DeploymentError):
                svc.select_release(self.schedule, {}, self.now+delta)
        with self.assertRaisesRegex(svc.DeploymentError, "rollback"):
            svc.select_release(self.schedule, {"generation": 2}, self.now)

    def test_publisher_must_match_and_be_distinct(self):
        a, b = self.spec["releases"]
        (self.root/"2/publisher.pem").write_text("changed")
        with self.assertRaisesRegex(svc.DeploymentError, "publisher"):
            svc.select_release(self.schedule, {}, self.now+100)
        b["signer_sha256"] = a["signer_sha256"]
        self.save()
        with self.assertRaisesRegex(svc.DeploymentError, "duplicate"):
            svc.load(self.path)

    def test_no_cross_site_or_scheduler_change(self):
        entry = self.spec["releases"][1]
        path = Path(entry["plan"])
        cfg = json.loads(path.read_bytes())
        for change in (dict(max_risk=7), dict(site_uid=77), dict(start_on_boot=False), dict(retain_successes=4)):
            path.write_text(json.dumps(cfg | change))
            entry["pin"] = svc.load(path).pin
            self.save()
            with self.assertRaisesRegex(svc.DeploymentError, "operating policy"):
                svc.load(self.path)

    def test_catalog_cannot_skip_a_window_or_nest(self):
        second = self.spec["releases"][1]
        second["activate_unix"] = self.now + 201
        self.save()
        with self.assertRaisesRegex(svc.DeploymentError, "discontinuous"):
            svc.load(self.path)
        second["plan"] = str(self.path)
        self.save()
        with self.assertRaises(svc.DeploymentError):
            svc.load(self.path)

    def test_failed_first_use_does_not_downgrade(self):
        with svc.ownership(self.schedule.state) as fd, redirect_stdout(io.StringIO()):
            svc.operate(self.schedule, fd, "enable", threading.Event())
            with patch.object(svc.time, "time_ns", return_value=(self.now+101)*10**9), \
                    patch.object(svc, "alert", return_value="ack"), \
                    patch.object(svc.Observer, "observe", side_effect=svc.DeploymentError("refused")), \
                    self.assertRaises(svc.DeploymentError):
                svc.operate(self.schedule, fd, "once", threading.Event())
            j = svc.read_journal(self.schedule)
            self.assertEqual((j["generation"], j["phase"], j["passed"]), (2, "blocked", 0))
            with self.assertRaisesRegex(svc.DeploymentError, "rollback"):
                svc.operate(self.schedule, fd, "resolve", threading.Event(), j["incident"])

    def test_incomplete_recovery_requires_all_evidence(self):
        path = self.schedule.state
        with svc.ownership(path) as fd, redirect_stdout(io.StringIO()):
            svc.operate(self.schedule, fd, "enable", threading.Event())
            j = svc.read_journal(self.schedule)
            now = time.time_ns()
            j.update(phase="blocked", sequence=1, incident="b"*32, generation=1, reason="interrupted",
                     alarms={"FAIL": None}, boot="old", started_ns=now)
            svc.persist(fd,j)
            receipt = dict(schema="wros-deploy/2", stage="supervision", status="STARTED", attempt_id="a"*32,
                           approval_sha256="1"*64, started_unix_ms=now//1_000_000)
            audit = path/"latest.json"
            remnant = self.root/"scratch"/("vm-"+"c"*32)
            remnant.mkdir()
            now_boot = svc.boot_id()
            for change in ({"status":"FAIL"}, {"stage":"verification"}, {"approval_sha256":"2"*64},
                           {"started_unix_ms":1}, {}):
                audit.write_bytes(svc.encode(receipt | change))
                audit.chmod(0o600)
                with self.assertRaises(svc.DeploymentError):
                    svc.recover_read(self.schedule, fd, j)
                self.assertTrue(remnant.is_dir())
            j["alarms"]["FAIL"] = "f"*32
            svc.persist(fd,j)
            svc.recover_read(self.schedule, fd, j)
            result = svc.read_journal(self.schedule)
            self.assertEqual((result["phase"],result["passed"],result["boot"]),("ready",0,now_boot))
            self.assertFalse(remnant.exists())
            dest = self.root/"archive"/("b"*32)
            self.assertTrue((dest/remnant.name).is_dir())
            self.assertEqual((dest/"latest.json").read_bytes(), audit.read_bytes())

    def test_recipient_duplicate_or_conflict(self):
        msg = dict(schema="wros-observer-alert/1", event_id="a"*32, unix_ns=time.time_ns(), event="FAIL",
                   profile="site", hardware_id="robot", site_uid=339, attempt_id=None, reason="outage")
        self.assertEqual(delivery.decode(svc.encode(msg)), msg)
        with self.assertRaises(ValueError):
            delivery.decode(svc.encode(msg | {"event_id":"../other"}))
        inbox = self.root/"recipient"
        outbox = self.root/"outbox"
        with svc.ownership(outbox) as fd:
            with patch.object(delivery,"forward",side_effect=OSError("no link")), self.assertRaises(OSError):
                delivery.deliver(outbox, fd, msg, ("example",10,None))
            self.assertEqual(len(list(outbox.iterdir())), 1)
            with svc.ownership(inbox) as target:
                with patch.object(delivery,"forward",side_effect=lambda m, _: delivery.deliver(inbox,target,m)):
                    delivery.replay(outbox,fd,("example",10,None))
                delivery.deliver(inbox, target, msg)
                with self.assertRaisesRegex(ValueError, "conflicting"):
                    delivery.deliver(inbox, target, msg | {"reason":"modified"})
                self.assertEqual(len(list(inbox.iterdir())),1)
            self.assertFalse(list(outbox.iterdir()))


if __name__ == "__main__":
    unittest.main()
