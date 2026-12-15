"""Commissioning uses only receipts from the matching, successful CLI invocation."""
import json
import tempfile
import unittest
from pathlib import Path

from robot_state import RobotState
from robot_state.commission import DeploymentError, Observer, verify_receipt
from robot_state.deployment import documents, write


class CommissionTests(unittest.TestCase):
    profile = "tesla-optimus-site-full@1.0.0"

    def test_inventory_is_checked_before_launch(self):
        with tempfile.TemporaryDirectory() as directory:
            bundle = Path(directory)
            for name in ("guest.wasm", "provider"):
                (bundle / name).write_bytes(b"fixture")
            allocations = dict(vm_uid=10011, driver_uid=10012, site_uid=10013,
                               vm_memory_bytes=256 << 20, vm_pids=32, vm_cpu_micros=95000,
                               driver_memory_bytes=192 << 20, driver_pids=16, driver_cpu_micros=70000)
            with self.assertRaises(ValueError):
                write(bundle, self.profile, hardware_id="bad id", **allocations)
            for invalid in (dict(aot_policy="fast-compile"), dict(engine="aot", aot_policy="unknown")):
                with self.assertRaises(ValueError):
                    documents(bundle, self.profile, **allocations, **invalid)
            for policy_name in ("fast-compile", "balanced", "max", "default", None):
                xml, _ = documents(bundle, self.profile, engine="aot", aot_policy=policy_name, **allocations)
                self.assertEqual(xml.find("vm").get("aot-policy"), policy_name)
            write(bundle, self.profile, hardware_id="line-12", **allocations)
            policy = dict.fromkeys(("bundle", "deployer", "runtime", "policy_root", "driver_root",
                                    "cgroup_parent", "cosign", "elf_verifier", "scratch_directory",
                                    "runtime_elf_signer"), bundle)
            policy.update(hardware_id="line-12", site_uid=10013, profile=self.profile, max_risk=6)
            command, _, _, engine = Observer(**policy)._configuration()
            self.assertEqual(engine, "interpreter")
            self.assertIn("--require-signed", command)
            self.assertNotIn("--yes", command)
            for drift in (dict(profile="boston-dynamics-stretch-site-full@1.0.0"),
                          dict(site_uid=10014), dict(hardware_id="line-13")):
                with self.subTest(drift=drift), self.assertRaises(DeploymentError):
                    Observer(**(policy | drift))._configuration()

    def test_duplicate_receipt_fields_are_ambiguous(self):
        from robot_state.commission import _receipt_object
        with self.assertRaises(DeploymentError):
            json.loads('{"vms":[{"exit_code":1,"exit_code":0}]}', object_pairs_hook=_receipt_object)

    def test_only_matching_final_observation_counts(self):
        route = RobotState(self.profile).route
        inputs = dict(profile=self.profile, attempt="1"*32, approval="2"*64,
                      vm_digest="3"*64, provider_digest="4"*64, max_risk=6,
                      runtime_digest="7"*64, engine="interpreter")
        vm = dict(id="main", exit_code=0, seccomp_enforced=True, unassessed_count=0,
                  wasm_sha256=inputs["vm_digest"], max_effective_risk=6,
                  permissions_count=6, engine="interpreter")
        driver = dict(id="observer", vm="main", sha256=inputs["provider_digest"],
                      grant="driver/joint-state/" + route["key"], observation_delivered=True)
        receipt = dict(schema="wros-deploy/2", status="PASS", stage="complete", deployment_id="observer",
                       attempt_id=inputs["attempt"], approval_sha256=inputs["approval"], supervised=True,
                       require_signed=True, deployer_attestation_enforced=True, runtime_elf_verified=True,
                       max_risk_threshold=6, driver_elfs_verified=1, observations_verified=1,
                       vms=[vm], drivers=[driver], dev_shm_present=False, run_shm_present=False,
                       security_warnings=[], anti_ros1_ros2_bypass=True,
                       cgroup=dict(memory_max=1 << 30, memory_swap_max=0),
                       manifest_sha256="8"*64, runtime_sha256=inputs["runtime_digest"])
        self.assertEqual(verify_receipt(receipt, **inputs), receipt)
        with self.assertRaisesRegex(DeploymentError, "runtime digest mismatch.*receipt=9+ sdk=7+"):
            verify_receipt(receipt | dict(runtime_sha256="9"*64), **inputs)
        with self.assertRaisesRegex(DeploymentError, "isolation evidence"):
            verify_receipt(receipt | dict(dev_shm_present=True), **inputs)
        with self.assertRaisesRegex(DeploymentError, "lacks valid"):
            verify_receipt(receipt | dict(manifest_sha256=None), **inputs)
        for change in (dict(attempt_id="5"*32), dict(approval_sha256="6"*64),
                       dict(status="STARTED"), dict(status="FAIL"), dict(drivers=[]),
                       dict(runtime_elf_verified=False), dict(supervised=False),
                       dict(vms=[dict(vm, exit_code=1)]), dict(vms=[dict(vm, seccomp_enforced=False)]),
                       dict(drivers=[dict(driver, observation_delivered=False)]),
                       dict(drivers=[dict(driver, grant="driver/other")]), dict(observations_verified=0),
                       dict(observations_verified=True), dict(driver_elfs_verified=True),
                       dict(security_warnings=["unexpected exception"]), dict(dev_shm_present=True),
                       dict(run_shm_present=True), dict(anti_ros1_ros2_bypass=False),
                       dict(runtime_sha256="9"*64), dict(manifest_sha256=None),
                       dict(cgroup={}), dict(cgroup=dict(memory_max=1234, memory_swap_max=1)),
                       dict(cgroup=dict(memory_max=True, memory_swap_max=0)),
                       dict(vms=[dict(vm, max_effective_risk=7)]), dict(vms=[dict(vm, exit_code=False)]),
                       dict(vms=[dict(vm, engine="aot")]), dict(vms=[dict(vm, permissions_count=0)])):
            with self.subTest(change=change), self.assertRaises(DeploymentError):
                verify_receipt(receipt | change, **inputs)


if __name__ == "__main__":
    unittest.main()
