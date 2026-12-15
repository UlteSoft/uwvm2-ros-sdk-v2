"""Execute the exported guest entry under the selected uwvm2-ros engine."""
import argparse
from io import BytesIO
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def read(stream, size):
    data = stream.read(size)
    if len(data) != size:
        raise ValueError("truncated WebAssembly module")
    return data


def uint(stream, width=32):
    value = 0
    for offset in range(0, width, 7):
        byte = read(stream, 1)[0]
        value |= (byte & 127) << offset
        if byte < 128 and value < 1 << width:
            return value
    raise ValueError("invalid unsigned LEB128 integer")


def name(stream):
    return read(stream, uint(stream)).decode("utf-8")


def require_entry(blob):
    stream = BytesIO(blob)
    if read(stream, 8) != b"\0asm\x01\0\0\0":
        raise ValueError("expected a Core WebAssembly module")
    imported = defined = 0
    start = None
    imports = set()
    shared_memory = None
    while tag := stream.read(1):
        size = uint(stream)
        if tag not in (b"\x02", b"\x03", b"\x07"):
            if stream.seek(size, 1) > len(blob):
                raise ValueError("section exceeds module")
            continue
        body = BytesIO(read(stream, size))
        count = uint(body)
        if tag == b"\x03":
            defined = count
            continue
        for _ in range(count):
            item = name(body)
            if tag == b"\x07":
                kind = read(body, 1)
                index = uint(body)
                if item == "_start":
                    if kind != b"\0" or start is not None:
                        raise ValueError("expected one function export named _start")
                    start = index
            else:
                field = name(body)
                kind = read(body, 1)
                if kind == b"\0":
                    uint(body)
                    imports.add((item, field))
                    imported += 1
                elif kind == b"\x02":
                    type_start = body.tell()
                    flags = uint(body)
                    width = 64 if flags & 4 else 32
                    ignored = read(body, 1)[0] if flags & 0x10 else 0
                    if flags & ~0x3f or ignored >= width or (flags & 0x20 and ignored < 4):
                        raise ValueError("invalid imported memory type")
                    minimum = uint(body, width)
                    maximum = uint(body, width) if flags & 1 else None
                    if flags & 8:
                        uint(body)
                    if (item, field) == ("env", "memory") and flags & 2:
                        if shared_memory is not None or maximum is None or not 0 < minimum <= maximum:
                            raise ValueError("expected a single bounded shared env.memory")
                        shared_memory = body.getbuffer()[type_start:body.tell()].tobytes()
                else:
                    raise ValueError("local runner supports function imports and explicitly declared guest memory")
    if start is None or not imported <= start < imported + defined:
        raise ValueError("execution requires a module-defined _start function")
    return imports, shared_memory


WORKER_SHARED_BYTES = 1 << 30


def memory_owner(memory_type, maximum_bytes=None):
    """Provide an owner whose maximum satisfies the guest import and worker budget."""
    if maximum_bytes is not None:
        stream = BytesIO(memory_type)
        flags = uint(stream)
        width = 64 if flags & 4 else 32
        if flags & 0x10:
            read(stream, 1)
        minimum = uint(stream, width)
        start = stream.tell()
        maximum = uint(stream, width)
        end = stream.tell()
        page_shift = uint(stream) if flags & 8 else 16
        pages = maximum_bytes >> page_shift
        if pages < minimum:
            raise ValueError("the imported shared memory minimum exceeds the worker budget")
        if pages < maximum:
            encoded = bytearray()
            while pages >= 128:
                encoded.append((pages & 127) | 128)
                pages >>= 7
            encoded.append(pages)
            memory_type = memory_type[:start] + encoded + memory_type[end:]
    memory = b"\x01" + memory_type
    exports = b"\x01\x06memory\x02\x00"
    # One memory type uses fewer than 128 bytes, including wide page limits.
    return b"\0asm\x01\0\0\0\x05" + bytes([len(memory)]) + memory + b"\x07" + bytes([len(exports)]) + exports


