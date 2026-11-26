"""One wasi-libc allocator for a checked group of independently linked C-family modules."""
import hashlib
from pathlib import Path
import subprocess

import artifacts
from compiler import compiler_environment
from guest_profile import Profile
from imports import inspect
import primary_layout
from qualification import HEX

ABI = "wasi-libc-dlmalloc-v1"
MEMBERS = ("dlmalloc.c.obj", "sbrk.c.obj")
BOUNDS = ("__heap_base", "__heap_end")


def signatures(width):
    pointer = "i" + str(width)
    return {
        "malloc": ([pointer], [pointer]), "calloc": ([pointer, pointer], [pointer]),
        "realloc": ([pointer, pointer], [pointer]), "free": ([pointer], []),
        "aligned_alloc": ([pointer, pointer], [pointer]),
        "posix_memalign": ([pointer, pointer, pointer], ["i32"]),
        "malloc_usable_size": ([pointer], [pointer]), "sbrk": ([pointer], [pointer]),
    }


def arguments(parser):
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--provide-allocator", action="store_true",
                       help="provide the wasi-libc allocator for a checked primary layout")
    group.add_argument("--import-allocator", nargs=3, metavar=("MODULE", "PROVIDER_WASM", "RECEIPT_SHA256"),
                       help="resolve the C-family allocation interface to a checked provider")


def heap_base(layout, memory):
    floor = max(region["end"] for region in layout["regions"].values())
    bits = memory["width"] - memory["adm_bits"]
    if memory["tagged"] and memory["width"] == 64:
        bits = min(bits, 48)
    if floor >= 1 << bits or memory["minimum"] << 16 >= 1 << bits:
        raise ValueError("shared allocator heap bounds must be representable primary addresses")
    return floor


def select(options, layout, memories, contracts):
    if not (options.provide_allocator or options.import_allocator):
        return None
    if not layout:
        raise ValueError("a shared allocator requires --primary-layout and a checked primary memory import")
    owner = primary_layout.primary_import(memories)
    floor = heap_base(layout, owner["memory"])
    if options.provide_allocator:
        return dict(abi=ABI, provider=layout["module"], heap_base=floor, role="provider")
    name, filename, approved = options.import_allocator
    if name == layout["module"] or name not in layout["regions"]:
        raise ValueError("--import-allocator must name another participant in this primary layout")
    data, peer = primary_layout.checked_peer(name, filename, approved, layout, owner)
    allocator = dict(abi=ABI, provider=name, heap_base=floor, role="consumer",
                     artifact_sha256=peer["artifact_sha256"], receipt_sha256=approved)
    check_group_member(data, peer, owner, allocator, approved)
    selected = contracts.setdefault(name, {"sha256": peer["artifact_sha256"], "functions": {}})
    if selected["sha256"] != peer["artifact_sha256"]:
        raise ValueError("allocator and guest import select different provider binaries")
    for function, (params, results) in signatures(owner["memory"]["width"]).items():
        selected["functions"][function] = {"params": params, "results": results}
    return allocator


def link_flags(allocator, profile, reactor):
    if allocator is None:
        return []
    names = signatures(profile.address_bits)
    if allocator["role"] == "provider":
        flags = ["-Wl,--heap-base=" + str(allocator["heap_base"])]
        flags.extend("-Wl,--export=" + name for name in (*names, *BOUNDS))
    else:
        # Keep the complete bridge even if the first application uses just one
        # entry. Audit the exact imports of the final Wasm, including sbrk.
        flags = ["-Wl,--undefined=" + name for name in names]
    if reactor:
        # Without an explicit ctor entry LLD wraps EVERY export of a command
        # with ctors/dtors; a shared allocator can be called during other ctors.
        flags.append("-Wl,--export=__wasm_call_ctors")
    return flags


def link_inputs(allocator, work, profile, toolchain, record, isa_flags, compile_native):
    if allocator is None:
        return []
    if allocator["role"] == "consumer":
        bridge = work / "wros-allocator-client.o"
        compile_native([*record["runtime_cc"], *isa_flags, "-x", "c", "-std=c11", "-O2", "-fno-builtin",
                        '-DWROS_ALLOCATOR_MODULE="' + allocator["provider"] + '"', "-c",
                        Path(__file__).with_name("shared_allocator.c"), "-o", bridge])
        return [bridge]
    # Force these exact objects from make_command's verified target sysroot
    # into the link. Strong replacements conflict even if supplied in a user
    # object or an extracted archive member; lazy libc extraction cannot choose
    # an unrelated allocator or grow callback for these public entry points.
    archive = Path(record["libc_archive"])
    objects = []
    pins = {}
    for member in MEMBERS:
        path = work / member
        with path.open("wb") as output:
            subprocess.run([toolchain / "bin/llvm-ar", "p", archive, member], stdout=output,
                           env=compiler_environment(toolchain), check=True)
        data = artifacts.read_bounded(path)
        if not any(name == "linking" for _, _, name, _ in artifacts.sections(data)):
            raise ValueError("expected target wasi-libc allocator member " + member)
        pins[member] = hashlib.sha256(data).hexdigest()
        objects.append(path)
    allocator["members"] = pins
    return objects


