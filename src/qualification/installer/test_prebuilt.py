"""Local prebuilt pack round trips. No package executable is started."""
import csv
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "install"))
from prebuilt import current_host, digest, elf_host


class PrebuiltTests(unittest.TestCase):
    def command(self, *args, success=True):
        result = subprocess.run([sys.executable, "-B", ROOT / "install/prebuilt.py", *args], cwd=self.base,
                                stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if success:
            self.assertEqual(result.returncode, 0, result.stderr)
            return json.loads(result.stdout)
        self.assertNotEqual(result.returncode, 0)
        return result.stderr

    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.base = Path(tmp.name)
        host = current_host()
        self.host = host
        self.pack = self.base / "pack"
        self.output = self.base / "result"
        executable = Path("/usr/bin/true")
        if elf_host(executable) != host:
            self.skipTest("this test needs a native /usr/bin/true")
        self.vm = digest(executable)
        self.sample = hashlib.sha256(b"sample").hexdigest()
        root = self.base / "prefix"

        def selection(folder, language, name, data, **extra):
            (folder / name).parent.mkdir(parents=True)
            (folder / name).write_bytes(data)
            entry = dict(bytes=len(data), sha256=hashlib.sha256(data).hexdigest(), mode=0o755)
            record = dict(schema=1, commit="c" * 40, language=language, host=host, mode="binary",
                          files={name: entry}, **extra)
            receipt = folder / "selection.json"
            receipt.write_text(json.dumps(record))
            return digest(receipt)

        compiler = selection(root / "generic/ada/binary", "ada", "bin/example", b"sample", platform="generic")
        cc = selection(root / "generic/c/binary", "c", "bin/example", b"sample", platform="generic")
        selection(root / "deployment" / (host + "-" + self.vm), "vm", "bin/uwvm2-ros", executable.read_bytes(),
                  runtime_sha256=self.vm)
        matrix = self.base / "matrix.csv"
        row = dict(build_host=host, deployment_host=host, platform="generic", language="ada",
                   compiler_selection_sha256=compiler, c_compiler_selection_sha256=cc, vm_sha256=self.vm)
        with matrix.open("w", newline="") as dst:
            writer = csv.DictWriter(dst, fieldnames=list(row))
            writer.writeheader()
            writer.writerow(row)
        result = self.command("pack", root, "--matrix", matrix, "--output", self.pack)
        self.assertEqual((result["selections"], result["objects"]), (3, 2))
        self.pin = result["index_sha256"]
        self.args = ["install", self.pack, "--platform", "generic", "--language", "ada",
                     "--deployment-host", host, "--output", self.output, "--sha256", self.pin]

    def test_relocated_compiler_and_c_dependency(self):
        verified = self.command("verify", self.pack, "--sha256", self.pin)
        self.assertEqual(verified["selections"], 3)
        self.command(*self.args)
        for lang in ("c", "ada"):
            file = self.output / "generic" / lang / "binary/bin/example"
            self.assertEqual(digest(file), self.sample)
            self.assertEqual(file.stat().st_mode & 0o777, 0o755)
        self.command(*self.args, success=False)
        self.assertEqual(digest(file), self.sample)

    def test_runtime_only(self):
        result = self.command(*self.args, "--runtime-only")
        self.assertEqual(len(result["directories"]), 1)
        self.assertFalse((self.output / "generic").exists())
        self.assertEqual(digest(Path(result["directories"][0]) / "bin/uwvm2-ros"), self.vm)

    def test_unreviewed_index(self):
        self.assertIn("invalid object", self.command(*self.args[:-1], "0" * 64, success=False))
        self.assertFalse(self.output.exists())

    def test_modified_object(self):
        path = self.pack / "objects" / self.vm[:2] / self.vm
        path.chmod(0o600)
        path.write_bytes(b"modified")
        self.assertIn("invalid object", self.command(*self.args, success=False))
        self.assertFalse(self.output.exists())

    def test_missing_selection(self):
        self.args[self.args.index("ada")] = "rust"
        self.assertIn("matching prebuilt", self.command(*self.args, success=False))
        self.assertFalse(self.output.exists())


if __name__ == "__main__":
    unittest.main()
