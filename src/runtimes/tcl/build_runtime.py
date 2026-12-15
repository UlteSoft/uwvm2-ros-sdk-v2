"""Build the Tcl WASIp1 shell with a selected, installed WROS C SDK."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import shlex
import shutil
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "upstream"
THREAD = HERE / "thread"
NETWORK = HERE.parent / "php/wasi/network"
LIBC = HERE.parents[1] / "compilers/cc/wasi-libc"
EMULATED = ("signal", "getpid", "process-clocks", "mman")


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def thread_libc_sources():
    """Identify the wasi-libc and scalar memory sources used by threaded no-EH builds."""
    tree = hashlib.sha256()
    for source in sorted(LIBC.rglob("*")):
        name = source.relative_to(LIBC)
        if source.is_file() and ".git" not in name.parts:
            tree.update(name.as_posix().encode() + b"\0")
            tree.update(bytes.fromhex(sha256(source)))
    return {"wasi_libc_sha256": tree.hexdigest(),
            "scalar_memory_sha256": sha256(LIBC.parent / "policy/scalar_memory.c")}


def verify_tree(directory, index, changes):
    official = {name: sha for sha, name in (line.split("  ", 1) for line in index.read_text().splitlines())}
    if changes.keys() - official.keys():
        raise ValueError("local changes must identify files in the Tcl release")
    expected = {name: changes.get(name, {}).get("sha256", sha) for name, sha in official.items()}
    actual = {p.relative_to(directory).as_posix(): sha256(p) for p in directory.rglob("*") if p.is_file()}
    if expected != actual:
        raise ValueError(f"{directory.name} sources differ from their release and recorded local modifications")


def verify_sources():
    release = json.loads((HERE / "upstream.json").read_bytes())
    verify_tree(SOURCE, HERE / "upstream.sha256", release["local_changes"])
    extension = release["thread_extension"]
    verify_tree(THREAD, HERE / extension["source_index"], extension["local_changes"])
    return release


def recipe_sources():
    inputs = ["upstream.json", "upstream.sha256", "thread.sha256", "build_runtime.py", "bundle.py",
              "entry.c", "project_read.S", "threads.c", "volume.c"]
    return {**{name: sha256(HERE / name) for name in inputs},
            "php/asyncify_libc.py": sha256(HERE.parent / "php/asyncify_libc.py"),
            **{"php/wasi/network/" + file.relative_to(NETWORK).as_posix(): sha256(file)
               for file in sorted(NETWORK.rglob("*")) if file.is_file()}}


def build(sdk, target, eh, threads, mte, work, output, jobs, wasm_opt=None, *, robot_state=False):
    sys.path[:0] = [str(HERE), str(sdk / "install")]
    import bundle
    from compiler import compiler_environment, make_command
    from frontend import shared_memory_link_flags
    from guest_profile import Profile
    from imports import inspect
    from portable_cc import prepare

    profile = Profile.for_target(target, threads=threads, mte=mte, exceptions="eh" if eh else "noeh")
    if threads and not eh and not wasm_opt:
        raise ValueError("a threaded no-EH Tcl build requires the WROS Binaryen wasm-opt for thread exit lowering")
    release = verify_sources()
    toolchain, receipt = prepare(sdk, language="c", profile=profile)
    cc, producer = make_command(toolchain, [receipt], profile, "c", ["-c"], verify=True, sjlj=eh)
    cc.remove("-c")
    ar = toolchain / "bin/llvm-ar"
    probe_flags = ["-D_GNU_SOURCE", "-I" + str(NETWORK / "include"),
                   *["-D_WASI_EMULATED_" + name.upper().replace("-", "_") for name in EMULATED]]
    flags = [*probe_flags, "-include", str(NETWORK / "include/uwvm_network.h")]
    libs = [*["-lwasi-emulated-" + name for name in EMULATED], "-lm"]
    if eh:
        libs.extend(("-lsetjmp", "-lunwind"))
    opt = ["-O2", "-g0", "-ffunction-sections", "-fdata-sections", "-Wno-unused-command-line-argument",
           "-ffile-prefix-map=" + str(HERE) + "=/wros/tcl-sdk", "-ffile-prefix-map=" + str(work) + "=/wros/tcl-build",
           "-ffile-prefix-map=" + str(NETWORK) + "=/wros/wasi-network"]
    if threads and not eh:
        cc.extend(("-mno-tail-call", "-fno-optimize-sibling-calls"))
    env = compiler_environment(toolchain)

    def invoke(argv):
        subprocess.run([str(x) for x in argv], cwd=work, env=env, check=True)

    # WASIp1's stat and ordinary preopened file descriptors are real. The shared
    # port supplies POSIX declarations and explicit failures for missing services.
    objects = []
    for source in sorted((NETWORK / "source").glob("*.c")):
        obj = work / ("wasi-" + source.stem + ".o")
        invoke([*cc, *opt, *flags, "-c", source, "-o", obj])
        objects.append(obj)
    bridge = work / "libwrostcl-wasi.a"
    invoke([ar, "rcs", bridge, *objects])
    env.update(CC=shlex.join(cc), AR=str(ar), RANLIB=shlex.join([str(ar), "s"]),
               CFLAGS=shlex.join(opt), CPPFLAGS=shlex.join(probe_flags),
               LIBS=shlex.join([str(bridge), *libs]), tcl_cv_sys_version="WASIp1",
               ac_cv_c_bigendian="no", ac_cv_func_memcmp_working="yes",
               tcl_cv_strstr_unbroken="ok", tcl_cv_strtoul_unbroken="ok")
    invoke([SOURCE / "unix/configure", "--prefix=/wros/tcl",
            "--build=" + platform.machine() + "-pc-linux-gnu",
            f"--host=wasm{profile.address_bits}-unknown-wasi", "--disable-shared",
            "--enable-threads" if threads else "--disable-threads", "--disable-load", "--disable-symbols"])
    manifest = work / "manifest.uuid"
    manifest.write_text("git-" + release["commit"] + "-wros\n")
    invoke(["make", "-j", str(jobs), "TCL_UUID_FILE=" + str(manifest), "CFLAGS=" + shlex.join([*opt, *flags]), "libtcl8.6.a"])
    staging = work / "library-stage"
    invoke(["make", "DESTDIR=" + str(staging), "install-libraries", "install-tzdata", "install-msgs"])
    library_root = staging / "wros/tcl/lib"
    # The upstream installation also deposits an example C main in the Tcl script directory.
    (library_root / "tcl8.6/tclAppInit.c").unlink(missing_ok=True)
    memory = shared_memory_link_flags(profile, 1024, wasi_crt=True) if threads else []
    guest_objects = []
    if threads:
        flags.append("-DTCL_THREADS=1")
        if eh:
            flags.append("-DWRTCL_NATIVE_EH")
        version = release["thread_extension"]["version"]
        revision = release["thread_extension"]["commit"]
        (work / "threadUuid.h").write_text(f"#define THREAD_VERSION_UUID {revision}\n")
        for file in sorted([*(THREAD / "generic").glob("*.c"), THREAD / "unix/threadUnix.c"]):
            obj = work / ("ext-" + file.stem + ".o")
            invoke([*cc, *opt, *flags, "-DSTATIC_BUILD", "-DTCL_CFG_OPTIMIZED", "-DNDEBUG",
                    "-I" + str(work), "-I" + str(SOURCE / "generic"), "-c", file, "-o", obj])
            guest_objects.append(obj)
        extension_dir = library_root / ("thread" + version)
        extension_dir.mkdir()
        shutil.copyfile(THREAD / "lib/ttrace.tcl", extension_dir / "ttrace.tcl")
        index = (THREAD / "pkgIndex.tcl.in").read_text().replace("@PACKAGE_VERSION@", version)
        index = index.replace("[file join $dir @PKG_LIB_FILE@]", "{}").replace("@PACKAGE_NAME@", "thread")
        (extension_dir / "pkgIndex.tcl").write_text(index)
    stdlib = bundle.library_files(library_root)
    if robot_state:
        cc.append("-DWROS_ROBOT_STATE")
    for source in (["entry", "volume", "threads"] if threads else ["entry", "volume"]):
        obj = work / (source + ".o")
        invoke([*cc, *opt, *flags, "-I" + str(SOURCE / "generic"), "-c", HERE / (source + ".c"), "-o", obj])
        guest_objects.append(obj)
    linked = work / "tclsh.wasm"
    private_libc = None
    libc_sources = None
    if threads and not eh:
        sys.path.append(str(HERE.parent / "php"))
        from asyncify_libc import build as build_libc
        resource = Path(next(flag.split("=", 1)[1] for flag in cc if flag.startswith("-resource-dir=")))
        libc_sources = thread_libc_sources()
        private_libc = build_libc(work, LIBC, profile, toolchain, resource, jobs)

    def link(segment):
        slot = work / "project_read.o"
        invoke([*cc, f"-DWRTCL_BUNDLE_SEGMENT={segment}", *(["-DWRTCL_UNWIND_STACK"] if private_libc else []),
                "-c", HERE / "project_read.S", "-o", slot])
        invoke([*cc, *opt, *guest_objects, slot, work / "libtcl8.6.a", bridge,
                *([private_libc] if private_libc else []), *libs, *memory,
                "-Wl,-z,stack-size=2097152", "-Wl,--threads=1",
                *(["-Wl,--strip-all"] if eh or not threads else []), "-o", linked])
        return linked.read_bytes()

    index = bundle.data_count(link(0))
    command, template_bytes = bundle.reserve(link(index), index, stdlib)
    linked.write_bytes(command)
    if threads and not eh:
        lowered = work / "tcl.noeh.wasm"
        invoke([wasm_opt, linked, "--optimize-level", "1", "--asyncify", "--pass-arg=asyncify-ignore-imports",
                "--pass-arg=asyncify-removelist@wrtcl_run_worker", "--disable-compact-imports",
                "--skip-pass=memory-packing", "--strip-debug", "-o", lowered])
        os.replace(lowered, linked)
        # The SDK packager must still see the same final immutable library segment.
        bundle.embed(linked.read_bytes(), template_bytes, bundle.file_table({}))
    layouts, exports = [], {}
    imports = inspect(linked.read_bytes(), memory_layouts=layouts, defined_function_exports=exports)
    if layouts != [(profile.address_bits, profile.adm_bits, profile.mte, 16)] or "_start" not in exports:
        raise ValueError(f"Tcl command does not match the selected memory type: {layouts}")
    allowed = {("env", "memory"), ("wasi", "thread-spawn")} if threads else set()
    if robot_state:
        import runpy
        contract = HERE.parents[2] / "platform/robot_state/runtime_imports.py"
        allowed.update(runpy.run_path(str(contract))["session_imports"](imports))
    for entry in imports:
        if (entry["module"], entry["name"]) not in allowed and (
                entry["module"] != "wasi_snapshot_preview1" or entry["name"].startswith("sock_")):
            raise ValueError(f"unexpected Tcl guest import {entry}")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=output.parent, prefix=".tcl-", delete=False) as pending:
        try:
            with linked.open("rb") as source:
                shutil.copyfileobj(source, pending)
            pending.close()
            os.replace(pending.name, output)
        finally:
            Path(pending.name).unlink(missing_ok=True)
    return dict(sha256=sha256(linked), bytes=linked.stat().st_size, template_bytes=template_bytes,
                stdlib_sha256=hashlib.sha256(stdlib).hexdigest(), upstream=release["commit"],
                profile=producer["profile"], compiler_sha256=producer["compiler_sha256"],
                closure_sha256=producer["closure_sha256"],
                recipe_sources=recipe_sources(), thread_libc_sha256=sha256(private_libc) if private_libc else None,
                thread_libc_sources=libc_sources,
                thread_lowering_sha256=sha256(wasm_opt) if threads and not eh else None,
                imports=imports)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--sdk", required=True, type=Path)
    p.add_argument("--work", required=True, type=Path)
    p.add_argument("--output", required=True, type=Path)
    p.add_argument("--receipt", type=Path, help="also write the producer receipt to this file")
    p.add_argument("--wasm-opt", type=Path, help="WROS Binaryen tool for threaded no-EH profiles")
    p.add_argument("--jobs", type=int, default=4)
    p.add_argument("--target", default="wasm64_adm16")
    for flag, value in (("eh", True), ("mte", None), ("threads", False)):
        p.add_argument("--" + flag, action=argparse.BooleanOptionalAction, default=value)
    p.add_argument("--robot-state", action="store_true",
                   help="link the read-only Guest session with its seven ROS imports")
    args = p.parse_args()
    if args.jobs < 1:
        p.error("--jobs must be positive")
    base = args.work.resolve()
    base.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="tcl-", dir=base) as directory:
        result = build(args.sdk.resolve(), args.target, args.eh, args.threads, args.mte,
                       Path(directory), args.output.resolve(), args.jobs, args.wasm_opt.resolve() if args.wasm_opt else None,
                       robot_state=args.robot_state)
    encoded = json.dumps(result, sort_keys=True) + "\n"
    if args.receipt:
        args.receipt.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.NamedTemporaryFile(dir=args.receipt.parent, mode="w", delete=False) as out:
            out.write(encoded)
        os.replace(out.name, args.receipt)
    sys.stdout.write(encoded)


if __name__ == "__main__":
    main()
