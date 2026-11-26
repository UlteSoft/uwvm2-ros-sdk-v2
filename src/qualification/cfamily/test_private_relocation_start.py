"""Independent admission checks for linked static pointer relocations in the signed fixture."""
import hashlib
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parents[1] / "compilers/cc/policy")]
from artifacts import MAGIC, uleb
from debug_live import private_relocation_start


def section(kind, payload):
    return bytes([kind]) + uleb(len(payload)) + payload


def linked(bits, *, raw=52, slot=20, suffix=b'', named=False, duplicate=False, memidx=0):
    width = bits // 8
    def ptr(address):
        return bytes([0x42 if bits == 64 else 0x41, address])

    def load_tag(address):
        return ptr(address) + b'\xff' + uleb(0x01010027) + uleb(memidx)

    row = (load_tag(slot) + load_tag(48) + ptr(4) + bytes([0x7c if bits == 64 else 0x6a]) +
           bytes([0x37 if bits == 64 else 0x36, 0, 0]))
    body = b'\0' + row * (2 if duplicate else 1) + suffix + b'\x0b'
    name = b'uwvm.memtag.linear.globals'
    data = raw.to_bytes(width, 'little')
    module = (MAGIC + section(1, b'\x01\x60\0\0') + section(3, b'\x01\0')
              + section(5, bytes([1, 0x34 if bits == 64 else 0x30, 4, 1])) + section(8, b'\0')
              + section(10, b'\x01' + uleb(len(body)) + body)
              + section(11, b'\x01\0' + ptr(20) + b'\x0b' + uleb(width) + data)
              + section(0, uleb(len(name)) + name + bytes([2, 1, 0, 48, 4])))
    if named:
        spelling = b'__wasm_memtag_init_globals'
        entry = b'\x01\0' + uleb(len(spelling)) + spelling
        module += section(0, b'\x04name\x01' + uleb(len(entry)) + entry)
    return module, body


class ColdRelocationStart(unittest.TestCase):
    def test_no_start(self):
        self.assertIsNone(private_relocation_start(MAGIC))

    def test_anonymous_one_past(self):
        for bits in (32, 64):
            image, body = linked(bits)
            self.assertEqual(private_relocation_start(image),
                             dict(function_index=0, body_bytes=len(body), body_sha256=hashlib.sha256(body).hexdigest(),
                                  address_bits=bits, relocations=1))

    def test_only_complete_pointer_relocations(self):
        for edit in (dict(raw=51), dict(slot=24), dict(suffix=b'\x01', named=True), dict(duplicate=True), dict(memidx=1)):
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                private_relocation_start(linked(64, **edit)[0])


if __name__ == '__main__':
    unittest.main()
