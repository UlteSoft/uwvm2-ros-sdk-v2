"""Render the Zig imports and the eight local dashboard codecs from the pinned inputs."""
import argparse
import json
from pathlib import Path
import sys
import textwrap

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "src/abi"))
sys.path.insert(0, str(ROOT / "src/platform/universal_robots"))
from language_contract import authority, domains, memory_contract, parameters, result_text
from generate_cdr import read_inputs

BASE = ROOT / "include/u2rosv2/universal/zig"
UR = ROOT / "include/u2rosv2/platform/universal_robots/zig"
TYPES = {"int8": "i8", "uint8": "u8", "uint32": "u32", "uint64": "u64", "string": "[]const u8"}


def doc(lines, text):
    for line in textwrap.wrap(text, 100, break_long_words=False, break_on_hyphens=False):
        lines.append("/// " + line)


def imports(out: dict[Path, str] | None = None):
    files: dict[Path, str] = {} if out is None else out
    contract = json.loads((ROOT / "src/abi/contract.json").read_bytes())
    root = ["//! Zig bindings for the registered ROSv2 scene operations.",
            "//! Pass guest addresses through `address` and use the contract's byte lengths on both pointer widths.",
            "", "/// Convert a guest pointer to the i64 carrier, including its WasmMTE tag.",
            "pub inline fn address(pointer: anytype) u64 {", "    return @intFromPtr(pointer);", "}",
            "", "/// Status codes returned by scene operations other than ABI discovery.", "pub const Status = struct {"]
    for name, value in contract["statuses"].items():
        root.append(f"    pub const {name}: u32 = {value};")
    root.extend([
        "};",
        "",
        "/// Universal high-level u2rosv2 facades, LE wire codecs, ROS 1 / XCDRv1 codecs, and TF2 SE(3) composition.",
        'pub const universal = @import("universal.zig");',
        "",
    ])
    domain_dir = BASE / "domains"
    for domain, rows in domains(contract).items():
        root.extend([f"/// Registered operations in the `{domain}` domain.",
                     f'pub const {domain} = @import("domains/{domain}.zig");'])
        lines = [
            f"//! ROSv2 {domain} imports and safe slice wrappers generated from src/abi/contract.json.",
            "",
            "pub const RecordResult = struct { status: u32, written: usize, capability: u64 = 0 };",
            "",
            "const raw = struct {",
        ]
        for row in rows:
            args = ", ".join(f"{p['name']}: u{p['type'][1:]}" for p in row["parameters"])
            lines.append(f'    extern "{contract["module"]}" fn @"{row["name"]}"({args}) u32;')
        lines.extend(["};", ""])
        for row in rows:
            name = row["name"]
            prefix = {"module_call": "module.call", "modules": "module", "types": "type"}.get(domain, domain)
            local_name = name.removeprefix(prefix + ".").replace(".", "_")
            camel_name = "".join(p.capitalize() if i else p for i, p in enumerate(local_name.split("_")))
            doc(lines, name + ". " + row["contract"].strip())
            doc(lines, authority(row))
            doc(lines, memory_contract(row))
            for arg, description in parameters(row).items():
                doc(lines, f"`{arg}` — {description}")
            doc(lines, "Result. " + result_text(row))
            lines.append(f'pub const {local_name} = raw.@"{name}";')
            if name == "abi":
                lines.append('pub inline fn abiVersion() u32 { return raw.abi(); }')
            elif name == "capability.close":
                lines.append('pub inline fn closeRecord(id: u64) u32 { return raw.@"capability.close"(id); }')
            elif name == "capability.open":
                lines.extend([
                    "pub fn openSlice(alias_bytes: []const u8, memory: u32) RecordResult {",
                    "    if (memory != 0) return .{ .status = 22, .written = 0 };",
                    "    var dummy = [_]u8{0};",
                    "    var handle: u64 = 0;",
                    "    const ap: u64 = @intFromPtr(if (alias_bytes.len == 0) &dummy[0] else &alias_bytes[0]);",
                    '    const st = raw.@"capability.open"(memory, ap, alias_bytes.len, @intFromPtr(&handle));',
                    "    return .{ .status = st, .written = 8, .capability = if (st == 0) handle else 0 };",
                    "}",
                ])
            elif len(row["parameters"]) == 7:
                lines.extend([
                    f"pub fn {camel_name}Record(cap: u64, memory: u32, req: []const u8, dst: []u8) RecordResult {{",
                    "    if (memory != 0) return .{ .status = 22, .written = 0 };",
                    "    var dummy = [_]u8{0};",
                    "    var written: u64 = 0;",
                    "    const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);",
                    "    const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
                    f'    const st = raw.@"{name}"(cap, memory, sp, req.len, dp, dst.len, @intFromPtr(&written));',
                    "    if (written > ~@as(usize, 0)) return .{ .status = 90, .written = 0 };",
                    "    return .{ .status = st, .written = @intCast(written), .capability = 0 };",
                    "}",
                ])
            lines.append("")
        files[domain_dir / (domain + ".zig")] = "\n".join(lines)
    files[BASE / "root.zig"] = "\n".join(root) + "\n"
    if out is None:
        domain_dir.mkdir(parents=True, exist_ok=True)
        for target, content in files.items():
            target.write_text(content)