def check_bounds(data, width, expected):
    """Read LLD's exported absolute data symbols as immutable Wasm globals."""
    indices = {}
    for start, _, _, body in artifacts.sections(data):
        if data[start] == 7:
            for _ in range(body.count()):
                name, kind, index = body.name(), body.byte(), body.uint()
                if name in expected:
                    if kind != 3 or index in indices:
                        raise ValueError("invalid shared allocator heap bound export")
                    indices[index] = name
            body.end()
    if set(indices.values()) != expected.keys():
        raise ValueError("missing linker-defined shared allocator heap bounds")
    for start, _, _, body in artifacts.sections(data):
        if data[start] == 6:
            for index in range(body.count()):
                kind, mutable = body.value(), body.byte()
                name = indices.get(index)
                if name:
                    if (mutable or kind != "i" + str(width)
                            or primary_layout.address(body, width) != expected[name]):
                        raise ValueError("linked shared allocator bound differs from the layout: " + name)
                    if index == max(indices):
                        return
                else:
                    # Other globals emitted by the SDK's static Wasm linker.
                    opcode = body.byte()
                    if opcode in (0x41, 0x42, 0xd0):
                        body.sint({0x41: 32, 0x42: 64, 0xd0: 33}[opcode])
                    elif opcode in (0x23, 0xd2):
                        body.uint()
                    elif opcode in (0x43, 0x44):
                        body.take(4 if opcode == 0x43 else 8)
                    elif opcode == 0xfd and body.uint() == 12:
                        body.take(16)
                    else:
                        raise ValueError("unsupported linked global before shared allocator heap bounds")
                    if body.byte() != 0x0b:
                        raise ValueError("expected a constant linked global before shared allocator heap bounds")
    raise ValueError("missing shared allocator heap bound global")


def verify(data, allocator, layout, owner, profile, guests):
    """Reinspect a trusted receipt's allocator ABI against its actual linked bytes."""
    memory = owner["memory"]
    if (profile.address_bits, profile.adm_bits, profile.mte, profile.threads) != (
            memory["width"], memory["adm_bits"], memory["tagged"], memory["shared"]):
        raise ValueError("shared allocator receipt profile differs from primary memory ABI")
    if not isinstance(allocator, dict) or allocator.get("abi") != ABI or layout is None:
        raise ValueError("expected a shared allocator build receipt")
    provider = allocator.get("provider")
    floor = heap_base(layout, memory)
    if (not isinstance(provider, str) or provider not in layout["regions"]
            or type(allocator.get("heap_base")) is not int or allocator["heap_base"] != floor):
        raise ValueError("shared allocator differs from the primary layout")
    exports = {}
    imports = inspect(data, memory_details=True, defined_function_exports=exports)
    zeros = [row for row in imports if row["kind"] == 2 and row["index"] == 0]
    if (any(row["kind"] == 3 for row in imports)
            or zeros != [dict(kind=2, index=0, module=owner["module"], name=owner["name"], memory=memory)]):
        raise ValueError("shared allocator lacks the selected primary memory import")
    functions = signatures(memory["width"])
    fields = {"abi", "provider", "role", "heap_base"}
    if provider == layout["module"]:
        pins = allocator.get("members")
        if (allocator.get("role") != "provider" or set(allocator) != fields | {"members"}
                or not isinstance(pins, dict) or pins.keys() != set(MEMBERS)
                or any(not isinstance(pin, str) or not HEX.fullmatch(pin) for pin in pins.values())
                or any(exports.get(name) != sig for name, sig in functions.items())):
            raise ValueError("shared allocator lacks the provider's locally defined wasi-libc interface")
        check_bounds(data, memory["width"], {"__heap_base": floor, "__heap_end": memory["minimum"] << 16})
    else:
        pins = ("artifact_sha256", "receipt_sha256")
        if (allocator.get("role") != "consumer" or set(allocator) != fields | set(pins)
                or any(not isinstance(allocator[k], str) or not HEX.fullmatch(allocator[k]) for k in pins)):
            raise ValueError("invalid shared allocator consumer receipt")
        contract = (guests or {}).get(provider)
        if not isinstance(contract, dict) or contract.get("sha256") != allocator["artifact_sha256"]:
            raise ValueError("shared allocator import differs from the guest contract")
        linked = [(row["name"], (row["params"], row["results"])) for row in imports
                  if row["kind"] == 0 and row["module"] == provider and row["name"] in functions]
        if len(linked) != len(functions) or dict(linked) != functions:
            raise ValueError("incomplete shared allocator function imports or pointer ABI mismatch")
        if any(contract.get("functions", {}).get(name) != {"params": sig[0], "results": sig[1]}
               for name, sig in functions.items()):
            raise ValueError("shared allocator signatures differ from the guest contract")


def check_group_member(data, record, owner, selected, approved):
    peer = record.get("shared_allocator")
    if not selected or not isinstance(peer, dict) or peer.get("provider") != selected["provider"]:
        raise ValueError("primary layout participants must name the same shared allocator")
    verify(data, peer, record["primary_layout"], owner, Profile.from_receipt(record.get("profile")),
           record.get("guest_imports"))
    if peer["role"] == "provider":
        pins = record["artifact_sha256"], approved
    else:
        pins = peer["artifact_sha256"], peer["receipt_sha256"]
    if pins != (selected["artifact_sha256"], selected["receipt_sha256"]):
        raise ValueError("primary layout participants selected different allocator builds")
