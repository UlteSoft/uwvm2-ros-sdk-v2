"""Render native Odin foreign declarations and their matching final import signatures."""
import json
from pathlib import Path
import re


# WASIp1 at the Wasm boundary. The UWVM memory64 extension widens guest
# offsets and lengths, while file descriptors, flags and errno stay i32.
WASI_SIGNATURES = {
    "args_get": "pp", "args_sizes_get": "pp", "environ_get": "pp", "environ_sizes_get": "pp",
    "clock_res_get": "ip", "clock_time_get": "ilp", "fd_advise": "illi", "fd_allocate": "ill",
    "fd_close": "i", "fd_datasync": "i", "fd_fdstat_get": "ip", "fd_fdstat_set_flags": "ii",
    "fd_fdstat_set_rights": "ill", "fd_filestat_get": "ip", "fd_filestat_set_size": "il",
    "fd_filestat_set_times": "illi", "fd_pread": "ipplp", "fd_prestat_get": "ip",
    "fd_prestat_dir_name": "ipp", "fd_pwrite": "ipplp", "fd_read": "ippp", "fd_readdir": "ipplp",
    "fd_renumber": "ii", "fd_seek": "ilip", "fd_sync": "i", "fd_tell": "ip", "fd_write": "ippp",
    "path_create_directory": "ipp", "path_filestat_get": "iippp", "path_filestat_set_times": "iipplli",
    "path_link": "iippipp", "path_open": "iippillip", "path_readlink": "ippppp",
    "path_remove_directory": "ipp", "path_rename": "ippipp", "path_symlink": "ppipp",
    "path_unlink_file": "ipp", "poll_oneoff": "pppp", "proc_exit": "i", "random_get": "pp",
    "sched_yield": "",
}


def guest_bindings(sdk, collection, width, platform="generic", odin_sdk=None):
    """Generate each package from the same declarations used to check linked imports."""
    allowed = {}

    def package(name, module, declarations):
        lines = [f"package {name}", "", f'foreign import host "{module}"', "foreign host {"]
        for symbol, wire_name, types, results in declarations:
            if not re.fullmatch(r"[a-z][a-z0-9_]*", symbol) or not re.fullmatch(r"[a-z][a-z0-9_.-]*", wire_name):
                raise ValueError("invalid import name: " + wire_name)
            params = ", ".join(f"a{i}: {ty}" for i, ty in enumerate(types))
            result = " -> " + results[0] if results else ""
            lines += [f'    @(link_name="{wire_name}")', f'    {symbol} :: proc "c" ({params}){result} ---']
            allowed[module, wire_name] = ([f"i{width}" if ty == "uintptr" else ty for ty in types], results)
        directory = collection / name
        directory.mkdir(parents=True)
        (directory / "imports.odin").write_text("\n".join([*lines, "}", ""]))

    abi = sdk / "share/abi/ros.json"
    if not abi.is_file():
        abi = sdk / "src/abi/contract.json"
    contract = json.loads(abi.read_bytes())
    if contract["module"] != "uwvm_ros_v2":
        raise ValueError("unexpected ROS ABI module")
    ros = []
    for row in contract["operations"]:
        signature = row["wasm_signature"]
        params, results = signature["parameters"], signature["results"]
        if not set(params) <= {"i32", "i64"} or results != ["i32"]:
            raise ValueError("unexpected ROS ABI signature: " + row["name"])
        ros.append((re.sub(r"[.-]", "_", row["name"]), row["name"], params, results))
    package("ros", contract["module"], ros)
    import shutil
    src_root = odin_sdk if odin_sdk is not None else sdk
    univ_dir = src_root / "include/u2rosv2/universal/odin"
    if univ_dir.is_dir():
        for f in sorted(univ_dir.glob("*.odin")):
            if f.name != "imports.odin":
                shutil.copy2(f, collection / "ros" / f.name)

    types = {"p": "uintptr", "i": "i32", "l": "i64"}
    suffix = "_wasm64" if width == 64 else ""
    package("wasi", "wasi_snapshot_preview1",
            ((name, name + suffix, [types[code] for code in params], [] if name == "proc_exit" else ["i32"])
             for name, params in WASI_SIGNATURES.items()))
    if platform and platform != "generic":
        ext_mod = f"uwvm_ros_v2.platform_extension.{platform}.v1"
        for fn in ("version", "profile"):
            allowed[ext_mod, fn] = ([], ["i32"])
        for fn in ("wire.encode", "wire.decode", "cdr.encode", "cdr.decode",
                   "feedback.submit", "feedback.take", "command.submit", "command.result",
                   "rt.compute", "rt.validate"):
            allowed[ext_mod, fn] = (["i64", "i32", "i64", "i64", "i64", "i64", "i64"], ["i32"])
        plat_dir = src_root / "include/u2rosv2/platform" / platform / "odin"
        if plat_dir.is_dir():
            dst_dir = collection / "platform"
            dst_dir.mkdir(parents=True, exist_ok=True)
            for f in sorted(plat_dir.glob("*.odin")):
                shutil.copy2(f, dst_dir / f.name)
    return allowed
