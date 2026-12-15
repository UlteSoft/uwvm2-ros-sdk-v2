"""Generate native, JVM, and .NET platform bindings + runnable Xmake examples for all 36 platforms."""
from model import C_TYPE, octets


def camel(s: str, upper: bool = True) -> str:
    parts = [p for p in s.replace("-", "_").split("_") if p]
    if not parts:
        return s
    first = parts[0].capitalize() if upper else parts[0]
    return first + "".join(p.capitalize() for p in parts[1:])


def xmake_file(platform: str, language: str, files: list[str], *, queries=(), extra_lines=()) -> str:
    lines = [
        f'set_project("{platform}-observation")',
        'includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))',
        "",
        f'target("{platform}-observation")',
        '    set_kind("binary")',
        f'    set_language("{language}")',
        f'    set_ros_platform("{platform}")',
        *extra_lines,
        "    add_files(" + ", ".join(f'"{f}"' for f in files) + ")",
    ]
    if queries:
        lines.append("    set_wros_test_queries(" + ", ".join(f'"{q}"' for q in queries) + ")")
    lines += ['    add_wros_tests("int", "aot")', "target_end()", ""]
    return "\n".join(lines)


def c_obs_bridge(record) -> str:
    """Shared C wrapper over uwrosv2_<ident>_read_* for Fortran, Pascal, Ada, and Swift."""
    p = record.ident
    sample = record.example()
    lines = [
        f"#include <uwrosv2/{p}/observation.h>",
        "static const uint8_t wros_plat_sample[] = {",
        octets(sample),
        "};",
        "size_t wros_plat_encode_sample(uint8_t *out, size_t cap) {",
        "    if (!out || cap < sizeof wros_plat_sample) return 0;",
        "    memcpy(out, wros_plat_sample, sizeof wros_plat_sample);",
        "    return sizeof wros_plat_sample;",
        "}",
    ]
    for r in record.readings:
        t = C_TYPE[r.field.type]
        idx_decl = ", size_t idx" if r.indexed else ""
        idx_arg = ", idx" if r.indexed else ""
        lines += [
            f"int32_t wros_plat_read_{r.name}(const uint8_t *data, size_t size{idx_decl}, {t} *out) {{",
            f"    return uwrosv2_{p}_read_{r.name}(data, size{idx_arg}, out);",
            "}",
        ]
        if r.field.type in ("i64", "u64"):
            lines += [
                f"int32_t wros_plat_read_{r.name}_words(const uint8_t *data, size_t size{idx_decl}, uint32_t *lo, uint32_t *hi) {{",
                f"    {t} v = 0;",
                f"    if (!uwrosv2_{p}_read_{r.name}(data, size{idx_arg}, &v)) return 0;",
                "    uint64_t u = (uint64_t)v;",
                "    *lo = (uint32_t)(u & 0xffffffffu);",
                "    *hi = (uint32_t)(u >> 32);",
                "    return 1;",
                "}",
            ]
    return "\n".join(lines) + "\n"


