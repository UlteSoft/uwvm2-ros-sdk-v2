"""Inspect the fixture's compiled memory types and instruction operands."""
from artifacts import sections
from imports import Reader, inspect


def expect(label, actual, wanted):
    if actual != wanted:
        raise ValueError(f"{label}: expected {wanted!r}, observed {actual!r}")


def memory_type(mode):
    pages = 4097 if mode == "plain" else 1
    return dict(width=32, adm_bits=0 if mode == "plain" else 4, tagged=mode == "mte",
                shared=False, page_shift=16, minimum=pages, maximum=pages)


TYPE_BYTES = {"plain": "01 81 20 81 20", "adm": "11 04 01 01", "mte": "31 04 01 01"}
TAG_OPERATIONS = {
    0x01010021: "memtag.extract", 0x01010022: "memtag.insert", 0x01010023: "memtag.tagbits",
    0x01010024: "memtag.startbit", 0x01010027: "memtag.load", 0x0101002B: "memtag.store",
}
OWNER_FUNCTIONS = {
    "plain": {"copy_record": (["i32"], ["i32"])},
    "adm": {},
    "mte": {"prepare": ([], ["i32"])},
}
OWNER_BODIES = {
    "plain": [[("i32.store", 0, 0), ("i32.store", 0, 4), ("i32.store", 0, 8),
               ("memory.copy", 0, 0), ("i32.load", 0, 0), ("i32.load", 0, 8), ("i32.load", 0, 4)]],
    "adm": [],
    "mte": [[("memtag.tagbits", 0), ("memtag.startbit", 0), ("memtag.insert", 0), ("memtag.store", 0),
             ("memtag.load", 0), ("memtag.extract", 0), ("memtag.insert", 0)]],
}
READER_BODY = [("i32.store", 0, 0), ("i32.store", 0, 0), ("i32.store", 1, 0),
               ("i32.load", 0, 0), ("i32.load", 0, 0), ("i32.load", 1, 0x1234), ("i32.load", 1, 0)]


def decode_body(body):
    """Read at instruction boundaries. Only the opcodes used by these WAT files are expected."""
    for _ in range(body.count()):
        body.uint()
        body.value()
    operations, constants = [], []
    while body.position < len(body.data):
        opcode = body.byte()
        if opcode in (0x00, 0x0B, 0x47):  # unreachable, end, i32.ne
            continue
        if opcode == 0x04:  # if with empty block type
            expect("if block type", body.byte(), 0x40)
        elif opcode in (0x10, 0x20, 0x21):  # call, local.get, local.set
            body.uint()
        elif opcode == 0x41:  # i32.const
            constants.append(f"0x{body.sint(32) & 0xffffffff:08x}")
        elif opcode in (0x28, 0x36):
            alignment = body.uint()
            if alignment not in (0x02, 0x42):
                raise ValueError(f"unexpected i32 memarg alignment flags {alignment:#x}")
            memory = body.uint() if alignment & 0x40 else 0
            operations.append(("i32.load" if opcode == 0x28 else "i32.store", memory, body.uint()))
        elif opcode == 0xFC:
            expect("bulk-memory opcode", body.uint(), 10)
            operations.append(("memory.copy", body.uint(), body.uint()))
        elif opcode == 0xFF:
            operations.append((TAG_OPERATIONS[body.uint()], body.uint()))
        else:
            raise ValueError(f"unexpected fixture opcode {opcode:#x}")
    return dict(memory_operations=operations, i32_constants=constants)


def decode(path):
    data = path.read_bytes()
    memories, functions = {}, {}
    imports = inspect(data, memory_details=True, memory_limits=True,
                      defined_memory_exports=memories, defined_function_exports=functions)
    types, bodies = [], []
    for start, _, _, section in sections(data):
        if data[start] == 5:
            for _ in range(section.count()):
                begin = section.position
                section.limits(memory=True)
                types.append(section.data[begin:section.position].hex(" "))
            section.end()
        elif data[start] == 10:
            for _ in range(section.count()):
                bodies.append(decode_body(Reader(section.take(section.uint()))))
            section.end()
    return dict(imports=imports, defined_type_bytes=types, memory_exports=memories,
                function_exports=functions, bodies=bodies)


def check_owner(module, receipt, mode):
    detail = memory_type(mode)
    expect(f"{mode} owner imports", module["imports"], [])
    expect(f"{mode} owner declarations", module["defined_type_bytes"], [TYPE_BYTES[mode]])
    expect(f"{mode} owner memory export", module["memory_exports"], {"linear": detail})
    expect(f"{mode} owner function exports", module["function_exports"], OWNER_FUNCTIONS[mode])
    expect(f"{mode} owner instructions", [b["memory_operations"] for b in module["bodies"]], OWNER_BODIES[mode])
    expect(f"{mode} owner receipt", receipt["memories"], [
        dict(kind="defined", index=0, memory=detail, explicit_adm=mode != "plain", explicit_page_size=False)])


def check_reader(module, receipt, mode, plain_hash, masked_hash):
    """Check final imports against both owners, including the provider hashes in the WAT receipt."""
    imports, declarations, memory_bindings, guest_bindings = [], [], [], {}
    owners = (("app.plain", "plain", plain_hash), ("app.masked", mode, masked_hash))
    for index, (alias, owner, sha) in enumerate(owners):
        detail = memory_type(owner)
        binding = dict(index=index, module=alias, name="linear", memory=detail)
        declarations.append(dict(binding, kind="import", explicit_adm=owner != "plain", explicit_page_size=False))
        memory_bindings.append(dict(binding, sha256=sha))
        flags = int(TYPE_BYTES[owner].split()[0], 16)
        imports.append(dict(binding, kind=2, limits=(flags, detail["minimum"], detail["maximum"])))
        if OWNER_FUNCTIONS[owner]:
            (field, (params, results)), = OWNER_FUNCTIONS[owner].items()
            imports.append(dict(module=alias, name=field, kind=0, params=params, results=results))
            signature = dict(export_index=0, params=params, results=results)
            guest_bindings[alias] = dict(sha256=sha, functions={field: signature})
    # Function and memory imports have independent index spaces.
    for kind in (0, 2):
        expect(f"{mode} reader imports of kind {kind}", [i for i in module["imports"] if i["kind"] == kind],
               [i for i in imports if i["kind"] == kind])
    expect(f"{mode} reader import count", len(module["imports"]), len(imports))
    expect(f"{mode} reader local memories", module["defined_type_bytes"], [])
    expect(f"{mode} reader scalar instructions", [b["memory_operations"] for b in module["bodies"]], [READER_BODY])
    expect(f"{mode} reader receipt declarations", receipt["memories"], declarations)
    expect(f"{mode} reader memory bindings", receipt["memory_imports"], memory_bindings)
    expect(f"{mode} reader function bindings", receipt["guest_imports"], guest_bindings)