def dashboard(out: dict[Path, str] | None = None):
    files: dict[Path, str] = {} if out is None else out
    messages, license_text = read_inputs()
    files[UR / "UPSTREAM-LICENSES.txt"] = license_text
    files[UR / "cdr.zig"] = (ROOT / "src/platform/universal_robots/zig_cdr.zig.in").read_text(encoding="utf-8")
    lines = ["//! Message records generated from the dashboard package registered by the UR ROS 2 driver.",
             "//! Each string borrows its input bytes. The CDR codec accepts either byte order.",
             'const cdr = @import("cdr.zig");', "", "pub const Endian = cdr.Endian;",
             "pub const Error = cdr.Error;", ""]
    for msg in messages:
        lines.extend([f"/// `{msg.datatype}`.", f"/// Upstream definition at {msg.source}",
                      f"pub const {msg.name} = struct {{"])
        for kind, field, description in msg.fields:
            lines.extend(["    /// " + description, f"    {field}: {TYPES[kind]},"])
        lines.extend(["", "    /// Fully qualified ROS 2 type name.", f'    pub const ros_type = "{msg.datatype}";'])
        for kind, name, value in msg.constants:
            lines.extend([f"    /// Upstream `{kind}` constant `{name}`.",
                          f"    pub const {name}: {TYPES[kind]} = {json.dumps(value)};"])
        lines.extend(["", "    /// Decode one complete encapsulated message. Strings borrow the frame bytes.",
                      f"    pub fn decode(frame: []const u8) Error!{msg.name} {{",
                      f"        return cdr.decode({msg.name}, frame);", "    }", "",
                      "    /// Check the framing, field lengths, alignment and end of the message.",
                      "    pub fn validate(frame: []const u8) Error!void {",
                      "        _ = try decode(frame);", "    }", "",
                      "    /// Number of bytes needed for canonical framing, including the encapsulation.",
                      f"    pub fn encodedSize(self: {msg.name}) Error!usize {{",
                      "        return cdr.encodedSize(self);", "    }", "",
                      "    /// Encode in caller-owned storage. A short destination remains untouched.",
                      f"    pub fn encode(self: {msg.name}, order: Endian, out: []u8) Error!usize {{",
                      "        return cdr.encode(self, order, out);", "    }", "};", ""])
    marker = "// --- WROS PLATFORM EXTENSION & CLIENT RE-EXPORT ---"
    add_blk = "\n".join([
        "",
        marker,
        'pub const robot = @import("robot.zig");',
        "pub const ext = robot.ext;",
        "pub const ObservationRecord = robot.ObservationRecord;",
        "pub const DriverEnvelope = robot.DriverEnvelope;",
        "pub const RobotClient = robot.RobotClient;",
        "",
    ])
    files[UR / "root.zig"] = "\n".join(lines).rstrip() + "\n" + add_blk
    frames = json.loads((ROOT / "src/platform/universal_robots/program_information_frames.json").read_bytes())
    lines = ["//! Hand-authored XCDRv1 interoperability fixtures from program_information_frames.json.", ""]
    for order in ("big", "little"):
        lines.append(f"pub const {order} = [_]u8{{")
        for line in frames[order]:
            lines.append("    " + ", ".join("0x" + b for b in line.split()) + ",")
        lines.extend(["};", ""])
    files[ROOT / "src/examples/universal_robots/zig/frames.zig"] = "\n".join(lines)
    if out is None:
        UR.mkdir(parents=True, exist_ok=True)
        for target, content in files.items():
            target.write_text(content, encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    files: dict[Path, str] = {}
    imports(files)
    dashboard(files)
    changed: list[Path] = []
    for target, content in files.items():
        if target.is_file() and target.read_text(encoding="utf-8") == content:
            continue
        changed.append(target)
        if not args.check:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(content, encoding="utf-8")
    if args.check and changed:
        for c in changed:
            print("ZIG_BINDINGS_DRIFT", c.relative_to(ROOT))
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
