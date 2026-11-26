"""Small protocol tests for the host matrix; every execution observation is synthetic."""
import json
from pathlib import Path
from types import SimpleNamespace
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parent))
import matrix
import paired


class PairedExecution(unittest.TestCase):
    def args(self, out):
        return SimpleNamespace(work=out, environment="user-qemu", samples=2, warmups=1,
                               overhead_target=1.3, parity_tolerance=None, references={
                                   name: {"reason": "no reference ELF"} for name in paired.WASMTIME})

    def test_plan_and_selector_counts(self):
        with patch.object(sys, "argv", ["matrix.py", "--full-matrix", "--list"]):
            args = paired.parse(matrix.HOSTS)
        args.host_choices = matrix.HOSTS
        plan = list(paired.plan(args))
        self.assertEqual(sum(c["kind"] == "timing" for c in plan), 5 * 5 * 16 * 2)
        self.assertEqual(sum(c["kind"] == "rejection" for c in plan), 5 * 4 * 8)
        for lang in matrix.LANGUAGES:
            rows = [c for c in plan if c["host"] == "linux-armhf" and c["language"] == lang]
            self.assertEqual(len({p for c in rows for p in c.get("profiles", {}).values()}), 16)

    def test_missing_references_keep_every_wros_pair_and_ratio(self):
        scratch = matrix.ROOT / ".tmp"
        scratch.mkdir(exist_ok=True)
        with tempfile.TemporaryDirectory(dir=scratch) as temp:
            out = Path(temp)
            args = self.args(out)
            builds = {}
            for mode, (image, tagged) in paired.MODES.items():
                row = {"wasm_sha256": mode, "imports": [], "tagged": tagged}
                builds[mode] = (row, paired.TARGET[image, False, False, tagged], out / mode, None)
            builds["checks-off"] = builds["checks-on"]
            values = {"plain32": 85, "plain64": 100, "adm16": 105, "checks-off": 110, "checks-on": 140}

            def observe(a, artifact, name, simd, directory, *, timed):
                side = directory.name
                return {"status": "pass", "guest_ns": values[side], "wasm_sha256": artifact[0]["wasm_sha256"],
                        "argv": ["qemu", "vm", "--runtime-int", "runtime.memtag-checks",
                                 "on" if side == "checks-on" else "off", "--run", str(artifact[2])]}

            cell = {"engine": "int", "simd": False, "group": "fixture"}
            with patch.object(matrix, "observe", observe):
                row = paired.measure(args, matrix, cell, builds, out)
            self.assertTrue(row["wros_timing_complete"])
            self.assertEqual(row["status"], "open")
            self.assertEqual(row["target_met"], {"checks_on_over_adm16": False, "checks_on_over_plain64": False})
            self.assertEqual(set(row["paired_ratios"]), set(paired.RATIOS))
            first, second = map(json.loads, (out / row["pairs"]).read_text().splitlines())
            self.assertEqual(first["order"], list(reversed(second["order"])))
            for key, (num, den) in paired.RATIOS.items():
                self.assertEqual(first["ratios"][key], values[num] / values[den])
                self.assertEqual(row["paired_ratios"][key]["n"], 2)
            self.assertEqual(row["guest_ns"]["plain64"]["median"], 100)


if __name__ == "__main__":
    unittest.main()
