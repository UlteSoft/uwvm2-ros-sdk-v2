"""Link an authenticated QuickJS archive into an embeddable WASIp1 command."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from build_runtime import digest, verify_sources


def build(sdk, archive, output, *, operations=(), archive_receipt=None, platform="generic"):
    sys.path.insert(0, str(sdk / "install"))
    from artifacts import archive_members, check_object
    from compiler import compiler_environment, make_command
    from frontend import shared_memory_link_flags
    from guest_profile import Profile, RUNTIME_ISA_FLAGS
    from imports import inspect
    from portable_cc import prepare
    from project_image import EMPTY, data_count, embed, reserve

    if not operations:
        verify_sources()
    release = json.loads((archive_receipt or archive.with_name("release.json")).read_bytes())
    if digest(archive) != release["archive_sha256"] or digest(HERE / "quickjs/official-source.json") != release["source_lock_sha256"]:
        raise ValueError("QuickJS archive or source differs from its producer receipt")
    profile = Profile.from_receipt(release["profile"])
    tools, sysroot = prepare(sdk, language="c", profile=profile)
    cc, record = make_command(tools, [sysroot], profile, "c", [], verify=True)
    if not operations and (record["compiler_sha256"], record["closure_sha256"]) != (release["compiler_sha256"], release["sysroot_sha256"]):
        raise ValueError("QuickJS archive and command require the same compiler and sysroot")
    for member in archive_members(archive.read_bytes()):
        check_object(member, profile.to_dict(), release["compiler_sha256"], release["sysroot_sha256"])
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        env = dict(compiler_environment(tools), TMPDIR=str(work), SOURCE_DATE_EPOCH="0")

        def compile(args):
            subprocess.run([*cc, "-Wno-unused-command-line-argument", *args],
                           env=env, cwd=work, check=True)

        defines = []
        if operations:
            from driver import selection, import_address
            (work / "operations.inc").write_text(selection(set(operations), platform))
            defines = ["-DWROS_JS_OPERATIONS", f"-I{work}", f"-I{sdk / 'include/u2rosv2/universal/c'}"]
        objects = []
        if platform == "robot_state":
            if operations:
                raise ValueError("a read-only session cannot request additional JS operations")
            defines.append("-DWROS_ROBOT_STATE")
            state = HERE.parents[2] / "platform/robot_state"
            for name in ("session", "projection"):
                obj = work / (name + ".o")
                compile(["-O2", "-ffp-contract=off", *RUNTIME_ISA_FLAGS, "-c", state / (name + ".c"), "-o", obj])
                objects.append(obj)
        for name in ("embedded", "entry"):
            obj = work / (name + ".o")
            compile(["-std=gnu11", "-O2", "-DWROS_JS_COMMAND", *defines, f"-I{HERE / 'quickjs'}",
                     "-ffunction-sections", "-fdata-sections", "-mno-tail-call", "-fno-optimize-sibling-calls",
                     *RUNTIME_ISA_FLAGS, f"-ffile-prefix-map={HERE}=/wros/js", "-c", HERE / (name + ".c"), "-o", obj])
            objects.append(obj)
        result = work / "quickjs.wasm"

        def link(index):
            reader = work / "read.o"
            compile([f"-DWRJS_PROJECT_SEGMENT={index}", "-c", HERE / "project_read.S", "-o", reader])
            shared = shared_memory_link_flags(profile, 4096, wasi_crt=True) if profile.threads else []
            compile([*objects, reader, archive, "-lm", "-lc-printscan-long-double", *shared,
                     "-Wl,-z,stack-size=2097152", "-Wl,--strip-all", "-Wl,--threads=1", "-o", result])
            return result.read_bytes()

        index = data_count(link(0))
        module = reserve(link(index), index)
        layouts, exports = [], {}
        imports = inspect(module, memory_layouts=layouts, memory_details=True, defined_function_exports=exports)
        if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or exports.get("_start") != ([], []):
            raise ValueError("QuickJS image differs from the primary memory or command ABI")
        expected = {("env", "memory"), ("wasi", "thread-spawn")} if profile.threads else set()
        selected = {import_address(name) for name in operations} if operations else set()
        if platform == "robot_state":
            import runpy
            selected.update(runpy.run_path(str(state / "runtime_imports.py"))["session_imports"](imports))
        imported = {(row["module"], row["name"]) for row in imports}
        if imported & selected != selected or any(row["module"] != "wasi_snapshot_preview1" and
                (row["module"], row["name"]) not in expected | selected for row in imports):
            raise ValueError("unexpected host import in standalone QuickJS")
        if profile.threads and (exports.get("wasi_thread_start") != (["i32", "i32"], []) or
                                not any(row.get("memory", {}).get("shared") for row in imports)):
            raise ValueError("threaded QuickJS lacks its shared memory or thread entry")
        if embed(module, EMPTY) != module:
            raise ValueError("QuickJS project segment differs from its placeholder")
        result.write_bytes(module)
        receipt = dict(release, wasm_sha256=digest(result), bytes=len(module), data_segment=index,
                       link_compiler_sha256=record["compiler_sha256"], link_sysroot_sha256=record["closure_sha256"],
                       link_recipe_sha256=digest(Path(__file__)), imports=imports,
                       entry_sources={name: digest(HERE / name) for name in
                                      ("entry.c", "embedded.c", "embedded.h", "project_read.S", "project_image.py")})
        info = work / "image.json"
        info.write_text(json.dumps(receipt, indent=2) + "\n")
        os.replace(result, output / result.name)
        os.replace(info, output / info.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cc-sdk", required=True, type=Path)
    parser.add_argument("--archive", required=True, type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--robot-state", action="store_true", help="include the read-only Guest session")
    args = parser.parse_args()
    build(args.cc_sdk.resolve(), args.archive.resolve(), args.output.resolve(),
          platform="robot_state" if args.robot_state else "generic")
