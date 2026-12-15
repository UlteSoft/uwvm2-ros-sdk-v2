"""Check wrrs memory policy on small, deterministic Core modules without launching a guest."""
import argparse
from pathlib import Path
import sys
import tempfile


def module(extra=(), *, export=0, alias=False, primary=b"\x00\x01", imported=False):
    # All lengths in these small fixtures fit in one unsigned LEB byte.
    def section(tag, data):
        if len(data) >= 128:
            raise ValueError("fixture section too large")
        return bytes((tag, len(data))) + data

    image = b"\0asm\1\0\0\0" + section(1, b"\1\x60\0\0")
    if imported:
        image += section(2, b"\1\3env\6memory\2" + primary)
    image += section(3, b"\1\0")
    declarations = tuple(extra) if imported else (primary, *extra)
    image += section(5, bytes([len(declarations)]) + b"".join(declarations))
    names = [b"\6_start\0\0"]
    if export is not None:
        names.append(b"\6memory\2" + bytes([export]))
    if alias:
        names.append(b"\5alias\2\1")
    image += section(7, bytes([len(names)]) + b"".join(names))
    return image + section(10, b"\1\2\0\x0b")


def check(sdk, work):
    sys.path.insert(0, str(sdk / "src/compilers/rust"))
    from driver import audit
    from profiles import secondary_memory, select
    first = secondary_memory(64, 16, 3, 0, 1, 5)
    second = secondary_memory(32, 0, 0, 16, 1, 1)
    profile = select("wasm32", eh=False, threads=False, mte=False)
    tagged = bytes((0x3f, 16, 1, 5, 0))
    plain = bytes((1, 1, 1))
    requests = [first, second]
    image = module([tagged, plain])
    total = 0

    def reject(fn, *args):
        nonlocal total
        try:
            fn(*args)
        except ValueError:
            total += 1
        else:
            raise AssertionError("unexpectedly accepted " + repr(args))

    work.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work) as directory:
        path = Path(directory) / "test.wasm"

        def validate(blob, expected=()):
            path.write_bytes(blob)
            audit(sdk, path, profile, None, expected)

        validate(module())
        validate(image, requests)
        reject(validate, image)
        reject(validate, module(), requests)
        reject(validate, image, requests[::-1])
        reject(validate, image, [first])
        reject(validate, module([tagged, plain], export=1), requests)
        reject(validate, module([tagged, plain], export=None), requests)
        reject(validate, module([tagged, plain], alias=True), requests)
        reject(validate, module([tagged, plain], imported=True), requests)
        reject(validate, module([tagged, plain], primary=b"\x04\x01"), requests)
        reject(validate, module([tagged, plain], primary=b"\x03\x01\x02"), requests)
        for field, value in (("width", 32), ("adm_bits", 12), ("page_shift", 16),
                             ("tagged", False), ("shared", False), ("minimum", 0), ("maximum", 6)):
            reject(validate, image, [dict(first, **{field: value}), second])

    for row in [(16, 0, 0, 16, 1, 1), (32, -1, 0, 16, 1, 1), (32, 32, 0, 0, 0, 1),
                (64, 3, 1, 0, 1, 1), (32, 0, 4, 0, 1, 1), (64, 16, -1, 0, 0, 1),
                (32, 0, 0, 8, 1, 1), (32, 0, 0, 16, -1, 1), (64, 0, 2, 0, 2, 1),
                (32, 8, 0, 16, 1, 257), (64, 4, 1, 0, 1, (1 << 48) + 1),
                (64, 0, 0, 0, 0, 1 << 64), (32, 0, 0, 0, 0, 1 << 32)]:
        reject(secondary_memory, *row)
    print("PASS", 2, "accepted and", total, "rejected")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--work", type=Path, required=True)
    args = parser.parse_args()
    check(args.sdk.resolve(), args.work.resolve())
