"""Exercise post-link boundaries without allocating the advertised guest memories."""
from pathlib import Path
import runpy
import sys
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
with patch.object(sys, "path", list(sys.path)), patch.dict(sys.modules):
    tool = runpy.run_path(str(ROOT / "tools/secondary_memories.py"))

section = tool["section"]
extend = tool["extend"]
header = tool["CORE_HEADER"]
base = header + section(5, bytes([1, 1, 1, 1]))
plain = (32, 0, 0, 16, 1, 1)


class SecondaryMemories(unittest.TestCase):
    def test_large_offsets(self):
        # Address operands are unsigned, but the bit pattern of each
        # i32.const and i64.const has to be encoded using signed LEB128.
        for width in (32, 64):
            maximum = (1 << width) - 1
            pages = (1 << width) >> 16
            spec = (width, 0, 0, 16, pages, pages)
            opcode = b"\x41" if width == 32 else b"\x42"
            guest = extend(base, [spec], [(1, maximum, b"x")])
            self.assertTrue(guest.endswith(b"\x02\x01" + opcode + b"\x7f\x0b\x01x"))
            for offset, data in [(maximum, b"xy"), (maximum + 1, b""), (-1, b"x")]:
                with self.assertRaises(ValueError):
                    extend(base, [spec], [(1, offset, data)])

    def test_private_only(self):
        existing = extend(base, [plain])
        with self.assertRaises(ValueError):
            extend(existing, [plain])
        with self.assertRaises(ValueError):
            extend(header, [plain], expected=0)
        for index in (0, 1, 3, 0xffffffff):
            with self.assertRaises(ValueError):
                extend(existing, [plain], [(index, 1, b"x")], expected=2)
        guest = extend(existing, [plain], [(2, 1, b"x")], expected=2)
        memories, exports = [], {}
        self.assertFalse(tool["inspect"](guest, all_memories=memories, memory_export_indices=exports))
        self.assertEqual(len(memories), 3)
        self.assertEqual(exports, {})

    def test_link_metadata(self):
        for name in ("linking", "reloc.CODE", "dylink", "dylink.0", "signature", tool["NOTE"]):
            custom = section(0, bytes([len(name)]) + name.encode())
            with self.assertRaises(ValueError):
                extend(base + custom, [plain])
        note = section(0, b"\x03app\x00x")
        self.assertIn(note, extend(base + note, [plain]))

    def test_invalid_envelopes(self):
        for data in (base[:-1], base + base[len(header):], base + section(1, b"\0"),
                     base + section(12, b"\1") + section(11, b"\0")):
            with self.assertRaises(ValueError):
                extend(data, [plain], [(1, 0, b"x")])


if __name__ == "__main__":
    unittest.main()
