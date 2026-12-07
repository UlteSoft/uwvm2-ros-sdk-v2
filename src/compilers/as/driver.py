"""@file driver.py
@brief Build an AssemblyScript ROS guest with an explicit linear-memory ABI."""
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import runpy
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from sdk_layout import CONTRACT, INCLUDE, ROOT, selected_platform
from artifacts import MAGIC, sections, uleb
from guest_profile import CFAMILY_DEFAULT, Profile
from imports import Reader, inspect, require_core

HERE = Path(__file__).resolve().parent
SOURCE_LIMIT = 1024 * 1024
OUTPUT_LIMIT = 8 * 1024 * 1024
SOURCE_MAP_LIMIT = 8 * 1024 * 1024
SOURCE_MAP_SIDECAR = "result.wasm.map"
ABI = {"module": "uwvm_ros_v2", "name": "abi", "kind": 0, "params": [], "results": ["i32"]}
DRIVER_OPERATIONS = {
    "capability.open": ["i32", "i64", "i64", "i64"],
    "capability.close": ["i64"],
    **{"driver." + name: ["i64", "i32", "i64", "i64", "i64", "i64", "i64"]
       for name in ("connect", "submit", "result", "describe", "disconnect")},
}


def digest(path):
    """@brief Hash a file without loading it all into memory."""
    result = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1 << 20), b""):
            result.update(block)
    return result.hexdigest()


def unpack_compiler(stage, lock):
    """@brief Start an exact release using a private fixed-layout staging directory."""
    system = runpy.run_path(str(ROOT / "install/install.py"))
    host = system["current_host"]()
    node_host = runpy.run_path(str(ROOT / "src/compilers/node/install_host.py"))
    release = node_host["release"](ROOT, host)
    selection = ROOT / "selection.json"
    if selection.is_file():
        installed = json.loads(selection.read_bytes())
        if (installed["host"], installed["language"]) != (host, "as"):
            raise ValueError("the installed AssemblyScript tools belong to a different selection")
        node = ROOT / "share/toolchains/node/bin/node"
    else:
        node = shutil.which(os.environ.get("WROS_NODE", "node"))
    if not node or not Path(node).is_file() or digest(Path(node)) != release["sha256"]:
        raise ValueError("expected the pinned Node.js executable for " + host)
    system["require_host"](node, host)
    for name, expected in lock["files"].items():
        path = PurePosixPath(name)
        if (path.is_absolute() or ".." in path.parts or len(path.parts) < 2
                or path.parts[0] not in lock["upstream"]):
            raise ValueError("invalid AssemblyScript compiler dependency")
        source = HERE / "compiler" / path
        dest = stage / "node_modules" / path
        dest.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(source, dest)
        if digest(dest) != expected:
            raise ValueError("AssemblyScript compiler input differs: " + name)
    return str(Path(node).resolve())


def node_command(node):
    """Return the command for the Node executable already verified by unpack_compiler."""
    runner = runpy.run_path(str(ROOT / "src/compilers/node/install_host.py"))["run_node"]
    return runner(ROOT, node)