# A local standard Go command owns its argv, empty environment, startup clocks
# and normal process exit. With no preopen, fd_prestat_get(3) must reach the
# real WASI provider to return EBADF during the syscall package's startup scan.
GO_RUNTIME = {
    "args_sizes_get": ("args",), "args_get": ("args",),
    "environ_sizes_get": ("environ",), "environ_get": ("environ",),
    "clock_time_get": ("monotonic-clock", "realtime-clock"),
    "random_get": ("random",), "proc_exit": ("proc-exit",),
    "fd_prestat_get": (), "fd_write": ("stdout.write", "stderr.write"),
    "fd_fdstat_get": ("stdio.metadata",), "sched_yield": ("sched-yield",),
    "poll_oneoff": ("monotonic-timer", "realtime-timer"),
}


RUST_RUNTIME = {
    "args_sizes_get": ("args",), "args_get": ("args",),
    "environ_sizes_get": ("environ",), "environ_get": ("environ",),
    "clock_time_get": ("monotonic-clock", "realtime-clock"),
    "random_get": ("random",), "proc_exit": ("proc-exit",), "fd_prestat_get": (),
    "fd_write": ("stdout.write", "stderr.write"), "fd_fdstat_get": ("stdio.metadata",),
    "fd_filestat_get": ("stdio.metadata",), "sched_yield": ("sched-yield",),
    "poll_oneoff": ("monotonic-timer", "realtime-timer"),
}

PYTHON_RUNTIME = {
    "args_sizes_get": ("args",), "args_get": ("args",),
    "clock_time_get": ("monotonic-clock", "realtime-clock"),
    "clock_res_get": ("monotonic-resolution", "realtime-resolution"),
    "fd_fdstat_get": ("stdio.metadata",), "fd_filestat_get": ("stdio.metadata",),
    "fd_write": ("stdout.write", "stderr.write"), "proc_exit": ("proc-exit",),
    # Querying a nonexistent preopen must reach Preview1 and return EBADF.
    "fd_prestat_get": (), "fd_close": (),
}

# File descriptors inherit only the operations used to open and inspect paths,
# enumerate directories, and read and seek source files under the preopen.
PYTHON_FILE_INTERFACES = {"fd_prestat_dir_name", "path_open", "path_filestat_get", "fd_readdir",
                          "fd_read", "fd_seek", "fd_tell"}
PYTHON_PREOPEN_RIGHTS = (1 << 13) | (1 << 18)  # PATH_OPEN, PATH_FILESTAT_GET
PYTHON_CHILD_RIGHTS = (PYTHON_PREOPEN_RIGHTS | (1 << 14) | (1 << 21)  # FD_READDIR, FD_FILESTAT_GET
                       | (1 << 1) | (1 << 2) | (1 << 5))  # FD_READ, FD_SEEK, FD_TELL


def runtime_permissions(imports, allowed, clock_grants=()):
    if clock_grants:
        allowed = allowed | {"clock_time_get": (*allowed.get("clock_time_get", ()), *clock_grants)}
    flags = ["--wasip1-single-create", "main", "--wasip1-single-enable", "main",
             "--wasip1-single-noinherit-system-environment", "main"]
    grants = set()
    for module, field in sorted(imports):
        if module != "wasi_snapshot_preview1":
            continue
        permissions = allowed.get(field.removesuffix("_wasm64"))
        flags.extend(["--wasip1-single-interface", "main", field, "allow" if permissions is not None else "deny"])
        if permissions:
            grants.update(permissions)
    for permission in sorted(grants):
        flags.extend(["--wasip1-single-grant", "main", permission])
    return flags


