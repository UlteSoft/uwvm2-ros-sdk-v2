"""Prepare a WROS observer bundle for independent operator review and verification."""
import argparse
import hashlib
import os
import re
from pathlib import Path
import stat
import xml.etree.ElementTree as ET

from .state import MAX_FRAME, RobotState, ROUTES


def sha256(path):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, "rb") as stream:
        before = os.fstat(fd)
        if not stat.S_ISREG(before.st_mode) or not before.st_size:
            raise ValueError("expected a nonempty regular file")
        digest = hashlib.sha256()
        for data in iter(lambda: stream.read(1 << 20), b""):
            digest.update(data)
        after = os.fstat(fd)
        if before.st_ctime_ns != after.st_ctime_ns or before.st_size != after.st_size:
            raise ValueError("bundle changed while hashing")
        return digest.hexdigest()


# Requested by name, only for statically linked command runtimes. The default
# has no filesystem access. The optional preopen points inside a fresh private
# disk root. Neither mode requests host environment, network or stdin.
_STARTUP_GRANTS = {
    "args_get": ("args",), "args_sizes_get": ("args",),
    "environ_get": ("environ",), "environ_sizes_get": ("environ",),
    "proc_exit": ("proc-exit",), "fd_write": ("stdout.write", "stderr.write"),
    "fd_fdstat_get": ("stdio.metadata",), "fd_filestat_get": ("stdio.metadata",),
    "random_get": ("random",), "sched_yield": ("sched-yield",),
    "poll_oneoff": ("monotonic-timer", "realtime-timer"),
    "fd_prestat_get": (), "fd_close": (), "fd_seek": (),
}
_DENY_ONLY = frozenset((
    "fd_advise", "fd_fdstat_set_flags", "fd_filestat_set_size", "fd_pread",
    "fd_prestat_dir_name", "fd_read", "fd_readdir", "fd_tell",
    "path_filestat_get", "path_open", "path_readlink", "path_unlink_file",
    "fd_renumber", "fd_datasync", "fd_sync", "path_create_directory",
    "path_filestat_set_times", "path_link", "path_remove_directory", "path_rename", "path_symlink",
))


_WORKSPACE_FIELDS = frozenset((
    "fd_filestat_set_size", "fd_pread", "fd_prestat_dir_name", "fd_read", "fd_readdir", "fd_tell",
    "path_create_directory", "path_filestat_get", "path_open", "path_readlink",
    "path_remove_directory", "path_unlink_file",
))


def startup_rights(rights, fields, *, private_workspace=False):
    """Append reviewed suggestions for the explicitly requested WASIp1 imports."""
    grants, clocks = set(), set()
    for field in sorted(set(fields)):
        op = field.removesuffix("_wasm64")
        if op in ("clock_time_get", "clock_res_get"):
            ET.SubElement(rights, "interface", name="wasip1." + field, expose="allow")
            source = "clock" if op == "clock_time_get" else "resolution"
            clocks.update(("monotonic-" + source, "realtime-" + source))
        elif private_workspace and op in _WORKSPACE_FIELDS:
            ET.SubElement(rights, "wasip1-startup", name=field, expose="allow")
            grants.add("private-workspace")
        elif op in _STARTUP_GRANTS or op in _DENY_ONLY:
            ET.SubElement(rights, "wasip1-startup", name=field,
                          expose="deny" if op in _DENY_ONLY else "allow")
            grants.update(_STARTUP_GRANTS.get(op, ()))
        else:
            raise ValueError(f"unsupported WASIp1 startup import {field!r}")
    if private_workspace and "private-workspace" not in grants:
        raise ValueError("private workspace requires a matching startup file import")
    for name in sorted(grants):
        ET.SubElement(rights, "wasip1-grant", name=name, access="allow")
    for name in sorted(clocks):
        ET.SubElement(rights, "wasip1-clock", name=name, access="allow")


def signing_capabilities(startup_imports=()):
    """WSEA mask for this ROS observer. Static imports count even for deny-only calls.

    Sign only after comparing the inventory to the reviewed Wasm. This mask
    cannot grant runtime access to the resources behind an imported function.
    """
    fields = tuple(startup_imports)
    startup_rights(ET.Element("recommendations"), fields)
    mask = 32
    for name in fields:
        mask |= 3 if name.startswith(("fd_", "path_")) or name == "poll_oneoff" else 1
    return mask


