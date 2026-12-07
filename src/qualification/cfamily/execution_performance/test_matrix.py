"""Check qualification routing and evidence accounting without compiling or launching a guest."""
import json
from pathlib import Path
import sys
import tempfile
from types import SimpleNamespace
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parent))
import matrix
import engines
import sysroot_suite


def target(image, mte=False, threads=False, eh=False):
    return next(t for t in matrix.TARGETS if (t.image, t.mte, t.threads, t.eh) == (image, mte, threads, eh))


class ExecutionMatrix(unittest.TestCase):
    def setUp(self):
        scratch = matrix.ROOT / ".tmp"
        scratch.mkdir(exist_ok=True)
        self.base = Path(self.enterContext(tempfile.TemporaryDirectory(dir=scratch)))
        self.args = SimpleNamespace(host="linux-x86_64", vm="vm", samples=2, run_timeout=5, measure=False,
                                    workloads=matrix.select_workloads(None, None), aot_policy="balanced",
                                    references={n: {"path": n, "sha256": "test"} for n in engines.WASMTIME})
        self.bad_engine = None
        self.launches = []
        self.enterContext(patch.object(matrix, "build", self.build))
        self.enterContext(patch.object(engines, "capture", self.process))
        self.enterContext(patch.object(engines.adapter, "run_host", self.capi))

    def build(self, args, row, out, t, simd, inspect, uleb):
        guest = out / "guest.wasm"
        guest.write_text(t.name)
        owner = None
        imports = [{"module": "wasi_snapshot_preview1", "name": "fd_write" + ("_wasm64" if t.bits == 64 else "")}]
        if t.threads:
            owner = out / "owner.wasm"
            owner.write_text(t.name + "/owner")
            row["owner_sha256"] = engines.digest(owner)
            imports.append({"module": "env", "name": "memory"})
        row.update(wasm_sha256=engines.digest(guest), imports=imports)
        return guest, owner

    def output(self, guest, name, checked, path):
        tagged = "-mte-" in guest.read_text()
        self.launches.append((name, guest, checked))
        checksum = "0000000000038000" if name != self.bad_engine else "0000000000000000"
        ns = 169 if tagged and checked else 130 if tagged else 100
        time = f" ns={ns}" if self.args.measure else ""
        path.write_text(f"mte={7 if tagged else 0}\ngcc-libobjc-object-ok\n"
                        f"objc workload=gcc-object items=65536 checksum={checksum}{time}\n")
        return ns

    def process(self, argv, out, name, timeout):
        engine = "int" if "--runtime-int" in argv else "aot" if "--runtime-aot" in argv else "wasmtime-cli"
        checked = "runtime.memtag-checks" in argv and argv[argv.index("runtime.memtag-checks") + 1] == "on"
        self.output(argv[-1], engine, checked, out / "process.out")
        (out / "process.err").write_bytes(b"")
        return {"returncode": 0}

    def capi(self, args, t, guest, owner, policy, out):
        ns = self.output(guest, "wasmtime-host", False, out / "stdout")
        marker = engines.NATIVE_WASMTIME.get(self.args.host, "pulley32")
        (out / "stderr").write_text(f"execution-matrix native-cranelift {marker}\n")
        (out / "host.log").write_text(f"clock_monotonic_ns 1000\nclock_monotonic_ns {1000 + ns}\n" if self.args.measure else "")
        return {"host_returncode": 0, "guest_exit_code": 0, "start_invoked": True}

    def cell(self, t):
        self.args.work = self.base / str(len(list(self.base.iterdir())))
        self.args.artifacts = {}
        self.launches.clear()
        return matrix.run_cell(self.args, self.args.host, "objc", t, False, None, None)

    def test_correctness_only_routes_and_observations(self):
        for t, references in ((target("wasm32"), ["wasmtime-host", "wasmtime-cli"]),
                              (target("wasm64"), ["wasmtime-host"]),
                              (target("wasm32", threads=True), ["wasmtime-host"]),
                              (target("wasm64_adm16"), []), (target("wasm64_adm16", mte=True), [])):
            with self.subTest(profile=t.name):
                row = self.cell(t)
                self.assertEqual((row["status"], row["correctness_status"], row["timing_status"]),
                                 ("correctness-pass", "pass", "not-requested"))
                self.assertEqual([name for name, _, _ in self.launches], ["int", "aot", *references])
                self.assertEqual(len({guest for _, guest, _ in self.launches}), 1)
                self.assertEqual(row["comparisons"], {})
                for check in (row["correctness"][name] for name, _, _ in self.launches):
                    self.assertEqual((check["wasm_sha256"], check["checksum"]), (row["wasm_sha256"], row["expected"]["checksum"]))
                    self.assertNotIn("guest_ns", check)
        self.bad_engine = "aot"
        row = self.cell(target("wasm64_adm16"))
        self.assertEqual(row["status"], "failed")
        self.assertEqual(row["correctness"]["aot"]["checksum"], "0000000000000000")

    def test_cjson_selection_and_oracle(self):
        defaults = matrix.select_workloads(None, None)
        self.assertEqual([work.name for work in defaults.values()], ["lz4", "parse", "gcc-object", "chromium-swizzler"])
        cjson = matrix.select_workloads(None, "cjson")
        self.assertEqual(cjson, matrix.select_workloads("c", "cjson"))
        self.assertEqual(matrix.select_workloads("cpp", "cjson"), {})
        self.assertEqual(matrix.expected("c", cjson["c"]),
                         {"language": "c", "workload": "cjson", "items": 8192, "checksum": "49b500bc9ef42325"})
        source = matrix.public_inputs("c", cjson["c"])
        self.assertEqual(source["commit"], "acc76239bee01d8e9c858ae2cab296704e52d916")
        self.assertIn("src/qualification/cfamily/upstream/cjson/cJSON.c", source["files"])
        t = target("wasm64_adm16", mte=True, eh=True)
        balanced = engines.wros_args(self.args, "aot", t, True, [], None, "cjson.wasm")
        self.assertEqual(balanced[balanced.index("runtime.llvm.policy") + 1], "balanced")
        self.args.aot_policy = "vm-default"
        command = engines.wros_args(self.args, "aot", t, True, [], None, "cjson.wasm")
        self.assertNotIn("runtime.llvm.policy", command)

    def test_pulley_functional_only_and_missing_plain_reference(self):
        self.args.host = "linux-i686"
        self.args.measure = True
        self.args.references["wasmtime-host"]["verified_target"] = "pulley32"
        row = self.cell(target("wasm64"))
        self.assertEqual((row["status"], row["correctness_status"], row["timing_status"]),
                         ("comparison-open", "pass", "unavailable"))
        self.args.measure = False
        row = self.cell(target("wasm64", threads=True))
        self.assertEqual(row["status"], "comparison-open")
        self.assertEqual([row["correctness"][n]["status"] for n in engines.WASMTIME], ["unsupported", "unsupported"])
        self.assertEqual([name for name, _, _ in self.launches], ["int", "aot"])

    def test_total_mte_cost_and_same_round_reference(self):
        self.args.measure = True
        row = self.cell(target("wasm64_adm16", mte=True))
        self.assertEqual((row["correctness_status"], row["status"]), ("pass", "mte-target-exceeded"))
        for engine in ("int", "aot"):
            group = row["comparisons"][engine + "-mte"]
            self.assertEqual(group["within_1_5_target"],
                             {"checked_over_disabled": True, "disabled_over_no_mte": True, "checked_over_no_mte": False})
            first, second = group["samples"]
            self.assertEqual(first["order"], second["order"][::-1])
            for sample in (first, second):
                self.assertEqual(sample["checked_over_no_mte"], 1.69)
                for side in ("tagged-checked", "tagged-disabled"):
                    self.assertEqual(sample["runs"][side]["wasm_sha256"], row["wasm_sha256"])
                self.assertEqual(sample["runs"]["no-mte"]["wasm_sha256"], row["no_mte_control"]["wasm_sha256"])
        row = self.cell(target("wasm64_adm16"))
        self.assertEqual((row["status"], row["timing_status"]), ("correctness-pass", "not-applicable"))
        row = self.cell(target("wasm64"))
        self.assertEqual(row["status"], "measured")
        self.assertEqual(row["comparisons"]["wasmtime-cli"]["status"], "unsupported")
        for sample in row["comparisons"]["wasmtime-host"]["samples"]:
            self.assertEqual((sample["int_over_reference"], sample["aot_over_reference"]), (1.0, 1.0))

    def test_shared_capi_requires_specific_pre_start_diagnostic(self):
        self.args.host = "linux-i686"
        t = target("wasm64", threads=True)
        diagnostic = "the wasm_threads feature is not supported on this compiler configuration"
        for message, started, expected in ((diagnostic, False, "unsupported"), (diagnostic, True, "failed"),
                                           ("unexpected abort", False, "failed")):
            def abort(options, t, guest, owner, policy, out):
                (out / "stdout").write_bytes(b"")
                (out / "stderr").write_text(message)
                return {"host_returncode": -6, "start_invoked": started}

            with self.subTest(message=message, started=started), patch.object(engines.adapter, "run_host", abort):
                row = self.cell(t)
                self.assertEqual(row["correctness"]["wasmtime-host"]["status"], expected)

    def test_std_find_host_and_engine_budgets(self):
        cases = json.loads((matrix.HERE.parent / "cases.json").read_bytes())["cases"]
        sysroot_suite.validate_thread_budgets(cases)
        find, = [case for case in cases if case["path"].endswith("/alg.find/find.pass.cpp")]
        for eh in (False, True):
            t = target("wasm64_adm16", threads=True, eh=eh)
            for host, expected in (("linux-x86_64", ("178257920" if eh else "176160768", "67108864:2097152:524288")),
                                   ("linux-i686", ("67108864", "67108864"))):
                with patch.object(sysroot_suite, "vm_elf_host", return_value=host):
                    for engine, budget in zip(("int", "aot"), expected):
                        cmd = sysroot_suite.runtime_args("vm", engine, t, [], "owner", "guest", case=find)
                        self.assertEqual(cmd[cmd.index("--wasi-threads") + 5], budget)


if __name__ == "__main__":
    unittest.main()
