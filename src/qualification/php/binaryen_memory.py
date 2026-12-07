"""Verify the WROS Binaryen producer's binary memory types and memory-tag expressions."""
import argparse
from pathlib import Path
import subprocess

MAGIC = b"\0asm\x01\0\0\0"
# Wire signatures for the 24 production FF-prefixed operations. Arguments and
# any result use the addressed memory's index type, including for memory 1.
OPERATIONS = (
    (0x20, 0, True), (0x21, 1, True), (0x22, 2, True), (0x23, 0, True),
    (0x24, 0, True), (0x25, 2, True), (0x26, 2, True), (0x27, 1, True),
    (0x28, 1, True), (0x29, 2, True), (0x2a, 2, True), (0x2b, 2, False),
    (0x2c, 2, False), (0x2d, 1, True), (0x2e, 2, True), (0x2f, 2, True),
    (0x36, 3, True), (0x37, 4, True), (0x38, 4, True), (0x40, 2, True),
    (0x41, 2, True), (0x42, 2, True), (0x43, 2, True), (0x44, 2, True),
)


def uint(value):
    result = bytearray()
    while value >= 128:
        result.append((value & 127) | 128)
        value >>= 7
    result.append(value)
    return bytes(result)


def field(data):
    return uint(len(data)) + data


def section(tag, data):
    return bytes([tag]) + field(data)


def memory(bits, adm=None, tagged=False, maximum=None):
    flags = (4 if bits == 64 else 0) | (16 if adm is not None else 0)
    flags |= (32 if tagged else 0) | (1 if maximum is not None else 0)
    return bytes([flags]) + (bytes([adm]) if adm is not None else b"") + b"\0" + (
        uint(maximum) if maximum is not None else b"")


def module(bits, selected, *, imported=False, expression=True, other_width=False,
           operation=None, address=None):
    # If the selected memory is defined, the imported memory precedes it.
    # In the opposite case the plain *defined* memory has index 1.
    index = int(not imported) if address is None else address
    plain = memory(32 if bits == 64 else 64)
    imported_memory, local_memory = (selected, plain) if imported else (plain, selected)
    imports = b"\1" + field(b"host") + field(b"buffer") + b"\2" + imported_memory
    opcode = b"\x42" if (bits == 64) != other_width else b"\x41"
    code = bytearray(b"\0")  # local declarations
    patterns = []
    if expression:
        for suffix, operands, result in OPERATIONS if operation is None else (operation,):
            code.extend((opcode + b"\0") * operands)
            instr = b"\xff" + uint(0x01010000 | suffix) + uint(index)
            code.extend(instr)
            patterns.append(instr)
            if result:
                code.append(0x1a)
    code.append(0x0b)
    guest = (MAGIC + section(1, b"\1\x60\0\0") + section(2, imports) +
             section(3, b"\1\0") + section(5, b"\1" + local_memory) +
             section(7, b"\1" + field(b"entry") + b"\0\0") + section(10, b"\1" + field(code)))
    return guest, patterns


def memory_sections(wasm):
    """Read the two section envelopes containing this fixture's memory types."""
    result = {}
    pos = len(MAGIC)
    while pos < len(wasm):
        tag = wasm[pos]
        pos += 1
        size = shift = 0
        while True:
            byte = wasm[pos]
            pos += 1
            size |= (byte & 127) << shift
            if byte < 128:
                break
            shift += 7
        if tag in (2, 5):
            result[tag] = wasm[pos:pos + size]
        pos += size
    return result


def positive_sleb(value):
    """Encode a nonnegative signed Wasm integer immediate."""
    data = bytearray(uint(value))
    if data[-1] & 0x40:
        data[-1] |= 0x80
        data.append(0)
    return bytes(data)


def first_function(wasm):
    """Extract this fixture's only code body, including local declarations."""
    def read_uint(pos):
        value = 0
        for shift in range(0, 35, 7):
            byte = wasm[pos]
            pos += 1
            value |= (byte & 127) << shift
            if byte < 128:
                return value, pos
        raise ValueError("invalid section length")

    pos = len(MAGIC)
    while pos < len(wasm):
        tag = wasm[pos]
        length, pos = read_uint(pos + 1)
        end = pos + length
        if tag == 10:
            count, pos = read_uint(pos)
            size, pos = read_uint(pos)
            if count != 1 or pos + size != end:
                raise ValueError("expected one complete code body")
            return wasm[pos:end]
        pos = end
    raise ValueError("missing code section")


def qualify_masked_offsets(tool, work):
    """Exercise constant and variable addresses in both directions of offset folding."""
    total = 0
    for bits in (32, 64):
        typ, const, add = (b"\x7f", b"\x41", b"\x6a") if bits == 32 else (b"\x7e", b"\x42", b"\x7c")
        for adm, tagged in ((None, False), (16, False), (16, True)):
            decl = memory(bits, adm, tagged)
            for store in (False, True):
                access = b"\x3a" if store else b"\x2d"
                signature = b"\x60\x01" + typ + (b"\0" if store else b"\1\x7f")
                for label, base in (("cross", (1 << (bits - 16)) - 4), ("within", 2048), ("variable", None)):
                    dynamic = base is None
                    address = b"\x20\0" + const + b"\x08" + add if dynamic else const + positive_sleb(base)
                    opcode = (b"\x41\x01" if store else b"") + access + b"\0" + bytes([0 if dynamic else 8])
                    body = b"\0" + address + opcode + b"\x0b"
                    source = (MAGIC + section(1, b"\1" + signature) + section(3, b"\1\0") +
                              section(5, b"\1" + decl) + section(7, b"\1" + field(b"access") + b"\0\0") +
                              section(10, b"\1" + field(body)))
                    name = f"{bits}-{adm or 0}-{int(tagged)}-{'store' if store else 'load'}-{label}"
                    original = work / (name + ".wasm")
                    original.write_bytes(source)
                    for opt in ("optimize-instructions", "optimize-added-constants", "optimize-added-constants-propagate"):
                        out = work / (name + "-" + opt + ".wasm")
                        subprocess.run([tool, original, "--all-features", "--disable-compact-imports",
                                        "--low-memory-unused", "--" + opt, "-o", out], check=True)
                        actual = first_function(out.read_bytes())
                        if dynamic:
                            offset = 0 if adm or opt == "optimize-instructions" else 8
                            if (add in actual) != (offset == 0):
                                raise ValueError(f"{out.name}: unexpected pointer addition in {actual.hex()}")
                        else:
                            offset = 8 if adm and label == "cross" else 0
                        if not actual.endswith(access + b"\0" + bytes([offset]) + b"\x0b"):
                            raise ValueError(f"{out.name}: unexpected memory offset in {actual.hex()}")
                        total += 1
    return total


