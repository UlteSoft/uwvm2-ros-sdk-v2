"""Wasm-only C and C++ compiler driver. Validate imports before publishing output."""
import argparse
import hashlib
import json
import re
import subprocess
import tempfile
from pathlib import Path
from compiler import make_command
from imports import inspect
import artifacts
import qualification
import optional_isa
import primary_layout
import shared_allocator

ROOT = Path(__file__).resolve().parents[1]


def public_include_dirs(language):
    include = ROOT / "include/u2rosv2"
    directory = "c++" if language == "cpp" else "c"
    directories = [include / "universal" / directory]
    receipt = ROOT / "selection.json"
    if receipt.is_file():
        selection = json.loads(receipt.read_text())
        platform = selection["platform"]
        if selection["language"] != language or not re.fullmatch(r"[a-z0-9][a-z0-9_-]*", platform):
            raise ValueError("invalid installed language or platform in selection.json")
        adapter = include / "platform" / platform / directory
        if adapter.is_dir():
            directories.append(adapter)
    return directories


def sysroot_link_flags(names, compile_only):
    """Select guest archives from the receipt-verified library search path."""
    if compile_only and names:
        raise ValueError("-l requires a final link")
    allowed = {"wasi-emulated-getpid", "wasi-emulated-mman", "wasi-emulated-process-clocks",
               "wasi-emulated-signal", "dl", "crypt", "m", "pthread", "resolv", "rt", "util", "xnet",
               "c++experimental", "c-printscan-no-floating-point", "c-printscan-long-double"}
    if any(name not in allowed for name in names):
        raise ValueError("unknown bundled sysroot library")
    formatters = {"c-printscan-no-floating-point", "c-printscan-long-double"}.intersection(names)
    if len(formatters) > 1:
        raise ValueError("select only one libc printf/scanf implementation")
    flags = ["-l" + name for name in names]
    if not compile_only and not formatters:
        flags.append("-lc-printscan-long-double")
    return flags


def memory_maximum_bytes(profile, pages, option):
    """Translate a 64 KiB page count to a representable Wasm linker limit."""
    usable_bits = profile.address_bits - profile.adm_bits
    if profile.mte:
        usable_bits = min(usable_bits, 28 if profile.address_bits == 32 else 48)
    limit = min((1 << 64) - 1, 1 << usable_bits) // 65536
    if type(pages) is not int or not 1 <= pages <= limit:
        raise ValueError(f"{option} must be between 1 and {limit}")
    return pages * 65536


def owned_memory_link_flags(profile, pages, imported_pages, memories, compile_only):
    """Set the maximum of the module's own primary memory."""
    if pages is None:
        return []
    if compile_only or imported_pages is not None or any(row["index"] == 0 for row in memories):
        raise ValueError("--max-memory-pages requires a final link with module-defined primary memory")
    size = memory_maximum_bytes(profile, pages, "--max-memory-pages")
    return [f"-Wl,--max-memory={size}"]


def shared_memory_link_flags(profile, pages, *, wasi_crt=False):
    """Select a bounded import from the application's own memory-only module."""
    if pages is None:
        return []
    if not profile.threads:
        raise ValueError("--shared-memory-pages requires a thread profile")
    size = memory_maximum_bytes(profile, pages, "--shared-memory-pages")
    flags = ["-Wl,--import-memory", f"-Wl,--max-memory={size}"]
    if wasi_crt:
        # Preview1 callbacks resolve the command's own memory export. With a
        # shared owner, export the imported memory at the same index.
        if not profile.mte:
            flags.append("-Wl,--export-memory")
        # The host enters this libc function through an export. An application
        # that never calls pthread_create has no relocation to its archive member.
        flags.append("-Wl,--export=wasi_thread_start")
    return flags