def python_file_permissions(imports, directory, script, threaded=False):
    directory = directory.resolve(strict=True)
    script = script.resolve(strict=True)
    if not directory.is_dir() or not script.is_file() or script.suffix != ".py" or not script.is_relative_to(directory):
        raise ValueError("the Python script must be a .py file within the explicitly selected read-only directory")
    fields = {name.removesuffix("_wasm64") for module, name in imports if module == "wasi_snapshot_preview1"}
    if not PYTHON_FILE_INTERFACES <= fields:
        raise ValueError("this interpreter lacks the Preview1 imports required for a read-only script directory")
    allowed = dict(PYTHON_RUNTIME, **dict.fromkeys(PYTHON_FILE_INTERFACES, ()))
    if threaded:
        allowed["sched_yield"] = ("sched-yield",)
    guest = "/guest/" + script.relative_to(directory).as_posix()
    return [*runtime_permissions(imports, allowed),
            "--wasip1-single-mount-dir", "main", "/guest", str(directory),
            "--wasip1-single-mount-dir-rights", "main", "/guest", str(PYTHON_PREOPEN_RIGHTS), str(PYTHON_CHILD_RIGHTS),
            "--wasip1-single-force-args", "main", "2", "cpython", guest]


def project_directory_permissions(imports, scratch, guest, threads, *, ecl=False):
    # A fresh guest directory contains the interpreter's files and the extracted application.
    # Only descriptor metadata and ordinary file/directory I/O are available there.
    # Opening with O_TRUNC requires PATH_FILESTAT_SET_SIZE on the parent,
    # including subdirectories created by R below the preopen.
    directory_rights = sum(1 << bit for bit in (9, 10, 13, 14, 15, 18, 19, 21, 25, 26))
    child_rights = directory_rights | sum(1 << bit for bit in (1, 2, 3, 5, 6, 22))
    files = ("fd_close", "fd_filestat_set_size", "fd_pread", "fd_prestat_get", "fd_prestat_dir_name",
             "fd_readdir", "fd_seek", "fd_tell", "path_create_directory", "path_filestat_get",
             "path_open", "path_readlink", "path_remove_directory", "path_unlink_file")
    allowed = dict.fromkeys(files, ())
    allowed.update(args_get=("args",), args_sizes_get=("args",), environ_get=("environ",),
                   environ_sizes_get=("environ",), clock_time_get=("monotonic-clock", "realtime-clock", "process-clock"),
                   fd_fdstat_get=("stdio.metadata",), fd_fdstat_set_flags=("stdio.metadata",), fd_filestat_get=("stdio.metadata",),
                   fd_read=("stdin.read",), fd_write=("stdout.write", "stderr.write"), proc_exit=("proc-exit",),
                   random_get=("random",))
    if threads:
        allowed["sched_yield"] = ("sched-yield",)
    if ecl:
        allowed["clock_res_get"] = ("monotonic-resolution", "realtime-resolution")
    return [*runtime_permissions(imports, allowed),
            "--wasip1-single-mount-dir", "main", "/scratch", str(scratch),
            "--wasip1-single-mount-dir-rights", "main", "/scratch", str(directory_rights), str(child_rights),
            "--wasip1-single-add-or-replace-environment", "main", "TMPDIR", "/scratch",
            "--wasip1-single-add-or-replace-environment", "main", "HOME", "/scratch",
            "--wasip1-single-add-or-replace-environment", "main", "TZ", "UTC",
            "--wasip1-single-force-args", "main", str(len(guest)), *guest]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("module", type=Path)
    p.add_argument("--workdir", type=Path, help="directory for the temporary execution snapshot")
    p.add_argument("--engine", choices=("int", "aot"), required=True)
    p.add_argument("--timeout", type=int, default=None,
                   help="optional execution deadline in seconds (default: unlimited)")
    p.add_argument("--core", choices=("3.0", "mvp"), required=True)
    p.add_argument("--adm", action="store_true", help="enable the per-memory Address Masking extension")
    p.add_argument("--shared-secondary", action="store_true",
                   help="enable shared memory instructions without granting WASI worker privileges")
    p.add_argument("--custom-page-sizes", action="store_true", help="enable one-byte Wasm pages")
    p.add_argument("--memtag-mode", choices=("no", "unchecked", "checked"),
                   help="override the VM runtime tag policy for this execution")
    p.add_argument("--query", choices=("abi", "platform-extension", "realtime-clock", "monotonic-clock", "go-runtime", "rust-runtime", "nim-runtime", "fortran-runtime",
                                       "moonbit-runtime", "pascal-runtime", "d-runtime", "swift-runtime", "ada-runtime", "odin-runtime", "zig-runtime", "python-runtime",
                                       "python-stdin", "java-runtime", "dotnet-runtime", "lua-runtime", "lua-stdin", "tcl-runtime", "tcl-stdin",
                                       "ruby-runtime", "ruby-stdin", "php-runtime", "php-stdin", "r-runtime", "r-stdin", "cl-runtime", "cl-stdin", "perl-runtime", "perl-stdin", "js-runtime"), action="append", default=[])
    p.add_argument("--perl-arg", action="append", default=[], help="one literal argument for the Perl program")
    p.add_argument("--r-arg", action="append", default=[], help="one literal argument for the R program")
    p.add_argument("--cl-arg", action="append", default=[], help="one literal argument for the Common Lisp program")
    p.add_argument("--python-read-only", type=Path, nargs=2, metavar=("DIRECTORY", "SCRIPT"),
                   help="mount one host directory at /guest and run its Python script by guest pathname")
    for key in ("eh", "mte", "memory64", "threads"):
        p.add_argument("--" + key, action=argparse.BooleanOptionalAction, required=True)
    args = p.parse_args()
    non_ext_queries = [q for q in args.query if q != "platform-extension"]
    perl_command = "perl-runtime" in args.query or "perl-stdin" in args.query
    if args.perl_arg and not perl_command:
        p.error("--perl-arg requires a Perl command")
    if perl_command and (len(non_ext_queries) != 1 or args.core != "3.0"):
        p.error("Perl requires one Core 3.0 runtime policy")
    r_command = "r-runtime" in args.query or "r-stdin" in args.query
    cl_command = "cl-runtime" in args.query or "cl-stdin" in args.query
    if args.cl_arg and not cl_command:
        p.error("--cl-arg requires a Common Lisp command")
    if cl_command and (len(non_ext_queries) != 1 or args.core != "3.0" or not args.eh or args.threads):
        p.error("ECL requires one single-threaded Core 3.0 runtime query with Wasm EH")
    if args.r_arg and not r_command:
        p.error("--r-arg requires an R command")
    if r_command and (len(non_ext_queries) != 1 or args.core != "3.0" or not args.eh):
        p.error("GNU R nonlocal exits require Core 3.0, native Wasm EH and one R runtime query")
    if args.timeout is not None and args.timeout <= 0:
        p.error("guest execution timeout must be positive")
    if args.python_read_only and (args.query or args.core != "3.0"):
        p.error("--python-read-only requires a shared Core 3.0 CPython interpreter and no additional queries")
    override = os.environ.get("WROS_VM")
    bundled = Path(__file__).resolve().parents[2] / "bin" / "uwvm2-ros"
    vm = Path(override) if override else bundled
    launcher = bundled.with_name("wrvm")
    if vm == bundled and launcher.is_file():
        vm = launcher
    if not vm.is_absolute() or not vm.is_file() or not os.access(vm, os.X_OK):
        if override:
            p.error("WROS_VM must name an absolute executable file")
        p.error(f"missing SDK runtime {vm}; install the host tools or set WROS_VM to an absolute executable")
    with args.module.open("rb") as stream:
        limit = 128 * 1024 * 1024
        blob = stream.read(limit + 1)
    if len(blob) > limit:
        p.error("guest exceeds the 128 MiB local test limit")
    imports, shared_memory = require_entry(blob)
    # The VM accepts independent feature overrides after the baseline.
    command = [str(vm), "--wasm-policy-global", "parser.baseline", "wasm3" if args.core == "3.0" else "mvp"]
    for feature, enabled in (("memory64", args.memory64), ("table64", args.memory64),
                             ("exceptions", args.eh), ("threads", args.threads or args.shared_secondary)):
        command += ["--wasm-policy-global", "parser." + feature, "on" if enabled else "off"]
    if args.custom_page_sizes:
        command += ["--wasm-policy-global", "parser.custom-page-sizes", "on"]
    if args.adm:
        command += ["--wasm-policy-global", "parser.adm", "on"]
    if args.mte:
        command += ["--wasm-policy-global", "parser.memtag", "on"]
    command += ["--runtime-" + args.engine]
    if args.memtag_mode is not None:
        command += ["--wasm-policy-global", "runtime.memtag", args.memtag_mode]
    command += ["--wasm-set-main-module-name", "main"]
    lua_command = "lua-runtime" in args.query or "lua-stdin" in args.query
    tcl_command = "tcl-runtime" in args.query or "tcl-stdin" in args.query
    ruby_command = "ruby-runtime" in args.query or "ruby-stdin" in args.query
    php_command = "php-runtime" in args.query or "php-stdin" in args.query
    js_command = "js-runtime" in args.query
    native_command = perl_command or js_command or php_command or lua_command or tcl_command or ruby_command or any(runtime in args.query for runtime in ("rust-runtime", "nim-runtime", "fortran-runtime",
                                                                               "moonbit-runtime", "pascal-runtime", "d-runtime", "swift-runtime", "ada-runtime", "odin-runtime", "zig-runtime"))
    python_command = bool(args.python_read_only or "python-runtime" in args.query or "python-stdin" in args.query)
    clock_grants = tuple(name for name in ("realtime-clock", "monotonic-clock") if name in args.query)
    shared_command = args.threads and (native_command or python_command or r_command)
    if "go-runtime" in args.query:
        command += runtime_permissions(imports, GO_RUNTIME, clock_grants)
    elif native_command:
        # Lua initializes package.path and package.cpath from its empty guest environment.
        allowed = (PYTHON_RUNTIME | {"environ_sizes_get": ("environ",), "environ_get": ("environ",)}
                   if lua_command else RUST_RUNTIME)
        if perl_command:
            allowed = PYTHON_RUNTIME | {"environ_get": ("environ",), "environ_sizes_get": ("environ",),
                                        "fd_read": ("stdin.read",), "fd_fdstat_set_flags": ("stdio.metadata",),
                                        "fd_prestat_dir_name": (), "fd_seek": (), "fd_tell": (),
                                        "poll_oneoff": ("monotonic-timer", "realtime-timer")}
            if args.threads:
                allowed["sched_yield"] = ("sched-yield",)
        if php_command:
            allowed = PYTHON_RUNTIME | {"environ_get": ("environ",), "environ_sizes_get": ("environ",),
                                        "random_get": ("random",)}
            if args.threads:
                allowed["sched_yield"] = ("sched-yield",)
        if tcl_command:
            allowed = PYTHON_RUNTIME | {"environ_get": ("environ",), "environ_sizes_get": ("environ",),
                                        "random_get": ("random",), "fd_fdstat_set_flags": ("stdio.metadata",),
                                        "fd_prestat_dir_name": (),
                                        "fd_seek": (), "fd_tell": (), "poll_oneoff": ("monotonic-timer", "realtime-timer")}
            if args.threads:
                allowed["sched_yield"] = ("sched-yield",)
        if ruby_command:
            allowed = {field: PYTHON_RUNTIME[field] for field in
                       ("args_get", "args_sizes_get", "clock_time_get", "fd_fdstat_get", "fd_write", "proc_exit")}
            if args.threads:
                allowed["sched_yield"] = ("sched-yield",)
        if js_command:
            allowed = {"clock_time_get": (), "fd_seek": (), "fd_close": (),
                       "fd_fdstat_get": ("stdio.metadata",), "fd_write": ("stdout.write", "stderr.write"),
                       "proc_exit": ("proc-exit",)}
            if args.threads:
                allowed["sched_yield"] = ("sched-yield",)
        if "odin-runtime" in args.query:
            allowed = {field: RUST_RUNTIME[field] for field in ("args_get", "args_sizes_get", "fd_write", "random_get",
                                                               "fd_filestat_get", "fd_prestat_get")}
        if any(query in args.query for query in ("lua-stdin", "tcl-stdin", "ruby-stdin", "php-stdin")):
            allowed = allowed | {"fd_read": ("stdin.read",)}
        if any(query in args.query for query in ("fortran-runtime", "d-runtime", "zig-runtime")):
            allowed = allowed | {"clock_res_get": ("monotonic-resolution", "realtime-resolution")}
        command += runtime_permissions(imports, allowed, clock_grants)
        if perl_command:
            guest_args = ["perl", *(["-"] if "perl-stdin" in args.query else []), *args.perl_arg]
            command += ["--wasip1-single-force-args", "main", str(len(guest_args)), *guest_args]
        if tcl_command:
            command += ["--wasip1-single-force-args", "main", "1", "tclsh"]
    elif "dotnet-runtime" in args.query:
        allowed = RUST_RUNTIME | {"clock_res_get": ("monotonic-resolution", "realtime-resolution"), "fd_close": ()}
        command += runtime_permissions(imports, allowed, clock_grants)
    elif args.python_read_only:
        command += python_file_permissions(imports, *args.python_read_only, threaded=args.threads)
    elif "python-runtime" in args.query or "python-stdin" in args.query:
        allowed = dict(PYTHON_RUNTIME)
        if args.threads:
            allowed["sched_yield"] = ("sched-yield",)
        if "python-stdin" in args.query:
            allowed["fd_read"] = ("stdin.read",)
        command += runtime_permissions(imports, allowed, clock_grants)
        command += ["--wasip1-single-force-args", "main", "1", "cpython"]
    elif not (r_command or cl_command) and any(module == "wasi_snapshot_preview1" for module, _ in imports):
        allowed = {}
        if "java-runtime" in args.query:
            allowed.update(fd_write=("stdout.write", "stderr.write"), fd_fdstat_get=("stdio.metadata",), proc_exit=("proc-exit",))
        command += runtime_permissions(imports, allowed, clock_grants)
    spawns_workers = shared_command and ("wasi", "thread-spawn") in imports
    if spawns_workers:
        if shared_memory is None:
            raise ValueError("WASIp1 thread-spawn requires a bounded imported env.memory shared with workers")
        storage = 16 << 20
        code = str(64 << 20)
        if perl_command:
            # Perl's embedded modules and XS exceed the 2 MiB data allowance
            # derived from the 16 MiB worker profile. The VM assigns one eighth
            # of this budget to data and element segments.
            storage = 32 << 20
            if args.engine == "int":
                # The threaded INT reserves an instruction record per source
                # expression byte. The instrumented Perl code section is 2.65 MB.
                code = str(512 << 20)
            elif args.engine == "aot":
                # Worker control exceeds 512K IR blocks. The linked Perl
                # worker object uses 245,527 relocations and a 152 MiB arena.
                code = f"{256 << 20}:{4 << 20}:{1 << 20},relocations={256 << 10}"
        elif r_command and args.engine == "int":
            # The R evaluator, compression libraries and BLAS share the worker
            # image. Its instrumented INT translation exceeds 256 MiB.
            code = str(512 << 20)
        elif "fortran-runtime" in args.query:
            # Flang-RT including formatted I/O needs a larger worker image.
            storage = 64 << 20
            code = f"{128 << 20}:{2 << 20}:{1 << 19}"
        elif tcl_command:
            # A worker owns the full Tcl interpreter and its embedded script library.
            storage = 64 << 20
            code = str(512 << 20)
            if args.engine == "aot":
                code = f"{512 << 20}:{8 << 20}:{2 << 20},relocations={256 << 10}"
            elif args.mte and not args.eh:
                # Asyncify and MTE enlarge Tcl's worker expressions. A 64-bit
                # INT instruction record takes more space than its 32-bit peer.
                # The per-worker limit is also multiplied by five at admission.
                engine_binary = Path(override) if override else bundled
                if engine_binary.is_file():
                    with engine_binary.open("rb") as binary:
                        if binary.read(5) == b"\x7fELF\x02":
                            code = str(1 << 30)
        elif python_command:
            # CPython's frozen modules and interpreter are part of each worker
            # image. The instrumented INT image alone exceeds 612 MiB, and
            # threaded AOT requires up to 8M IR instructions, 2M BBs, and 512k relocations.
            storage = 256 << 20
            code = f"{768 << 20}:{8 << 20}:{2 << 20},relocations={512 << 10}"
        command += ["--wasi-threads", "4", "16", str(8 << 20), str(storage),
                    code, str(WORKER_SHARED_BYTES),
                    "--wasithread-single-create", "main", "--wasithread-single-enable", "main",
                    "--wasithread-single-interface", "main", "thread-spawn", "allow",
                    "--wasithread-single-limit", "main", "max-extra-threads", "4",
                    "--wasithread-single-limit", "main", "max-spawns", "16"]
    if "abi" in args.query or "platform-extension" in args.query:
        command += ["--ros-scene-create", "robot", "--ros-scene-bind", "robot", "main",
                    "--ros-scene-interface", "robot", "abi", "allow"]
        if "abi" in args.query:
            for module, field in sorted(imports):
                if module == "uwvm_ros_v2" and field != "abi":
                    command += ["--ros-scene-interface", "robot", field, "deny"]
        if "platform-extension" in args.query:
            ext_mods = sorted({
                module for module, _ in imports
                if module.startswith("uwvm_ros_v2.platform_extension.") and module.endswith(".v1")
            })
            if not ext_mods:
                sel_path = Path(__file__).resolve().parents[2] / "selection.json"
                if sel_path.is_file():
                    sel_plat = json.loads(sel_path.read_bytes()).get("platform", "generic")
                    if sel_plat and sel_plat != "generic":
                        ext_mods = [f"uwvm_ros_v2.platform_extension.{sel_plat}.v1"]
            for ext_mod in ext_mods:
                command += ["--ros-scene", "robot", "platform_extension", ext_mod, "enable"]
    project_directory = r_command or cl_command
    workdir = args.workdir or (Path.cwd() / ".tmp" if project_directory else args.module.resolve().parent)
    if project_directory:
        workdir.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=workdir, prefix="run-") as directory:
        if project_directory:
            scratch = Path(directory).resolve() / "scratch"
            scratch.mkdir(mode=0o700)
            if r_command:
                guest = ["R", *(["--vanilla", "--no-echo", "-f", "-", "--args"] if "r-stdin" in args.query else []), *args.r_arg]
            else:
                guest = ["ecl"]
                if "cl-stdin" in args.query:
                    guest += ["-norc", "-eval", "(load *standard-input* :verbose nil :print nil)", "-eval", "(ext:quit 0)"]
                guest += args.cl_arg
            command += project_directory_permissions(imports, scratch, guest, args.threads, ecl=cl_command)
        snapshot = Path(directory) / "guest.wasm"
        snapshot.write_bytes(blob)
        if shared_command and shared_memory is not None:
            owner = Path(directory) / "owner.wasm"
            owner.write_bytes(memory_owner(shared_memory, WORKER_SHARED_BYTES if spawns_workers else None))
            command.extend(("--wasm-preload-library", owner, "env"))
        status = subprocess.run([*command, "--run", snapshot], timeout=args.timeout, cwd=directory).returncode
    return status if status >= 0 else 128 - status


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, subprocess.TimeoutExpired) as error:
        sys.exit(f"Guest execution failed: {error}")