def documents(bundle, profile, *, vm_uid, driver_uid, site_uid,
              vm_memory_bytes, vm_pids, vm_cpu_micros, driver_memory_bytes, driver_pids, driver_cpu_micros,
              engine="interpreter", hardware_id="robot", aot_policy=None,
              frame_bytes=MAX_FRAME, steady_clock=False, wire_codec=False, request_millis=None, startup_imports=(),
              private_workspace=False):
    """Build the manifest and the minimal suggested grants. These confer no authority by themselves."""
    api = RobotState(profile)
    route = api.route
    if not isinstance(hardware_id, str) or not re.fullmatch(r"[a-zA-Z_0-9][a-zA-Z_0-9-]{0,127}", hardware_id):
        raise ValueError("invalid hardware identifier")
    ids = (vm_uid, driver_uid, site_uid)
    if len(set(ids)) != 3 or any(type(uid) is not int or not 0 < uid < 0xffffffff for uid in ids):
        raise ValueError("reserve separate non-root VM, driver and site identities")
    # Require explicit site allocations. Match the deployer's integer widths
    # and cgroup admission ranges. The frame and packet sizes are wire limits.
    for name, value, lo, hi in (
        ("vm memory", vm_memory_bytes, 1, (1 << 64) - 1),
        ("driver memory", driver_memory_bytes, 1, (1 << 64) - 1),
        ("vm pids", vm_pids, 1, (1 << 32) - 1),
        ("driver pids", driver_pids, 1, 65536),
        ("vm cpu", vm_cpu_micros, 1000, 100_000_000),
        ("driver cpu", driver_cpu_micros, 1000, 100_000_000),
    ):
        if type(value) is not int or not lo <= value <= hi:
            raise ValueError(f"invalid {name} allocation")
    # The site supplies all three channels for LLAPI and two for simulation.
    width = 24 if route["source"] == "digit-llapi" else 16
    minimum = 21 + sum(1 + len(name) + width for name in api.expected) if api.expected else 31
    if api.kind == "digit-observation":
        minimum = 873
    elif api.kind == "ros2-joint-state":
        minimum = 25
    if type(frame_bytes) is not int or not minimum <= frame_bytes <= MAX_FRAME:
        raise ValueError("invalid frame reservation for this source")
    if engine not in ("interpreter", "aot"):
        raise ValueError("unsupported engine")
    if aot_policy is not None and (engine != "aot" or aot_policy not in ("default", "fast-compile", "balanced", "max")):
        raise ValueError("a supported AOT policy requires the AOT engine")
    xml = ET.Element("deployment", id="observer")
    vm = ET.SubElement(xml, "vm", id="main", module="guest.wasm", sha256=sha256(bundle / "guest.wasm"),
                  uid=str(vm_uid), gid=str(vm_uid), pids=str(vm_pids), engine=engine, policy="admission.policy",
                  recommendations="rights.xml", **{"memory-bytes": str(vm_memory_bytes),
                                                   "cpu-micros": str(vm_cpu_micros), "vm-policy": "vm.policy",
                                                   "robot-state-version": profile})
    if aot_policy is not None:
        vm.set("aot-policy", aot_policy)
    native = ET.SubElement(xml, "driver", id="observer", file="provider", sha256=sha256(bundle / "provider"),
                           kind="executable", **{"vendor-version": profile.split("@")[1], "hardware-id": hardware_id,
                                                "elf-signer": "publisher.pem"})
    attachment = ET.SubElement(native, "attachment", vm="main", alias="joint-state", sandbox="driver",
                  uid=str(driver_uid), gid=str(driver_uid), pids=str(driver_pids),
                  **{"contract-sha256": route["sha256"], "memory-bytes": str(driver_memory_bytes),
                     "cpu-micros": str(driver_cpu_micros),
                     "request-bytes": "4096", "response-bytes": "4096",
                     "robot-state-route": route["key"], "robot-state-frame-bytes": str(frame_bytes),
                     "robot-state-peer-uid": str(site_uid)})
    if request_millis is not None:
        if type(request_millis) is not int or not 0 < request_millis <= ((1 << 63) - 1) // 1_000_000:
            raise ValueError("invalid request duration")
        attachment.set("request-millis", str(request_millis))
    rights = ET.Element("recommendations")
    for op in ("capability.open", "driver.connect", "driver.submit", "driver.result", "driver.disconnect"):
        ET.SubElement(rights, "interface", name=op, expose="allow")
    if wire_codec:
        ET.SubElement(rights, "interface", name="robot_state.codec", expose="allow")
    if steady_clock:
        for op in ("clock.create", "clock.read"):
            ET.SubElement(rights, "interface", name=op, expose="allow")
            ET.SubElement(rights, "local-resource", type="clock.steady", alias="steady", operation=op, access="allow")
    ET.SubElement(rights, "driver-resource", alias="joint-state", operation=route["key"], access="allow")
    startup_rights(rights, startup_imports, private_workspace=private_workspace)
    return xml, rights


def write(bundle, profile, **kwargs):
    xml, rights = documents(bundle, profile, **kwargs)
    # Publish the entry point last. Never replace an existing reviewed file.
    for name, root in (("rights.xml", rights), ("deployment.xml", xml)):
        ET.indent(root)
        with (bundle / name).open("xb") as out:
            ET.ElementTree(root).write(out, encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bundle", type=Path, required=True, help="directory with signed guest.wasm and provider")
    parser.add_argument("--profile", choices=sorted(ROUTES), required=True)
    for name in ("vm", "driver", "site"):
        parser.add_argument("--" + name + "-uid", type=int, required=True)
    for process in ("vm", "driver"):
        for resource in ("memory-bytes", "pids", "cpu-micros"):
            parser.add_argument(f"--{process}-{resource}", type=int, required=True)
    parser.add_argument("--hardware-id", required=True, help="unique site inventory identifier")
    parser.add_argument("--engine", choices=("interpreter", "aot"), default="interpreter")
    parser.add_argument("--aot-policy", choices=("default", "fast-compile", "balanced", "max"),
                        help="optional reviewed compilation policy, requires --engine aot")
    parser.add_argument("--frame-bytes", type=int, default=MAX_FRAME)
    parser.add_argument("--wire-codec", action="store_true", help="also bind wire.encode and wire.decode")
    parser.add_argument("--request-millis", type=int, help="optional operator request budget in ms (default unlimited)")
    parser.add_argument("--steady-clock", action="store_true", help="also request local monotonic clock access")
    parser.add_argument("--startup-import", action="append", dest="startup_imports", default=[],
                        help="request a reviewed WASIp1 startup operation by exact import name (repeatable)")
    parser.add_argument("--private-workspace", action="store_true",
                        help="request an empty per-launch disk directory in the supervised VM for project extraction")
    write(**vars(parser.parse_args()))