def guest_bindings(contracts):
    """Check the receipt representation before accepting a declared guest import."""
    approved = {}
    if not isinstance(contracts, dict) or len(contracts) > 64:
        raise ValueError("invalid guest module contracts")
    for module, contract in contracts.items():
        if not re.fullmatch(r"app\.[a-z][a-z0-9_-]{0,62}", module, re.ASCII):
            raise ValueError("guest module name must be app.<lowercase application id>")
        if not isinstance(contract, dict) or set(contract) != {"sha256", "functions"}:
            raise ValueError("invalid guest module contract")
        if not isinstance(contract["sha256"], str) or not re.fullmatch("[0-9a-f]{64}", contract["sha256"]):
            raise ValueError("invalid guest module digest")
        functions = contract["functions"]
        if not isinstance(functions, dict) or not 0 < len(functions) <= 256:
            raise ValueError("expected 1..256 selected guest functions")
        for name, sig in functions.items():
            if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.-]{0,126}", name, re.ASCII):
                raise ValueError("invalid guest function export name")
            if not isinstance(sig, dict) or set(sig) != {"params", "results"} or any(
                    not isinstance(types, list) or len(types) > 32 or
                    any(t not in ("i32", "i64", "f32", "f64") for t in types) for types in sig.values()):
                raise ValueError("guest functions must use scalar numeric parameters and results")
            approved[module, name] = sig["params"], sig["results"]
    return approved


def read_guest_contracts(specs):
    contracts = {}
    for module, filename, names in specs:
        if module in contracts or len(contracts) >= 64:
            raise ValueError("duplicate or excessive guest module declarations")
        selected = names.split(",")
        if len(selected) > 256 or len(set(selected)) != len(selected):
            raise ValueError("duplicate or excessive guest function selections")
        data = artifacts.read_bounded(Path(filename))
        if any(name in ("linking", artifacts.NOTE) for _, _, name, _ in artifacts.sections(data)):
            raise ValueError("guest import provider must be a linked Wasm module")
        exports = {}
        inspect(data, defined_function_exports=exports)
        functions = {}
        for name in selected:
            if name not in exports:
                raise ValueError(f"provider lacks locally defined function export {module}.{name}")
            params, results = exports[name]
            functions[name] = {"params": params, "results": results}
        contracts[module] = {"sha256": hashlib.sha256(data).hexdigest(), "functions": functions}
    guest_bindings(contracts)
    return contracts


def memory_import_arguments(parser):
    shared_allocator.arguments(parser)
    parser.add_argument("--max-memory-pages", type=int, metavar="MAX",
                        help="maximum in 64 KiB pages for module-defined primary memory (final link only)")
    parser.add_argument("--guest-import", action="append", nargs=3, default=[],
                        metavar=("MODULE", "PEER_WASM", "FUNCTIONS"),
                        help="import selected comma-separated numeric functions from a linked app.<id> guest")
    parser.add_argument("--primary-layout", nargs=2, metavar=("PLAN_JSON", "MODULE"),
                        help="place linked static storage and stack in a named region of checked memory zero")
    parser.add_argument("--primary-layout-peer", action="append", nargs=3, default=[],
                        metavar=("MODULE", "PEER_WASM", "RECEIPT_SHA256"),
                        help="check every other module in a primary layout against its approved build receipt")
    parser.add_argument("--memory-import", action="append", nargs=4, default=[],
                        metavar=("INDEX", "MODULE", "FIELD", "PEER_WASM"),
                        help="bind a numbered memory import to a locally defined export in a linked guest")