def emit_objc_and_objcpp(record, out):
    p, ident = record.platform, record.ident
    cls = "UWRObs" + camel(ident, True)
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None

    # Objective-C header + example
    h = [
        f"#ifndef UWROSV2_OBJC_{ident.upper()}_OBSERVATION_H",
        f"#define UWROSV2_OBJC_{ident.upper()}_OBSERVATION_H",
        "#include <uwrosv2/objc/Object.h>",
        f"#include <uwrosv2/{ident}/observation.h>",
        f"static const uint8_t uwrosv2_{ident}_sample_frame[] = {{",
        octets(sample),
        "};",
        f"static inline size_t uwrosv2_{ident}_encode_sample(uint8_t *dst, size_t cap) {{",
        f"    if (!dst || cap < sizeof uwrosv2_{ident}_sample_frame) return 0;",
        f"    memcpy(dst, uwrosv2_{ident}_sample_frame, sizeof uwrosv2_{ident}_sample_frame);",
        f"    return sizeof uwrosv2_{ident}_sample_frame;",
        "}",
        f"@interface {cls} : UWRObject",
        "+ (size_t)sampleSize;",
        "@end",
        f"@implementation {cls}",
        f"+ (size_t)sampleSize {{ return sizeof uwrosv2_{ident}_sample_frame; }}",
        "@end",
        "#endif",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/objc/uwrosv2/{ident}/Observation.h"] = "\n".join(h)

    m_lines = [
        f"#include <uwrosv2/{ident}/Observation.h>",
        "static const volatile uint8_t sample_le[] = {",
        octets(sample),
        "};",
    ]
    if big is not None:
        m_lines += ["static const volatile uint8_t sample_be[] = {", octets(big), "};"]
    m_lines += [
        "static void check_buf(const volatile uint8_t *src, size_t sz) {",
        "    uint8_t buf[sizeof sample_le];",
        "    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];",
    ]
    for r in record.readings:
        t = C_TYPE[r.field.type]
        idx = ", 1" if r.indexed else ""
        val = str(r.sample) + ("f" if r.field.type == "f32" else "")
        if r.field.type in ("u64", "i64"):
            val = ("UINT64_C" if r.field.type == "u64" else "INT64_C") + f"({r.sample})"
        m_lines += [
            f"    {{ {t} v = 0;",
            f"      if (!uwrosv2_{ident}_read_{r.name}(buf, sz{idx}, &v) || v != {val}) __builtin_trap();",
            f"      if (uwrosv2_{ident}_read_{r.name}(buf, sz - 1{idx}, &v)) __builtin_trap(); }}",
        ]
    m_lines += [
        "}",
        "void _start(void) {",
        f"    {cls} *obj = [{cls} create];",
        f"    if (!obj || [{cls} sampleSize] != sizeof sample_le) __builtin_trap();",
        "    check_buf(sample_le, sizeof sample_le);",
    ]
    if big is not None:
        m_lines.append("    check_buf(sample_be, sizeof sample_be);")
    if record.mode == 3:
        m_lines.append("    check_buf(sample_le + 4, sizeof sample_le - 4);")
    m_lines += ["    [obj dispose];", "}", ""]
    out[f"src/examples/{p}/objc/main.m"] = "\n".join(m_lines)
    out[f"src/examples/{p}/objc/xmake.lua"] = xmake_file(p, "objc", ["main.m"])

    # Objective-C++ header + example
    hh = [
        f"#ifndef UWROSV2_OBJCPP_{ident.upper()}_OBSERVATION_HH",
        f"#define UWROSV2_OBJCPP_{ident.upper()}_OBSERVATION_HH",
        "#include <uwrosv2/objc/Object.h>",
        f"#include <uwrosv2/{ident}/observation.hpp>",
        f"@interface {cls}Cpp : UWRObject",
        "+ (uint32_t)ready;",
        "@end",
        f"@implementation {cls}Cpp",
        "+ (uint32_t)ready { return 1u; }",
        "@end",
        "#endif",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/objcpp/uwrosv2/{ident}/Observation.hh"] = "\n".join(hh)
    mm_lines = [
        f"#include <uwrosv2/{ident}/Observation.hh>",
        "static const volatile uint8_t sample_le[] = {",
        octets(sample),
        "};",
    ]
    if big is not None:
        mm_lines += ["static const volatile uint8_t sample_be[] = {", octets(big), "};"]
    mm_lines += [
        "static void check_buf(const volatile uint8_t *src, size_t sz) {",
        "    uint8_t buf[sizeof sample_le];",
        "    for (size_t i = 0; i < sz; ++i) buf[i] = src[i];",
    ]
    for r in record.readings:
        t = "bool" if r.field.type == "bool" else C_TYPE[r.field.type]
        idx = ", 1" if r.indexed else ""
        if r.field.type == "bool":
            val = "true" if r.sample else "false"
        elif r.field.type in ("u64", "i64"):
            mag = abs(r.sample)
            word = f"((static_cast<uint64_t>({mag >> 32}u) << 32) | {mag & 0xffffffff}u)"
            val = word if r.field.type == "u64" else ("-" if r.sample < 0 else "") + f"static_cast<int64_t>({word})"
        else:
            val = str(r.sample) + ("f" if r.field.type == "f32" else "")
        mm_lines += [
            f"    {{ {t} v = 0;",
            f"      if (!uwrosv2::{ident}::read_{r.name}(buf, sz{idx}, v) || v != {val}) __builtin_trap();",
            f"      if (uwrosv2::{ident}::read_{r.name}(buf, sz - 1{idx}, v)) __builtin_trap(); }}",
        ]
    mm_lines += [
        "}",
        'extern "C" void _start(void) {',
        f"    {cls}Cpp *obj = [{cls}Cpp create];",
        f"    if (!obj || [{cls}Cpp ready] != 1u) __builtin_trap();",
        "    check_buf(sample_le, sizeof sample_le);",
    ]
    if big is not None:
        mm_lines.append("    check_buf(sample_be, sizeof sample_be);")
    if record.mode == 3:
        mm_lines.append("    check_buf(sample_le + 4, sizeof sample_le - 4);")
    mm_lines += ["    [obj dispose];", "}", ""]
    out[f"src/examples/{p}/objcpp/main.mm"] = "\n".join(mm_lines)
    out[f"src/examples/{p}/objcpp/xmake.lua"] = xmake_file(
        p, "objcpp", ["main.mm"], extra_lines=['    set_wros_profile({std = "c++17"})']
    )


def emit_zig(record, out, root):
    p = record.platform
    if (root / f"include/u2rosv2/platform/{p}/zig/root.zig").is_file() and p == "universal_robots":
        out[f"src/examples/{p}/zig/main.zig"] = "\n".join([
            'const ur = @import("universal_robots");',
            'const frames = @import("frames.zig");',
            "pub fn main() void {",
            "    const info_le = ur.ProgramInformation.decode(&frames.little) catch @trap();",
            "    const info_be = ur.ProgramInformation.decode(&frames.big) catch @trap();",
            "    if (info_le.created_date != info_be.created_date or info_le.last_saved_date != info_be.last_saved_date) @trap();",
            "    if (ur.ProgramInformation.decode(frames.little[0 .. frames.little.len - 1])) |_| @trap() else |_| {}",
            "}",
            "",
        ])
        out[f"src/examples/{p}/zig/xmake.lua"] = xmake_file(
            p, "zig", ["main.zig", "frames.zig"], queries=("zig-runtime",), extra_lines=['    set_wros_entry("main.zig")']
        )
        return
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None
    fields_zig = ", ".join(f".{{ .w = {f.width}, .r = {f.repeat}, .k = {f.kind} }}" for f in record.fields)
    zig = [
        f"//! Bounds-checked observation & wire codecs for {record.spec['type']}.",
        "const Field = struct { w: u8, r: i16, k: u8 };",
        f"const layout = [_]Field{{ {fields_zig} }};",
        "",
        "pub const ext = struct {",
        f'    pub extern "uwvm_ros_v2.platform_extension.{p}.v1" fn version() u32;',
        f'    pub extern "uwvm_ros_v2.platform_extension.{p}.v1" fn profile() u32;',
        "};",
        "",
        "fn word(b: []const u8, w: usize, big_e: bool) u64 {",
        "    return switch (w) {",
        "        1 => b[0],",
        "        2 => if (big_e) (@as(u64, b[0]) << 8) | b[1] else @as(u64, b[0]) | (@as(u64, b[1]) << 8),",
        "        4 => if (big_e)",
        "            (@as(u64, b[0]) << 24) | (@as(u64, b[1]) << 16) | (@as(u64, b[2]) << 8) | b[3]",
        "        else",
        "            @as(u64, b[0]) | (@as(u64, b[1]) << 8) | (@as(u64, b[2]) << 16) | (@as(u64, b[3]) << 24),",
        "        8 => if (big_e)",
        "            (@as(u64, b[0]) << 56) | (@as(u64, b[1]) << 48) | (@as(u64, b[2]) << 40) | (@as(u64, b[3]) << 32) |",
        "            (@as(u64, b[4]) << 24) | (@as(u64, b[5]) << 16) | (@as(u64, b[6]) << 8) | b[7]",
        "        else",
        "            @as(u64, b[0]) | (@as(u64, b[1]) << 8) | (@as(u64, b[2]) << 16) | (@as(u64, b[3]) << 24) |",
        "            (@as(u64, b[4]) << 32) | (@as(u64, b[5]) << 40) | (@as(u64, b[6]) << 48) | (@as(u64, b[7]) << 56),",
        "        else => 0,",
        "    };",
        "}",
        "",
        "fn validUtf8(s: []const u8, forbid_nul: bool) bool {",
        "    var i: usize = 0;",
        "    while (i + 8 <= s.len) {",
        "        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*; ",
        "        if ((w & 0x8080808080808080) != 0) break;",
        "        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;",
        "        i += 8;",
        "    }",
        "    while (i < s.len) {",
        "        const b = s[i];",
        "        if (b < 0x80) {",
        "            if (forbid_nul and b == 0) return false;",
        "            i += 1;",
        "        } else if (b >= 0xc2 and b <= 0xdf) {",
        "            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;",
        "            i += 2;",
        "        } else if (b >= 0xe0 and b <= 0xef) {",
        "            if (i + 3 > s.len) return false;",
        "            const b1 = s[i + 1];",
        "            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xe0 and b1 < 0xa0) or (b == 0xed and b1 >= 0xa0)) return false;",
        "            i += 3;",
        "        } else if (b >= 0xf0 and b <= 0xf4) {",
        "            if (i + 4 > s.len) return false;",
        "            const b1 = s[i + 1];",
        "            if ((b1 & 0xc0) != 0x80 or (s[i + 2] & 0xc0) != 0x80 or (s[i + 3] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xf0 and b1 < 0x90) or (b == 0xf4 and b1 > 0x8f)) return false;",
        "            i += 4;",
        "        } else return false;",
        "    }",
        "    return true;",
        "}",
        "",
        "fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {",
        "    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);",
        "    var big_e = (fmt == 2);",
        "    var prefix: usize = 0;",
        "    var tail: usize = 0;",
        "    if (cdr) {",
        "        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return null;",
        "        big_e = (data[1] == 0);",
        "        prefix = 4;",
        "        tail = data[3];",
        "    } else if (fmt == 2) {",
        "        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return null;",
        "        prefix = 8;",
        "    }",
        "    const body = data[prefix..];",
        "    var off: usize = 0;",
        "    var saved: usize = 0;",
        "    var val: u64 = 0;",
        "    var found = false;",
        "    for (layout, 0..) |f, j| {",
        "        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return null;",
        "        var count: usize = 0;",
        "        if (f.r > 0) { count = @intCast(f.r); }",
        "        else if (f.r == 0) {",
        "            const pad = if (cdr) (0 -% off) & 3 else 0;",
        "            if (pad > body.len - off) return null;",
        "            off += pad;",
        "            if (4 > body.len - off) return null;",
        "            const cu = word(body[off..off+4], 4, big_e);",
        "            if (cu > 0x7fffffff) return null;",
        "            count = @intCast(cu);",
        "            off += 4;",
        "        } else if (f.r == -1) { count = saved; }",
        "        else {",
        "            if (f.w == 0 or f.r == -32768) return null;",
        "            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;",
        "            if (stride == 0 or (body.len - off) % stride != 0) return null;",
        "            count = (body.len - off) / f.w;",
        "        }",
        "        if (f.w == 0) {",
        "            var s: usize = 0;",
        "            while (s < count) : (s += 1) {",
        "                const pad = if (cdr) (0 -% off) & 3 else 0;",
        "                if (pad > body.len - off) return null;",
        "                off += pad;",
        "                if (4 > body.len - off) return null;",
        "                const slen_u = word(body[off..off+4], 4, big_e);",
        "                off += 4;",
        "                if (slen_u > body.len - off) return null;",
        "                const slen: usize = @intCast(slen_u);",
        "                if (cdr) {",
        "                    if (slen == 0 or body[off + slen - 1] != 0) return null;",
        "                    if (!validUtf8(body[off .. off + slen - 1], true)) return null;",
        "                } else if (!validUtf8(body[off .. off + slen], false)) return null;",
        "                off += slen;",
        "            }",
        "            continue;",
        "        }",
        "        if (count == 0) continue;",
        "        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;",
        "        if (pad > body.len - off) return null;",
        "        off += pad;",
        "        if (count > (body.len - off) / f.w) return null;",
        "        const elems = body[off .. off + count * f.w];",
        "        off += count * f.w;",
        "        if (f.k == 2) {",
        "            if (f.w != 4) return null;",
        "            const su = word(elems[0..4], 4, big_e);",
        "            if (su > 0x7fffffff) return null;",
        "            saved = @intCast(su);",
        "        } else if (f.k == 1) {",
        "            for (elems) |b| if (b > 1) return null;",
        "        }",
        "        if (j == wanted and index < count) {",
        "            val = word(elems[index * f.w .. (index + 1) * f.w], f.w, big_e);",
        "            found = true;",
        "        }",
        "    }",
        "    const left = body.len - off;",
        "    if (!found or left != tail or (tail != 0 and tail != ((0 -% off) & 3))) return null;",
        "    return val;",
        "}",
        "",
        "pub const sample_frame = [_]u8{",
        octets(sample),
        "};",
        "pub fn encodeSample(dst: []u8) ?usize {",
        "    if (dst.len < sample_frame.len) return null;",
        "    @memcpy(dst[0..sample_frame.len], &sample_frame);",
        "    return sample_frame.len;",
        "}",
    ]
    ztypes = {"bool": "bool", "i8": "i8", "u8": "u8", "i16": "i16", "u16": "u16",
              "i32": "i32", "u32": "u32", "i64": "i64", "u64": "u64", "f32": "f32", "f64": "f64"}
    for r in record.readings:
        zt = ztypes[r.field.type]
        idx_p = ", index: usize" if r.indexed else ""
        idx_v = "index" if r.indexed else "0"
        zig.append(f"pub fn read_{r.name}(data: []const u8{idx_p}) ?{zt} {{")
        if r.step != 1:
            zig += [
                f"    const m = @mulWithOverflow(index, @as(usize, {r.step}));",
                "    if (m[1] != 0) return null;",
                f"    const a = @addWithOverflow(m[0], @as(usize, {r.base}));",
                "    if (a[1] != 0) return null;",
                "    const idx = a[0];",
            ]
            idx_v = "idx"
        zig.append(f"    const bits = project(data, {record.mode}, {r.number}, {idx_v}) orelse return null;")
        conv = {
            "bool": "bits != 0",
            "f32": "@bitCast(@as(u32, @truncate(bits)))",
            "f64": "@bitCast(bits)",
            "u64": "bits",
            "i64": "@bitCast(bits)",
        }.get(r.field.type)
        if conv is None:
            w = r.field.width * 8
            conv = f"@truncate(bits)" if r.field.type.startswith("u") else f"@bitCast(@as(u{w}, @truncate(bits)))"
        zig += [f"    return {conv};", "}"]
    out[f"include/u2rosv2/platform/{p}/zig/root.zig"] = "\n".join(zig) + "\n"

    ex = [
        f'const obs = @import("{p}");',
        "const sample = obs.sample_frame;",
    ]
    if big is not None:
        ex += ["const big_sample = [_]u8{", octets(big), "};"]
    ex += ["fn check(data: []const u8) void {"]
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        lit = ("true" if r.sample else "false") if r.field.type == "bool" else str(r.sample)
        ex += [
            f"    if (obs.read_{r.name}(data{idx}) != {lit}) @trap();",
            f"    if (obs.read_{r.name}(data[0 .. data.len - 1]{idx}) != null) @trap();",
        ]
        if r.indexed:
            ex.append(f"    if (obs.read_{r.name}(data, ~@as(usize, 0)) != null) @trap();")
    ex += ["}", "pub fn main() void {", "    check(&sample);"]
    if big is not None:
        ex.append("    check(&big_sample);")
    if record.mode == 3:
        ex.append("    check(sample[4..]);")
    ex += ["    var out_buf: [sample.len]u8 = undefined;", "    if (obs.encodeSample(&out_buf) != sample.len) @trap();", "}", ""]
    out[f"src/examples/{p}/zig/main.zig"] = "\n".join(ex)
    out[f"src/examples/{p}/zig/xmake.lua"] = xmake_file(p, "zig", ["main.zig"], queries=("zig-runtime",))


def emit_odin(record, out):
    p = record.platform
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None
    fields_odin = ", ".join(f"{{ {f.width}, {f.repeat}, {f.kind} }}" for f in record.fields)
    odin = [
        "package platform",
        "",
        "Field :: struct { w: int, r: int, k: int }",
        f"LAYOUT := [?]Field{{ {fields_odin} }}",
        "",
        "word :: proc(b: []u8, w: int, big_e: bool) -> u64 {",
        "    switch w {",
        "    case 1: return u64(b[0])",
        "    case 2: return (u64(b[0]) << 8) | u64(b[1]) if big_e else u64(b[0]) | (u64(b[1]) << 8)",
        "    case 4:",
        "        return ((u64(b[0]) << 24) | (u64(b[1]) << 16) | (u64(b[2]) << 8) | u64(b[3])) if big_e else (u64(b[0]) | (u64(b[1]) << 8) | (u64(b[2]) << 16) | (u64(b[3]) << 24))",
        "    case 8:",
        "        if big_e {",
        "            return (u64(b[0]) << 56) | (u64(b[1]) << 48) | (u64(b[2]) << 40) | (u64(b[3]) << 32) | (u64(b[4]) << 24) | (u64(b[5]) << 16) | (u64(b[6]) << 8) | u64(b[7])",
        "        }",
        "        return u64(b[0]) | (u64(b[1]) << 8) | (u64(b[2]) << 16) | (u64(b[3]) << 24) | (u64(b[4]) << 32) | (u64(b[5]) << 40) | (u64(b[6]) << 48) | (u64(b[7]) << 56)",
        "    }",
        "    return 0",
        "}",
        "",
        "valid_utf8 :: proc(s: []u8, forbid_nul: bool) -> bool {",
        "    i := 0",
        "    for i < len(s) {",
        "        b := s[i]",
        "        if b < 0x80 {",
        "            if forbid_nul && b == 0 do return false",
        "            i += 1",
        "        } else if b >= 0xc2 && b <= 0xdf {",
        "            if i + 2 > len(s) || (s[i + 1] & 0xc0) != 0x80 do return false",
        "            i += 2",
        "        } else if b >= 0xe0 && b <= 0xef {",
        "            if i + 3 > len(s) do return false",
        "            b1 := s[i + 1]",
        "            if (b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 do return false",
        "            if (b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0) do return false",
        "            i += 3",
        "        } else if b >= 0xf0 && b <= 0xf4 {",
        "            if i + 4 > len(s) do return false",
        "            b1 := s[i + 1]",
        "            if (b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 || (s[i + 3] & 0xc0) != 0x80 do return false",
        "            if (b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f) do return false",
        "            i += 4",
        "        } else do return false",
        "    }",
        "    return true",
        "}",
        "",
        "project :: proc(data: []u8, fmt: int, wanted: int, index: int, position: ^int = nil) -> (u64, bool) {",
        "    if index < 0 do return 0, false",
        "    cdr := (fmt == 1) || (fmt == 3 && len(data) != 32)",
        "    big_e := (fmt == 2)",
        "    prefix := 0",
        "    tail := 0",
        "    if cdr {",
        "        if len(data) < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 do return 0, false",
        "        big_e = (data[1] == 0)",
        "        prefix = 4",
        "        tail = int(data[3])",
        "    } else if fmt == 2 {",
        "        if len(data) < 8 || word(data[0:8], 8, true) != 0x4abec52f17edd11f do return 0, false",
        "        prefix = 8",
        "    }",
        "    body := data[prefix:]",
        "    off := 0",
        "    saved := 0",
        "    val: u64 = 0",
        "    found := false",
        "    for j := 0; j < len(LAYOUT); j += 1 {",
        "        f := LAYOUT[j]",
        "        if f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8 do return 0, false",
        "        if index < 0 do return 0, false",
        "        count := 0",
        "        if f.r > 0 { count = f.r } else if f.r == 0 {",
        "            pad := ((4 - (off & 3)) & 3) if cdr else 0",
        "            if pad > len(body) - off do return 0, false",
        "            off += pad",
        "            if 4 > len(body) - off do return 0, false",
        "            cu := word(body[off:off+4], 4, big_e)",
        "            if cu > 0x7fffffff do return 0, false",
        "            count = int(cu)",
        "            off += 4",
        "        } else if f.r == -1 { count = saved } else {",
        "            if f.w == 0 || f.r == -32768 do return 0, false",
        "            stride := (-1 - f.r) * f.w",
        "            if stride <= 0 || (len(body) - off) % stride != 0 do return 0, false",
        "            count = (len(body) - off) / f.w",
        "        }",
        "        if f.w == 0 {",
        "            for s := 0; s < count; s += 1 {",
        "                pad := ((4 - (off & 3)) & 3) if cdr else 0",
        "                if pad > len(body) - off do return 0, false",
        "                off += pad",
        "                if 4 > len(body) - off do return 0, false",
        "                su := word(body[off:off+4], 4, big_e)",
        "                off += 4",
        "                if su > u64(len(body) - off) do return 0, false",
        "                slen := int(su)",
        "                if cdr {",
        "                    if slen == 0 || body[off + slen - 1] != 0 do return 0, false",
        "                    if !valid_utf8(body[off : off + slen - 1], true) do return 0, false",
        "                } else if !valid_utf8(body[off : off + slen], false) do return 0, false",
        "                off += slen",
        "            }",
        "            continue",
        "        }",
        "        if count == 0 do continue",
        "        pad := ((f.w - (off & (f.w - 1))) & (f.w - 1)) if cdr else 0",
        "        if pad > len(body) - off do return 0, false",
        "        off += pad",
        "        if count > (len(body) - off) / f.w do return 0, false",
        "        elems := body[off : off + count * f.w]",
        "        off += count * f.w",
        "        if f.k == 2 {",
        "            if f.w != 4 do return 0, false",
        "            sc := word(elems[0:4], 4, big_e)",
        "            if sc > 0x7fffffff do return 0, false",
        "            saved = int(sc)",
        "        } else if f.k == 1 {",
        "            for b in elems do if b > 1 do return 0, false",
        "        }",
        "        if j == wanted && index < count {",
        "            val = word(elems[index * f.w : (index + 1) * f.w], f.w, big_e)",
        '            if position != nil do position^ = prefix + off - len(elems) + index * f.w',
        "            found = true",
        "        }",
        "    }",
        "    left := len(body) - off",
        "    exp_tail := (4 - (off & 3)) & 3",
        "    if !found || left != tail || (tail != 0 && tail != exp_tail) do return 0, false",
        "    return val, true",
        "}",
        "",
        "SAMPLE_FRAME := [?]u8{",
        octets(sample),
        "}",
    ]
    for r in record.readings:
        ot = r.field.type
        idx_p = ", index: int" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        odin.append(f"read_{r.name} :: proc(data: []u8{idx_p}, position: ^int = nil) -> ({ot}, bool) {{")
        if r.indexed:
            odin.append("    if index < 0 || index > 0x0fffffff do return {}, false")
        odin.append(f"    bits, ok := project(data, {record.mode}, {r.number}, {idx_v}, position)")
        odin.append("    if !ok do return {}, false")
        conv = {
            "bool": "bits != 0",
            "f32": "transmute(f32)u32(bits)",
            "f64": "transmute(f64)bits",
            "u64": "bits",
            "i64": "transmute(i64)bits",
        }.get(ot)
        if conv is None:
            w = r.field.width * 8
            conv = f"u{w}(bits)" if ot.startswith("u") else f"transmute(i{w})u{w}(bits)"
        odin += [f"    return {conv}, true", "}"]
    out[f"include/u2rosv2/platform/{p}/odin/observation.odin"] = "\n".join(odin) + "\n"

    ex = ['package main', 'import "wros:platform"', 'check :: proc(data: []u8) {']
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        lit = ("true" if r.sample else "false") if r.field.type == "bool" else str(r.sample)
        ex += [
            f"    v_{r.name}, ok_{r.name} := platform.read_{r.name}(data{idx})",
            f"    if !ok_{r.name} || v_{r.name} != {lit} do panic(\"{r.name}\")",
            f"    _, bad_{r.name} := platform.read_{r.name}(data[:len(data)-1]{idx})",
            f"    if bad_{r.name} do panic(\"trunc\")",
        ]
        if r.indexed:
            ex += [f"    _, oob_{r.name} := platform.read_{r.name}(data, -1)", f"    if oob_{r.name} do panic(\"oob\")"]
    ex += ["}", "main :: proc() {", "    s := platform.SAMPLE_FRAME", "    check(s[:])"]
    if big is not None:
        ex += ["    be := [?]u8{", octets(big), "    }", "    check(be[:])"]
    if record.mode == 3:
        ex.append("    check(s[4:])")
    ex += ["}", ""]
    out[f"src/examples/{p}/odin/main.odin"] = "\n".join(ex)
    out[f"src/examples/{p}/odin/xmake.lua"] = xmake_file(p, "odin", ["main.odin"], queries=("odin-runtime",))


def emit_go_and_tinygo(record, out, root):
    p = record.platform
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None
    go_root = root / f"include/u2rosv2/platform/{p}/go"
    if not (go_root / "go.mod").is_file():
        out[f"include/u2rosv2/platform/{p}/go/go.mod"] = (
            f"module github.com/UlteSoft/uwvm2-ros-sdk-v2/{p}\n\ngo 1.24.0\n"
        )
        out[f"include/u2rosv2/platform/{p}/go/robot/robot_wasm.go"] = "\n".join([
            "//go:build wasm",
            "package robot",
            f"//go:wasmimport uwvm_ros_v2.platform_extension.{p}.v1 version",
            "func Version() uint32",
            f"//go:wasmimport uwvm_ros_v2.platform_extension.{p}.v1 profile",
            "func Profile() uint32",
            f"//go:wasmimport uwvm_ros_v2.platform_extension.{p}.v1 wire.encode",
            "func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
            f"//go:wasmimport uwvm_ros_v2.platform_extension.{p}.v1 wire.decode",
            "func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
            "",
        ])
    fields_go = ", ".join(f"{{{f.width}, {f.repeat}, {f.kind}}}" for f in record.fields)
    need_math = any(r.field.type in ("f32", "f64") for r in record.readings)
    obs = ["package observation", ""]
    if need_math:
        obs += ['import "math"', ""]
    obs += [
        "type field struct{ w, r, k int }",
        f"var layout = [...]field{{{fields_go}}}",
        "func word(b []byte, w int, big bool) uint64 {",
        "    switch w {",
        "    case 1:",
        "        return uint64(b[0])",
        "    case 2:",
        "        if big {",
        "            return (uint64(b[0]) << 8) | uint64(b[1])",
        "        }",
        "        return uint64(b[0]) | (uint64(b[1]) << 8)",
        "    case 4:",
        "        if big {",
        "            return (uint64(b[0]) << 24) | (uint64(b[1]) << 16) | (uint64(b[2]) << 8) | uint64(b[3])",
        "        }",
        "        return uint64(b[0]) | (uint64(b[1]) << 8) | (uint64(b[2]) << 16) | (uint64(b[3]) << 24)",
        "    case 8:",
        "        if big {",
        "            return (uint64(b[0]) << 56) | (uint64(b[1]) << 48) | (uint64(b[2]) << 40) | (uint64(b[3]) << 32) |",
        "                (uint64(b[4]) << 24) | (uint64(b[5]) << 16) | (uint64(b[6]) << 8) | uint64(b[7])",
        "        }",
        "        return uint64(b[0]) | (uint64(b[1]) << 8) | (uint64(b[2]) << 16) | (uint64(b[3]) << 24) |",
        "            (uint64(b[4]) << 32) | (uint64(b[5]) << 40) | (uint64(b[6]) << 48) | (uint64(b[7]) << 56)",
        "    }",
        "    return 0",
        "}",
        "func validUtf8(s []byte, forbidNul bool) bool {",
        "    i := 0",
        "    for i < len(s) {",
        "        b := s[i]",
        "        if b < 0x80 {",
        "            if forbidNul && b == 0 { return false }",
        "            i++",
        "        } else if b >= 0xc2 && b <= 0xdf {",
        "            if i+2 > len(s) || (s[i+1]&0xc0) != 0x80 { return false }",
        "            i += 2",
        "        } else if b >= 0xe0 && b <= 0xef {",
        "            if i+3 > len(s) { return false }",
        "            b1 := s[i+1]",
        "            if (b1&0xc0) != 0x80 || (s[i+2]&0xc0) != 0x80 { return false }",
        "            if (b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0) { return false }",
        "            i += 3",
        "        } else if b >= 0xf0 && b <= 0xf4 {",
        "            if i+4 > len(s) { return false }",
        "            b1 := s[i+1]",
        "            if (b1&0xc0) != 0x80 || (s[i+2]&0xc0) != 0x80 || (s[i+3]&0xc0) != 0x80 { return false }",
        "            if (b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f) { return false }",
        "            i += 4",
        "        } else { return false }",
        "    }",
        "    return true",
        "}",
        "func ProjectBatch(data []byte, fmt int, reqs [][2]int, results []uint64) bool {",
        '    return ProjectBatchAt(data, fmt, reqs, results, nil)',
        '}',
        '',
        'func ProjectBatchAt(data []byte, fmt int, reqs [][2]int, results []uint64, positions []int) bool {',
        '    if positions != nil && len(positions) < len(reqs) { return false }',
        "    nReqs := len(reqs)",
        "    if nReqs == 0 || len(results) < nReqs { return false }",
        "    for q := 0; q < nReqs; q++ {",
        "        if reqs[q][1] < 0 { return false }",
        "    }",
        "    cdr := fmt == 1 || (fmt == 3 && len(data) != 32)",
        "    big := fmt == 2",
        "    prefix, tail := 0, 0",
        "    if cdr {",
        "        if len(data) < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 { return false }",
        "        big = data[1] == 0; prefix = 4; tail = int(data[3])",
        "    } else if fmt == 2 {",
        "        if len(data) < 8 || word(data[:8], 8, true) != 0x4abec52f17edd11f { return false }",
        "        prefix = 8",
        "    }",
        "    body := data[prefix:]",
        "    off, saved := 0, 0",
        "    var seenStack [64]bool",
        "    seen := seenStack[:nReqs]",
        "    if nReqs > 64 { seen = make([]bool, nReqs) }",
        "    matched := 0",
        "    for j, f := range layout {",
        "        if f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8 { return false }",
        "        count := 0",
        "        if f.r > 0 { count = f.r } else if f.r == 0 {",
        "            pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }",
        "            if pad > len(body)-off { return false }; off += pad",
        "            if 4 > len(body)-off { return false }",
        "            cu := word(body[off:off+4], 4, big); off += 4",
        "            if cu > 0x7fffffff { return false }",
        "            count = int(cu)",
        "        } else if f.r == -1 { count = saved } else {",
        "            if f.w == 0 || f.r == -32768 { return false }",
        "            stride := (-1 - f.r) * f.w",
        "            if stride <= 0 || (len(body)-off)%stride != 0 { return false }",
        "            count = (len(body) - off) / f.w",
        "        }",
        "        if f.w == 0 {",
        "            for s := 0; s < count; s++ {",
        "                pad := 0; if cdr { pad = (4 - (off & 3)) & 3 }",
        "                if pad > len(body)-off { return false }; off += pad",
        "                if 4 > len(body)-off { return false }",
        "                su := word(body[off:off+4], 4, big); off += 4",
        "                if su > uint64(len(body)-off) { return false }",
        "                slen := int(su)",
        "                if cdr {",
        "                    if slen == 0 || body[off+slen-1] != 0 || !validUtf8(body[off:off+slen-1], true) { return false }",
        "                } else if !validUtf8(body[off:off+slen], false) { return false }",
        "                off += slen",
        "            }",
        "            continue",
        "        }",
        "        if count == 0 { continue }",
        "        pad := 0; if cdr { pad = (f.w - (off & (f.w - 1))) & (f.w - 1) }",
        "        if pad > len(body)-off { return false }; off += pad",
        "        if count > (len(body)-off)/f.w { return false }",
        "        elems := body[off : off+count*f.w]; off += count * f.w",
        "        if f.k == 2 {",
        "            if f.w != 4 { return false }",
        "            sc := word(elems[:4], 4, big)",
        "            if sc > 0x7fffffff { return false }",
        "            saved = int(sc)",
        "        } else if f.k == 1 {",
        "            for _, b := range elems { if b > 1 { return false } }",
        "        }",
        "        for q, req := range reqs {",
        "            if req[0] == j && req[1] < count {",
        "                results[q] = word(elems[req[1]*f.w:(req[1]+1)*f.w], f.w, big)",
        '                if positions != nil { positions[q] = prefix + off - len(elems) + req[1]*f.w }',
        "                if !seen[q] { seen[q] = true; matched++ }",
        "            }",
        "        }",
        "    }",
        "    left := len(body) - off",
        "    expTail := (4 - (off & 3)) & 3",
        "    if matched != nReqs || left != tail || (tail != 0 && tail != expTail) { return false }",
        "    return true",
        "}",
        "func project(data []byte, fmt, wanted, index int) (uint64, bool) {",
        "    req := [1][2]int{{wanted, index}}",
        "    var res [1]uint64",
        "    ok := ProjectBatch(data, fmt, req[:], res[:])",
        "    return res[0], ok",
        "}",
        "var SampleFrame = []byte{",
        octets(sample) + ",",
        "}",
    ]
    gtypes = {"bool": "bool", "i8": "int8", "u8": "uint8", "i16": "int16", "u16": "uint16",
              "i32": "int32", "u32": "uint32", "i64": "int64", "u64": "uint64", "f32": "float32", "f64": "float64"}
    for r in record.readings:
        gt = gtypes[r.field.type]
        fn = "Read" + camel(r.name, True)
        idx_p = ", index int" if r.indexed else ""
        idx_v = f"index*{r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        obs.append(f"func {fn}(data []byte{idx_p}) ({gt}, bool) {{")
        if r.indexed:
            obs.append(f"    if index < 0 || index > 0x0fffffff {{ var z {gt}; return z, false }}")
        obs.append(f"    bits, ok := project(data, {record.mode}, {r.number}, {idx_v})")
        obs.append(f"    if !ok {{ var z {gt}; return z, false }}")
        conv = {
            "bool": "bits != 0",
            "f32": "math.Float32frombits(uint32(bits))",
            "f64": "math.Float64frombits(bits)",
        }.get(r.field.type, f"{gt}(bits)")
        obs += [f"    return {conv}, true", "}"]
    out[f"include/u2rosv2/platform/{p}/go/observation/observation.go"] = "\n".join(obs) + "\n"

    for backend in ("go", "tinygo"):
        if (root / f"src/examples/{p}/{backend}/xmake.lua").is_file():
            continue
        mod = (
            f"module examples.local/{p}-{backend}\n\ngo 1.24.0\n\n"
            f"require github.com/UlteSoft/uwvm2-ros-sdk-v2/{p} v0.0.0\n"
        )
        main = [
            "package main",
            f'import obs "github.com/UlteSoft/uwvm2-ros-sdk-v2/{p}/observation"',
            "func check(data []byte) {",
        ]
        for r in record.readings:
            fn = "obs.Read" + camel(r.name, True)
            idx = ", 1" if r.indexed else ""
            lit = ("true" if r.sample else "false") if r.field.type == "bool" else str(r.sample)
            main += [
                f"    if v, ok := {fn}(data{idx}); !ok || v != {lit} {{ panic(\"{r.name}\") }}",
                f"    if _, ok := {fn}(data[:len(data)-1]{idx}); ok {{ panic(\"trunc\") }}",
            ]
            if r.indexed:
                main.append(f"    if _, ok := {fn}(data, -1); ok {{ panic(\"oob\") }}")
        main += ["}", "func main() {", "    check(obs.SampleFrame)"]
        if big is not None:
            main += ["    be := []byte{", octets(big) + ",", "    }", "    check(be)"]
        if record.mode == 3:
            main.append("    check(obs.SampleFrame[4:])")
        main += ["}", ""]
        out[f"src/examples/{p}/{backend}/go.mod"] = mod
        out[f"src/examples/{p}/{backend}/main.go"] = "\n".join(main)
        out[f"src/examples/{p}/{backend}/xmake.lua"] = xmake_file(p, backend, ["go.mod"], queries=("go-runtime",))


def emit_d_and_nim_and_moonbit(record, out):
    p, ident = record.platform, record.ident
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None

    # 1. D
    fields_d = ", ".join(f"Field({f.width}, {f.repeat}, {f.kind})" for f in record.fields)
    d = [
        f"module uwrosv2.{ident}.observation;",
        "struct Field { ubyte w; short r; ubyte k; }",
        f"private immutable Field[{len(record.fields)}] LAYOUT = [{fields_d}];",
        "@nogc nothrow pure ulong word(scope const(ubyte)[] b, size_t w, bool big) {",
        "    switch (w) {",
        "        case 1: return b[0];",
        "        case 2: return big ? ((cast(ulong)b[0] << 8) | b[1]) : (cast(ulong)b[0] | (cast(ulong)b[1] << 8));",
        "        case 4: return big",
        "            ? ((cast(ulong)b[0] << 24) | (cast(ulong)b[1] << 16) | (cast(ulong)b[2] << 8) | b[3])",
        "            : (cast(ulong)b[0] | (cast(ulong)b[1] << 8) | (cast(ulong)b[2] << 16) | (cast(ulong)b[3] << 24));",
        "        case 8: return big",
        "            ? ((cast(ulong)b[0] << 56) | (cast(ulong)b[1] << 48) | (cast(ulong)b[2] << 40) | (cast(ulong)b[3] << 32) |",
        "               (cast(ulong)b[4] << 24) | (cast(ulong)b[5] << 16) | (cast(ulong)b[6] << 8) | b[7])",
        "            : (cast(ulong)b[0] | (cast(ulong)b[1] << 8) | (cast(ulong)b[2] << 16) | (cast(ulong)b[3] << 24) |",
        "               (cast(ulong)b[4] << 32) | (cast(ulong)b[5] << 40) | (cast(ulong)b[6] << 48) | (cast(ulong)b[7] << 56));",
        "        default: return 0;",
        "    }",
        "}",
        "@nogc nothrow pure bool validUtf8(scope const(ubyte)[] s, bool forbidNul) {",
        "    size_t i = 0;",
        "    while (i < s.length) {",
        "        ubyte b = s[i];",
        "        if (b < 0x80) {",
        "            if (forbidNul && b == 0) return false;",
        "            ++i;",
        "        } else if (b >= 0xc2 && b <= 0xdf) {",
        "            if (i + 2 > s.length || (s[i + 1] & 0xc0) != 0x80) return false;",
        "            i += 2;",
        "        } else if (b >= 0xe0 && b <= 0xef) {",
        "            if (i + 3 > s.length) return false;",
        "            ubyte b1 = s[i + 1];",
        "            if ((b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;",
        "            i += 3;",
        "        } else if (b >= 0xf0 && b <= 0xf4) {",
        "            if (i + 4 > s.length) return false;",
        "            ubyte b1 = s[i + 1];",
        "            if ((b1 & 0xc0) != 0x80 || (s[i + 2] & 0xc0) != 0x80 || (s[i + 3] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;",
        "            i += 4;",
        "        } else return false;",
        "    }",
        "    return true;",
        "}",
        "@nogc nothrow pure bool project(scope const(ubyte)[] data, uint fmt, size_t wanted, size_t index, ref ulong res_out, scope size_t* position = null) {",
        "    immutable bool cdr = (fmt == 1) || (fmt == 3 && data.length != 32);",
        "    bool big = (fmt == 2);",
        "    size_t prefix = 0, tail = 0;",
        "    if (cdr) {",
        "        if (data.length < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;",
        "        big = (data[1] == 0); prefix = 4; tail = data[3];",
        "    } else if (fmt == 2) {",
        "        if (data.length < 8 || word(data[0 .. 8], 8, true) != 0x4abec52f17edd11fUL) return false;",
        "        prefix = 8;",
        "    }",
        "    auto body = data[prefix .. $];",
        "    size_t off = 0, saved = 0; ulong val = 0; bool found = false;",
        "    foreach (j, f; LAYOUT) {",
        "        if (f.w != 0 && f.w != 1 && f.w != 2 && f.w != 4 && f.w != 8) return false;",
        "        size_t count = 0;",
        "        if (f.r > 0) count = cast(size_t)f.r;",
        "        else if (f.r == 0) {",
        "            size_t pad = cdr ? ((0 - off) & 3) : 0;",
        "            if (pad > body.length - off) return false; off += pad;",
        "            if (4 > body.length - off) return false;",
        "            ulong cu = word(body[off .. off + 4], 4, big); off += 4;",
        "            if (cu > 0x7fffffffUL) return false;",
        "            count = cast(size_t)cu;",
        "        } else if (f.r == -1) count = saved;",
        "        else {",
        "            if (f.w == 0 || f.r == short.min) return false;",
        "            size_t stride = cast(size_t)(-1 - cast(int)f.r) * f.w;",
        "            if (stride == 0 || (body.length - off) % stride != 0) return false;",
        "            count = (body.length - off) / f.w;",
        "        }",
        "        if (f.w == 0) {",
        "            foreach (_; 0 .. count) {",
        "                size_t pad = cdr ? ((0 - off) & 3) : 0;",
        "                if (pad > body.length - off) return false; off += pad;",
        "                if (4 > body.length - off) return false;",
        "                ulong su = word(body[off .. off + 4], 4, big); off += 4;",
        "                if (su > cast(ulong)(body.length - off)) return false;",
        "                size_t slen = cast(size_t)su;",
        "                if (cdr) {",
        "                    if (slen == 0 || body[off + slen - 1] != 0) return false;",
        "                    if (!validUtf8(body[off .. off + slen - 1], true)) return false;",
        "                } else if (!validUtf8(body[off .. off + slen], false)) return false;",
        "                off += slen;",
        "            }",
        "            continue;",
        "        }",
        "        if (count == 0) continue;",
        "        size_t pad = cdr ? ((0 - off) & (f.w - 1)) : 0;",
        "        if (pad > body.length - off) return false; off += pad;",
        "        if (count > (body.length - off) / f.w) return false;",
        "        auto elems = body[off .. off + count * f.w]; off += count * f.w;",
        "        if (f.k == 2) { if (f.w != 4) return false; ulong sc = word(elems[0 .. 4], 4, big); if (sc > 0x7fffffffUL) return false; saved = cast(size_t)sc; }",
        "        else if (f.k == 1) { foreach (b; elems) if (b > 1) return false; }",
        "        if (j == wanted && index < count) { val = word(elems[index * f.w .. (index + 1) * f.w], f.w, big); found = true; if (position !is null) *position = prefix + off - elems.length + index * f.w; }",
        "    }",
        "    size_t left = body.length - off;",
        "    if (!found || left != tail || (tail != 0 && tail != ((0 - off) & 3))) return false;",
        "    res_out = val; return true;",
        "}",
        f"immutable ubyte[{len(sample)}] SAMPLE_FRAME = [",
        octets(sample),
        "];",
    ]
    dtypes = {"bool": "bool", "i8": "byte", "u8": "ubyte", "i16": "short", "u16": "ushort",
              "i32": "int", "u32": "uint", "i64": "long", "u64": "ulong", "f32": "float", "f64": "double"}
    for r in record.readings:
        dt = dtypes[r.field.type]
        idx_p = ", size_t index" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        d.append(f"@nogc nothrow pure bool read_{r.name}(scope const(ubyte)[] data{idx_p}, ref {dt} out_val, scope size_t* position = null) {{")
        if r.indexed and r.step != 1:
            d.append("    if (index > 0x0fffffff) return false;")
        d += [f"    ulong bits = 0;", f"    if (!project(data, {record.mode}, {r.number}, {idx_v}, bits, position)) return false;"]
        if r.field.type == "f32":
            d += ["    uint u = cast(uint)bits; out_val = *cast(float*)&u;"]
        elif r.field.type == "f64":
            d += ["    out_val = *cast(double*)&bits;"]
        elif r.field.type == "bool":
            d += ["    out_val = (bits != 0);"]
        else:
            d += [f"    out_val = cast({dt})bits;"]
        d += ["    return true;", "}"]
    out[f"include/u2rosv2/platform/{p}/d/uwrosv2/{ident}/observation.d"] = "\n".join(d) + "\n"

    d_ex = [f"import uwrosv2.{ident}.observation;", "bool check(scope const(ubyte)[] data) {"]
    for r in record.readings:
        dt = dtypes[r.field.type]
        idx = ", 1" if r.indexed else ""
        lit = ("true" if r.sample else "false") if r.field.type == "bool" else (
            f"{r.sample}UL" if r.field.type == "u64" else f"{r.sample}L" if r.field.type == "i64" else
            f"{r.sample}f" if r.field.type == "f32" else str(r.sample)
        )
        d_ex += [
            f"    {{ {dt} v; if (!read_{r.name}(data{idx}, v) || v != {lit}) return false;",
            f"      if (read_{r.name}(data[0 .. $ - 1]{idx}, v)) return false; }}",
        ]
    d_ex += ["    return true;", "}", "int main() {", "    if (!check(SAMPLE_FRAME[])) return 1;"]
    if big is not None:
        d_ex += [f"    immutable ubyte[{len(big)}] be = [", octets(big), "    ];", "    if (!check(be[])) return 2;"]
    if record.mode == 3:
        d_ex.append("    if (!check(SAMPLE_FRAME[4 .. $])) return 3;")
    d_ex += ["    return 0;", "}", ""]
    out[f"src/examples/{p}/d/main.d"] = "\n".join(d_ex)
    out[f"src/examples/{p}/d/xmake.lua"] = xmake_file(p, "d", ["main.d"], queries=("d-runtime",))

    # 2. Nim
    fields_nim = ", ".join(f"({f.width}, {f.repeat}, {f.kind})" for f in record.fields)
    nim = [
        f"# Bounds-checked observation module for {p}",
        f"const layout = [{fields_nim}]",
        "proc word(b: openArray[byte], off, w: int, big: bool): uint64 =",
        "  case w:",
        "  of 1: result = uint64(b[off])",
        "  of 2:",
        "    result = if big: (uint64(b[off]) shl 8) or uint64(b[off+1]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8)",
        "  of 4:",
        "    result = if big: (uint64(b[off]) shl 24) or (uint64(b[off+1]) shl 16) or (uint64(b[off+2]) shl 8) or uint64(b[off+3]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8) or (uint64(b[off+2]) shl 16) or (uint64(b[off+3]) shl 24)",
        "  of 8:",
        "    result = if big: (uint64(b[off]) shl 56) or (uint64(b[off+1]) shl 48) or (uint64(b[off+2]) shl 40) or (uint64(b[off+3]) shl 32) or (uint64(b[off+4]) shl 24) or (uint64(b[off+5]) shl 16) or (uint64(b[off+6]) shl 8) or uint64(b[off+7]) else: uint64(b[off]) or (uint64(b[off+1]) shl 8) or (uint64(b[off+2]) shl 16) or (uint64(b[off+3]) shl 24) or (uint64(b[off+4]) shl 32) or (uint64(b[off+5]) shl 40) or (uint64(b[off+6]) shl 48) or (uint64(b[off+7]) shl 56)",
        "  else: result = 0'u64",
        "proc validUtf8(b: openArray[byte], start, slen: int, forbidNul: bool): bool =",
        "  var i = 0",
        "  while i < slen:",
        "    let c = b[start + i]",
        "    if c < 0x80'u8:",
        "      if forbidNul and c == 0'u8: return false",
        "      i += 1",
        "    elif c >= 0xc2'u8 and c <= 0xdf'u8:",
        "      if i + 2 > slen or (b[start + i + 1] and 0xc0'u8) != 0x80'u8: return false",
        "      i += 2",
        "    elif c >= 0xe0'u8 and c <= 0xef'u8:",
        "      if i + 3 > slen: return false",
        "      let b1 = b[start + i + 1]",
        "      if (b1 and 0xc0'u8) != 0x80'u8 or (b[start + i + 2] and 0xc0'u8) != 0x80'u8: return false",
        "      if (c == 0xe0'u8 and b1 < 0xa0'u8) or (c == 0xed'u8 and b1 >= 0xa0'u8): return false",
        "      i += 3",
        "    elif c >= 0xf0'u8 and c <= 0xf4'u8:",
        "      if i + 4 > slen: return false",
        "      let b1 = b[start + i + 1]",
        "      if (b1 and 0xc0'u8) != 0x80'u8 or (b[start + i + 2] and 0xc0'u8) != 0x80'u8 or (b[start + i + 3] and 0xc0'u8) != 0x80'u8: return false",
        "      if (c == 0xf0'u8 and b1 < 0x90'u8) or (c == 0xf4'u8 and b1 > 0x8f'u8): return false",
        "      i += 4",
        "    else: return false",
        "  return true",
        "proc project*(data: openArray[byte], fmt, wanted, index: int, resOut: var uint64, position: ptr int = nil): bool =",
        "  if index < 0: return false",
        "  let cdr = (fmt == 1) or (fmt == 3 and data.len != 32)",
        "  var big = (fmt == 2)",
        "  var prefix = 0",
        "  var tail = 0",
        "  if cdr:",
        "    if data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3: return false",
        "    big = (data[1] == 0); prefix = 4; tail = int(data[3])",
        "  elif fmt == 2:",
        "    if data.len < 8 or word(data, 0, 8, true) != 0x4abec52f17edd11f'u64: return false",
        "    prefix = 8",
        "  let bodyLen = data.len - prefix",
        "  var off = 0",
        "  var saved = 0",
        "  var val = 0'u64",
        "  var found = false",
        "  for j in 0 ..< layout.len:",
        "    let (fw, fr, fk) = layout[j]",
        "    if fw != 0 and fw != 1 and fw != 2 and fw != 4 and fw != 8: return false",
        "    var count = 0",
        "    if fr > 0: count = fr",
        "    elif fr == 0:",
        "      let pad = if cdr: (4 - (off and 3)) and 3 else: 0",
        "      if pad > bodyLen - off: return false",
        "      off += pad",
        "      if 4 > bodyLen - off: return false",
        "      let cu = word(data, prefix + off, 4, big); off += 4",
        "      if cu > 0x7fffffff'u64: return false",
        "      count = int(cu)",
        "    elif fr == -1: count = saved",
        "    else:",
        "      if fw == 0 or fr == -32768: return false",
        "      let stride = (-1 - fr) * fw",
        "      if stride <= 0 or (bodyLen - off) mod stride != 0: return false",
        "      count = (bodyLen - off) div fw",
        "    if fw == 0:",
        "      for _ in 0 ..< count:",
        "        let pad = if cdr: (4 - (off and 3)) and 3 else: 0",
        "        if pad > bodyLen - off: return false",
        "        off += pad",
        "        if 4 > bodyLen - off: return false",
        "        let su = word(data, prefix + off, 4, big); off += 4",
        "        if su > uint64(bodyLen - off): return false",
        "        let slen = int(su)",
        "        if cdr:",
        "          if slen == 0 or data[prefix + off + slen - 1] != 0: return false",
        "          if not validUtf8(data, prefix + off, slen - 1, true): return false",
        "        elif not validUtf8(data, prefix + off, slen, false): return false",
        "        off += slen",
        "      continue",
        "    if count == 0: continue",
        "    let pad = if cdr: (fw - (off and (fw - 1))) and (fw - 1) else: 0",
        "    if pad > bodyLen - off: return false",
        "    off += pad",
        "    if count > (bodyLen - off) div fw: return false",
        "    let baseOff = prefix + off",
        "    off += count * fw",
        "    if fk == 2:",
        "      if fw != 4: return false",
        "      let sc = word(data, baseOff, 4, big)",
        "      if sc > 0x7fffffff'u64: return false",
        "      saved = int(sc)",
        "    elif fk == 1:",
        "      for k in 0 ..< count * fw:",
        "        if data[baseOff + k] > 1: return false",
        "    if j == wanted and index < count:",
        "      val = word(data, baseOff + index * fw, fw, big); found = true",
        '      if position != nil: position[] = baseOff + index * fw',
        "  let left = bodyLen - off",
        "  let expTail = (4 - (off and 3)) and 3",
        "  if not found or left != tail or (tail != 0 and tail != expTail): return false",
        "  resOut = val; return true",
        "const sampleFrame* = [" + ", ".join(f"0x{b:02x}'u8" for b in sample) + "]",
    ]
    ntypes = {"bool": "bool", "i8": "int8", "u8": "uint8", "i16": "int16", "u16": "uint16",
              "i32": "int32", "u32": "uint32", "i64": "int64", "u64": "uint64", "f32": "float32", "f64": "float64"}
    for r in record.readings:
        nt = ntypes[r.field.type]
        idx_p = ", index: int" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        nim += [
            f"proc read_{r.name}*(data: openArray[byte]{idx_p}, outVal: var {nt}, position: ptr int = nil): bool =",
            "  if " + ("index < 0 or index > 0x0fffffff" if r.indexed else "false") + ": return false",
            "  var bits = 0'u64",
            f"  if not project(data, {record.mode}, {r.number}, {idx_v}, bits, position): return false",
        ]
        if r.field.type == "f32":
            nim.append("  outVal = cast[float32](uint32(bits))")
        elif r.field.type == "f64":
            nim.append("  outVal = cast[float64](bits)")
        elif r.field.type == "bool":
            nim.append("  outVal = (bits != 0)")
        else:
            nim.append(f"  outVal = cast[{nt}](bits)")
        nim.append("  return true")
    out[f"include/u2rosv2/platform/{p}/nim/wros_platform_obs.nim"] = "\n".join(nim) + "\n"

    n_ex = ["import wros_platform_obs", "proc check(data: openArray[byte]) ="]
    for r in record.readings:
        nt = ntypes[r.field.type]
        idx = ", 1" if r.indexed else ""
        lit = ("true" if r.sample else "false") if r.field.type == "bool" else (
            f"{r.sample}'u64" if r.field.type == "u64" else f"{r.sample}'i64" if r.field.type == "i64" else
            f"{r.sample}'f32" if r.field.type == "f32" else str(r.sample)
        )
        n_ex += [
            f"  block:",
            f"    var v: {nt}",
            f"    if not read_{r.name}(data{idx}, v) or v != {lit}: quit(1)",
            f"    if read_{r.name}(data.toOpenArray(0, data.len - 2){idx}, v): quit(1)",
        ]
    n_ex += ["check(sampleFrame)"]
    if big is not None:
        n_ex.append("const bigFrame = [" + ", ".join(f"0x{b:02x}'u8" for b in big) + "]")
        n_ex.append("check(bigFrame)")
    if record.mode == 3:
        n_ex.append("check(sampleFrame.toOpenArray(4, sampleFrame.len - 1))")
    out[f"src/examples/{p}/nim/main.nim"] = "\n".join(n_ex) + "\n"
    out[f"src/examples/{p}/nim/xmake.lua"] = xmake_file(p, "nim", ["main.nim"], queries=("nim-runtime",))

    # 3. MoonBit
    fields_mbt = ", ".join(f"({f.width}, {f.repeat}, {f.kind})" for f in record.fields)
    mbt = [
        f"// Bounds-checked MoonBit observation codec for {p}",
        f"let layout : Array[(Int, Int, Int)] = [{fields_mbt}]",
        "fn word(b : Array[Int], off : Int, w : Int, big : Bool) -> UInt64 {",
        "  match w {",
        "    1 => b[off].to_uint64()",
        "    2 => if big { (b[off].to_uint64() << 8) | b[off + 1].to_uint64() } else { b[off].to_uint64() | (b[off + 1].to_uint64() << 8) }",
        "    4 => if big {",
        "      (b[off].to_uint64() << 24) | (b[off + 1].to_uint64() << 16) | (b[off + 2].to_uint64() << 8) | b[off + 3].to_uint64()",
        "    } else {",
        "      b[off].to_uint64() | (b[off + 1].to_uint64() << 8) | (b[off + 2].to_uint64() << 16) | (b[off + 3].to_uint64() << 24)",
        "    }",
        "    8 => if big {",
        "      (b[off].to_uint64() << 56) | (b[off + 1].to_uint64() << 48) | (b[off + 2].to_uint64() << 40) | (b[off + 3].to_uint64() << 32) |",
        "      (b[off + 4].to_uint64() << 24) | (b[off + 5].to_uint64() << 16) | (b[off + 6].to_uint64() << 8) | b[off + 7].to_uint64()",
        "    } else {",
        "      b[off].to_uint64() | (b[off + 1].to_uint64() << 8) | (b[off + 2].to_uint64() << 16) | (b[off + 3].to_uint64() << 24) |",
        "      (b[off + 4].to_uint64() << 32) | (b[off + 5].to_uint64() << 40) | (b[off + 6].to_uint64() << 48) | (b[off + 7].to_uint64() << 56)",
        "    }",
        "    _ => 0UL",
        "  }",
        "}",
        "fn valid_utf8(b : Array[Int], start : Int, slen : Int, forbid_nul : Bool) -> Bool {",
        "  let mut i = 0",
        "  while i < slen {",
        "    let c = b[start + i]",
        "    if c < 0 || c > 255 { return false }",
        "    if c < 0x80 {",
        "      if forbid_nul && c == 0 { return false }",
        "      i = i + 1",
        "    } else if c >= 0xc2 && c <= 0xdf {",
        "      if i + 2 > slen || (b[start + i + 1] & 0xc0) != 0x80 { return false }",
        "      i = i + 2",
        "    } else if c >= 0xe0 && c <= 0xef {",
        "      if i + 3 > slen { return false }",
        "      let b1 = b[start + i + 1]",
        "      if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 { return false }",
        "      if (c == 0xe0 && b1 < 0xa0) || (c == 0xed && b1 >= 0xa0) { return false }",
        "      i = i + 3",
        "    } else if c >= 0xf0 && c <= 0xf4 {",
        "      if i + 4 > slen { return false }",
        "      let b1 = b[start + i + 1]",
        "      if (b1 & 0xc0) != 0x80 || (b[start + i + 2] & 0xc0) != 0x80 || (b[start + i + 3] & 0xc0) != 0x80 { return false }",
        "      if (c == 0xf0 && b1 < 0x90) || (c == 0xf4 && b1 > 0x8f) { return false }",
        "      i = i + 4",
        "    } else { return false }",
        "  }",
        "  true",
        "}",
        "fn project_at(data : Array[Int], len : Int, fmt : Int, wanted : Int, index : Int) -> (UInt64, Int, Bool)? {",
        "  if index < 0 { return None }",
        "  let cdr = fmt == 1 || (fmt == 3 && len != 32)",
        "  let mut big = fmt == 2",
        "  let mut prefix = 0",
        "  let mut tail = 0",
        "  if cdr {",
        "    if len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3 { return None }",
        "    big = data[1] == 0; prefix = 4; tail = data[3]",
        "  } else if fmt == 2 {",
        "    if len < 8 || word(data, 0, 8, true) != 0x4abec52f17edd11fUL { return None }",
        "    prefix = 8",
        "  }",
        "  let body_len = len - prefix",
        "  let mut off = 0",
        "  let mut saved = 0",
        "  let mut val : UInt64 = 0",
        "  let mut found = false",
        "  let mut position = 0",
        "  for j = 0; j < layout.length(); j = j + 1 {",
        "    let (fw, fr, fk) = layout[j]",
        "    if fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8 { return None }",
        "    let mut count = 0",
        "    if fr > 0 { count = fr } else if fr == 0 {",
        "      let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }",
        "      if pad > body_len - off { return None }",
        "      off = off + pad",
        "      if 4 > body_len - off { return None }",
        "      let cw = word(data, prefix + off, 4, big); off = off + 4",
        "      if cw > 0x7fffffffUL { return None }",
        "      count = cw.to_int()",
        "    } else if fr == -1 { count = saved } else {",
        "      if fw == 0 || fr == -32768 { return None }",
        "      let stride = (-1 - fr) * fw",
        "      if stride <= 0 || (body_len - off) % stride != 0 { return None }",
        "      count = (body_len - off) / fw",
        "    }",
        "    if fw == 0 {",
        "      for s = 0; s < count; s = s + 1 {",
        "        let pad = if cdr { (4 - (off & 3)) & 3 } else { 0 }",
        "        if pad > body_len - off { return None }",
        "        off = off + pad",
        "        if 4 > body_len - off { return None }",
        "        let sw = word(data, prefix + off, 4, big); off = off + 4",
        "        if sw > (body_len - off).to_uint64() { return None }",
        "        let slen = sw.to_int()",
        "        if cdr {",
        "          if slen == 0 || data[prefix + off + slen - 1] != 0 { return None }",
        "          if !valid_utf8(data, prefix + off, slen - 1, true) { return None }",
        "        } else if !valid_utf8(data, prefix + off, slen, false) { return None }",
        "        off = off + slen",
        "      }",
        "      continue",
        "    }",
        "    if count == 0 { continue }",
        "    let pad = if cdr { (fw - (off & (fw - 1))) & (fw - 1) } else { 0 }",
        "    if pad > body_len - off { return None }",
        "    off = off + pad",
        "    if count > (body_len - off) / fw { return None }",
        "    let base_off = prefix + off",
        "    off = off + count * fw",
        "    if fk == 2 {",
        "      if fw != 4 { return None }",
        "      let sw = word(data, base_off, 4, big)",
        "      if sw > 0x7fffffffUL { return None }",
        "      saved = sw.to_int()",
        "    } else if fk == 1 {",
        "      for k = 0; k < count * fw; k = k + 1 { if data[base_off + k] > 1 { return None } }",
        "    }",
        "    if j == wanted && index < count {",
        "      val = word(data, base_off + index * fw, fw, big); found = true",
        "      position = base_off + index * fw",
        "    }",
        "  }",
        "  let left = body_len - off",
        "  let exp_tail = (4 - (off & 3)) & 3",
        "  if !found || left != tail || (tail != 0 && tail != exp_tail) { return None }",
        "  Some((val, position, big))",
        "}",
        "pub fn project(data : Array[Int], len : Int, fmt : Int, wanted : Int, index : Int) -> UInt64? {",
        "  match project_at(data, len, fmt, wanted, index) {",
        "    Some((bits, _, _)) => Some(bits)",
        "    None => None",
        "  }",
        "}",
        "pub fn recode_observation(data : Array[Int], reading : Int, bits : UInt64) -> Array[Int]? {",
        f"  if reading < -1 || reading >= {len(record.readings)} {{ return None }}",
        "  let n = data.length()",
        "  for i = 0; i < n; i = i + 1 { if data[i] < 0 || data[i] > 255 { return None } }",
        "  let dst = data.copy()",
    ]
    for i, r in enumerate(record.readings):
        width = r.field.width
        idx = r.example_index * r.step + r.base if r.indexed else 0
        mbt += [
            f"  match project_at(data, n, {record.mode}, {r.number}, {idx}) {{",
            "    None => return None",
            f"    Some((_, pos, big)) => if reading == {i} {{",
        ]
        if width < 8:
            limit = 1 if r.field.type == "bool" else (1 << (8 * width)) - 1
            mbt.append(f"      if bits > {limit}UL {{ return None }}")
        mbt += [
            f"      for k = 0; k < {width}; k = k + 1 {{",
            f"        let j = if big {{ {width - 1} - k }} else {{ k }}",
            "        dst[pos + j] = ((bits >> (k * 8)) & 255UL).to_int()",
            "      }",
            "    }",
            "  }",
        ]
    mbt += [
        "  Some(dst)",
        "}",
        "pub let sample_frame : Array[Int] = [" + ", ".join(str(b) for b in sample) + "]",
    ]
    for r in record.readings:
        idx_p = ", index : Int" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        mbt.append(f"pub fn read_bits_{r.name}(data : Array[Int], len : Int{idx_p}) -> UInt64? {{")
        if r.indexed:
            mbt.append("  if index < 0 || index > 0x0fffffff { return None }")
        mbt.append(f"  project(data, len, {record.mode}, {r.number}, {idx_v})")
        mbt.append("}")
    out[f"include/u2rosv2/platform/{p}/moonbit/observation.mbt"] = "\n".join(mbt) + "\n"

    import struct as _st
    mbt_ex = ["fn check(data : Array[Int], len : Int) -> Unit {"]
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        raw_bytes = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                                    "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        expected_bits = int.from_bytes(raw_bytes, "little")
        mbt_ex += [
            f"  if read_bits_{r.name}(data, len{idx}) != Some({expected_bits}UL) {{ abort(\"{r.name}\") }}",
            f"  if read_bits_{r.name}(data, len - 1{idx}) != None {{ abort(\"trunc\") }}",
        ]
    mbt_ex += ["}", "fn main {", "  check(sample_frame, sample_frame.length())"]
    if big is not None:
        mbt_ex.append("  let be : Array[Int] = [" + ", ".join(str(b) for b in big) + "]")
        mbt_ex.append("  check(be, be.length())")
    mbt_ex += ["}", ""]
    out[f"src/examples/{p}/moonbit/moon.mod"] = f'name = "wros-sdk/{p}-obs"\nversion = "0.1.0"\n'
    out[f"src/examples/{p}/moonbit/moon.pkg"] = 'pkgtype(kind: "executable")\n'
    out[f"src/examples/{p}/moonbit/main.mbt"] = "\n".join(mbt_ex)
    out[f"src/examples/{p}/moonbit/xmake.lua"] = xmake_file(p, "moonbit", ["moon.mod"], queries=("moonbit-runtime",))


def emit_fortran_pascal_ada_swift(record, out):
    p, ident = record.platform, record.ident
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None
    c_bridge = c_obs_bridge(record)

    # 1. Fortran
    ftypes = {"bool": "c_int8_t", "i8": "c_int8_t", "u8": "c_int8_t", "i16": "c_int16_t", "u16": "c_int16_t",
              "i32": "c_int32_t", "u32": "c_int32_t", "i64": "c_int64_t", "u64": "c_int64_t",
              "f32": "c_float", "f64": "c_double"}
    fmod = [
        "module wros_platform_obs",
        "  use, intrinsic :: iso_c_binding",
        "  implicit none",
        "  interface",
        "    function wros_plat_recode_observation(src, n, dst, cap, reading, bits) result(written) bind(c)",
        "      import c_int8_t, c_int32_t, c_int64_t, c_size_t",
        "      integer(c_int8_t), intent(in) :: src(*)",
        "      integer(c_int8_t), intent(inout) :: dst(*)",
        "      integer(c_size_t), value :: n, cap",
        "      integer(c_int32_t), value :: reading",
        "      integer(c_int64_t), value :: bits",
        "      integer(c_size_t) :: written",
        "    end function",
    ]
    for r in record.readings:
        ft = ftypes[r.field.type]
        rt = "real" if r.field.type.startswith("f") else "integer"
        idx_n = ", idx" if r.indexed else ""
        idx_d = "      integer(c_size_t), value :: idx\n" if r.indexed else ""
        fmod += [
            f'    function wros_plat_read_{r.name}(data, sz{idx_n}, out_v) result(ok) bind(c, name="wros_plat_read_{r.name}")',
            "      import c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_float, c_double, c_size_t",
            "      integer(c_int8_t), intent(in) :: data(*)",
            "      integer(c_size_t), value :: sz",
            *([idx_d.rstrip("\n")] if idx_d else []),
            f"      {rt}({ft}), intent(out) :: out_v",
            "      integer(c_int32_t) :: ok",
            "    end function",
        ]
    fmod += ["  end interface", "end module wros_platform_obs", ""]
    out[f"include/u2rosv2/platform/{p}/fortran/wros_platform_obs.f90"] = "\n".join(fmod)
    out[f"include/u2rosv2/platform/{p}/fortran/wros_platform_c.c"] = c_bridge

    import struct as _st
    def f_bytes(bs):
        vals = [str(b if b < 128 else b - 256) + "_c_int8_t" for b in bs]
        lines = []
        for i in range(0, len(vals), 8):
            sep = ", " if i + 8 < len(vals) else ""
            lines.append("    " + ", ".join(vals[i:i+8]) + sep + " &")
        return "\n".join(lines)

    f_ex = [
        "program main",
        "  use, intrinsic :: iso_c_binding",
        "  use wros_platform_obs",
        "  implicit none",
        f"  integer(c_int8_t), parameter :: sample({len(sample)}) = [ &",
        f_bytes(sample),
        "  ]",
    ]
    if big is not None:
        f_ex += [f"  integer(c_int8_t), parameter :: big_sample({len(big)}) = [ &", f_bytes(big), "  ]"]
    for r in record.readings:
        ft = ftypes[r.field.type]
        rt = "real" if r.field.type.startswith("f") else "integer"
        f_ex.append(f"  {rt}({ft}) :: v_{r.name}")
    for r in record.readings:
        idx = ", 1_c_size_t" if r.indexed else ""
        raw = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                              "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        if r.field.type == "f32":
            exp = f"{r.sample}_c_float"
        elif r.field.type == "f64":
            exp = f"{r.sample}_c_double"
        else:
            sval = _st.unpack("<" + {1: "b", 2: "h", 4: "i", 8: "q"}[r.field.width], raw)[0]
            exp = f"{sval}_{ft}"
        f_ex += [
            f"  if (wros_plat_read_{r.name}(sample, {len(sample)}_c_size_t{idx}, v_{r.name}) /= 1 .or. v_{r.name} /= {exp}) stop 1",
            f"  if (wros_plat_read_{r.name}(sample, {len(sample) - 1}_c_size_t{idx}, v_{r.name}) /= 0) stop 2",
        ]
        if big is not None:
            f_ex.append(f"  if (wros_plat_read_{r.name}(big_sample, {len(big)}_c_size_t{idx}, v_{r.name}) /= 1 .or. v_{r.name} /= {exp}) stop 3")
    f_ex += ["end program main", ""]
    out[f"src/examples/{p}/fortran/main.f90"] = "\n".join(f_ex)
    out[f"src/examples/{p}/fortran/xmake.lua"] = xmake_file(p, "fortran", ["main.f90"], queries=("fortran-runtime",))

    # 2. Pascal (uses C test/projection helper linked by wrpascaliso.py)
    pas_c = [
        c_bridge,
        "int wros_pas_verify_sample(int truncate_one) {",
        "    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);",
    ]
    for r in record.readings:
        t = C_TYPE[r.field.type]
        idx = ", 1" if r.indexed else ""
        val = str(r.sample) + ("f" if r.field.type == "f32" else "")
        if r.field.type in ("u64", "i64"):
            val = ("UINT64_C" if r.field.type == "u64" else "INT64_C") + f"({r.sample})"
        pas_c += [
            f"    {{ {t} v = 0; int ok = wros_plat_read_{r.name}(wros_plat_sample, sz{idx}, &v);",
            f"      if (truncate_one ? (ok != 0) : (!ok || v != {val})) return 0; }}",
        ]
    pas_c += ["    return 1;", "}", ""]
    out[f"include/u2rosv2/platform/{p}/pascal/wros_platform_c.c"] = "\n".join(pas_c)
    out[f"include/u2rosv2/platform/{p}/pascal/wros_platform.inc"] = "{ WROS Pascal platform bridge }\n"
    pas_ex = [
        "program ObservationTest;",
        "function wros_pas_verify_sample(truncate_one: Integer): Integer; external;",
        "begin",
        "  if wros_pas_verify_sample(0) <> 1 then Halt(1);",
        "  if wros_pas_verify_sample(1) <> 1 then Halt(2);",
        "end.",
        "",
    ]
    out[f"src/examples/{p}/pascal/main.pas"] = "\n".join(pas_ex)
    out[f"src/examples/{p}/pascal/xmake.lua"] = xmake_file(p, "pascal", ["main.pas"], queries=("pascal-runtime",))

    # 3. Ada
    out[f"include/u2rosv2/platform/{p}/ada/wros_platform_c.c"] = "\n".join(pas_c)
    ada_ads = [
        "with Interfaces.C;",
        "package Wros_Platform with Pure is",
        "   function Verify_Sample (Truncate_One : Interfaces.C.int) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_pas_verify_sample";',
        "end Wros_Platform;",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/ada/wros_platform.ads"] = "\n".join(ada_ads)
    ada_ex = [
        "with Interfaces.C; use Interfaces.C;",
        "with Wros_Platform;",
        "procedure Main is",
        "   pragma Assert (Wros_Platform.Verify_Sample (0) = 1);",
        "   pragma Assert (Wros_Platform.Verify_Sample (1) = 1);",
        "begin",
        "   if Wros_Platform.Verify_Sample (0) /= 1 or else Wros_Platform.Verify_Sample (1) /= 1 then",
        "      raise Program_Error;",
        "   end if;",
        "end Main;",
        "",
    ]
    out[f"src/examples/{p}/ada/main.adb"] = "\n".join(ada_ex)
    out[f"src/examples/{p}/ada/xmake.lua"] = xmake_file(
        p, "ada", ["main.adb"], queries=("ada-runtime",), extra_lines=['    set_wros_entry("main.adb")']
    )

    # 4. Swift
    out[f"include/u2rosv2/platform/{p}/swift/wros_platform_c.c"] = "\n".join(pas_c)
    sw_bind = [
        '@_extern(c, "wros_pas_verify_sample")',
        "public func wrosVerifyPlatformSample(_ truncateOne: Int32) -> Int32",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/swift/Observation.swift"] = "\n".join(sw_bind)
    sw_ex = [
        '@_cdecl("wros_swift_platform_main")',
        "public func platformMain() -> Int32 {",
        "    if wrosVerifyPlatformSample(0) != 1 { return 1 }",
        "    if wrosVerifyPlatformSample(1) != 1 { return 2 }",
        "    return 0",
        "}",
        "",
    ]
    sw_c = [
        "#include <stdint.h>",
        "extern int32_t wros_swift_platform_main(void);",
        "int main(void) { return (int)wros_swift_platform_main(); }",
        "",
    ]
    out[f"src/examples/{p}/swift/main.swift"] = "\n".join(sw_ex)
    out[f"src/examples/{p}/swift/main.c"] = "\n".join(sw_c)
    out[f"src/examples/{p}/swift/xmake.lua"] = xmake_file(p, "swift", ["main.swift", "main.c"], queries=("swift-runtime",))


def emit_jvm_and_dotnet(record, out, root):
    p, ident = record.platform, record.ident
    sample = record.example()
    big = record.example(big_cdr=True) if record.mode in (1, 3) else None
    fields_j = ", ".join(f"{{{f.width}, {f.repeat}, {f.kind}}}" for f in record.fields)

    # 1. Java + Kotlin
    fields_j_flat = ", ".join(f"{f.width}, {f.repeat}, {f.kind}" for f in record.fields)
    j_obs = [
        f"package u2rosv2.platform.{ident};",
        "public final class Observation {",
        "    private Observation() {}",
        f"    private static final int[] LAYOUT_FLAT = new int[]{{{fields_j_flat}}};",
        f"    private static final int FIELD_COUNT = {len(record.fields)};",
        "    private static long word(byte[] b, int off, int w, boolean big) {",
        "        switch (w) {",
        "            case 1: return b[off] & 0xffL;",
        "            case 2: return big ? (((long)(b[off] & 0xff) << 8) | (b[off + 1] & 0xffL)) : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8));",
        "            case 4: return big",
        "                ? (((long)(b[off] & 0xff) << 24) | ((long)(b[off + 1] & 0xff) << 16) | ((long)(b[off + 2] & 0xff) << 8) | (b[off + 3] & 0xffL))",
        "                : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8) | ((long)(b[off + 2] & 0xff) << 16) | ((long)(b[off + 3] & 0xff) << 24));",
        "            case 8: return big",
        "                ? (((long)(b[off] & 0xff) << 56) | ((long)(b[off + 1] & 0xff) << 48) | ((long)(b[off + 2] & 0xff) << 40) | ((long)(b[off + 3] & 0xff) << 32) |",
        "                   ((long)(b[off + 4] & 0xff) << 24) | ((long)(b[off + 5] & 0xff) << 16) | ((long)(b[off + 6] & 0xff) << 8) | (b[off + 7] & 0xffL))",
        "                : ((b[off] & 0xffL) | ((long)(b[off + 1] & 0xff) << 8) | ((long)(b[off + 2] & 0xff) << 16) | ((long)(b[off + 3] & 0xff) << 24) |",
        "                   ((long)(b[off + 4] & 0xff) << 32) | ((long)(b[off + 5] & 0xff) << 40) | ((long)(b[off + 6] & 0xff) << 48) | ((long)(b[off + 7] & 0xff) << 56));",
        "            default: return 0L;",
        "        }",
        "    }",
        "    private static boolean validUtf8(byte[] d, int off, int slen, boolean forbidNul) {",
        "        int i = 0;",
        "        while (i < slen) {",
        "            int b = d[off + i] & 0xff;",
        "            if (b < 0x80) {",
        "                if (forbidNul && b == 0) return false;",
        "                ++i;",
        "            } else if (b >= 0xc2 && b <= 0xdf) {",
        "                if (i + 2 > slen || (d[off + i + 1] & 0xc0) != 0x80) return false;",
        "                i += 2;",
        "            } else if (b >= 0xe0 && b <= 0xef) {",
        "                if (i + 3 > slen) return false;",
        "                int b1 = d[off + i + 1] & 0xff;",
        "                if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80) return false;",
        "                if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;",
        "                i += 3;",
        "            } else if (b >= 0xf0 && b <= 0xf4) {",
        "                if (i + 4 > slen) return false;",
        "                int b1 = d[off + i + 1] & 0xff;",
        "                if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80 || (d[off + i + 3] & 0xc0) != 0x80) return false;",
        "                if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;",
        "                i += 4;",
        "            } else return false;",
        "        }",
        "        return true;",
        "    }",
        "    public static boolean projectBatch(byte[] data, int len, int fmt, int[] reqsFlat, long[] results) {",
        '        return projectBatch(data, len, fmt, reqsFlat, results, null);',
        '    }',
        '',
        '    static boolean projectBatch(byte[] data, int len, int fmt, int[] reqsFlat, long[] results, int[] positions) {',
        '        if (positions != null && (reqsFlat == null || positions.length < reqsFlat.length / 2)) return false;',
        "        if (data == null || reqsFlat == null || results == null || len < 0 || len > data.length) return false;",
        "        if ((reqsFlat.length & 1) != 0 || reqsFlat.length == 0) return false;",
        "        int nReqs = reqsFlat.length >>> 1;",
        "        if (results.length < nReqs) return false;",
        "        for (int q = 0; q < nReqs; ++q) {",
        "            if (reqsFlat[(q << 1) + 1] < 0) return false;",
        "        }",
        "        boolean cdr = (fmt == 1) || (fmt == 3 && len != 32);",
        "        boolean big = (fmt == 2);",
        "        int prefix = 0, tail = 0;",
        "        if (cdr) {",
        "            if (len < 4 || data[0] != 0 || (data[1] & 0xff) > 1 || data[2] != 0 || (data[3] & 0xff) > 3) return false;",
        "            big = (data[1] == 0); prefix = 4; tail = data[3] & 0xff;",
        "        } else if (fmt == 2) {",
        "            if (len < 8 || word(data, 0, 8, true) != 0x4abec52f17edd11fL) return false;",
        "            prefix = 8;",
        "        }",
        "        int bodyLen = len - prefix, off = 0, saved = 0;",
        "        long seenMask = 0L;",
        "        boolean[] seenArr = nReqs > 64 ? new boolean[nReqs] : null;",
        "        int matched = 0;",
        "        for (int j = 0; j < FIELD_COUNT; ++j) {",
        "            int lo = j * 3;",
        "            int fw = LAYOUT_FLAT[lo], fr = LAYOUT_FLAT[lo + 1], fk = LAYOUT_FLAT[lo + 2], count;",
        "            if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;",
        "            if (fr > 0) count = fr;",
        "            else if (fr == 0) {",
        "                int pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "                if (pad > bodyLen - off) return false; off += pad;",
        "                if (4 > bodyLen - off) return false;",
        "                long c = word(data, prefix + off, 4, big); off += 4;",
        "                if (c < 0 || c > 0x7fffffffL) return false; count = (int)c;",
        "            } else if (fr == -1) count = saved;",
        "            else {",
        "                if (fw == 0 || fr == -32768) return false;",
        "                int stride = (-1 - fr) * fw;",
        "                if (stride <= 0 || (bodyLen - off) % stride != 0) return false;",
        "                count = (bodyLen - off) / fw;",
        "            }",
        "            if (fw == 0) {",
        "                for (int s = 0; s < count; ++s) {",
        "                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "                    if (pad > bodyLen - off) return false; off += pad;",
        "                    if (4 > bodyLen - off) return false;",
        "                    long sl = word(data, prefix + off, 4, big); off += 4;",
        "                    if (sl < 0 || sl > bodyLen - off) return false;",
        "                    int slen = (int)sl;",
        "                    if (cdr) {",
        "                        if (slen == 0 || data[prefix + off + slen - 1] != 0 || !validUtf8(data, prefix + off, slen - 1, true)) return false;",
        "                    } else if (!validUtf8(data, prefix + off, slen, false)) return false;",
        "                    off += slen;",
        "                }",
        "                continue;",
        "            }",
        "            if (count == 0) continue;",
        "            int pad = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;",
        "            if (pad > bodyLen - off) return false; off += pad;",
        "            if (count > (bodyLen - off) / fw) return false;",
        "            int baseOff = prefix + off; off += count * fw;",
        "            if (fk == 2) {",
        "                if (fw != 4) return false;",
        "                long sc = word(data, baseOff, 4, big);",
        "                if (sc < 0 || sc > 0x7fffffffL) return false; saved = (int)sc;",
        "            } else if (fk == 1) {",
        "                for (int k = 0; k < count * fw; ++k) if ((data[baseOff + k] & 0xff) > 1) return false;",
        "            }",
        "            for (int q = 0; q < nReqs; ++q) {",
        "                if (reqsFlat[q << 1] == j) {",
        "                    int idx = reqsFlat[(q << 1) + 1];",
        "                    if (idx < count) {",
        "                        results[q] = word(data, baseOff + idx * fw, fw, big);",
        '                        if (positions != null) positions[q] = baseOff + idx * fw;',
        "                        if (seenArr == null) {",
        "                            long bit = 1L << q;",
        "                            if ((seenMask & bit) == 0L) { seenMask |= bit; ++matched; }",
        "                        } else if (!seenArr[q]) { seenArr[q] = true; ++matched; }",
        "                    }",
        "                }",
        "            }",
        "        }",
        "        int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;",
        "        if (matched != nReqs || left != tail || (tail != 0 && tail != expTail)) return false;",
        "        return true;",
        "    }",
        "    public static Long project(byte[] data, int len, int fmt, int wanted, int index) {",
        "        int[] rq = new int[]{wanted, index};",
        "        long[] out = new long[1];",
        "        return projectBatch(data, len, fmt, rq, out) ? Long.valueOf(out[0]) : null;",
        "    }",
        "    private static final byte[] SAMPLE_BYTES = new byte[]{" + ", ".join(f"(byte)0x{b:02x}" for b in sample) + "};",
        "    public static byte[] sampleFrame() {",
        "        return SAMPLE_BYTES.clone();",
        "    }",
    ]
    for r in record.readings:
        idx_p = ", int index" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        j_obs.append(f"    public static Long readBits_{r.name}(byte[] data, int len{idx_p}) {{")
        if r.indexed:
            idx_max = min(0x0fffffff, (0x7fffffff - r.base) // r.step) if r.step > 0 else 0x0fffffff
            j_obs.append(f"        if (index < 0 || index > {idx_max}) return null;")
        j_obs.append(f"        return project(data, len, {record.mode}, {r.number}, {idx_v});")
        j_obs.append("    }")
    j_obs += ["}", ""]
    out[f"include/u2rosv2/platform/{p}/java/src/u2rosv2/platform/{ident}/Observation.java"] = "\n".join(j_obs)

    import struct as _st
    def raw_i64(r):
        raw = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                              "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        u = int.from_bytes(raw, "little")
        return u - (1 << 64) if u >= (1 << 63) else u

    j_xm = root / f"src/examples/{p}/java/xmake.lua"
    if not j_xm.is_file() or f'target("{p}-observation")' in j_xm.read_text():
        jm = [
            "package example;",
            f"import u2rosv2.platform.{ident}.Observation;",
            "public final class Main {",
            "    private static void check(byte[] data) {",
        ]
        for r in record.readings:
            idx = ", 1" if r.indexed else ""
            eb = raw_i64(r)
            jm += [
                f"        Long v_{r.name} = Observation.readBits_{r.name}(data, data.length{idx});",
                f"        if (v_{r.name} == null || v_{r.name}.longValue() != {eb}L) throw new RuntimeException(\"{r.name}\");",
                f"        if (Observation.readBits_{r.name}(data, data.length - 1{idx}) != null) throw new RuntimeException(\"trunc\");",
            ]
        jm += ["    }", "    public static void main(String[] args) {", "        check(Observation.sampleFrame());"]
        if big is not None:
            jm.append("        check(new byte[]{" + ", ".join(f"(byte)0x{b:02x}" for b in big) + "});")
        jm += ["    }", "}", ""]
        out[f"src/examples/{p}/java/Main.java"] = "\n".join(jm)
        out[f"src/examples/{p}/java/xmake.lua"] = xmake_file(
            p, "java", ["Main.java"], queries=("realtime-clock", "java-runtime"), extra_lines=['    set_wros_main_class("example.Main")']
        )

    kt_obs = [
        f"package u2rosv2.platform.{ident}",
        "object KotlinObservation {",
        "    fun sampleFrame(): ByteArray = Observation.sampleFrame()",
    ]
    for r in record.readings:
        idx_p = ", index: Int" if r.indexed else ""
        idx_c = ", index" if r.indexed else ""
        kt_obs.append(f"    fun readBits_{r.name}(data: ByteArray, len: Int{idx_p}): Long? = Observation.readBits_{r.name}(data, len{idx_c})")
    kt_obs += ["}", ""]
    out[f"include/u2rosv2/platform/{p}/kotlin/src/u2rosv2/platform/{ident}/KotlinObservation.kt"] = "\n".join(kt_obs)

    kt_ex = [
        "package example",
        f"import u2rosv2.platform.{ident}.Observation",
        "private fun check(data: ByteArray) {",
    ]
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        eb = raw_i64(r)
        kt_ex += [
            f"    if (Observation.readBits_{r.name}(data, data.size{idx}) != {eb}L) error(\"{r.name}\")",
            f"    if (Observation.readBits_{r.name}(data, data.size - 1{idx}) != null) error(\"trunc\")",
        ]
    kt_ex += ["}", "fun main() {", "    check(Observation.sampleFrame())"]
    if big is not None:
        kt_ex.append("    check(byteArrayOf(" + ", ".join(f"0x{b:02x}.toByte()" for b in big) + "))")
    kt_ex += ["}", ""]
    out[f"src/examples/{p}/kotlin/Main.kt"] = "\n".join(kt_ex)
    out[f"src/examples/{p}/kotlin/xmake.lua"] = xmake_file(
        p, "kotlin", ["Main.kt"], queries=("realtime-clock", "java-runtime"), extra_lines=['    set_wros_main_class("example.MainKt")']
    )

    # 2. C#, F#, Visual Basic
    fields_cs = ", ".join(f"new int[]{{{f.width}, {f.repeat}, {f.kind}}}" for f in record.fields)
    cs_obs = [
        "using System;",
        "namespace UwRosV2.Platform {",
        "    public static class Observation {",
        f"        private static readonly int[][] Layout = new int[][]{{{fields_cs}}};",
        "        private static ulong Word(byte[] b, int off, int w, bool big) {",
        "            switch (w) {",
        "                case 1: return b[off];",
        "                case 2: return big ? (((ulong)b[off] << 8) | b[off + 1]) : ((ulong)b[off] | ((ulong)b[off + 1] << 8));",
        "                case 4: return big",
        "                    ? (((ulong)b[off] << 24) | ((ulong)b[off + 1] << 16) | ((ulong)b[off + 2] << 8) | b[off + 3])",
        "                    : ((ulong)b[off] | ((ulong)b[off + 1] << 8) | ((ulong)b[off + 2] << 16) | ((ulong)b[off + 3] << 24));",
        "                case 8: return big",
        "                    ? (((ulong)b[off] << 56) | ((ulong)b[off + 1] << 48) | ((ulong)b[off + 2] << 40) | ((ulong)b[off + 3] << 32) |",
        "                       ((ulong)b[off + 4] << 24) | ((ulong)b[off + 5] << 16) | ((ulong)b[off + 6] << 8) | b[off + 7])",
        "                    : ((ulong)b[off] | ((ulong)b[off + 1] << 8) | ((ulong)b[off + 2] << 16) | ((ulong)b[off + 3] << 24) |",
        "                       ((ulong)b[off + 4] << 32) | ((ulong)b[off + 5] << 40) | ((ulong)b[off + 6] << 48) | ((ulong)b[off + 7] << 56));",
        "                default: return 0UL;",
        "            }",
        "        }",
        "        private static bool ValidUtf8(byte[] d, int off, int slen, bool forbidNul) {",
        "            int i = 0;",
        "            while (i < slen) {",
        "                byte b = d[off + i];",
        "                if (b < 0x80) {",
        "                    if (forbidNul && b == 0) return false;",
        "                    ++i;",
        "                } else if (b >= 0xc2 && b <= 0xdf) {",
        "                    if (i + 2 > slen || (d[off + i + 1] & 0xc0) != 0x80) return false;",
        "                    i += 2;",
        "                } else if (b >= 0xe0 && b <= 0xef) {",
        "                    if (i + 3 > slen) return false;",
        "                    byte b1 = d[off + i + 1];",
        "                    if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80) return false;",
        "                    if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;",
        "                    i += 3;",
        "                } else if (b >= 0xf0 && b <= 0xf4) {",
        "                    if (i + 4 > slen) return false;",
        "                    byte b1 = d[off + i + 1];",
        "                    if ((b1 & 0xc0) != 0x80 || (d[off + i + 2] & 0xc0) != 0x80 || (d[off + i + 3] & 0xc0) != 0x80) return false;",
        "                    if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;",
        "                    i += 4;",
        "                } else return false;",
        "            }",
        "            return true;",
        "        }",
        "        public static bool Project(byte[] data, int len, int fmt, int wanted, int index, out ulong resOut) {",
        '            return ProjectAt(data, len, fmt, wanted, index, out resOut, out _);',
        '        }',
        '        internal static bool ProjectAt(byte[] data, int len, int fmt, int wanted, int index, out ulong resOut, out int at) {',
        '            at = 0;',
        "            resOut = 0UL;",
        "            if (data == null || len < 0 || len > data.Length || index < 0) return false;",
        "            bool cdr = (fmt == 1) || (fmt == 3 && len != 32);",
        "            bool big = (fmt == 2); int prefix = 0, tail = 0;",
        "            if (cdr) {",
        "                if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;",
        "                big = (data[1] == 0); prefix = 4; tail = data[3];",
        "            } else if (fmt == 2) {",
        "                if (len < 8 || Word(data, 0, 8, true) != 0x4abec52f17edd11fUL) return false;",
        "                prefix = 8;",
        "            }",
        "            int bodyLen = len - prefix, off = 0, saved = 0; ulong val = 0UL; bool found = false;",
        "            for (int j = 0; j < Layout.Length; ++j) {",
        "                int fw = Layout[j][0], fr = Layout[j][1], fk = Layout[j][2], count;",
        "                if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;",
        "                if (fr > 0) count = fr;",
        "                else if (fr == 0) {",
        "                    int pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "                    if (pad > bodyLen - off) return false; off += pad;",
        "                    if (4 > bodyLen - off) return false;",
        "                    ulong c = Word(data, prefix + off, 4, big); off += 4;",
        "                    if (c > 0x7fffffffUL) return false; count = (int)c;",
        "                } else if (fr == -1) count = saved;",
        "                else {",
        "                    if (fw == 0 || fr == -32768) return false;",
        "                    int stride = (-1 - fr) * fw;",
        "                    if (stride <= 0 || (bodyLen - off) % stride != 0) return false;",
        "                    count = (bodyLen - off) / fw;",
        "                }",
        "                if (fw == 0) {",
        "                    for (int s = 0; s < count; ++s) {",
        "                        int pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "                        if (pad > bodyLen - off) return false; off += pad;",
        "                        if (4 > bodyLen - off) return false;",
        "                        ulong sl = Word(data, prefix + off, 4, big); off += 4;",
        "                        if (sl > (ulong)(bodyLen - off)) return false;",
        "                        int slen = (int)sl;",
        "                        if (cdr) {",
        "                            if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;",
        "                            if (!ValidUtf8(data, prefix + off, slen - 1, true)) return false;",
        "                        } else if (!ValidUtf8(data, prefix + off, slen, false)) return false;",
        "                        off += slen;",
        "                    }",
        "                    continue;",
        "                }",
        "                if (count == 0) continue;",
        "                int pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;",
        "                if (pad2 > bodyLen - off) return false; off += pad2;",
        "                if (count > (bodyLen - off) / fw) return false;",
        "                int baseOff = prefix + off; off += count * fw;",
        "                if (fk == 2) {",
        "                    if (fw != 4) return false;",
        "                    ulong sc = Word(data, baseOff, 4, big);",
        "                    if (sc > 0x7fffffffUL) return false; saved = (int)sc;",
        "                } else if (fk == 1) {",
        "                    for (int k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;",
        "                }",
        "                if (j == wanted && index < count) { at = baseOff + index * fw; val = Word(data, baseOff + index * fw, fw, big); found = true; }",
        "            }",
        "            int left = bodyLen - off, expTail = (4 - (off & 3)) & 3;",
        "            if (!found || left != tail || (tail != 0 && tail != expTail)) return false;",
        "            resOut = val; return true;",
        "        }",
        "        public static byte[] SampleFrame() => new byte[]{" + ", ".join(f"0x{b:02x}" for b in sample) + "};",
    ]
    for r in record.readings:
        idx_p = ", int index" if r.indexed else ""
        idx_v = f"index * {r.step} + {r.base}" if r.step != 1 else ("index" if r.indexed else "0")
        cs_obs.append(f"        public static bool ReadBits_{r.name}(byte[] data, int len{idx_p}, out ulong bits) {{")
        if r.indexed:
            cs_obs.append("            bits = 0UL; if (index < 0 || index > 0x0fffffff) return false;")
        cs_obs.append(f"            return Project(data, len, {record.mode}, {r.number}, {idx_v}, out bits);")
        cs_obs.append("        }")
    cs_obs += ["    }", "}", ""]
    out[f"include/u2rosv2/platform/{p}/csharp/Observation.cs"] = "\n".join(cs_obs)

    cs_ex = [
        "using UwRosV2.Platform;",
        "internal static class Program {",
        "    private static bool Check(byte[] data) {",
        "        ulong bits;",
    ]
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        raw = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                              "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        ub = int.from_bytes(raw, "little")
        cs_ex += [
            f"        if (!Observation.ReadBits_{r.name}(data, data.Length{idx}, out bits) || bits != {ub}UL) return false;",
            f"        if (Observation.ReadBits_{r.name}(data, data.Length - 1{idx}, out bits)) return false;",
        ]
    cs_ex += ["        return true;", "    }", "    public static int Main() {", "        if (!Check(Observation.SampleFrame())) return 1;"]
    if big is not None:
        cs_ex.append("        if (!Check(new byte[]{" + ", ".join(f"0x{b:02x}" for b in big) + "})) return 2;")
    cs_ex += ["        return 0;", "    }", "}", ""]
    out[f"src/examples/{p}/csharp/Program.cs"] = "\n".join(cs_ex)
    out[f"src/examples/{p}/csharp/xmake.lua"] = xmake_file(p, "csharp", ["Program.cs"], queries=("dotnet-runtime",))

    # F#
    fs_layout = "; ".join(f"({f.width}, {f.repeat}, {f.kind})" for f in record.fields)
    fs_obs = [
        "module UwRosV2.PlatformObservation",
        f"let private layout = [| {fs_layout} |]",
        "let private word (b: byte array) (off: int) (w: int) (big: bool) : uint64 =",
        "    match w with",
        "    | 1 -> uint64 b.[off]",
        "    | 2 -> if big then (uint64 b.[off] <<< 8) ||| uint64 b.[off + 1] else uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8)",
        "    | 4 ->",
        "        if big then (uint64 b.[off] <<< 24) ||| (uint64 b.[off + 1] <<< 16) ||| (uint64 b.[off + 2] <<< 8) ||| uint64 b.[off + 3]",
        "        else uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8) ||| (uint64 b.[off + 2] <<< 16) ||| (uint64 b.[off + 3] <<< 24)",
        "    | 8 ->",
        "        if big then",
        "            (uint64 b.[off] <<< 56) ||| (uint64 b.[off + 1] <<< 48) ||| (uint64 b.[off + 2] <<< 40) ||| (uint64 b.[off + 3] <<< 32) |||",
        "            (uint64 b.[off + 4] <<< 24) ||| (uint64 b.[off + 5] <<< 16) ||| (uint64 b.[off + 6] <<< 8) ||| uint64 b.[off + 7]",
        "        else",
        "            uint64 b.[off] ||| (uint64 b.[off + 1] <<< 8) ||| (uint64 b.[off + 2] <<< 16) ||| (uint64 b.[off + 3] <<< 24) |||",
        "            (uint64 b.[off + 4] <<< 32) ||| (uint64 b.[off + 5] <<< 40) ||| (uint64 b.[off + 6] <<< 48) ||| (uint64 b.[off + 7] <<< 56)",
        "    | _ -> 0UL",
        "let private validUtf8 (b: byte array) (startOff: int) (slen: int) (forbidNul: bool) : bool =",
        "    let mutable i = 0",
        "    let mutable ok = true",
        "    while ok && i < slen do",
        "        let c = b.[startOff + i]",
        "        if c < 0x80uy then",
        "            if forbidNul && c = 0uy then ok <- false",
        "            i <- i + 1",
        "        elif c >= 0xc2uy && c <= 0xdfuy then",
        "            if i + 2 > slen || (b.[startOff + i + 1] &&& 0xc0uy) <> 0x80uy then ok <- false",
        "            else i <- i + 2",
        "        elif c >= 0xe0uy && c <= 0xefuy then",
        "            if i + 3 > slen then ok <- false",
        "            else",
        "                let b1 = b.[startOff + i + 1]",
        "                if (b1 &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 2] &&& 0xc0uy) <> 0x80uy then ok <- false",
        "                elif (c = 0xe0uy && b1 < 0xa0uy) || (c = 0xeduy && b1 >= 0xa0uy) then ok <- false",
        "                else i <- i + 3",
        "        elif c >= 0xf0uy && c <= 0xf4uy then",
        "            if i + 4 > slen then ok <- false",
        "            else",
        "                let b1 = b.[startOff + i + 1]",
        "                if (b1 &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 2] &&& 0xc0uy) <> 0x80uy || (b.[startOff + i + 3] &&& 0xc0uy) <> 0x80uy then ok <- false",
        "                elif (c = 0xf0uy && b1 < 0x90uy) || (c = 0xf4uy && b1 > 0x8fuy) then ok <- false",
        "                else i <- i + 4",
        "        else ok <- false",
        "    ok",
        "let internal projectAt (data: byte array) (len: int) (fmt: int) (wanted: int) (index: int) : (uint64 * int) option =",
        "    if isNull data || len < 0 || len > data.Length || index < 0 then None else",
        "    let cdr = (fmt = 1) || (fmt = 3 && len <> 32)",
        "    let mutable big = (fmt = 2)",
        "    let mutable prefix = 0",
        "    let mutable tail = 0",
        "    let mutable ok = true",
        "    if cdr then",
        "        if len < 4 || data.[0] <> 0uy || data.[1] > 1uy || data.[2] <> 0uy || data.[3] > 3uy then ok <- false",
        "        else big <- (data.[1] = 0uy); prefix <- 4; tail <- int data.[3]",
        "    elif fmt = 2 then",
        "        if len < 8 || word data 0 8 true <> 0x4abec52f17edd11fUL then ok <- false else prefix <- 8",
        "    if not ok then None else",
        "    let bodyLen = len - prefix",
        "    let mutable off = 0",
        "    let mutable saved = 0",
        "    let mutable v = 0UL",
        "    let mutable found = false",
        '    let mutable at = 0',
        "    let mutable j = 0",
        "    while ok && j < layout.Length do",
        "        let (fw, fr, fk) = layout.[j]",
        "        let mutable count = 0",
        "        if fw <> 0 && fw <> 1 && fw <> 2 && fw <> 4 && fw <> 8 then ok <- false",
        "        elif fr > 0 then count <- fr",
        "        elif fr = 0 then",
        "            let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0",
        "            if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false",
        "            else",
        "                off <- off + pad",
        "                let cu = word data (prefix + off) 4 big",
        "                off <- off + 4",
        "                if cu > 0x7fffffffUL then ok <- false else count <- int cu",
        "        elif fr = -1 then count <- saved",
        "        else",
        "            if fw = 0 || fr = -32768 then ok <- false",
        "            else",
        "                let stride = (-1 - fr) * fw",
        "                if stride <= 0 || (bodyLen - off) % stride <> 0 then ok <- false else count <- (bodyLen - off) / fw",
        "        if ok then",
        "            if fw = 0 then",
        "                for _ = 0 to count - 1 do",
        "                    if ok then",
        "                        let pad = if cdr then (4 - (off &&& 3)) &&& 3 else 0",
        "                        if pad > bodyLen - off || 4 > bodyLen - off - pad then ok <- false",
        "                        else",
        "                            off <- off + pad",
        "                            let su = word data (prefix + off) 4 big",
        "                            off <- off + 4",
        "                            if su > uint64 (bodyLen - off) then ok <- false",
        "                            else",
        "                                let slen = int su",
        "                                if cdr then",
        "                                    if slen = 0 || data.[prefix + off + slen - 1] <> 0uy || not (validUtf8 data (prefix + off) (slen - 1) true) then ok <- false",
        "                                    else off <- off + slen",
        "                                elif not (validUtf8 data (prefix + off) slen false) then ok <- false",
        "                                else off <- off + slen",
        "            elif count > 0 then",
        "                let pad = if cdr then (fw - (off &&& (fw - 1))) &&& (fw - 1) else 0",
        "                if pad > bodyLen - off || count > (bodyLen - off - pad) / fw then ok <- false",
        "                else",
        "                    off <- off + pad",
        "                    let baseOff = prefix + off",
        "                    off <- off + count * fw",
        "                    if fk = 2 then",
        "                        if fw <> 4 then ok <- false",
        "                        else",
        "                            let sc = word data baseOff 4 big",
        "                            if sc > 0x7fffffffUL then ok <- false else saved <- int sc",
        "                    elif fk = 1 then",
        "                        for k = 0 to count * fw - 1 do if data.[baseOff + k] > 1uy then ok <- false",
        "                    if ok && j = wanted && index < count then at <- baseOff + index * fw; v <- word data (baseOff + index * fw) fw big; found <- true",
        "        j <- j + 1",
        "    let left = bodyLen - off",
        "    let expTail = (4 - (off &&& 3)) &&& 3",
        "    if not ok || not found || left <> tail || (tail <> 0 && tail <> expTail) then None else Some (v, at)",
        'let project data len fmt wanted index = projectAt data len fmt wanted index |> Option.map fst',
        "let sampleFrame = [| " + "; ".join(f"0x{b:02x}uy" for b in sample) + " |]",
    ]
    out[f"include/u2rosv2/platform/{p}/fsharp/Observation.fs"] = "\n".join(fs_obs) + "\n"

    fs_ex = [
        "module Program",
        "open UwRosV2.PlatformObservation",
        "let check (data: byte array) =",
    ]
    for r in record.readings:
        idx_v = f"1 * {r.step} + {r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        raw = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                              "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        ub = int.from_bytes(raw, "little")
        fs_ex += [
            f"    if project data data.Length {record.mode} {r.number} ({idx_v}) <> Some {ub}UL then failwith \"{r.name}\"",
            f"    if (project data (data.Length - 1) {record.mode} {r.number} ({idx_v})).IsSome then failwith \"trunc\"",
        ]
    fs_ex += ["[<EntryPoint>]", "let main _ =", "    check sampleFrame"]
    if big is not None:
        fs_ex.append("    check [| " + "; ".join(f"0x{b:02x}uy" for b in big) + " |]")
    fs_ex += ["    0", ""]
    out[f"src/examples/{p}/fsharp/Program.fs"] = "\n".join(fs_ex)
    out[f"src/examples/{p}/fsharp/xmake.lua"] = xmake_file(p, "fsharp", ["Program.fs"], queries=("dotnet-runtime",))

    # Visual Basic
    vb_layout = ", ".join(f"New Integer() {{{f.width}, {f.repeat}, {f.kind}}}" for f in record.fields)
    vb_obs = [
        "Option Strict On",
        "Public Module UwRosV2VbObs",
        f"    Private ReadOnly Layout As Integer()() = New Integer()() {{{vb_layout}}}",
        "    Private Function Word(b As Byte(), off As Integer, w As Integer, big As Boolean) As ULong",
        "        Dim res As ULong = 0UL",
        "        For i As Integer = 0 To w - 1",
        "            Dim idx As Integer = If(big, off + w - 1 - i, off + i)",
        "            res = res Or (CULng(b(idx)) << (8 * i))",
        "        Next",
        "        Return res",
        "    End Function",
        "    Public Function Project(data As Byte(), len As Integer, fmt As Integer, wanted As Integer, index As Integer, ByRef resOut As ULong) As Boolean",
        '        Dim offset As Integer = 0',
        '        Return ProjectAt(data, len, fmt, wanted, index, resOut, offset)',
        '    End Function',
        '    Friend Function ProjectAt(data As Byte(), len As Integer, fmt As Integer, wanted As Integer, index As Integer, ByRef resOut As ULong, ByRef offset As Integer) As Boolean',
        '        offset = 0',
        "        resOut = 0UL",
        "        If data Is Nothing OrElse len < 0 OrElse len > data.Length OrElse index < 0 Then Return False",
        "        Dim cdr As Boolean = (fmt = 1) OrElse (fmt = 3 AndAlso len <> 32)",
        "        Dim big As Boolean = (fmt = 2)",
        "        Dim prefix As Integer = 0, tail As Integer = 0",
        "        If cdr Then",
        "            If len < 4 OrElse data(0) <> 0 OrElse data(1) > 1 OrElse data(2) <> 0 OrElse data(3) > 3 Then Return False",
        "            big = (data(1) = 0) : prefix = 4 : tail = data(3)",
        "        ElseIf fmt = 2 Then",
        "            If len < 8 OrElse Word(data, 0, 8, True) <> &H4ABEC52F17EDD11FUL Then Return False",
        "            prefix = 8",
        "        End If",
        "        Dim bodyLen As Integer = len - prefix, off As Integer = 0, saved As Integer = 0",
        "        Dim val As ULong = 0UL, found As Boolean = False",
        "        For j As Integer = 0 To Layout.Length - 1",
        "            Dim fw As Integer = Layout(j)(0), fr As Integer = Layout(j)(1), fk As Integer = Layout(j)(2), count As Integer = 0",
        "            If fw <> 0 AndAlso fw <> 1 AndAlso fw <> 2 AndAlso fw <> 4 AndAlso fw <> 8 Then Return False",
        "            If fr > 0 Then",
        "                count = fr",
        "            ElseIf fr = 0 Then",
        "                Dim pad As Integer = If(cdr, (4 - (off And 3)) And 3, 0)",
        "                If pad > bodyLen - off Then Return False",
        "                off += pad",
        "                If 4 > bodyLen - off Then Return False",
        "                Dim c As ULong = Word(data, prefix + off, 4, big) : off += 4",
        "                If c > &H7FFFFFFFUL Then Return False",
        "                count = CInt(c)",
        "            ElseIf fr = -1 Then",
        "                count = saved",
        "            Else",
        "                If fw = 0 OrElse fr = -32768 Then Return False",
        "                Dim stride As Integer = (-1 - fr) * fw",
        "                If stride <= 0 OrElse (bodyLen - off) Mod stride <> 0 Then Return False",
        "                count = (bodyLen - off) \\ fw",
        "            End If",
        "            If fw = 0 Then",
        "                For s As Integer = 0 To count - 1",
        "                    Dim pad As Integer = If(cdr, (4 - (off And 3)) And 3, 0)",
        "                    If pad > bodyLen - off Then Return False",
        "                    off += pad",
        "                    If 4 > bodyLen - off Then Return False",
        "                    Dim sl As ULong = Word(data, prefix + off, 4, big) : off += 4",
        "                    If sl > CULng(bodyLen - off) Then Return False",
        "                    Dim slen As Integer = CInt(sl)",
        "                    If cdr AndAlso (slen = 0 OrElse data(prefix + off + slen - 1) <> 0) Then Return False",
        "                    off += slen",
        "                Next",
        "                Continue For",
        "            End If",
        "            If count = 0 Then Continue For",
        "            Dim pad2 As Integer = If(cdr, (fw - (off And (fw - 1))) And (fw - 1), 0)",
        "            If pad2 > bodyLen - off Then Return False",
        "            off += pad2",
        "            If count > (bodyLen - off) \\ fw Then Return False",
        "            Dim baseOff As Integer = prefix + off : off += count * fw",
        "            If fk = 2 Then",
        "                If fw <> 4 Then Return False",
        "                Dim sc As ULong = Word(data, baseOff, 4, big)",
        "                If sc > &H7FFFFFFFUL Then Return False",
        "                saved = CInt(sc)",
        "            ElseIf fk = 1 Then",
        "                For k As Integer = 0 To count * fw - 1",
        "                    If data(baseOff + k) > 1 Then Return False",
        "                Next",
        "            End If",
        "            If j = wanted AndAlso index < count Then",
        "                val = Word(data, baseOff + index * fw, fw, big) : found = True",
        '                offset = baseOff + index * fw',
        "            End If",
        "        Next",
        "        Dim left As Integer = bodyLen - off, expTail As Integer = (4 - (off And 3)) And 3",
        "        If Not found OrElse left <> tail OrElse (tail <> 0 AndAlso tail <> expTail) Then Return False",
        "        resOut = val : Return True",
        "    End Function",
        "    Public Function SampleFrame() As Byte()",
        "        Return New Byte() {" + ", ".join(str(b) for b in sample) + "}",
        "    End Function",
        "End Module",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/visual-basic/Observation.vb"] = "\n".join(vb_obs)

    vb_ex = [
        "Option Strict On",
        "Module Program",
        "    Private Function Check(data As Byte()) As Boolean",
        "        Dim bits As ULong = 0UL",
    ]
    for r in record.readings:
        idx_v = f"{1 * r.step + r.base}" if (r.indexed and r.step != 1) else ("1" if r.indexed else "0")
        raw = _st.pack("<" + {"bool": "B", "i8": "b", "u8": "B", "i16": "h", "u16": "H",
                              "i32": "i", "u32": "I", "i64": "q", "u64": "Q", "f32": "f", "f64": "d"}[r.field.type], r.sample)
        ub = int.from_bytes(raw, "little")
        vb_ex += [
            f"        If Not UwRosV2VbObs.Project(data, data.Length, {record.mode}, {r.number}, {idx_v}, bits) OrElse bits <> {ub}UL Then Return False",
            f"        If UwRosV2VbObs.Project(data, data.Length - 1, {record.mode}, {r.number}, {idx_v}, bits) Then Return False",
        ]
    vb_ex += [
        "        Return True",
        "    End Function",
        "    Public Function Main() As Integer",
        "        If Not Check(UwRosV2VbObs.SampleFrame()) Then Return 1",
    ]
    if big is not None:
        vb_ex.append("        If Not Check(New Byte() {" + ", ".join(str(b) for b in big) + "}) Then Return 2")
    vb_ex += ["        Return 0", "    End Function", "End Module", ""]
    out[f"src/examples/{p}/visual-basic/Program.vb"] = "\n".join(vb_ex)
    out[f"src/examples/{p}/visual-basic/xmake.lua"] = xmake_file(p, "visual-basic", ["Program.vb"], queries=("dotnet-runtime",))


def render_native_platform(record, root, *, skip_existing_unitree=False):
    out = {}
    emit_objc_and_objcpp(record, out)
    emit_zig(record, out, root)
    emit_odin(record, out)
    if not skip_existing_unitree:
        emit_go_and_tinygo(record, out, root)
    emit_d_and_nim_and_moonbit(record, out)
    emit_fortran_pascal_ada_swift(record, out)
    emit_jvm_and_dotnet(record, out, root)
    return out
