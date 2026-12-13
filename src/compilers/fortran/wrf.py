#!/usr/bin/env python3
"""Compile Fortran with Flang and the SDK's Core Wasm WASIp1 toolchain."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import tempfile

from target import HERE, SDK, arguments, resolve
import artifacts
import optional_isa
from build_runtime import ARCHIVE, LINK_LIBRARIES, RECEIPT, RUNTIME, STARTUP, identity
from compiler import compiler_environment, digest, make_command
from frontend import owned_memory_link_flags, shared_memory_link_flags, sysroot_link_flags
from guest_profile import RUNTIME_ISA_FLAGS
from imports import inspect
import qualification

SOURCE_FORMS = {".f", ".for", ".ftn", ".f90", ".f95", ".f03", ".f08", ".f18"}
INTRINSIC_MODULES = json.loads((HERE / "intrinsic-modules.json").read_bytes())


def scene_bindings(work, contract):
    """Expose the same ROSv2 signatures to Fortran and the C import bridge."""
    code = {"i32": ("int32_t", "c_int32_t"), "i64": ("int64_t", "c_int64_t")}
    module = contract["module"]
    if not re.fullmatch(r"[a-z][a-z0-9_]*", module):
        raise ValueError("invalid ROSv2 import module")
    f = ["module wros_scene", "  use, intrinsic :: iso_c_binding",
         "  implicit none", "  interface",
         "    function wr_address(pointer) result(bits) bind(c)",
         "      import c_ptr, c_int64_t", "      type(c_ptr), value :: pointer",
         "      integer(c_int64_t) :: bits", "    end function"]
    c = ["#include <stdint.h>", "int64_t wr_address(const void *pointer) {",
         "    uint64_t bits = (uintptr_t)pointer;", "    int64_t result;",
         "    __builtin_memcpy(&result, &bits, sizeof result);",
         "    return result;", "}"]
    symbols = {"wr_address"}
    for row in contract["operations"]:
        name = row["name"]
        symbol = "wr_" + name.replace(".", "_").replace("-", "_")
        signature = row["wasm_signature"]
        if (not re.fullmatch(r"[a-z][a-z0-9_.-]*", name) or len(symbol) > 63 or symbol in symbols
                or signature["results"] != ["i32"]):
            raise ValueError("invalid ROSv2 operation for Fortran: " + name)
        symbols.add(symbol)
        types = [code[ty] for ty in signature["parameters"]]
        params = [f"a{i}" for i in range(len(types))]
        values = ", ".join(params)
        f += [f"    function {symbol}({values}) result(status) bind(c)",
              "      import c_int32_t, c_int64_t", "      integer(c_int32_t) :: status"]
        f += [f"      integer({f_type}), value :: {arg}" for (_, f_type), arg in zip(types, params)]
        f.append("    end function")
        names = ", ".join(c_type for c_type, _ in types) or "void"
        typed = ", ".join(f"{c_type} {arg}" for (c_type, _), arg in zip(types, params)) or "void"
        c += [f'__attribute__((import_module("{module}"), import_name("{name}")))',
              f"extern int32_t host_{symbol}({names});",
              f"int32_t {symbol}({typed}) {{ return host_{symbol}({values}); }}"]
    (work / "wros_scene.f90").write_text("\n".join([*f, "  end interface", "end module"]) + "\n")
    (work / "wros_imports.c").write_text("\n".join(c) + "\n")


def audited_imports(data, profile, opts, contract):
    """Check exact Preview1/ROS imports and the primary memory contract."""
    pointer = f"i{profile.address_bits}"
    io = ["i32", pointer, pointer, pointer]
    params = {
        "args_get": [pointer, pointer], "args_sizes_get": [pointer, pointer],
        "environ_get": [pointer, pointer], "environ_sizes_get": [pointer, pointer],
        "clock_res_get": ["i32", pointer], "clock_time_get": ["i32", "i64", pointer],
        "fd_close": ["i32"], "fd_fdstat_get": ["i32", pointer],
        "fd_fdstat_set_flags": ["i32", "i32"], "fd_filestat_get": ["i32", pointer],
        "fd_filestat_set_size": ["i32", "i64"], "fd_prestat_get": ["i32", pointer],
        "fd_prestat_dir_name": ["i32", pointer, pointer], "fd_read": io, "fd_write": io,
        "fd_pread": [*io[:3], "i64", pointer], "fd_pwrite": [*io[:3], "i64", pointer],
        "fd_seek": ["i32", "i64", "i32", pointer], "fd_sync": ["i32"],
        "path_open": ["i32", "i32", pointer, pointer, "i32", "i64", "i64", "i32", pointer],
        "path_filestat_get": ["i32", "i32", pointer, pointer, pointer],
        "path_unlink_file": ["i32", pointer, pointer], "random_get": [pointer, pointer],
        "poll_oneoff": [pointer] * 4,
    }
    if profile.threads:
        params["sched_yield"] = []
    suffix = "_wasm64" if profile.address_bits == 64 else ""
    module = "wasi_snapshot_preview1"
    allowed = {(module, name + suffix): (types, ["i32"]) for name, types in params.items()}
    allowed[module, "proc_exit" + suffix] = (["i32"], [])
    if profile.threads:
        allowed["wasi", "thread-spawn"] = (["i32"], ["i32"])
    if contract:
        for row in contract["operations"]:
            sig = row["wasm_signature"]
            allowed[contract["module"], row["name"]] = (sig["parameters"], sig["results"])
    if opts.platform and opts.platform != "generic":
        ext_mod = f"uwvm_ros_v2.platform_extension.{opts.platform}.v1"
        for fn in ("version", "profile"):
            allowed[ext_mod, fn] = ([], ["i32"])
        for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                   "feedback.submit", "feedback.take", "command.submit", "command.result",
                   "rt.compute", "rt.validate"):
            allowed[ext_mod, fn] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])

    layouts, owned, memory, exports = [], [], {}, {}
    rows = inspect(data, memory_layouts=layouts, memory_details=True, owned_memories=owned,
                   defined_memory_exports=memory, defined_function_exports=exports)
    if opts.freestanding and rows:
        raise ValueError("freestanding Fortran commands cannot have imports")
    primary = (profile.address_bits, profile.adm_bits, profile.mte, 16)
    if layouts != [primary] or exports.get("_start") != ([], []):
        raise ValueError("linked Wasm lacks the requested primary memory or command entry")
    if opts.shared_memory_pages is None:
        if len(owned) != 1 or (opts.max_memory_pages is not None
                               and owned[0] != (0, opts.max_memory_pages)):
            raise ValueError("linked primary memory does not match the selected ownership or maximum")
        if memory.get("memory", {}).get("shared") != profile.threads:
            raise ValueError("linked primary memory has the wrong sharing mode")
    memory_import = False
    for item in rows:
        key = item["module"], item["name"]
        if item["kind"] == 2 and key == ("env", "memory") and opts.shared_memory_pages is not None:
            limits = item["memory"]
            if (not limits["shared"] or limits["maximum"] != opts.shared_memory_pages
                    or not 0 < limits["minimum"] <= limits["maximum"]):
                raise ValueError("invalid Fortran shared memory import")
            memory_import = True
        elif item["kind"] != 0 or allowed.get(key) != (item.get("params"), item.get("results")):
            raise ValueError(f"unauthorized import or signature {key[0]}.{key[1]}")
    if opts.shared_memory_pages is not None and (not memory_import
                                                or exports.get("wasi_thread_start") != (["i32", "i32"], [])):
        raise ValueError("threaded Fortran command lacks its memory provider or WASIp1 thread entry")
    return rows


def stage_runtime(directory, work, profile, closure, *, disabled):
    runtime = qualification.read_json(directory / RECEIPT, 16384)
    if not isinstance(runtime, dict):
        raise ValueError("invalid Fortran runtime receipt")
    files = {}
    for name in (ARCHIVE, STARTUP):
        data = artifacts.read_bounded(directory / name)
        files[name] = sha256(data).hexdigest()
        (work / name).write_bytes(data)
    expected = dict(identity(profile, closure), files=files)
    if "runtime_isa_flags" in runtime:
        expected["runtime_isa_flags"] = list(RUNTIME_ISA_FLAGS)
    elif disabled:
        raise ValueError("disabled ISA switches require a scalar-baseline Flang-RT; rebuild this runtime")
    if runtime != expected:
        raise ValueError("Fortran runtime does not match this C sysroot, compiler and profile")
    return qualification.canonical(runtime)


def freestanding_toolchain(toolchain, profile):
    """Compile and link using Clang and LLD without a WASIp1 library closure."""
    clang, linker = (toolchain / "bin" / name for name in ("clang", "wasm-ld"))
    compiler_sha256 = digest(clang)
    closure_sha256 = qualification.canonical({
        "format": "wros-fortran-freestanding-v1", "profile": profile.to_dict(),
        "compiler": compiler_sha256, "linker": digest(linker),
    })
    command = [str(clang), "--no-default-config", "--target=" + profile.triple,
               "-nostdlib", "-fuse-ld=" + str(linker), *profile.llvm_feature_flags(),
               "-fsanitize=memtag" if profile.mte else "-fno-sanitize=memtag"]
    if profile.exceptions == "eh":
        command += ["-fwasm-exceptions", "-mllvm", "-wasm-use-legacy-eh=false"]
    return command, {"compiler_sha256": compiler_sha256, "closure_sha256": closure_sha256, "sjlj": False}


def build(opts):
    profile = resolve(opts, freestanding=opts.freestanding)
    memory64 = profile.memory64_enabled(opts.memory64)
    disabled = optional_isa.restrictions(opts, profile)
    isa_flags = optional_isa.flags(opts, profile)
    if opts.require_qualified:
        raise ValueError("no reviewed Fortran release for " + profile.identity)
    admission = qualification.admit("fortran", opts, profile)
    sources = [p.resolve(strict=True) for p in opts.sources]
    foreign = [p.resolve(strict=True) for p in opts.link_object]
    output = opts.output.resolve()
    object_only = opts.compile_only or opts.static
    if len(sources) > 256 or sum(p.stat().st_size for p in sources) > 16 * 1024 * 1024:
        raise ValueError("expected up to 256 Fortran source files totalling at most 16 MiB")
    if any(not p.is_file() or p.suffix.lower() not in SOURCE_FORMS for p in sources):
        raise ValueError("expected Fortran source")
    if any(p.suffix not in (".o", ".a") for p in foreign):
        raise ValueError("expected sealed .o or .a link inputs")
    if (output in [*sources, *foreign] or (opts.compile_only and (len(sources) != 1 or output.suffix != ".o"))
            or (opts.static and output.suffix != ".a") or (object_only and foreign)):
        raise ValueError("invalid output or link-object for this compile mode")
    if object_only and opts.shared_memory_pages is not None:
        raise ValueError("--shared-memory-pages requires a final link")
    if opts.freestanding and (opts.runtime_dir or opts.shared_memory_pages is not None
                              or (profile.threads and not object_only)):
        raise ValueError("freestanding commands require their own memory and no Flang-RT or thread startup")
    layout_flags = shared_memory_link_flags(profile, opts.shared_memory_pages, wasi_crt=True)
    layout_flags += owned_memory_link_flags(profile, opts.max_memory_pages, opts.shared_memory_pages, [], object_only)

    host = SDK / "share/toolchains/fortran/bin"
    flang = (opts.flang or host / "flang").resolve(strict=True)
    ir_tool = (opts.ir_tool or host / "wros-flang-mte").resolve(strict=True)
    runtime = opts.runtime_dir or SDK / "lib" / profile.triple / profile.flavor
    include = [p.resolve(strict=True) for p in opts.include_dir]
    module_dir = opts.module_dir.resolve(strict=True) if opts.module_dir else None
    if any(not p.is_dir() for p in include) or (module_dir and not module_dir.is_dir()):
        raise ValueError("Fortran include and module paths must be directories")
    contract = None
    if not opts.freestanding:
        contract_path = SDK / "share/abi/ros.json"
        if not contract_path.is_file():
            contract_path = SDK / "src/abi/contract.json"
        contract = json.loads(contract_path.read_text())
    env = compiler_environment(opts.toolchain)

    with tempfile.TemporaryDirectory(dir=output.parent) as scratch:
        work = Path(scratch)
        intrinsic = work / "intrinsic"
        intrinsic.mkdir()
        modules = work / "modules"
        modules.mkdir()

        def run(command):
            subprocess.run(command, cwd=work, env=env, check=True)

        fc = [flang, "-fc1", "-triple", f"wasm{profile.address_bits}-unknown-wasip1",
              "-fintrinsic-modules-path", intrinsic, "-I", intrinsic]
        for name in INTRINSIC_MODULES:
            run([*fc, "-module-dir", intrinsic, "-cpp", "-fsyntax-only", RUNTIME / (name + ".f90")])
        if contract:
            scene_bindings(work, contract)
            run([*fc, "-module-dir", intrinsic, "-fsyntax-only", work / "wros_scene.f90"])
            u_f90 = SDK / "include/u2rosv2/universal/fortran/uwrosv2.f90"
            if u_f90.is_file():
                run([*fc, "-module-dir", intrinsic, "-fsyntax-only", u_f90])
            if opts.platform and opts.platform != "generic":
                p_dir = SDK / "include/u2rosv2/platform" / opts.platform / "fortran"
                for fname in ("wros_platform_obs.f90", "wros_platform_robot.f90"):
                    p_f90 = p_dir / fname
                    if p_f90.is_file():
                        run([*fc, "-module-dir", intrinsic, "-fsyntax-only", p_f90])
                        if p_f90.resolve() not in {s.resolve() for s in sources}:
                            sources = [*sources, p_f90]
        fc += ["-module-dir", modules, "-I", modules]
        if module_dir:
            fc += ["-I", module_dir]
        for path in include:
            fc += ["-I", path]

        opt = "-O" + opts.O
        cc_flags = [opt, "-c", "-Wno-unused-command-line-argument", *isa_flags]
        if opts.freestanding:
            bare, closure = freestanding_toolchain(opts.toolchain, profile)
            cc = [*bare, *cc_flags]
        else:
            cc, closure = make_command(opts.toolchain, opts.sysroots, profile, "c", cc_flags, verify=True)
        # The marker supplies IR's instrumentation attributes and ADM module flag.
        # Clang's C sanitizer argument expects C frontend LangOptions.
        codegen = [*(arg for arg in cc if arg != "-fsanitize=memtag"), "-Wno-override-module"]
        closure_field = "freestanding_sha256" if opts.freestanding else "sysroot_sha256"
        admission.update({closure_field: closure["closure_sha256"]},
                         compiler_sha256=closure["compiler_sha256"],
                         native_sjlj=closure["sjlj"], flang_sha256=digest(flang), ir_tool_sha256=digest(ir_tool),
                         memory64=memory64, optional_isa=optional_isa.receipt(opts, profile))
        link_isa_flags = [] if object_only or opts.freestanding else optional_isa.link_flags(disabled, profile, closure)
        units = []
        for i, source in enumerate(sources):
            ll, bc, obj = (work / (str(i) + suffix) for suffix in (".ll", ".bc", ".o"))
            flags = (["-debug-info-kind=standalone"] if opts.g else []) + (["-cpp"] if source.suffix[1:2].isupper() else [])
            run([*fc, *flags, "-I", source.parent, "-O0", "-emit-llvm", source, "-o", ll])
            run([ir_tool, str(profile.address_bits), str(profile.adm_bits), "on" if profile.mte else "off",
                 profile.exceptions, ll, bc])
            run([*codegen, "-x", "ir", bc, "-o", obj])
            units.append(obj)

        if object_only:
            objects = [artifacts.seal_object(artifacts.read_bounded(obj), profile.to_dict(),
                                             closure["compiler_sha256"], closure["closure_sha256"],
                                             disabled=disabled, sjlj=closure["sjlj"]) for obj in units]
            staged = work / ("library.a" if opts.static else "unit.o")
            if opts.static:
                artifacts.archive(opts.toolchain, staged, objects, work / "archive")
            else:
                staged.write_bytes(objects[0])
        else:
            staged = work / "command.wasm"
            staged_foreign = artifacts.stage_inputs(foreign, work, profile.to_dict(), closure["compiler_sha256"],
                                                    closure["closure_sha256"], opts.toolchain,
                                                    disabled=disabled, sjlj=closure["sjlj"])
            link_flags = [opt, "-Wl,--fatal-warnings", "-Wno-unused-command-line-argument",
                          *isa_flags, *link_isa_flags, *layout_flags]
            if opts.freestanding:
                link = [*bare, *link_flags, "-Wl,--no-entry,--export=_start",
                        *units, *staged_foreign, "-o", staged]
            else:
                admission["fortran_runtime_sha256"] = stage_runtime(runtime, work, profile, closure,
                                                                    disabled=disabled)
                bridge = work / "wros_imports.o"
                run([*cc, "-ffunction-sections", work / "wros_imports.c", "-o", bridge])
                extra_bridges = [bridge]
                univ_c = SDK / "include/u2rosv2/universal/fortran/uwrosv2_imports.c"
                if univ_c.is_file():
                    univ_o = work / "uwrosv2_univ.o"
                    run([*cc, "-ffunction-sections", univ_c, "-o", univ_o])
                    extra_bridges.append(univ_o)
                if opts.platform and opts.platform != "generic":
                    plat_c = SDK / "include/u2rosv2/platform" / opts.platform / "fortran/wros_platform_c.c"
                    plat_inc = SDK / "include/u2rosv2/platform" / opts.platform / "c"
                    univ_inc = SDK / "include/u2rosv2/universal/c"
                    if plat_c.is_file():
                        plat_o = work / "wros_platform.o"
                        run([*cc, "-ffunction-sections", "-I", univ_inc, "-I", plat_inc, plat_c, "-o", plat_o])
                        extra_bridges.append(plat_o)
                inputs = [*units, *extra_bridges, work / STARTUP, *staged_foreign, work / ARCHIVE]
                link, _ = make_command(opts.toolchain, opts.sysroots, profile, "cpp",
                                       [*link_flags, "-Wl,--gc-sections", *map(str, inputs), *sysroot_link_flags(LINK_LIBRARIES, False),
                                        "-o", str(staged)])
            run(link)
            data = artifacts.strip_notes(artifacts.read_bounded(staged))
            audited_imports(data, profile, opts, contract)
            staged.write_bytes(data)
            if opts.shared_memory_pages is not None:
                admission["shared_memory_pages"] = opts.shared_memory_pages
            if opts.max_memory_pages is not None:
                admission["max_memory_pages"] = opts.max_memory_pages
        qualification.finish(admission, opts, staged, output)
        if module_dir:
            for module in modules.glob("*.mod"):
                with tempfile.NamedTemporaryFile(dir=module_dir, delete=False) as target:
                    temporary = Path(target.name)
                    try:
                        target.write(module.read_bytes())
                        target.close()
                        temporary.replace(module_dir / module.name)
                    finally:
                        temporary.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    arguments(parser)
    optional_isa.arguments(parser)
    parser.add_argument("sources", nargs="+", type=Path, help="sources in module dependency order")
    parser.add_argument("-o", "--output", required=True, type=Path)
    parser.add_argument("-O", choices=list("0123sz"), default="2")
    parser.add_argument("-g", action="store_true")
    parser.add_argument("-I", "--include-dir", action="append", type=Path, default=[])
    parser.add_argument("-J", "--module-dir", type=Path)
    parser.add_argument("--flang", type=Path)
    parser.add_argument("--ir-tool", type=Path)
    parser.add_argument("--runtime-dir", type=Path)
    parser.add_argument("--freestanding", action="store_true",
                        help="build without a sysroot or Flang-RT; define a BIND(C) _start for commands")
    parser.add_argument("--link-object", action="append", type=Path, default=[])
    parser.add_argument("--memory64", action=argparse.BooleanOptionalAction, default=None)
    parser.add_argument("--platform", default="generic")
    parser.add_argument("--shared-memory-pages", type=int)
    parser.add_argument("--max-memory-pages", type=int)
    parser.add_argument("--build-receipt", action="store_true")
    parser.add_argument("--require-qualified", "--strict-mte", action="store_true")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("-c", "--compile-only", action="store_true")
    mode.add_argument("--static", action="store_true", help="build an SDK-sealed Wasm archive")
    try:
        build(parser.parse_args())
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError) as exc:
        parser.exit(1, f"wrf: {exc}\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