def check_output(data, profile, ros_abi, driver, operations, platform="generic"):
    """Read the final imports, defined command entry and actual memory layout."""
    layouts, exports, public_memories = [], {}, {}
    imports = inspect(data, memory_layouts=layouts, defined_function_exports=exports,
                      defined_memory_exports=public_memories)
    if exports.get("_start") != ([], []):
        raise ValueError("export a function named _start with signature () -> ()")
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)]:
        raise ValueError("the emitted memory layout differs from the requested target")
    if driver:
        if public_memories:
            raise ValueError("the bounded driver must own a private memory")
        allowed = {(ABI["module"], name): (params, ["i32"]) for name, params in DRIVER_OPERATIONS.items()}
        if platform and platform != "generic":
            ext_mod = f"uwvm_ros_v2.platform_extension.{platform}.v1"
            for fn in ("version", "profile"):
                allowed[(ext_mod, fn)] = ([], ["i32"])
            for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                       "feedback.submit", "feedback.take", "command.submit", "command.result",
                       "rt.compute", "rt.validate"):
                allowed[(ext_mod, fn)] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
        # Recheck the private one-page geometry, including flags, in the emitted binary.
        reader = Reader(data)
        require_core(reader)
        while reader.position < len(data):
            section = reader.byte()
            body = Reader(reader.take(reader.uint()))
            if section == 5:
                if body.uint() != 1 or body.limits(memory=True) != (1, 1, 1):
                    raise ValueError("the bounded driver requires one fixed wasm32 page")
                body.end()
            elif section in (11, 12):
                if body.uint() != 0:
                    raise ValueError("the bounded driver requires zero-initialized buffers")
                body.end()
    else:
        memory = public_memories.get("memory")
        if len(public_memories) != 1 or not memory or memory["shared"] or memory["minimum"] < 1:
            raise ValueError("expected the application's private, initialized linear-memory export")
        if ros_abi and imports != [ABI]:
            raise ValueError("--ros-abi requires exactly the ROSv2 abi import")
        allowed = {}
        for op in json.loads(CONTRACT.read_bytes())["operations"]:
            signature = op["wasm_signature"]
            allowed[(ABI["module"], op["name"])] = signature["parameters"], signature["results"]
        if platform and platform != "generic":
            ext_mod = f"uwvm_ros_v2.platform_extension.{platform}.v1"
            for fn in ("version", "profile"):
                allowed[(ext_mod, fn)] = ([], ["i32"])
            for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                       "feedback.submit", "feedback.take", "command.submit", "command.result",
                       "rt.compute", "rt.validate"):
                allowed[(ext_mod, fn)] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
    names = set()
    for entry in imports:
        mod = entry["module"]
        name = entry["name"]
        key = (mod, name)
        if (entry["kind"] != 0 or key in names or
                allowed.get(key) != (entry.get("params"), entry.get("results"))):
            raise ValueError("unexpected or mistyped AssemblyScript import: " + mod + "." + name)
        names.add(key)
    if operations and (len(operations) != len(set(operations)) or {n for mod, n in names if mod == ABI["module"]} != set(operations)):
        raise ValueError("driver host imports differ from the requested operations")
    return {f"{mod}.{n}" for mod, n in names}


def embed_source_map(data, staged_map, source):
    """@brief Embed source rows without changing any existing instruction offset."""
    with staged_map.open("rb") as stream:
        raw = stream.read(SOURCE_MAP_LIMIT + 1)
    if len(raw) > SOURCE_MAP_LIMIT:
        raise ValueError("AssemblyScript source map exceeds the output budget")
    mapping = json.loads(raw)
    if (not isinstance(mapping, dict) or mapping.get("version") != 3
            or mapping.get("sourceRoot") not in (None, "./result")
            or not isinstance(mapping.get("sources"), list) or not isinstance(mapping.get("names"), list)
            or not isinstance(mapping.get("mappings"), str)
            or not all(isinstance(name, str) for name in mapping["sources"] + mapping["names"])
            or mapping["sources"].count("input.ts") > 1):
        raise ValueError("unexpected staged AssemblyScript source map")

    name = ".debug_source_map"
    result = [MAGIC]
    code_seen = url_seen = False
    for start, end, section_name, body in sections(data):
        if section_name == "sourceMappingURL":
            if url_seen or not code_seen or body.name().removeprefix("./") != SOURCE_MAP_SIDECAR:
                raise ValueError("removing the staged URL would invalidate the AssemblyScript source map")
            body.end()
            url_seen = True
            continue
        if section_name == name:
            raise ValueError("unexpected duplicate AssemblyScript source map")
        code_seen |= data[start] == 10
        result.append(data[start:end])
    if not url_seen:
        raise ValueError("missing staged AssemblyScript source map URL")
    if mapping["mappings"]:
        metadata = {key: mapping[key] for key in ("version", "sources", "names", "mappings")}
        metadata["sources"] = [str(source) if path == "input.ts" else path for path in metadata["sources"]]
        payload = uleb(len(name)) + name.encode() + json.dumps(metadata, separators=(",", ":")).encode()
        result.extend((b"\0", uleb(len(payload)), payload))
    return b"".join(result)