def checked_memory_bindings(records):
    if not isinstance(records, list) or len(records) > 65536:
        raise ValueError("invalid guest memory import contracts")
    by_index = {}
    for row in records:
        if not isinstance(row, dict) or set(row) != {"index", "module", "name", "sha256", "memory"}:
            raise ValueError("invalid guest memory import record")
        index = row["index"]
        if type(index) is not int or not 0 <= index <= 65535 or index in by_index:
            raise ValueError("invalid or duplicate guest memory import index")
        if not re.fullmatch(r"app\.[a-z][a-z0-9_-]{0,62}", row["module"], re.ASCII):
            raise ValueError("memory provider must be an app.<lowercase application id> guest")
        if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_.-]{0,126}", row["name"], re.ASCII):
            raise ValueError("invalid guest memory field")
        if not re.fullmatch(r"[0-9a-f]{64}", row["sha256"]):
            raise ValueError("invalid guest memory provider digest")
        m = row["memory"]
        if not isinstance(m, dict) or set(m) != {"width", "adm_bits", "tagged", "page_shift",
                                                 "shared", "minimum", "maximum"}:
            raise ValueError("invalid guest memory type")
        if (type(m["width"]) is not int or m["width"] not in (32, 64) or
                type(m["adm_bits"]) is not int or not 0 <= m["adm_bits"] < m["width"] or
                type(m["tagged"]) is not bool or m["tagged"] and m["adm_bits"] < 4 or
                type(m["shared"]) is not bool or type(m["page_shift"]) is not int or
                m["page_shift"] not in (0, 16)):
            raise ValueError("invalid guest memory geometry")
        usable = m["width"] - m["adm_bits"]
        if m["tagged"] and m["width"] == 64:
            usable = min(usable, 48)
        limit = min((1 << usable) >> m["page_shift"], (1 << m["width"]) - 1)
        lo, hi = m["minimum"], m["maximum"]
        if (type(lo) is not int or not 0 <= lo <= limit or
                hi is None and m["shared"] or
                hi is not None and (type(hi) is not int or not lo <= hi <= limit)):
            raise ValueError("invalid guest memory page limits")
        by_index[index] = row
    return by_index


def read_memory_contracts(specs, compile_only=False):
    if specs and compile_only:
        raise ValueError("--memory-import is a final-link option")
    records = []
    for index, module, field, path in specs:
        data = artifacts.read_bounded(Path(path))
        if any(name in ("linking", artifacts.NOTE) for _, _, name, _ in artifacts.sections(data)):
            raise ValueError("memory import provider must be a linked Wasm module")
        exports = {}
        inspect(data, defined_memory_exports=exports)
        if field not in exports:
            raise ValueError(f"provider lacks locally defined memory export {module}.{field}")
        records.append(dict(index=int(index), module=module, name=field,
                            sha256=hashlib.sha256(data).hexdigest(), memory=exports[field]))
    checked_memory_bindings(records)
    return records


def primary_import_flags(profile, contracts, shared_pages):
    primary = checked_memory_bindings(contracts).get(0)
    if primary is None:
        return []
    if shared_pages is not None:
        raise ValueError("select one owner for primary memory")
    m = primary["memory"]
    if (m["width"], m["adm_bits"], m["tagged"], m["shared"], m["page_shift"]) != (
            profile.address_bits, profile.adm_bits, profile.mte, profile.threads, 16):
        raise ValueError("selected primary import differs from the C-family memory ABI")
    # -Xlinker keeps the module/field comma inside one linker argument.
    flags = ["-Xlinker", "--import-memory=" + primary["module"] + "," + primary["name"],
             "-Wl,--export-memory", "-Wl,--initial-memory=" + str(m["minimum"] << 16)]
    if m["maximum"] is not None:
        flags.append("-Wl,--max-memory=" + str(m["maximum"] << 16))
    return flags


