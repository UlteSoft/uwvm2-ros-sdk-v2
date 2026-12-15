"""Offline tests for the optional compiler-host / deployment-host split."""
import argparse
import contextlib
from hashlib import sha256
import importlib.util
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


entry = load("bootstrap", ROOT / "install.py")
sdk = load("second_stage", ROOT / "install/install.py")


class Metadata:
    commit = "c" * 40

    def json(self, name):
        return {"id": "robot_state", "extension": {"module": "uwvm_ros_v2.platform_extension.robot_state.v1"}}

    def files(self, names):
        return {name: None for name in names}


class DeploymentTests(unittest.TestCase):
    def setUp(self):
        work = tempfile.TemporaryDirectory()
        self.addCleanup(work.cleanup)
        self.work = Path(work.name)
        self.image = self.work / "image"
        # Only the file/digest and extension marker checks use this fixture.
        # No synthetic ELF is admitted as a runtime or executed.
        self.image.write_bytes(b"uwvm_ros_v2.platform_extension.robot_state.v1")
        self.digest = sha256(self.image.read_bytes()).hexdigest()

    def test_invalid_options_fail_before_fetch(self):
        link = self.work / "symlink"
        link.symlink_to(self.image)
        common = ["install.py", "plan", "--language", "rust", "--prefix", str(self.work)]
        target = ["--deployment-host", "linux-arm"]
        for flags in [
            ["--deployment-vm", str(self.image), "--deployment-sha256", self.digest],
            target + ["--deployment-vm", str(self.image)],
            target + ["--deployment-sha256", self.digest],
            target + ["--deployment-vm", str(link), "--deployment-sha256", self.digest],
            target + ["--deployment-vm", str(self.image), "--deployment-sha256", "invalid"],
            target + ["--mode", "bindings"], target + ["--mode", "source"], target + ["--no-mte"],
        ]:
            with self.subTest(flags=flags), patch("sys.argv", common + flags), patch.object(entry, "fetch_entry") as fetch:
                with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as failure:
                    entry.main()
                self.assertEqual(failure.exception.code, 2)
                fetch.assert_not_called()

    def test_profiles_are_disjoint(self):
        self.assertEqual(len(sdk.STATE_BINDINGS), 32)
        self.assertFalse(set(sdk.STATE_DIRECT) & sdk.STATE_BRIDGES)
        self.assertEqual(set(sdk.STATE_DIRECT) | set(sdk.STATE_GUEST_FILES), set(sdk.STATE_BINDINGS))
        self.assertEqual(sdk.STATE_BRIDGES, set(sdk.STATE_GUEST_FILES))

    def test_platform_marker_is_required(self):
        sdk.check_platform_marker(Metadata(), "robot_state", self.image)
        self.image.write_bytes(b"uwvm_ros_v2.platform_extension.other.v1")
        with self.assertRaisesRegex(ValueError, "target VM lacks"):
            sdk.check_platform_marker(Metadata(), "robot_state", self.image)
        with self.assertRaisesRegex(ValueError, "missing platform extension"):
            sdk.check_platform_marker(Metadata(), "other", self.image)

    def test_invalid_target_is_rejected(self):
        args = argparse.Namespace(action="plan", prefix=self.work, deployment_host="linux-arm",
                                  platform="robot_state", deployment_vm=self.image,
                                  deployment_sha256=self.digest)
        tool = {"uwvm2-ros": dict(path="bin/uwvm2-ros", installed_as="bin/uwvm2-ros")}
        with patch.object(sdk, "official_host_plan", return_value=tool):
            with self.assertRaisesRegex(ValueError, "ELF"):
                sdk.deployment_runtime(Metadata(), args)
            with patch.object(sdk, "elf_host", return_value="linux-armhf"):
                with self.assertRaisesRegex(ValueError, "selected host is linux-arm"):
                    sdk.deployment_runtime(Metadata(), args)
            args.deployment_sha256 = "0" * 64
            with patch.object(sdk, "elf_host", return_value="linux-arm"):
                with self.assertRaisesRegex(ValueError, "digest mismatch"):
                    sdk.deployment_runtime(Metadata(), args)
        self.assertFalse((self.work / Metadata.commit).exists())


if __name__ == "__main__":
    unittest.main()