def qualify_memory_links(shell, work):
    """Instantiate pairs through Binaryen's real export/import resolver."""
    def binary(data):
        return '(module binary "' + ''.join(f'\\{byte:02x}' for byte in data) + '")'

    formats = [(width, adm, tagged) for width in (32, 64)
               for adm, tagged in ((None, False), (0, False), (4, False),
                                   (16, False), (4, True), (16, True))]
    tests = []
    for index, (width, adm, tagged) in enumerate(formats):
        registered = f"owner{index}"
        owner = memory(width, adm, tagged)
        tests += [binary(MAGIC + section(5, b"\1" + owner) +
                        section(7, b"\1" + field(b"m") + b"\2\0")), f'(register "{registered}")']
        for other_width, other_adm, other_tagged in formats:
            demand = memory(other_width, other_adm, other_tagged)
            imported = b"\1" + field(registered.encode()) + field(b"m") + b"\2" + demand
            module_text = binary(MAGIC + section(2, imported))
            matches = (width, adm or 0, tagged) == (other_width, other_adm or 0, other_tagged)
            tests.append(module_text if matches else f'(assert_unlinkable {module_text} "incompatible memory")')
    program = work / "memory-imports.wast"
    program.write_text("\n".join(tests) + "\n")
    subprocess.run([shell, program], check=True)
    return len(formats) ** 2


def qualify(tool, work, shell=None):
    work.mkdir(parents=True, exist_ok=False)
    total = 0

    def check(name, fixture, valid):
        nonlocal total
        contents, instructions = fixture
        source, out = work / (name + ".wasm"), work / (name + ".out.wasm")
        source.write_bytes(contents)
        run = subprocess.run([tool, source, "--all-features", "--disable-compact-imports",
                              "--vacuum", "-o", out], capture_output=True)
        if (run.returncode == 0) != valid:
            raise ValueError(f"{name}: return code {run.returncode}; {run.stderr.decode(errors='replace')}")
        if valid:
            emitted = out.read_bytes()
            if memory_sections(emitted) != memory_sections(contents):
                raise ValueError(f"{name}: memory import or definition changed in the binary")
            if any(emitted.count(instr) != 1 for instr in instructions):
                raise ValueError(f"{name}: lost, duplicated or retargeted a memory-tag operation")
            # Consume the emitted module independently a second time.
            subprocess.run([tool, out, "--all-features", "--disable-compact-imports",
                            "--vacuum", "-o", work / (name + ".roundtrip.wasm")], check=True)
        total += 1

    for bits in (32, 64):
        for origin in (False, True):
            label = f"mem{bits}-" + ("import" if origin else "defined")
            for width in (4, 8, 16):
                check(f"{label}-adm{width}", module(bits, memory(bits, width, True), imported=origin), True)
            for width in (None, 0, 1, 3, bits - 1):
                check(f"{label}-plain{width}", module(bits, memory(bits, width), imported=origin, expression=False), True)
            for bad in (None, 0, 3, bits):
                check(f"{label}-badmask{bad}", module(bits, memory(bits, bad, True), imported=origin), False)
            check(label + "-ordinary-op", module(bits, memory(bits), imported=origin), False)
            check(label + "-other-index", module(bits, memory(bits, 8, True),
                  imported=origin, address=int(origin)), False)
            check(label + "-operand-width", module(bits, memory(bits, 16, True),
                  imported=origin, other_width=True), False)
            check(label + "-unregistered-op", module(bits, memory(bits, 8, True),
                  imported=origin, operation=(0x30, 0, True)), False)
    max_pages = 1 << (48 - 16)
    for maximum, valid in ((max_pages, True), (max_pages + 1, False)):
        check(f"tagged64-max{maximum}", module(64, memory(64, 4, True, maximum)), valid)
    check("ordinary-adm4-width60", module(64, memory(64, 4, maximum=max_pages + 1), expression=False), True)
    offset_count = qualify_masked_offsets(tool, work)
    print(f"{total} binary memory fixtures and {offset_count} address-folding checks passed, including all {len(OPERATIONS)} tag operations")
    if shell is not None:
        print(f"{qualify_memory_links(shell, work)} memory import and definition combinations passed")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--wasm-opt", required=True, type=Path)
    parser.add_argument("--wasm-shell", type=Path, help="also run the cross-module memory type checks")
    parser.add_argument("--work", required=True, type=Path)
    args = parser.parse_args()
    qualify(args.wasm_opt, args.work, args.wasm_shell)