def audit(data, profile, shared_memory_pages=None, *, memory64=None, guest_imports=None, memory_imports=None,
          max_memory_pages=None, selected_platform=None):
    """Allow exact ROS signatures and the selected pointer-width Preview1 ABI.

    Preview1 does not standardize memory64: the matching UWVM sysroot uses
    explicit *_wasm64 imports. Neither spelling grants runtime permission.
    """
    abi = json.loads((ROOT / "share/abi/ros.json").read_text())
    approved = {(abi["module"], r["name"]): (r["wasm_signature"]["parameters"], r["wasm_signature"]["results"])
                for r in abi["operations"]}
    sel_plat = selected_platform
    if not sel_plat or sel_plat == "generic":
        sel_file = ROOT / "selection.json"
        if not sel_file.is_file() and ROOT.parent.name == "libexec" and (ROOT.parent.parent / "selection.json").is_file():
            sel_file = ROOT.parent.parent / "selection.json"
        if sel_file.is_file():
            sel_plat = json.loads(sel_file.read_text()).get("platform", "generic")
    if sel_plat and sel_plat != "generic":
        ext_mod = f"uwvm_ros_v2.platform_extension.{sel_plat}.v1"
        for fn in ("version", "profile"):
            approved[ext_mod, fn] = ([], ["i32"])
        for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                   "feedback.submit", "feedback.take", "command.submit", "command.result",
                   "rt.compute", "rt.validate"):
            approved[ext_mod, fn] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
    suffix = "_wasm64" if profile.address_bits == 64 else ""
    pointer = "i" + str(profile.address_bits)
    for name in ("args_get", "args_sizes_get", "environ_get", "environ_sizes_get"):
        approved["wasi_snapshot_preview1", name + suffix] = ([pointer, pointer], ["i32"])
    approved["wasi_snapshot_preview1", "clock_res_get" + suffix] = (["i32", pointer], ["i32"])
    approved["wasi_snapshot_preview1", "clock_time_get" + suffix] = (["i32", "i64", pointer], ["i32"])
    approved["wasi_snapshot_preview1", "proc_exit" + suffix] = (["i32"], [])
    # libc stdio and the WASIp1 mmap emulation archive reference these exact ABI
    # signatures. The VM independently grants descriptor rights and preopens.
    descriptor_imports = {
        "fd_close": ["i32"],
        "fd_renumber": ["i32", "i32"],
        "fd_fdstat_get": ["i32", pointer],
        "fd_fdstat_set_flags": ["i32", "i32"],
        "fd_filestat_get": ["i32", pointer],
        "fd_prestat_get": ["i32", pointer],
        "fd_prestat_dir_name": ["i32", pointer, pointer],
        "fd_read": ["i32", pointer, pointer, pointer],
        "fd_readdir": ["i32", pointer, pointer, "i64", pointer],
        "fd_write": ["i32", pointer, pointer, pointer],
        "fd_seek": ["i32", "i64", "i32", pointer],
        "fd_pread": ["i32", pointer, pointer, "i64", pointer],
        "path_open": ["i32", "i32", pointer, pointer, "i32", "i64", "i64", "i32", pointer],
        "path_filestat_get": ["i32", "i32", pointer, pointer, pointer],
        "path_unlink_file": ["i32", pointer, pointer],
        "path_remove_directory": ["i32", pointer, pointer],
        "path_rename": ["i32", pointer, pointer, "i32", pointer, pointer],
        "random_get": [pointer, pointer],
        "poll_oneoff": [pointer, pointer, pointer, pointer],
    }
    for name, params in descriptor_imports.items():
        approved["wasi_snapshot_preview1", name + suffix] = (params, ["i32"])
    if profile.threads:
        approved["wasi", "thread-spawn"] = (["i32"], ["i32"])
        # libc's pthread scheduler still requires the VM's separate sched-yield grant.
        approved["wasi_snapshot_preview1", "sched_yield" + suffix] = ([], ["i32"])
    shared_memory_link_flags(profile, shared_memory_pages)
    selected_owner = False
    memory_types = []
    layouts = []
    allow_memory64 = profile.memory64_enabled(memory64)
    guests = guest_bindings(guest_imports) if guest_imports is not None else {}
    used_guests = set()
    memories = checked_memory_bindings(memory_imports if memory_imports is not None else [])
    used_memories = set()
    owned_memories = [] if max_memory_pages is not None else None
    for row in inspect(data, memory_limits=shared_memory_pages is not None, owned_memories=owned_memories,
                       memory_types=memory_types, memory_layouts=layouts, memory_details=True):
        if row["kind"] == 2 and row["index"] in memories:
            contract = memories[row["index"]]
            if any(row[key] != contract[key] for key in ("module", "name", "memory")):
                raise ValueError("linked memory import differs from the selected provider at index " + str(row["index"]))
            used_memories.add(row["index"])
            continue
        if (shared_memory_pages is not None and not selected_owner and row["kind"] == 2 and row["index"] == 0
                and (row["module"], row["name"]) == ("env", "memory")):
            flags, minimum, maximum = row["limits"]
            shared_flags = 7 if profile.address_bits == 64 else 3
            if profile.adm_bits:
                shared_flags |= 0x10 | (0x20 if profile.mte else 0)
            if flags != shared_flags or maximum != shared_memory_pages or not 0 < minimum <= maximum:
                raise ValueError(f"expected a bounded shared wasm{profile.address_bits} env.memory with the selected maximum")
            selected_owner = True
            continue
        key = (row["module"], row["name"])
        expected = approved.get(key)
        if key in guests:
            used_guests.add(key)
            expected = guests[key]
        if row["kind"] != 0 or expected != (row.get("params"), row.get("results")):
            raise ValueError(f"unauthorized import or signature {row['module']}.{row['name']}")
    if used_memories != memories.keys():
        raise ValueError("a selected guest memory is absent from the linked imports")
    if used_guests != guests.keys():
        raise ValueError("a selected guest function is absent from the linked imports")
    if max_memory_pages is not None:
        owned_memory_link_flags(profile, max_memory_pages, shared_memory_pages, memory_imports or [], False)
        if not owned_memories or owned_memories[0] != (0, max_memory_pages):
            raise ValueError("module-defined primary memory does not match its requested maximum")
    if memory_types and memory_types[0] != profile.address_bits:
        raise ValueError("primary linear memory width differs from the selected LLVM guest ABI")
    if not layouts and profile.adm_bits:
        raise ValueError("the selected ADM ABI requires a primary memory declaration")
    expected_layout = (profile.address_bits, profile.adm_bits, profile.mte, 16)
    if layouts and layouts[0] != expected_layout:
        raise ValueError("primary memory ADM, tag or page geometry differs from the selected C ABI")
    if not allow_memory64 and 64 in memory_types:
        raise ValueError("module declares a 64-bit memory with --no-memory64")
    if shared_memory_pages is not None and not selected_owner:
        raise ValueError("the final module does not import the selected shared memory")

