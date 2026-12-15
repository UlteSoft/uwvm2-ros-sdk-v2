"""ABI forwarding tests without a VM. VM-side probes live in run_ros_memory_indices.py."""
import importlib
import json
from pathlib import Path
import runpy
import sys
import types
import unittest
from unittest.mock import Mock, patch

SDK = Path(__file__).resolve().parents[3]


class MemorySelection(unittest.TestCase):
    def test_all_universal_forwarders(self):
        entries = json.loads((SDK / "src/abi/contract.json").read_text())["operations"]
        host = types.ModuleType("_uwros_runtime")
        host.raw = Mock(return_value=7)
        host.address = Mock(side_effect=AssertionError("unexpected memory-0 address"))
        modules = {k: v for k, v in sys.modules.items() if not k.startswith("uwrosv2")}
        with patch.dict(sys.modules, {**modules, "_uwros_runtime": host}, clear=True), \
                patch.object(sys, "path", [str(SDK/"include/u2rosv2/universal/py"), *sys.path]):
            for op in entries:
                if op["name"] in ("abi", "capability.close"):
                    continue
                with self.subTest(op=op["name"]):
                    mod = importlib.import_module("uwrosv2." + op["domain"])
                    raw = getattr(mod, "wr_" + op["name"].replace(".", "_"))
                    params = [p["name"] for p in op["parameters"]]
                    args = [1 if p == "memory" else 0x0abc000000000100 for p in params]
                    self.assertEqual(raw(*args), 7)
                    host.raw.assert_called_once_with(op["name"], *args)
                    host.raw.reset_mock()
                    for i, param in enumerate(params):
                        if param != "memory":
                            for bad in (-1, 1 << 64, True, 1.5):
                                self.assertEqual(raw(*args[:i], bad, *args[i+1:]), 22)
                    for bad in (-1, 1 << 32, 1.5, True):
                        args[params.index("memory")] = bad
                        self.assertEqual(raw(*args), 22)
                    host.raw.assert_not_called()
            clock = importlib.import_module("uwrosv2.clock")
            cap = importlib.import_module("uwrosv2.capability")
            self.assertEqual(clock.read_record(1, b"", memory=1), (22, b"", 0))
            self.assertEqual(cap.open_record(b"steady", memory=1), (22, 0))
            host.raw.assert_not_called()
            host.address.assert_not_called()

    def test_typescript_selected_imports(self):
        # readRecord is generated independently in several domains.
        with patch.dict(sys.modules), patch.object(sys, "path", list(sys.path)):
            driver = runpy.run_path(str(SDK / "src/compilers/typescript/driver.py"))
            selected = driver["sdk_modules"](["clock.read"], "generic")
            self.assertIn("wr_clock_read", selected["uwrosv2"])
            self.assertNotIn("wr_clock_update", selected["uwrosv2"])
            self.assertIn("readRecord", selected["uwrosv2/clock"])
            self.assertNotIn("readRecord", selected["uwrosv2/artifact"])
            empty = driver["sdk_modules"]([], "generic")
            self.assertNotIn("wr_clock_read", empty["uwrosv2"])
            self.assertNotIn("readRecord", empty["uwrosv2/clock"])

    def test_platform_memory(self):
        platforms = json.loads((SDK / "src/platform/platform_contracts.json").read_text())["platforms"]
        host = types.ModuleType("_uwros_runtime")
        host.raw = Mock(return_value=7)
        host.address = Mock(side_effect=AssertionError("unexpected primary memory address"))
        base = SDK / "include/u2rosv2"
        modules = {k: v for k, v in sys.modules.items() if not k.startswith("uwrosv2")}
        with patch.dict(sys.modules, {**modules, "_uwros_runtime": host}, clear=True):
            for platform, item in platforms.items():
                paths = [base/"universal/py", base/"platform"/platform/"py"]
                with self.subTest(platform=platform), patch.object(sys, "path", [*map(str, paths), *sys.path]):
                    mod = importlib.import_module(item["ident"] + "_robot")
                    for invalid in (-1, True, 0.5, 1 << 32):
                        with self.assertRaises(ValueError):
                            mod.RobotClient(invalid)
                    client = mod.RobotClient(1)
                    self.assertEqual(client.encode_wire(0, b"x"), (22, b"", 0))
                    for op in item["host_imports"]:
                        name = item["ident"] + "." + op
                        args = [0xabcdef, 1, 2**64-1, 2, 2**53+1, 3, 2**32+5]
                        if op in ("profile", "version"):
                            self.assertEqual(mod.call_raw_at(name, *args), 22)
                            continue
                        self.assertEqual(mod.call_raw_at(name, *args), 7)
                        host.raw.assert_called_once_with(name, *args)
                        host.raw.reset_mock()
                        for i in range(len(args)):
                            bad = 1 << (32 if i == 1 else 64)
                            self.assertEqual(mod.call_raw_at(name, *args[:i], bad, *args[i+1:]), 22)
                        host.raw.assert_not_called()
                    host.address.assert_not_called()


if __name__ == "__main__":
    unittest.main()