def build(args):
    """@brief Publish a verified core Wasm binary after actual upstream compilation."""
    profile = Profile.for_target(args.target, threads=args.threads, mte=args.mte,
                                 exceptions="eh" if args.eh else "noeh")
    if args.memory64 is False and profile.address_bits == 64:
        raise ValueError("AssemblyScript 64-bit references require the memory64 ISA")
    memory64 = profile.memory64_enabled(args.memory64)
    if args.producer_heap_mte and not profile.mte:
        raise ValueError("--producer-heap-mte requires a tagged target")
    if profile.threads:
        raise ValueError("the AssemblyScript runtime has no thread-safe allocator or WASIp1 thread startup")
    if args.ros_driver and (profile.address_bits != 32 or profile.adm_bits):
        raise ValueError("the bounded --ros-driver bindings require --target wasm32")
    backend = None
    if profile.adm_bits:
        backend = (args.producer_backend or ROOT / "libexec/as/wras-memory").resolve()
        if not backend.is_file():
            raise ValueError("the selected ADM profile requires the SDK's wras-memory Binaryen backend")
        caps = json.loads(subprocess.check_output([backend, "--capabilities"], timeout=15))
        if caps.get("protocol") != 1 or caps.get("per_memory_adm") is not True:
            raise ValueError("the AssemblyScript backend does not support per-memory ADM")
        if profile.mte and (caps.get("managed_heap") is not True or caps.get("static_globals") != 2):
            raise ValueError("the AssemblyScript backend lacks the tagged heap and static globals ABI")
        if args.debug:
            raise ValueError("ADM source maps require location propagation through the memory backend")
    if args.source.suffix != ".ts" or args.output.suffix != ".wasm":
        raise ValueError("use a .ts source and a .wasm output")
    with args.source.open("rb") as stream:
        source = stream.read(SOURCE_LIMIT + 1)
    if not 0 < len(source) <= SOURCE_LIMIT:
        raise ValueError("AssemblyScript source size must be between 1 byte and 1 MiB")
    source.decode("utf-8", errors="strict")
    manifest = HERE / "compiler.json"
    lock = json.loads(manifest.read_bytes())
    output = args.output.absolute()
    with tempfile.TemporaryDirectory(dir=output.parent) as name:
        stage = Path(name)
        node = unpack_compiler(stage, lock)
        (stage / "input.ts").write_bytes(source)
        public = stage / "uwrosv2"
        shutil.copytree(INCLUDE / "universal/as/uwrosv2", public)
        name = selected_platform(args.platform)
        if name != "generic":
            shutil.copytree(INCLUDE / "platform" / name / "as", public / "platform" / name)
            (public / "shared").mkdir(exist_ok=True)
            shutil.copyfile(INCLUDE / "platform/shared/reader.ts", public / "shared/reader.ts")
        helpers = ["compile.mjs"]
        flags = ["--address-bits", str(profile.address_bits)]
        if memory64:
            flags.append("--memory64")
        if backend is not None:
            flags.append("--defer-optimization")
        if profile.mte:
            flags.append("--managed-heap")
        if profile.exceptions == "eh":
            flags.append("--eh")
        if args.debug:
            flags.append("--debug")
        if args.ros_driver:
            helpers.extend(("driver_lowering.mjs", "wros.ts"))
            flags.append("--driver")
        for helper in helpers:
            path = HERE / "staging.ts" if helper == "wros.ts" else HERE / helper
            shutil.copyfile(path, stage / helper)
        subprocess.run([*node_command(node), "compile.mjs", *flags], cwd=stage,
                       env={"HOME": str(stage), "TMPDIR": str(stage), "LC_ALL": "C", "PATH": "/nonexistent"},
                       timeout=60, check=True)
        guest = stage / "result.wasm"
        if backend is not None:
            intermediate = guest.with_name("asc.wasm")
            guest.rename(intermediate)
            mode = "--tagged-memory" if profile.mte else "--memory"
            eh = "--eh" if profile.exceptions == "eh" else "--no-eh"
            isa = "--memory64" if memory64 else "--no-memory64"
            subprocess.run([backend, intermediate, guest, eh, isa, mode, "0", str(profile.address_bits),
                            str(profile.adm_bits)], cwd=stage, timeout=90, check=True,
                           env={"LC_ALL": "C", "TMPDIR": str(stage), "BINARYEN_CORES": "1"})
        with guest.open("rb") as stream:
            data = stream.read(OUTPUT_LIMIT + 1)
        if not 0 < len(data) <= OUTPUT_LIMIT:
            raise ValueError("emitted Wasm exceeds the output budget")
        names = check_output(data, profile, args.ros_abi, args.ros_driver, args.ros_operation, name)
        if args.debug and not args.ros_driver:
            data = embed_source_map(data, stage / SOURCE_MAP_SIDECAR, args.source.resolve())
            if len(data) > OUTPUT_LIMIT:
                raise ValueError("AssemblyScript debug Wasm exceeds the output budget")
            guest.write_bytes(data)
        elif args.debug:
            print("wras: bounded driver debug output includes function names only.", file=sys.stderr)
        sidecar = Path(str(output) + ".wros-as.json")
        if args.build_receipt:
            proof = stage / "build.json"
            proof.write_text(json.dumps({
                "language": "as", "profile": ("bounded-driver-wasm32" if args.ros_driver else
                                              "tagged-linear-memory" if profile.mte else "native-linear-memory"),
                "compiler_release_sha256": digest(manifest), "target": profile.target,
                "guest_profile": profile.to_dict(), "mte_requested": profile.mte,
                "memory64": memory64,
                "memory_backend_sha256": digest(backend) if backend else None,
                "linear_memories": 1, "wasm_sha256": hashlib.sha256(data).hexdigest(),
                "source_sha256": hashlib.sha256(source).hexdigest(),
                "wasm_imports": sorted(names),
            }, indent=2) + "\n")
            os.replace(proof, sidecar)
        else:
            sidecar.unlink(missing_ok=True)
        os.replace(guest, output)


