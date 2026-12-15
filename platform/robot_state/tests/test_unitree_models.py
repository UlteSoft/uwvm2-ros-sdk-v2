"""Validate the optional vendor asset source independently of the default catalog."""

import copy
import os
import tempfile
import unittest
from pathlib import Path

from robot_state import RobotState
from robot_state.models import CATALOG, UNITREE_MODELS, unitree_source
from robot_state.peer import Simulation


class VendorSourceTests(unittest.TestCase):
    def test_profiles_and_wire_layout(self):
        for profile, count in (("mj-unitree-g1", 29), ("mj-unitree-go2", 12), ("mj-unitree-h1", 19)):
            with self.subTest(profile=profile):
                original = copy.deepcopy(CATALOG[profile])
                source, names = unitree_source(profile)
                self.assertEqual(CATALOG[profile], original)
                self.assertNotEqual(source["assets_sha256"], original["assets_sha256"])
                self.assertEqual(len(names), len(set(names)))
                self.assertEqual(len(names), count)
                self.assertEqual(len(names), len(original["joints"]))
                if profile == "mj-unitree-h1":
                    self.assertEqual(
                        tuple(name.removesuffix("_joint") for name in names), tuple(original["joints"])
                    )
                    self.assertEqual(set(source["joints"]) - set(names), {"not_use_joint"})
                else:
                    self.assertEqual(tuple(original["joints"]), names)

    def test_no_implicit_fallback(self):
        for other in ("mj-unitree-go1", "mj-bd-atlas", "unknown"):
            with self.assertRaises(ValueError):
                unitree_source(other)

    @unittest.skipUnless(os.environ.get("UNITREE_ROOT"), "supply the pinned unitree_mujoco checkout")
    def test_exact_assets_and_trajectory(self):
        from trajectory import check

        directory = Path(os.environ["UNITREE_ROOT"])
        for profile in UNITREE_MODELS:
            api = RobotState(profile + "@1.0.0")
            source, _ = unitree_source(profile)
            result = check(api, directory, 100, unitree=True)
            self.assertEqual(result["model"], source["assets_sha256"])
            with self.assertRaises(ValueError):
                Simulation(api, directory / source["directory"])
            with tempfile.TemporaryDirectory() as work:
                wrong = Path(work) / source["directory"]
                wrong.mkdir(parents=True)
                (wrong / source["entry"]).write_text("<mujoco/>")
                with self.assertRaisesRegex(ValueError, "model does not match"):
                    Simulation(api, work, unitree=True)