def main(language, compile_native):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sources", nargs="+", type=Path)
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("--toolchain", type=Path)
    parser.add_argument("--sysroots", action="append", type=Path)
    parser.add_argument("--target", help="C/C++ pointer ABI (default: wasm64_adm16)")
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction, default=None,
                        help="allow 64-bit linear memory on the target VM (default: enabled for Core 3)")
    parser.add_argument("--core", choices=("mvp","3.0"))
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=None,
                        help="enable standard Wasm exception handling (bundled Core 3.0 default: on)")
    parser.add_argument("--sjlj", action=argparse.BooleanOptionalAction, default=None,
                        help="enable native setjmp across project and runtime frames (EH default: on without MTE)")
    if language == "cpp":
        parser.add_argument("--herbceptions", action=argparse.BooleanOptionalAction, default=True,
                            help="enable typed error returns (default), independently of traditional C++ EH")
    qualification.arguments(parser)
    optional_isa.arguments(parser)
    parser.add_argument("-pthread", "--threads", action="store_true", default=None)
    parser.add_argument("--no-threads", dest="threads", action="store_false", default=None)
    parser.add_argument("--shared-memory-pages", type=int, metavar="MAX",
                        help="import a bounded shared env.memory (final link only)")
    model = parser.add_mutually_exclusive_group()
    model.add_argument("--reactor", action="store_true", help="provide your own guest entry point")
    model.add_argument("--wasi-reactor", action="store_true", help="use the WASIp1 reactor CRT and export _initialize")
    parser.add_argument("-l", "--link-library", dest="libraries", action="append", default=[],
                        help="link a named bundled WASIp1 archive after the application inputs")
    parser.add_argument("--export", action="append", default=[])
    memory_import_arguments(parser)
    parser.add_argument("-O", choices=list("0123sz"))
    parser.add_argument("-g", "--debug", dest="g", action="store_true", default=None)
    parser.add_argument("--no-debug", dest="g", action="store_false", default=None)
    parser.add_argument("-c", "--compile-only", action="store_true")
    parser.add_argument("-I", "--include-dir", action="append", default=[], type=Path)
    parser.add_argument("-D", "--define", action="append", default=[], metavar="MACRO",
                        help="define an object-like or function-like preprocessor macro")
    parser.add_argument("--std", choices=("c11", "c17", "c23") if language == "c" else
                        ("c++98", "c++03", "c++11", "c++14", "c++17", "c++20", "c++23", "c++26"))
    if language == "cpp":
        parser.add_argument("-fconstexpr-steps", "--constexpr-steps", type=int, metavar="COUNT",
                            help="set Clang's C++ constant evaluation step limit")
    parser.add_argument("--platform", help="active SDK platform identifier")
    a = parser.parse_args()
    try:
        if a.compile_only and a.guest_import:
            raise ValueError("--guest-import is a final-link option")
        contracts = read_guest_contracts(a.guest_import)
        memories = read_memory_contracts(a.memory_import, a.compile_only)
        profile, selected = qualification.frontend_profile(a, language)
        a.memory64 = profile.memory64_enabled(a.memory64)
        if a.compile_only and a.shared_memory_pages is not None:
            raise ValueError("--shared-memory-pages is a final-link option")
        shared_flags = shared_memory_link_flags(profile, a.shared_memory_pages, wasi_crt=not a.reactor)
        shared_flags += owned_memory_link_flags(profile, a.max_memory_pages, a.shared_memory_pages, memories, a.compile_only)
        shared_flags += primary_import_flags(profile, memories, a.shared_memory_pages)
        layout = primary_layout.select(a, memories)
        shared_flags += primary_layout.link_flags(layout)
        allocator = shared_allocator.select(a, layout, memories, contracts)
        shared_flags += shared_allocator.link_flags(allocator, profile, a.reactor)
        layout_peers = primary_layout.check_peers(a.primary_layout_peer, layout, memories, contracts, allocator)
        library_flags = sysroot_link_flags(a.libraries, a.compile_only)
        disabled = optional_isa.restrictions(a, profile)
        if disabled and (a.require_qualified or selected is not None):
            raise ValueError("the selected strict release has no qualification for the reduced instruction set")
        admission = qualification.admit(language, a, profile, selected_release=selected)
        admission["optional_isa"] = optional_isa.receipt(a, profile)
        admission["memory64"] = a.memory64
        if any(not re.fullmatch(r"[a-zA-Z_]\w*", n,re.ASCII) for n in a.export):
            raise ValueError("invalid Wasm export name")
        sources=[p.resolve(strict=True) for p in a.sources]
        if a.output.resolve() in sources:
            raise ValueError("output aliases an input")
        if len(sources) > artifacts.MAX_MEMBERS:
            raise ValueError("too many compiler inputs")
        if any(p.suffix not in (".c",".cc",".cxx",".cpp",".C",".o",".a") for p in sources):
            raise ValueError("expected C/C++ sources or WROS .o/.a build artifacts")
        if a.compile_only and (len(sources) != 1 or sources[0].suffix in (".o", ".a") or a.reactor or a.wasi_reactor or a.export):
            raise ValueError("-c requires one source and no final-link options")
        if any(not re.fullmatch(r"[a-zA-Z_]\w*(?:\([^()\r\n\x00]*\))?(?:=[^\r\n\x00]*)?",
                                n, re.ASCII) for n in a.define):
            raise ValueError("invalid preprocessor definition")
        includes = [p.resolve(strict=True) for p in a.include_dir]
        if any(not p.is_dir() for p in includes):
            raise ValueError("include path is not a directory")
        with tempfile.TemporaryDirectory(dir=a.output.parent) as td:
            staged=Path(td)/("unit.o" if a.compile_only else "module.wasm")
            args = ["-O" + a.O, *("-I" + str(p) for p in public_include_dirs(language)), *(["-g"] if a.g else [])]
            args += optional_isa.flags(a, profile)
            args += ["-I" + str(p) for p in includes] + ["-D" + n for n in a.define]
            if a.std: args += ["-std=" + a.std]
            if language == "cpp" and a.constexpr_steps is not None:
                if not 1 <= a.constexpr_steps <= 4294967295:
                    raise ValueError("constexpr steps must be a positive 32-bit count")
                args.append(f"-fconstexpr-steps={a.constexpr_steps}")
            if a.compile_only: args += ["-c"]
            if a.reactor: args += ["-nostartfiles","-Wl,--no-entry"]
            if a.wasi_reactor: args.append("-mexec-model=reactor")
            args += shared_flags
            args += ["-Wl,--export="+n for n in a.export]
            # Resolve the compiler/sysroot first; require that exact profile for
            # every separately compiled input. Copy validated object bytes into
            # our private work directory so later path replacement cannot race.
            command, record = make_command(a.toolchain, a.sysroots, profile, language, args,
                                           verify=True, herbceptions=getattr(a, "herbceptions", None), sjlj=a.sjlj)
            admission["native_sjlj"] = record["sjlj"]
            admission.update(compiler_sha256=record["compiler_sha256"], sysroot_sha256=record["closure_sha256"])
            if record["compiler_sha256"] != record["sysroot_producer_sha256"]:
                admission["sysroot_producer_sha256"] = record["sysroot_producer_sha256"]
            inputs = artifacts.stage_inputs(sources, Path(td), profile.to_dict(), record["compiler_sha256"], record["closure_sha256"], a.toolchain, qualification.object_releases(admission), disabled=disabled, sjlj=record["sjlj"])
            if not a.compile_only:
                command.extend(optional_isa.link_flags(disabled, profile, record))
                allocator_inputs = shared_allocator.link_inputs(
                    allocator, Path(td), profile, a.toolchain, record, optional_isa.flags(a, profile),
                    lambda cmd: compile_native(cmd, record["compiler_sha256"]))
                inputs = [*allocator_inputs, *inputs]
            command += [*map(str, inputs), "-o",str(staged)]
            if not a.compile_only:
                if "herbceptions_archive" in record:
                    command.append(record["herbceptions_archive"])
                # wasi-libc's compact formatter pulls stderr into even memory-only
                # snprintf calls via its unsupported long-double diagnostic.
                # The full formatter ships in the same verified guest sysroot.
                command.extend(library_flags)
            # Archive dependencies must precede libunwind in static link order.
            for library in ("-lsetjmp", "-lunwind"):
                if library in command:
                    command.remove(library)
                    command.append(library)
            compile_native(command, record["compiler_sha256"])
            data = artifacts.read_bounded(staged)
            if a.compile_only:
                data = artifacts.seal_object(data, profile.to_dict(), record["compiler_sha256"], record["closure_sha256"], admission.get("release_sha256"), disabled=disabled, sjlj=record["sjlj"])
            else:
                data = artifacts.strip_notes(data)
                data, layout_receipt = primary_layout.finish(data, layout, a.export, memories, layout_peers)
                admission.update(layout_receipt)
                if allocator:
                    shared_allocator.verify(data, allocator, layout, primary_layout.primary_import(memories), profile, contracts)
                    admission["shared_allocator"] = allocator
                audit(data, profile, a.shared_memory_pages, memory64=a.memory64, guest_imports=contracts, memory_imports=memories,
                      max_memory_pages=a.max_memory_pages, selected_platform=a.platform)
                if memories:
                    admission["memory_imports"] = memories
                if contracts:
                    admission["guest_imports"] = contracts
                if a.max_memory_pages is not None:
                    admission["max_memory_pages"] = a.max_memory_pages
                if a.shared_memory_pages is not None:
                    admission["shared_memory_pages"] = a.shared_memory_pages
            staged.write_bytes(data)
            qualification.finish(admission, a, staged, a.output)
    except (ValueError,OSError,KeyError,TypeError,subprocess.SubprocessError) as exc:
        parser.exit(1,f"{parser.prog}: {exc}\n")
    return 0