def main():
    """@brief Select the AssemblyScript language ABI and requested guest features."""
    parser = argparse.ArgumentParser(prog="wras.py", description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("-o", "--output", type=Path, required=True)
    parser.add_argument("--target", default=CFAMILY_DEFAULT,
                        help="wasm32, wasm64 or wasmN_admM (default: wasm64_adm16)")
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction,
                        help="enable the Memory64 ISA independently of the pointer ABI (default: enabled)")
    parser.add_argument("--mte", action=argparse.BooleanOptionalAction,
                        help="default on ADM16; requires compiler and allocator instrumentation")
    parser.add_argument("--eh", action=argparse.BooleanOptionalAction, default=True,
                        help="enable the Core EH instruction set (asc does not implement try/catch)")
    parser.add_argument("--threads", action=argparse.BooleanOptionalAction, default=False)
    parser.add_argument("--producer-backend", type=Path,
                        help="use a producer-built wras-memory executable for the ADM stage")
    parser.add_argument("--producer-heap-mte", action="store_true",
                        help="require the selected profile to use the tagged AssemblyScript runtime")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--ros-abi", action="store_true")
    mode.add_argument("--ros-driver", action="store_true")
    parser.add_argument("--platform", help="platform ID (default: installed selection or generic)")
    parser.add_argument("--ros-operation", action="append", choices=DRIVER_OPERATIONS, default=[])
    parser.add_argument("--build-receipt", action="store_true")
    parser.add_argument("-g", dest="debug", action="store_true")
    args = parser.parse_args()
    if args.ros_operation and not args.ros_driver:
        parser.error("--ros-operation requires --ros-driver")
    try:
        build(args)
    except (OSError, KeyError, TypeError, ValueError, subprocess.SubprocessError) as error:
        parser.exit(1, f"wras: {error}\n")


if __name__ == "__main__":
    main()
