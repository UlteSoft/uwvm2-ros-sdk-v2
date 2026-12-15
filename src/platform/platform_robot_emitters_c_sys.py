"""Emit complete platform interfaces and RobotClient wrappers for C-family and native languages.

Covers 14 languages across all 36 non-generic platforms:
c, cpp, objc, objcpp, rust, zig, odin, d, nim, fortran, pascal, ada, moonbit, swift.
"""
from __future__ import annotations

import struct
from pathlib import Path

from observation_wire import wire_capacity
from contracts_loader import (
    PACK_FMT,
    compute_reading_offsets,
    fn_sym,
    hex_c_array,
    named_profiles,
    named_wire_types,
    pascal_case,
    safe_field_name,
    sample_observation_be_bytes,
    sample_observation_bytes,
    wire_sample_bytes,
)
from domain_sdk_emitters import (
    emit_ada_domain,
    emit_c_bridge_domain,
    emit_c_domain,
    emit_cpp_domain,
    emit_d_domain,
    emit_fortran_domain,
    emit_moonbit_domain,
    emit_nim_domain,
    emit_objc_domain,
    emit_odin_domain,
    emit_pascal_domain,
    emit_rust_domain,
    emit_swift_domain,
    emit_zig_domain,
)
from official_parity import (
    c_string_literal,
    dedupe_name,
    fortran_chunk_lines,
    parity_context,
    sanitize_ident,
    single_quote_escape,
    wrap_code_items,
)

C_TYPE = {
    "bool": "uint8_t",
    "i8": "int8_t",
    "u8": "uint8_t",
    "i16": "int16_t",
    "u16": "uint16_t",
    "i32": "int32_t",
    "u32": "uint32_t",
    "i64": "int64_t",
    "u64": "uint64_t",
    "f32": "float",
    "f64": "double",
}

RUST_TYPE = {
    "bool": "bool",
    "i8": "i8",
    "u8": "u8",
    "i16": "i16",
    "u16": "u16",
    "i32": "i32",
    "u32": "u32",
    "i64": "i64",
    "u64": "u64",
    "f32": "f32",
    "f64": "f64",
}

ZIG_TYPE = {
    "bool": "bool",
    "i8": "i8",
    "u8": "u8",
    "i16": "i16",
    "u16": "u16",
    "i32": "i32",
    "u32": "u32",
    "i64": "i64",
    "u64": "u64",
    "f32": "f32",
    "f64": "f64",
}

ODIN_TYPE = {
    "bool": "bool",
    "i8": "i8",
    "u8": "u8",
    "i16": "i16",
    "u16": "u16",
    "i32": "i32",
    "u32": "u32",
    "i64": "i64",
    "u64": "u64",
    "f32": "f32",
    "f64": "f64",
}

D_TYPE = {
    "bool": "bool",
    "i8": "byte",
    "u8": "ubyte",
    "i16": "short",
    "u16": "ushort",
    "i32": "int",
    "u32": "uint",
    "i64": "long",
    "u64": "ulong",
    "f32": "float",
    "f64": "double",
}

NIM_TYPE = {
    "bool": "bool",
    "i8": "int8",
    "u8": "uint8",
    "i16": "int16",
    "u16": "uint16",
    "i32": "int32",
    "u32": "uint32",
    "i64": "int64",
    "u64": "uint64",
    "f32": "float32",
    "f64": "float64",
}


def _c_literal(ft: str, val) -> str:
    if ft == "bool":
        return "1u" if val else "0u"
    if ft == "f32":
        return f"{val!r}f"
    if ft == "f64":
        return f"{float(val)!r}"
    if ft == "u64":
        return f"UINT64_C({int(val)})"
    if ft == "i64":
        return f"INT64_C({int(val)})"
    if ft == "u32":
        return f"{int(val)}u"
    return str(int(val))


def _c_bytes_encode_expr(ft: str, width: int, big: bool, field_expr: str, dst_expr: str) -> list[str]:
    """Emit statements writing scalar `field_expr` into `dst_expr[0..width]` in target endian."""
    lines: list[str] = []
    if width == 1:
        lines.append(f"{dst_expr} = (uint8_t)({field_expr});")
        return lines
    if ft == "f32":
        lines.append(f"uint32_t _bits = 0; memcpy(&_bits, &({field_expr}), 4);")
        src_u = "_bits"
    elif ft == "f64":
        lines.append(f"uint64_t _bits = 0; memcpy(&_bits, &({field_expr}), 8);")
        src_u = "_bits"
    else:
        utype = "uint64_t" if width == 8 else "uint32_t" if width == 4 else "uint16_t"
        lines.append(f"{utype} _bits = ({utype})({field_expr});")
        src_u = "_bits"
    lines.append("#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)")
    if big:
        bswap = "__builtin_bswap64" if width == 8 else "__builtin_bswap32" if width == 4 else "__builtin_bswap16"
        lines.append(f"_bits = {bswap}(_bits);")
    lines.append(f"memcpy(&({dst_expr}), &_bits, {width}u);")
    lines.append("#else")
    for k in range(width):
        shift = (width - 1 - k) * 8 if big else k * 8
        lines.append(f"(&({dst_expr}))[{k}] = (uint8_t)(({src_u} >> {shift}) & 0xffu);")
    lines.append("#endif")
    return lines


def _emit_c_and_cpp(record, contract: dict, root: Path, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    upper = ident.upper()
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    offsets = compute_reading_offsets(contract["observation"], p)
    ws = wire_sample_bytes(contract)

    # 1. Emit types.h only for platforms that don't already ship an upstream catalog types.h
    types_rel = f"include/u2rosv2/platform/{p}/c/uwrosv2/{ident}/types.h"
    existing_types = root / types_rel
    if not existing_types.is_file() or "/* Generated by platform_robot_emitters" in existing_types.read_text(encoding="utf-8", errors="ignore"):
        th = [
            f"/* Generated by platform_robot_emitters for {p} ({ext_mod}). */",
            "#pragma once",
            "#include <stdint.h>",
            "",
        ]
        for cname, pid, _raw, _ver, _ros in profiles:
            th.append(f"#define U2ROS_{upper}_{cname} UINT32_C({pid})")
        for cname, tid, _hid, _raw in wire_types:
            th.append(f"#define U2ROS_{upper}_{cname} UINT32_C({tid})")
        th.append("")
        out[types_rel] = "\n".join(th)

    # 2. Emit complete robot.h (preserving aimdk.h on agibot and chassis.h on agilex)
    rh = [
        f"/** Public {p} Wasm ABI, observation record, driver envelope, and RobotClient (Wasm32 / Memory64 / WasmMTE). */",
        "#pragma once",
        "#include <stddef.h>",
        "#include <stdint.h>",
        "#include <string.h>",
        '#include "types.h"',
        '#include "observation.h"',
    ]
    if p == "agibot":
        rh.append('#include "aimdk.h"')
    elif p == "agilex":
        rh.append('#include "chassis.h"')

    rh += [
        "",
        "#ifdef __cplusplus",
        'extern "C" {',
        "#endif",
        "",
        f'#define UWROSV2_{upper}_EXTENSION_MODULE "{ext_mod}"',
        f"#define UWROSV2_{upper}_DEFAULT_VERSION UINT32_C({def_ver})",
        f"#define UWROSV2_{upper}_DEFAULT_PROFILE_ID UINT32_C({def_prof})",
        f"#define UWROSV2_{upper}_HAS_PROFILE {1 if has_prof else 0}",
        f"#define UWROSV2_{upper}_HAS_RT {1 if has_rt else 0}",
        f"#define UWROSV2_{upper}_BIG_ENDIAN_CDR (UINT64_C(1) << 32)",
        f"#define UWROSV2_{upper}_RMW_BUFFER (UINT64_C(1) << 33)",
        f"#define UWROSV2_{upper}_WIRE_TYPE_COUNT {len(wire_types)}u",
        f"#define UWROSV2_{upper}_PROFILE_COUNT {len(profiles)}u",
        f"#define UWROSV2_{upper}_OFFICIAL_RECORD_COUNT {pm['official_record_count']}u",
        f"#define UWROSV2_{upper}_OFFICIAL_CONSTANT_COUNT {pm['official_constant_count']}u",
        f"#define UWROSV2_{upper}_ROUTE_COUNT {pm['route_count']}u",
        f"#define UWROSV2_{upper}_ROUTE_SAMPLE_COUNT {pm['route_sample_count']}u",
        f"#define UWROSV2_{upper}_FEEDBACK_ROUTE_COUNT {pm['feedback_route_count']}u",
        f"#define UWROSV2_{upper}_COMMAND_ROUTE_COUNT {pm['command_route_count']}u",
        f"#define UWROSV2_{upper}_RT_OP_COUNT {pm['rt_op_count']}u",
        f"#define UWROSV2_{upper}_NATIVE_METHOD_COUNT {pm['native_method_count']}u",
        "#define UWROSV2_" + upper + "_AGP_HEADER_LEN 24u",
        "#define UWROSV2_" + upper + "_AGP_MAGIC_U32 UINT32_C(0x01504741)",
        "",
    ]
    used_c_macros = {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR", "RMW_BUFFER",
        "WIRE_TYPE_COUNT", "PROFILE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT", "AGP_HEADER_LEN", "AGP_MAGIC_U32",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        used_c_macros.add(cname)
        rh.append(f"#define UWROSV2_{upper}_{cname} UINT32_C({pid})")
    for cname, tid, _hid, _raw in wire_types:
        used_c_macros.add(cname)
        rh.append(f"#define UWROSV2_{upper}_{cname} UINT32_C({tid})")
    for oc in pm["constants"]:
        cname = dedupe_name(oc["cname"], used_c_macros)
        if oc["kind"] == "str":
            rh.append(f"#define UWROSV2_{upper}_{cname} {c_string_literal(oc['value'])}")
        else:
            rh.append(f"#define UWROSV2_{upper}_{cname} INT32_C({oc['value']})")

    if p not in ("agibot", "agilex"):
        rh += [
            "",
            "#if defined(__wasm__)",
            f'# define U2ROS_{upper}_IMPORT(name) __attribute__((import_module("{ext_mod}"), import_name(name)))',
            "#else",
            f"# define U2ROS_{upper}_IMPORT(name)",
            "#endif",
            f'U2ROS_{upper}_IMPORT("version") uint32_t u2ros_{ident}_version(void);',
        ]
        if has_prof:
            rh.append(f'U2ROS_{upper}_IMPORT("profile") uint32_t u2ros_{ident}_profile(void);')
        rh.append(
            f'U2ROS_{upper}_IMPORT("{dec_fn}") uint32_t u2ros_{ident}_decode('
            "uint64_t type, uint32_t memory, uint64_t source, uint64_t size, "
            "uint64_t output, uint64_t capacity, uint64_t result_size);"
        )
        if has_rt:
            rh += [
                f'U2ROS_{upper}_IMPORT("rt.compute") uint32_t u2ros_{ident}_rt_compute('
                "uint64_t type, uint32_t memory, uint64_t source, uint64_t size, "
                "uint64_t output, uint64_t capacity, uint64_t result_size);",
                f'U2ROS_{upper}_IMPORT("rt.validate") uint32_t u2ros_{ident}_rt_validate('
                "uint64_t type, uint32_t memory, uint64_t source, uint64_t size, "
                "uint64_t output, uint64_t capacity, uint64_t result_size);",
            ]
        rh += [
            f'U2ROS_{upper}_IMPORT("{enc_fn}") uint32_t u2ros_{ident}_encode('
            "uint64_t type_and_order, uint32_t memory, uint64_t source, uint64_t size, "
            "uint64_t output, uint64_t capacity, uint64_t result_size);",
            f"#define U2ROS_{upper}_RMW_BUFFER (UINT64_C(1) << 33)",
            f'#define U2ROS_{upper}_IO(name, symbol) U2ROS_{upper}_IMPORT(name) uint32_t symbol('
            "uint64_t capability, uint32_t memory, uint64_t request, uint64_t size, "
            "uint64_t output, uint64_t capacity, uint64_t result_size)",
            f'U2ROS_{upper}_IO("feedback.submit", u2ros_{ident}_feedback_submit);',
            f'U2ROS_{upper}_IO("feedback.take", u2ros_{ident}_feedback_take);',
            f'U2ROS_{upper}_IO("command.submit", u2ros_{ident}_command_submit);',
            f'U2ROS_{upper}_IO("command.result", u2ros_{ident}_command_result);',
            f"#undef U2ROS_{upper}_IO",
            f"#undef U2ROS_{upper}_IMPORT",
        ]

    # Bidirectional ObservationRecord in C
    rh += [
        "",
        f"static const uint8_t uwrosv2_{ident}_observation_template[{len(sample)}] = {{",
        hex_c_array(sample),
        "};",
        "",
        "typedef struct {",
    ]
    for r in offsets:
        ct = C_TYPE[r["field_type"]]
        rh.append(f"    {ct} {r['name']};")
    rh += [
        "    /* Own the validated frame, including fields outside the typed projection. */",
        f"    uint8_t wire_bytes[{wire_capacity(record)}];",
        "    size_t wire_size;",
        f"    size_t wire_positions[{len(offsets)}];",
        f"}} uwrosv2_{ident}_observation_t;",
        "",
        f"static inline void uwrosv2_{ident}_observation_init(uwrosv2_{ident}_observation_t *rec) {{",
        "    memset(rec, 0, sizeof *rec);",
    ]
    for r in offsets:
        rh.append(f"    rec->{r['name']} = {_c_literal(r['field_type'], r['sample'])};")
    rh += [
        "}",
        f"static inline uwrosv2_{ident}_observation_t uwrosv2_{ident}_observation_sample(void) {{",
        f"    uwrosv2_{ident}_observation_t rec;",
        f"    uwrosv2_{ident}_observation_init(&rec);",
        "    return rec;",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_observation_decode(const uint8_t *data, size_t size, uwrosv2_{ident}_observation_t *out) {{",
        "    if (!data || !out) return 0;",
        "    if (size > sizeof out->wire_bytes) return 0;",
        f"    size_t positions[{len(offsets)}];",
    ]
    if offsets:
        rh.append("    static const uwrosv2_obs_reading_req reqs[] = {")
        for r in offsets:
            idx_val = (1 * r["step"] + r["base"]) if (r["indexed"] and r["step"] != 1) else (1 if r["indexed"] else 0)
            rh.append(f"        {{ (size_t){r['field_number']}u, (size_t){idx_val}u }},")
        rh += [
            "    };",
            f"    uint64_t bits[{len(offsets)}];",
            f"    if (!uwrosv2_obs_project_batch_at(data, size, {record.mode}u, uwrosv2_{ident}_observation_layout, sizeof uwrosv2_{ident}_observation_layout / sizeof uwrosv2_{ident}_observation_layout[0], reqs, bits, sizeof reqs / sizeof reqs[0], positions)) return 0;",
            "    /* Publish only after validation. The source may alias the previous record. */",
            "    memmove(out->wire_bytes, data, size);",
            "    memset(out->wire_bytes + size, 0, sizeof out->wire_bytes - size);",
            "    memcpy(out->wire_positions, positions, sizeof positions);",
            "    out->wire_size = size;",
        ]
        for i, r in enumerate(offsets):
            ft = r["field_type"]
            ct = C_TYPE[ft]
            if ft.startswith("f") or ft.startswith("i"):
                w = int(r["width"]) * 8
                rh.append(f"    {{ const uint{w}_t w_ = (uint{w}_t)bits[{i}]; memcpy(&out->{r['name']}, &w_, sizeof w_); }}")
            elif ft == "bool":
                rh.append(f"    out->{r['name']} = (bits[{i}] != 0u) ? 1u : 0u;")
            else:
                rh.append(f"    out->{r['name']} = ({ct})bits[{i}];")
    rh += [
        "    return 1;",
        "}",
        "",
        f"static inline size_t uwrosv2_{ident}_observation_encode(const uwrosv2_{ident}_observation_t *rec, uint8_t *out, size_t capacity) {{",
        "    if (!rec || !out) return 0u;",
        f"    size_t n = rec->wire_size ? rec->wire_size : sizeof(uwrosv2_{ident}_observation_template);",
        "    if (n > sizeof rec->wire_bytes || capacity < n) return 0u;",
    ]
    for i, r in enumerate(offsets):
        rh += [
            f"    size_t at{i} = rec->wire_size ? rec->wire_positions[{i}] : {r['byte_offset']}u;",
            f"    if (at{i} > n || {r['width']}u > n - at{i}) return 0u;",
        ]
    rh.append(f"    memmove(out, rec->wire_size ? rec->wire_bytes : uwrosv2_{ident}_observation_template, n);")
    cdr = record.mode in (1, 3)
    if cdr and any(r["width"] > 1 for r in offsets):
        head = "n != 32u && " if record.mode == 3 else ""
        rh.append(f"    int flip = {head}n >= 4u && out[1] == 0u;")
    for i,r in enumerate(offsets):
        rh.append("    {")
        for line in _c_bytes_encode_expr(r["field_type"], r["width"], r["big_endian"], f"rec->{r['name']}", f"out[at{i}]"):
            rh.append("        " + line)
        if cdr and r["width"] > 1:
            rh += [
                f"        if (flip) for (size_t j = 0; j < {r['width']//2}u; ++j) {{",
                f"            uint8_t t = out[at{i} + j];",
                f"            out[at{i} + j] = out[at{i} + {r['width']-1}u - j];",
                f"            out[at{i} + {r['width']-1}u - j] = t;",
                "        }",
            ]
        rh.append("    }")
    rh += [
        "    return n;",
        "}",
        "",
        "/* Universal driver wire envelope: [8-byte LE sequence_u64 || payload_bytes] */",
        f"static inline size_t uwrosv2_{ident}_driver_encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {{",
        "    if (!out || capacity < 8u || payload_len > capacity - 8u || (payload_len && !payload)) return 0u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(out, &sequence, 8u);",
        "#else",
        "    for (size_t i = 0u; i < 8u; ++i) out[i] = (uint8_t)((sequence >> (8u * i)) & 0xffu);",
        "#endif",
        "    if (payload_len) memcpy(out + 8u, payload, payload_len);",
        "    return 8u + payload_len;",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_driver_decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t *sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {{",
        "    if (!frame || frame_len < 8u || !sequence_out) return 0;",
        "    uint64_t seq = 0u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(&seq, frame, 8u);",
        "#else",
        "    for (size_t i = 0u; i < 8u; ++i) seq |= ((uint64_t)frame[i]) << (8u * i);",
        "#endif",
        "    *sequence_out = seq;",
        "    if (payload_out) *payload_out = frame + 8u;",
        "    if (payload_len_out) *payload_len_out = frame_len - 8u;",
        "    return 1;",
        "}",
        "",
        "/* Pointer/slice overloads require memory zero. Use _at with offsets in the selected memory. */",
        f"typedef struct {{ uint32_t memory_index; uint64_t capability; }} uwrosv2_{ident}_client_t;",
        "",
        f"static inline uwrosv2_{ident}_client_t uwrosv2_{ident}_client_init(uint32_t memory_index, uint64_t capability) {{",
        f"    uwrosv2_{ident}_client_t c; c.memory_index = memory_index; c.capability = capability; return c;",
        "}",
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_version(void) {{ return u2ros_{ident}_version(); }}",
    ]
    if has_prof:
        rh.append(f"static inline uint32_t uwrosv2_{ident}_client_profile(void) {{ return u2ros_{ident}_profile(); }}")
    else:
        rh.append(f"static inline uint32_t uwrosv2_{ident}_client_profile(void) {{ return UINT32_C(0); }}")

    # No address goes through uintptr_t in the explicit-offset API. All
    # buffers, including the returned length, reside in the selected memory.
    indexed = [("encode_wire", "encode"), ("decode_wire", "decode")]
    if has_rt:
        indexed.extend((name, name) for name in ("rt_compute", "rt_validate"))
    io_args = "uint64_t src, uint64_t size, uint64_t dst, uint64_t capacity, uint64_t written"
    indexed_ops = indexed + [(name, name) for name in (
        "feedback_submit", "feedback_take", "command_submit", "command_result")]
    for method, raw in indexed_ops:
        by_selector = (method, raw) in indexed
        selector = "uint64_t selector, " if by_selector else ""
        key = "selector" if by_selector else "client->capability"
        rh += [
            "",
            f"static inline uint32_t uwrosv2_{ident}_client_{method}_at("
            f"const uwrosv2_{ident}_client_t *client, {selector}{io_args}) {{",
            "    if (!client) return UINT32_C(22);",
            f"    return u2ros_{ident}_{raw}({key}, client->memory_index, src, size, dst, capacity, written);",
            "}",
        ]

    rh += [
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_encode_wire("
        f"const uwrosv2_{ident}_client_t *client, uint32_t type_id, int big_endian, "
        "const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {",
        "    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);",
        "    uint8_t dummy = 0u;",
        "    const uint8_t *sptr = src_len ? src : &dummy;",
        "    uint8_t *dptr = dst_cap ? dst : &dummy;",
        "    uint64_t local_written = 0u;",
        "    uint64_t *wptr = written_out ? written_out : &local_written;",
        f"    uint64_t sel = (uint64_t)type_id | (big_endian ? UWROSV2_{upper}_BIG_ENDIAN_CDR : UINT64_C(0));",
        "    if (client && client->memory_index != 0u) return UINT32_C(22);",
        f"    return u2ros_{ident}_encode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);",
        "}",
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_decode_wire("
        f"const uwrosv2_{ident}_client_t *client, uint32_t type_id, int rmw_buffer, "
        "const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {",
        "    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);",
        "    uint8_t dummy = 0u;",
        "    const uint8_t *sptr = src_len ? src : &dummy;",
        "    uint8_t *dptr = dst_cap ? dst : &dummy;",
        "    uint64_t local_written = 0u;",
        "    uint64_t *wptr = written_out ? written_out : &local_written;",
        f"    uint64_t sel = (uint64_t)type_id | (rmw_buffer ? UWROSV2_{upper}_RMW_BUFFER : UINT64_C(0));",
        "    if (client && client->memory_index != 0u) return UINT32_C(22);",
        f"    return u2ros_{ident}_decode(sel, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);",
        "}",
    ]
    if has_rt:
        rh += [
            "",
            f"static inline uint32_t uwrosv2_{ident}_client_rt_compute("
            f"const uwrosv2_{ident}_client_t *client, uint64_t selector, "
            "const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {",
            "    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);",
            "    uint8_t dummy = 0u;",
            "    const uint8_t *sptr = src_len ? src : &dummy;",
            "    uint8_t *dptr = dst_cap ? dst : &dummy;",
            "    uint64_t local_written = 0u;",
            "    uint64_t *wptr = written_out ? written_out : &local_written;",
            "    if (client && client->memory_index != 0u) return UINT32_C(22);",
            f"    return u2ros_{ident}_rt_compute(selector, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);",
            "}",
            "",
            f"static inline uint32_t uwrosv2_{ident}_client_rt_validate("
            f"const uwrosv2_{ident}_client_t *client, uint64_t selector, "
            "const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {",
            "    if ((src_len && !src) || (dst_cap && !dst)) return UINT32_C(22);",
            "    uint8_t dummy = 0u;",
            "    const uint8_t *sptr = src_len ? src : &dummy;",
            "    uint8_t *dptr = dst_cap ? dst : &dummy;",
            "    uint64_t local_written = 0u;",
            "    uint64_t *wptr = written_out ? written_out : &local_written;",
            "    if (client && client->memory_index != 0u) return UINT32_C(22);",
            f"    return u2ros_{ident}_rt_validate(selector, 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)src_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);",
            "}",
        ]
    for method_name, c_fn in (
        ("feedback_submit", f"u2ros_{ident}_feedback_submit"),
        ("feedback_take", f"u2ros_{ident}_feedback_take"),
        ("command_submit", f"u2ros_{ident}_command_submit"),
        ("command_result", f"u2ros_{ident}_command_result"),
    ):
        rh += [
            "",
            f"static inline uint32_t uwrosv2_{ident}_client_{method_name}("
            f"const uwrosv2_{ident}_client_t *client, "
            "const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {",
            "    if ((req_len && !req) || (dst_cap && !dst)) return UINT32_C(22);",
            "    uint8_t dummy = 0u;",
            "    const uint8_t *sptr = req_len ? req : &dummy;",
            "    uint8_t *dptr = dst_cap ? dst : &dummy;",
            "    uint64_t local_written = 0u;",
            "    uint64_t *wptr = written_out ? written_out : &local_written;",
            "    if (client && client->memory_index != 0u) return UINT32_C(22);",
            f"    return {c_fn}(client ? client->capability : UINT64_C(0), 0u, (uint64_t)(uintptr_t)sptr, (uint64_t)req_len, (uint64_t)(uintptr_t)dptr, (uint64_t)dst_cap, (uint64_t)(uintptr_t)wptr);",
            "}",
        ]
    rec_c_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["record_chunks"])
    rt_c_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["route_chunks"])
    fb_c_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["feedback_route_chunks"])
    cmd_c_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["command_route_chunks"])
    rh += [
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_submit_command_seq("
        f"const uwrosv2_{ident}_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {{",
        "    if ((!payload && payload_len) || payload_len > 512u) return 22u;",
        "    uint8_t env[520];",
        f"    size_t elen = uwrosv2_{ident}_driver_encode_command(seq, payload, payload_len, env, sizeof env);",
        "    if (elen == 0u) return 22u;",
        f"    return uwrosv2_{ident}_client_command_submit(client, env, elen, dst, dst_cap, written_out);",
        "}",
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_submit_feedback_seq("
        f"const uwrosv2_{ident}_client_t *client, uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {{",
        "    if ((!payload && payload_len) || payload_len > 512u) return 22u;",
        "    uint8_t env[520];",
        f"    size_t elen = uwrosv2_{ident}_driver_encode_command(seq, payload, payload_len, env, sizeof env);",
        "    if (elen == 0u) return 22u;",
        f"    return uwrosv2_{ident}_client_feedback_submit(client, env, elen, dst, dst_cap, written_out);",
        "}",
        "",
        f"static inline uint32_t uwrosv2_{ident}_client_encode_observation_wire("
        f"const uwrosv2_{ident}_client_t *client, uint32_t type_id, int big_endian, const uwrosv2_{ident}_observation_t *rec, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {{",
        "    if (!rec) return 22u;",
        f"    uint8_t raw[{wire_capacity(record)}];",
        f"    size_t rlen = uwrosv2_{ident}_observation_encode(rec, raw, sizeof raw);",
        "    if (rlen == 0u) return 22u;",
        f"    return uwrosv2_{ident}_client_encode_wire(client, type_id, big_endian, raw, rlen, dst, dst_cap, written_out);",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_chunk_contains(const char *const *chunks, size_t nchunks, const char *name) {{",
        "    if (!chunks || !name || !name[0]) return 0;",
        "    size_t nlen = strlen(name);",
        "    if (memchr(name, ',', nlen) != NULL) return 0;",
        "    for (size_t c = 0u; c < nchunks; ++c) {",
        "        const char *ch = chunks[c];",
        "        if (!ch) continue;",
        "        size_t clen = strlen(ch);",
        "        if (clen < nlen + 2u) continue;",
        "        const char *p = ch;",
        "        const char *limit = ch + (clen - nlen - 1u);",
        "        while (p < limit) {",
        "            p = (const char *)memchr(p, ',', (size_t)(limit - p));",
        "            if (!p) break;",
        "            if (memcmp(p + 1u, name, nlen) == 0 && p[1u + nlen] == ',') return 1;",
        "            ++p;",
        "        }",
        "    }",
        "    return 0;",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_has_official_record(const char *name) {{",
        f"    static const char *const chunks[{len(pm['record_chunks'])}] = {{",
        f"        {rec_c_lits}",
        "    };",
        f"    return uwrosv2_{ident}_chunk_contains(chunks, {len(pm['record_chunks'])}u, name);",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_has_route(const char *endpoint) {{",
        f"    static const char *const chunks[{len(pm['route_chunks'])}] = {{",
        f"        {rt_c_lits}",
        "    };",
        f"    return uwrosv2_{ident}_chunk_contains(chunks, {len(pm['route_chunks'])}u, endpoint);",
        "}",
        "",
        f"static inline const char *uwrosv2_{ident}_route_role(const char *endpoint) {{",
        f"    static const char *const fb_chunks[{len(pm['feedback_route_chunks'])}] = {{",
        f"        {fb_c_lits}",
        "    };",
        f"    static const char *const cmd_chunks[{len(pm['command_route_chunks'])}] = {{",
        f"        {cmd_c_lits}",
        "    };",
        f"    if (uwrosv2_{ident}_chunk_contains(fb_chunks, {len(pm['feedback_route_chunks'])}u, endpoint)) return \"feedback\";",
        f"    if (uwrosv2_{ident}_chunk_contains(cmd_chunks, {len(pm['command_route_chunks'])}u, endpoint)) return \"command\";",
        "    return NULL;",
        "}",
        "",
        f"static inline uint64_t uwrosv2_{ident}_agp_page_count(uint64_t total_len, uint32_t page_cap) {{",
        "    if (total_len == 0u || page_cap == 0u) return UINT64_C(0);",
        "    return (total_len - UINT64_C(1)) / (uint64_t)page_cap + UINT64_C(1);",
        "}",
        "",
        f"static inline const char *uwrosv2_{ident}_rt_op_name(uint32_t type_id) {{",
    ]
    if pm["rt_ops"]:
        rh.append("    switch (type_id) {")
        seen_rt_ids: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_ids:
                continue
            seen_rt_ids.add(tid)
            rh.append(f"        case UINT32_C({tid}): return {c_string_literal(str(op['op_name']))};")
        rh += ["        default: return NULL;", "    }"]
    else:
        rh.append("    (void)type_id; return NULL;")
    rh += [
        "}",
        "",
        "/* AGP\\1 24-byte attachment paging frame: [AGP\\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload] */",
        "typedef struct {",
        "    uint32_t flags;",
        "    uint64_t total_len;",
        "    uint32_t page_offset;",
        "    uint32_t page_len;",
        "    const uint8_t *payload;",
        f"}} uwrosv2_{ident}_agp_page_t;",
        "",
        f"static inline size_t uwrosv2_{ident}_agp_encode_page(",
        "    uint32_t flags, uint64_t total_len, uint32_t page_offset,",
        "    const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {",
        "    if (!out || (page_len && !payload)) return 0u;",
        "    if ((uint64_t)page_offset + (uint64_t)page_len > total_len) return 0u;",
        "    if ((uint64_t)capacity < UINT64_C(24) + (uint64_t)page_len) return 0u;",
        "    out[0] = 0x41u; out[1] = 0x47u; out[2] = 0x50u; out[3] = 0x01u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(out + 4u, &flags, 4u); memcpy(out + 8u, &total_len, 8u);",
        "    memcpy(out + 16u, &page_offset, 4u); memcpy(out + 20u, &page_len, 4u);",
        "#else",
        "    for (size_t i = 0u; i < 4u; ++i) out[4u + i] = (uint8_t)((flags >> (8u * i)) & 0xffu);",
        "    for (size_t i = 0u; i < 8u; ++i) out[8u + i] = (uint8_t)((total_len >> (8u * i)) & 0xffu);",
        "    for (size_t i = 0u; i < 4u; ++i) out[16u + i] = (uint8_t)((page_offset >> (8u * i)) & 0xffu);",
        "    for (size_t i = 0u; i < 4u; ++i) out[20u + i] = (uint8_t)((page_len >> (8u * i)) & 0xffu);",
        "#endif",
        "    if (page_len) memcpy(out + 24u, payload, (size_t)page_len);",
        "    return (size_t)24u + (size_t)page_len;",
        "}",
        "",
        f"static inline int uwrosv2_{ident}_agp_decode_page(const uint8_t *frame, size_t frame_len, uwrosv2_{ident}_agp_page_t *out) {{",
        "    if (!frame || !out || frame_len < 24u) return 0;",
        "    if (frame[0] != 0x41u || frame[1] != 0x47u || frame[2] != 0x50u || frame[3] != 0x01u) return 0;",
        "    uint32_t flags = 0u; uint64_t total_len = 0u; uint32_t off = 0u; uint32_t plen = 0u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(&flags, frame + 4u, 4u); memcpy(&total_len, frame + 8u, 8u);",
        "    memcpy(&off, frame + 16u, 4u); memcpy(&plen, frame + 20u, 4u);",
        "#else",
        "    for (size_t i = 0u; i < 4u; ++i) flags |= ((uint32_t)frame[4u + i]) << (8u * i);",
        "    for (size_t i = 0u; i < 8u; ++i) total_len |= ((uint64_t)frame[8u + i]) << (8u * i);",
        "    for (size_t i = 0u; i < 4u; ++i) off |= ((uint32_t)frame[16u + i]) << (8u * i);",
        "    for (size_t i = 0u; i < 4u; ++i) plen |= ((uint32_t)frame[20u + i]) << (8u * i);",
        "#endif",
        "    if (UINT64_C(24) + (uint64_t)plen != (uint64_t)frame_len) return 0;",
        "    if ((uint64_t)off + (uint64_t)plen > total_len) return 0;",
        "    out->flags = flags; out->total_len = total_len; out->page_offset = off; out->page_len = plen;",
        "    out->payload = frame + 24u;",
        "    return 1;",
        "}",
        *emit_c_domain(ident, upper, contract),
        "#ifdef __cplusplus",
        "}",
        "#endif",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/c/uwrosv2/{ident}/robot.h"] = "\n".join(rh)

    # 3. C++ robot.hpp (strictly C++98 .. C++26 compatible)
    rpp = [
        f"/* C++98+ {p} interface, ObservationRecord, DriverEnvelope, and RobotClient. */",
        "#pragma once",
        f"#include <uwrosv2/{ident}/robot.h>",
        f"#include <uwrosv2/{ident}/observation.hpp>",
        "",
        f"namespace uwrosv2 {{ namespace {ident} {{",
        "",
        f"using ::u2ros_{ident}_version;",
    ]
    if has_prof:
        rpp.append(f"using ::u2ros_{ident}_profile;")
    rpp += [
        f"using ::u2ros_{ident}_encode;",
        f"using ::u2ros_{ident}_decode;",
        f"using ::u2ros_{ident}_feedback_submit;",
        f"using ::u2ros_{ident}_feedback_take;",
        f"using ::u2ros_{ident}_command_submit;",
        f"using ::u2rosv2_{ident}_observation_t;" if False else f"using ::u2ros_{ident}_command_result;",
    ]
    if has_rt:
        rpp += [
            f"using ::u2ros_{ident}_rt_compute;",
            f"using ::u2ros_{ident}_rt_validate;",
        ]
    rpp += [
        "",
        f"static const uint32_t DEFAULT_VERSION = UWROSV2_{upper}_DEFAULT_VERSION;",
        f"static const uint32_t DEFAULT_PROFILE_ID = UWROSV2_{upper}_DEFAULT_PROFILE_ID;",
        f"static const uint64_t BIG_ENDIAN_CDR_FLAG = UWROSV2_{upper}_BIG_ENDIAN_CDR;",
        f"static const uint64_t RMW_BUFFER_FLAG = UWROSV2_{upper}_RMW_BUFFER;",
        f"static const size_t WIRE_TYPE_COUNT = UWROSV2_{upper}_WIRE_TYPE_COUNT;",
        f"static const size_t PROFILE_COUNT = UWROSV2_{upper}_PROFILE_COUNT;",
        f"static const size_t OFFICIAL_RECORD_COUNT = UWROSV2_{upper}_OFFICIAL_RECORD_COUNT;",
        f"static const size_t OFFICIAL_CONSTANT_COUNT = UWROSV2_{upper}_OFFICIAL_CONSTANT_COUNT;",
        f"static const size_t ROUTE_COUNT = UWROSV2_{upper}_ROUTE_COUNT;",
        f"static const size_t ROUTE_SAMPLE_COUNT = UWROSV2_{upper}_ROUTE_SAMPLE_COUNT;",
        f"static const size_t FEEDBACK_ROUTE_COUNT = UWROSV2_{upper}_FEEDBACK_ROUTE_COUNT;",
        f"static const size_t COMMAND_ROUTE_COUNT = UWROSV2_{upper}_COMMAND_ROUTE_COUNT;",
        f"static const size_t RT_OP_COUNT = UWROSV2_{upper}_RT_OP_COUNT;",
        f"static const size_t NATIVE_METHOD_COUNT = UWROSV2_{upper}_NATIVE_METHOD_COUNT;",
        "",
        f"static inline bool has_official_record(const char *name) {{ return uwrosv2_{ident}_has_official_record(name) != 0; }}",
        f"static inline bool has_route(const char *endpoint) {{ return uwrosv2_{ident}_has_route(endpoint) != 0; }}",
        f"static inline const char *route_role(const char *endpoint) {{ return uwrosv2_{ident}_route_role(endpoint); }}",
        f"static inline uint64_t agp_page_count(uint64_t total_len, uint32_t page_cap) {{ return uwrosv2_{ident}_agp_page_count(total_len, page_cap); }}",
        f"static inline const char *rt_op_name(uint32_t type_id) {{ return uwrosv2_{ident}_rt_op_name(type_id); }}",
        "",
        "struct AgpPage {",
        "    uint32_t flags;",
        "    uint64_t total_len;",
        "    uint32_t page_offset;",
        "    uint32_t page_len;",
        "    const uint8_t *payload;",
        "    static inline size_t encode(uint32_t flags, uint64_t total_len, uint32_t page_offset, const uint8_t *payload, uint32_t page_len, uint8_t *out, size_t capacity) {",
        f"        return uwrosv2_{ident}_agp_encode_page(flags, total_len, page_offset, payload, page_len, out, capacity);",
        "    }",
        "    static inline bool decode(const uint8_t *frame, size_t frame_len, AgpPage &out) {",
        f"        uwrosv2_{ident}_agp_page_t raw_p;",
        f"        if (!uwrosv2_{ident}_agp_decode_page(frame, frame_len, &raw_p)) return false;",
        "        out.flags = raw_p.flags; out.total_len = raw_p.total_len; out.page_offset = raw_p.page_offset;",
        "        out.page_len = raw_p.page_len; out.payload = raw_p.payload;",
        "        return true;",
        "    }",
        "};",
        "",
        "struct ObservationRecord {",
        f"    uwrosv2_{ident}_observation_t raw;",
        "    static inline ObservationRecord sample() {",
        f"        ObservationRecord r; uwrosv2_{ident}_observation_init(&r.raw); return r;",
        "    }",
        "    static inline bool decode(const uint8_t *data, size_t size, ObservationRecord &out) {",
        f"        return uwrosv2_{ident}_observation_decode(data, size, &out.raw) != 0;",
        "    }",
        "    inline size_t encode(uint8_t *out, size_t capacity) const {",
        f"        return uwrosv2_{ident}_observation_encode(&raw, out, capacity);",
        "    }",
        "};",
        "",
        "struct DriverEnvelope {",
        "    static inline size_t encode_command(uint64_t sequence, const uint8_t *payload, size_t payload_len, uint8_t *out, size_t capacity) {",
        f"        return uwrosv2_{ident}_driver_encode_command(sequence, payload, payload_len, out, capacity);",
        "    }",
        "    static inline bool decode_feedback(const uint8_t *frame, size_t frame_len, uint64_t &sequence_out, const uint8_t **payload_out, size_t *payload_len_out) {",
        f"        return uwrosv2_{ident}_driver_decode_feedback(frame, frame_len, &sequence_out, payload_out, payload_len_out) != 0;",
        "    }",
        "};",
        "",
        "class RobotClient {",
        f"    uwrosv2_{ident}_client_t inner_;",
        "public:",
        "    inline explicit RobotClient(uint32_t memory_index = 0u, uint64_t capability = 0ULL)",
        f"        : inner_(uwrosv2_{ident}_client_init(memory_index, capability)) {{}}",
        f"    inline uint32_t version() const {{ return uwrosv2_{ident}_client_version(); }}",
        f"    inline uint32_t profile() const {{ return uwrosv2_{ident}_client_profile(); }}",
        "    inline uint32_t encode_wire(uint32_t type_id, bool big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
        f"        return uwrosv2_{ident}_client_encode_wire(&inner_, type_id, big_endian ? 1 : 0, src, src_len, dst, dst_cap, written_out);",
        "    }",
        "    inline uint32_t decode_wire(uint32_t type_id, bool rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
        f"        return uwrosv2_{ident}_client_decode_wire(&inner_, type_id, rmw_buffer ? 1 : 0, src, src_len, dst, dst_cap, written_out);",
        "    }",
    ]
    if has_rt:
        rpp += [
            "    inline uint32_t rt_compute(uint64_t selector, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
            f"        return uwrosv2_{ident}_client_rt_compute(&inner_, selector, src, src_len, dst, dst_cap, written_out);",
            "    }",
            "    inline uint32_t rt_validate(uint64_t selector, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
            f"        return uwrosv2_{ident}_client_rt_validate(&inner_, selector, src, src_len, dst, dst_cap, written_out);",
            "    }",
        ]
    for m in ("feedback_submit", "feedback_take", "command_submit", "command_result"):
        rpp += [
            f"    inline uint32_t {m}(const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {{",
            f"        return uwrosv2_{ident}_client_{m}(&inner_, req, req_len, dst, dst_cap, written_out);",
            "    }",
        ]
    for method, raw in indexed_ops:
        by_selector = (method, raw) in indexed
        selector = "uint64_t selector, " if by_selector else ""
        arg = "selector, " if by_selector else ""
        rpp += [
            f"    inline uint32_t {method}_at({selector}{io_args}) const {{",
            f"        return uwrosv2_{ident}_client_{method}_at(&inner_, {arg}src, size, dst, capacity, written);",
            "    }",
        ]
    rpp += [
        "    inline uint32_t submit_command_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
        f"        return uwrosv2_{ident}_client_submit_command_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);",
        "    }",
        "    inline uint32_t submit_feedback_seq(uint64_t seq, const uint8_t *payload, size_t payload_len, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
        f"        return uwrosv2_{ident}_client_submit_feedback_seq(&inner_, seq, payload, payload_len, dst, dst_cap, written_out);",
        "    }",
        "    inline uint32_t encode_observation_wire(const ObservationRecord &rec, uint32_t type_id, bool big_endian, uint8_t *dst, size_t dst_cap, uint64_t *written_out) const {",
        f"        uint8_t raw[{wire_capacity(record)}];",
        "        size_t rlen = rec.encode(raw, sizeof raw);",
        "        if (rlen == 0u) return 22u;",
        "        return encode_wire(type_id, big_endian, raw, rlen, dst, dst_cap, written_out);",
        "    }",
        "    inline bool decode_observation(const uint8_t *data, size_t size, ObservationRecord &out) const {",
        "        return ObservationRecord::decode(data, size, out);",
        "    }",
        "    inline size_t encode_observation(const ObservationRecord &rec, uint8_t *out, size_t capacity) const {",
        "        return rec.encode(out, capacity);",
        "    }",
        "};",
        *emit_cpp_domain(ident, upper, contract),
        "}}",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/c++/uwrosv2/{ident}/robot.hpp"] = "\n".join(rpp)


def _emit_objc_and_objcpp(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    cls = "UWRRobot" + pascal_case(ident)
    upper = ident.upper()
    ws = wire_sample_bytes(contract)

    # Objective-C Robot.h
    oh = [
        f"#ifndef UWROSV2_OBJC_{upper}_ROBOT_H",
        f"#define UWROSV2_OBJC_{upper}_ROBOT_H",
        "#include <uwrosv2/objc/Object.h>",
        f"#include <uwrosv2/{ident}/robot.h>",
        f"#include <uwrosv2/{ident}/Observation.h>",
        "",
        f"@interface {cls} : UWRObject",
        "+ (uint32_t)defaultVersion;",
        "+ (uint32_t)defaultProfileId;",
        "+ (uint32_t)hostVersion;",
        "+ (uint32_t)hostProfile;",
        "+ (size_t)wireTypeCount;",
        "+ (size_t)profileCount;",
        "+ (size_t)officialRecordCount;",
        "+ (size_t)officialConstantCount;",
        "+ (size_t)routeCount;",
        "+ (size_t)feedbackRouteCount;",
        "+ (size_t)commandRouteCount;",
        "+ (int)hasOfficialRecord:(const char *)name;",
        "+ (int)hasRoute:(const char *)endpoint;",
        "+ (const char *)routeRole:(const char *)endpoint;",
        "+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap;",
        "+ (int)verifyAgpPaging;",
        "+ (int)verifyObservationRoundTrip;",
        "+ (int)verifyDriverEnvelope;",
        "+ (int)verifyWireRoundTrip;",
        "@end",
        "",
        f"@implementation {cls}",
        f"+ (uint32_t)defaultVersion {{ return UWROSV2_{upper}_DEFAULT_VERSION; }}",
        f"+ (uint32_t)defaultProfileId {{ return UWROSV2_{upper}_DEFAULT_PROFILE_ID; }}",
        f"+ (uint32_t)hostVersion {{ return uwrosv2_{ident}_client_version(); }}",
        f"+ (uint32_t)hostProfile {{ return uwrosv2_{ident}_client_profile(); }}",
        f"+ (size_t)wireTypeCount {{ return UWROSV2_{upper}_WIRE_TYPE_COUNT; }}",
        f"+ (size_t)profileCount {{ return UWROSV2_{upper}_PROFILE_COUNT; }}",
        f"+ (size_t)officialRecordCount {{ return UWROSV2_{upper}_OFFICIAL_RECORD_COUNT; }}",
        f"+ (size_t)officialConstantCount {{ return UWROSV2_{upper}_OFFICIAL_CONSTANT_COUNT; }}",
        f"+ (size_t)routeCount {{ return UWROSV2_{upper}_ROUTE_COUNT; }}",
        f"+ (size_t)feedbackRouteCount {{ return UWROSV2_{upper}_FEEDBACK_ROUTE_COUNT; }}",
        f"+ (size_t)commandRouteCount {{ return UWROSV2_{upper}_COMMAND_ROUTE_COUNT; }}",
        f"+ (int)hasOfficialRecord:(const char *)name {{ return uwrosv2_{ident}_has_official_record(name); }}",
        f"+ (int)hasRoute:(const char *)endpoint {{ return uwrosv2_{ident}_has_route(endpoint); }}",
        f"+ (const char *)routeRole:(const char *)endpoint {{ return uwrosv2_{ident}_route_role(endpoint); }}",
        f"+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap {{ return uwrosv2_{ident}_agp_page_count(totalLen, pageCap); }}",
        "+ (int)verifyAgpPaging {",
        "    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU};",
        "    uint8_t frame[28];",
        f"    size_t n = uwrosv2_{ident}_agp_encode_page(1U, UINT64_C(4), 0U, payload, 4U, frame, sizeof frame);",
        "    if (n != 28U) return 0;",
        f"    uwrosv2_{ident}_agp_page_t dec;",
        f"    if (!uwrosv2_{ident}_agp_decode_page(frame, n, &dec)) return 0;",
        "    if (dec.flags != 1U || dec.total_len != UINT64_C(4) || dec.page_len != 4U || memcmp(dec.payload, payload, 4U) != 0) return 0;",
        "    frame[0] = 0x42U;",
        f"    if (uwrosv2_{ident}_agp_decode_page(frame, n, &dec)) return 0;",
        "    return 1;",
        "}",
        "+ (int)verifyObservationRoundTrip {",
        f"    uwrosv2_{ident}_observation_t dec;",
        f"    if (!uwrosv2_{ident}_observation_decode(uwrosv2_{ident}_sample_frame, sizeof uwrosv2_{ident}_sample_frame, &dec)) return 0;",
        f"    uint8_t buf[sizeof uwrosv2_{ident}_sample_frame];",
        f"    size_t n = uwrosv2_{ident}_observation_encode(&dec, buf, sizeof buf);",
        f"    if (n != sizeof uwrosv2_{ident}_sample_frame || memcmp(buf, uwrosv2_{ident}_sample_frame, n) != 0) return 0;",
        "    return 1;",
        "}",
        "+ (int)verifyDriverEnvelope {",
        "    const uint8_t payload[4] = {1u, 2u, 3u, 4u};",
        "    uint8_t env[12];",
        f"    size_t n = uwrosv2_{ident}_driver_encode_command(UINT64_C(7), payload, sizeof payload, env, sizeof env);",
        "    if (n != 12u) return 0;",
        "    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;",
        f"    if (!uwrosv2_{ident}_driver_decode_feedback(env, n, &seq, &back, &blen)) return 0;",
        "    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;",
        "    return 1;",
        "}",
        "+ (int)verifyWireRoundTrip {",
        "    static const uint8_t guest[] = {",
        hex_c_array(ws["guest"], "        "),
        "    };",
        "    static const uint8_t wire[] = {",
        hex_c_array(ws["wire"], "        "),
        "    };",
        f"    uwrosv2_{ident}_client_t client = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        "    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];",
        "    uint64_t gw = 0u; uint64_t ww = 0u;",
        f"    if (uwrosv2_{ident}_client_decode_wire(&client, UINT32_C({ws['type_id']}), 0, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;",
        "    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;",
        f"    if (uwrosv2_{ident}_client_encode_wire(&client, UINT32_C({ws['type_id']}), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;",
        "    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;",
        "    uint64_t rw = 0u; uint8_t rb[8] = {0};",
        f"    if (uwrosv2_{ident}_client_feedback_submit(&client, guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;",
        "    return 1;",
        "}",
        "@end",
    ]
    oc_decl, oc_impl, opp_decl, opp_impl = emit_objc_domain(ident, upper, contract)
    oh += [
        *oc_decl,
        *oc_impl,
        "#endif",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/objc/uwrosv2/{ident}/Robot.h"] = "\n".join(oh)

    # Objective-C++ Robot.hh
    ohh = [
        f"#ifndef UWROSV2_OBJCPP_{upper}_ROBOT_HH",
        f"#define UWROSV2_OBJCPP_{upper}_ROBOT_HH",
        "#include <uwrosv2/objc/Object.h>",
        f"#include <uwrosv2/{ident}/robot.hpp>",
        f"#include <uwrosv2/{ident}/Observation.hh>",
        "",
        f"@interface {cls}Cpp : UWRObject",
        "+ (uint32_t)defaultVersion;",
        "+ (uint32_t)defaultProfileId;",
        "+ (uint32_t)hostVersion;",
        "+ (uint32_t)hostProfile;",
        "+ (size_t)wireTypeCount;",
        "+ (size_t)officialRecordCount;",
        "+ (size_t)routeCount;",
        "+ (size_t)feedbackRouteCount;",
        "+ (size_t)commandRouteCount;",
        "+ (int)hasOfficialRecord:(const char *)name;",
        "+ (int)hasRoute:(const char *)endpoint;",
        "+ (const char *)routeRole:(const char *)endpoint;",
        "+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap;",
        "+ (int)verifyAgpPaging;",
        "+ (int)verifyAll;",
        "@end",
        "",
        f"@implementation {cls}Cpp",
        f"+ (uint32_t)defaultVersion {{ return uwrosv2::{ident}::DEFAULT_VERSION; }}",
        f"+ (uint32_t)defaultProfileId {{ return uwrosv2::{ident}::DEFAULT_PROFILE_ID; }}",
        f"+ (uint32_t)hostVersion {{ uwrosv2::{ident}::RobotClient c; return c.version(); }}",
        f"+ (uint32_t)hostProfile {{ uwrosv2::{ident}::RobotClient c; return c.profile(); }}",
        f"+ (size_t)wireTypeCount {{ return uwrosv2::{ident}::WIRE_TYPE_COUNT; }}",
        f"+ (size_t)officialRecordCount {{ return uwrosv2::{ident}::OFFICIAL_RECORD_COUNT; }}",
        f"+ (size_t)routeCount {{ return uwrosv2::{ident}::ROUTE_COUNT; }}",
        f"+ (size_t)feedbackRouteCount {{ return uwrosv2::{ident}::FEEDBACK_ROUTE_COUNT; }}",
        f"+ (size_t)commandRouteCount {{ return uwrosv2::{ident}::COMMAND_ROUTE_COUNT; }}",
        f"+ (int)hasOfficialRecord:(const char *)name {{ return uwrosv2::{ident}::has_official_record(name) ? 1 : 0; }}",
        f"+ (int)hasRoute:(const char *)endpoint {{ return uwrosv2::{ident}::has_route(endpoint) ? 1 : 0; }}",
        f"+ (const char *)routeRole:(const char *)endpoint {{ return uwrosv2::{ident}::route_role(endpoint); }}",
        f"+ (uint64_t)agpPageCount:(uint64_t)totalLen pageCap:(uint32_t)pageCap {{ return uwrosv2::{ident}::agp_page_count(totalLen, pageCap); }}",
        "+ (int)verifyAgpPaging {",
        "    const uint8_t payload[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t frame[28];",
        f"    if (uwrosv2::{ident}::AgpPage::encode(1u, UINT64_C(4), 0u, payload, 4u, frame, sizeof frame) != 28u) return 0;",
        f"    uwrosv2::{ident}::AgpPage dec;",
        f"    if (!uwrosv2::{ident}::AgpPage::decode(frame, sizeof frame, dec) || dec.flags != 1u || dec.total_len != UINT64_C(4) || memcmp(dec.payload, payload, 4u) != 0) return 0;",
        "    frame[0] = 0x42u;",
        f"    if (uwrosv2::{ident}::AgpPage::decode(frame, sizeof frame, dec)) return 0;",
        "    return 1;",
        "}",
        "+ (int)verifyAll {",
        "    static const uint8_t sample[] = {",
        hex_c_array(sample_observation_bytes(contract), "        "),
        "    };",
        f"    uwrosv2::{ident}::RobotClient client;",
        f"    uwrosv2::{ident}::ObservationRecord obs;",
        "    if (!client.decode_observation(sample, sizeof sample, obs)) return 0;",
        "    uint8_t encoded[sizeof sample];",
        "    if (client.encode_observation(obs, encoded, sizeof encoded) != sizeof sample) return 0;",
        "    if (memcmp(encoded, sample, sizeof sample) != 0) return 0;",
        "    const uint8_t payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];",
        f"    size_t elen = uwrosv2::{ident}::DriverEnvelope::encode_command(UINT64_C(7), payload, 4u, env, sizeof env);",
        "    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;",
        f"    if (!uwrosv2::{ident}::DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) return 0;",
        "    if (seq != UINT64_C(7) || blen != 4u || memcmp(back, payload, 4u) != 0) return 0;",
        "    static const uint8_t guest[] = {",
        hex_c_array(ws["guest"], "        "),
        "    };",
        "    static const uint8_t wire[] = {",
        hex_c_array(ws["wire"], "        "),
        "    };",
        "    uint8_t gbuf[sizeof guest + 64u]; uint8_t wbuf[sizeof wire + 64u];",
        "    uint64_t gw = 0u; uint64_t ww = 0u;",
        f"    if (client.decode_wire(UINT32_C({ws['type_id']}), false, wire, sizeof wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;",
        "    if (gw != sizeof guest || memcmp(gbuf, guest, sizeof guest) != 0) return 0;",
        f"    if (client.encode_wire(UINT32_C({ws['type_id']}), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) return 0;",
        "    if (ww != sizeof wire || memcmp(wbuf, wire, sizeof wire) != 0) return 0;",
        "    uint64_t rw = 0u; uint8_t rb[8] = {0};",
        "    if (client.feedback_submit(guest, sizeof guest, rb, sizeof rb, &rw) == 0u) return 0;",
        "    return 1;",
        "}",
        "@end",
        *opp_decl,
        *opp_impl,
        "#endif",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/objcpp/uwrosv2/{ident}/Robot.hh"] = "\n".join(ohh)


def _emit_rust(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    lines = [
        f"//! Complete {p} Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.",
        "",
        f'pub const EXTENSION_MODULE: &str = "{ext_mod}";',
        f"pub const DEFAULT_VERSION: u32 = {def_ver}u32;",
        f"pub const DEFAULT_PROFILE_ID: u32 = {def_prof}u32;",
        f"pub const HAS_PROFILE: bool = {'true' if has_prof else 'false'};",
        f"pub const HAS_RT: bool = {'true' if has_rt else 'false'};",
        "pub const BIG_ENDIAN_CDR_FLAG: u64 = 1u64 << 32;",
        "pub const RMW_BUFFER_FLAG: u64 = 1u64 << 33;",
        f"pub const WIRE_TYPE_COUNT: usize = {len(wire_types)};",
        f"pub const PROFILE_COUNT: usize = {len(profiles)};",
        f"pub const OFFICIAL_RECORD_COUNT: usize = {pm['official_record_count']};",
        f"pub const OFFICIAL_CONSTANT_COUNT: usize = {pm['official_constant_count']};",
        f"pub const ROUTE_COUNT: usize = {pm['route_count']};",
        f"pub const ROUTE_SAMPLE_COUNT: usize = {pm['route_sample_count']};",
        f"pub const FEEDBACK_ROUTE_COUNT: usize = {pm['feedback_route_count']};",
        f"pub const COMMAND_ROUTE_COUNT: usize = {pm['command_route_count']};",
        f"pub const RT_OP_COUNT: usize = {pm['rt_op_count']};",
        f"pub const NATIVE_METHOD_COUNT: usize = {pm['native_method_count']};",
        "",
        "pub mod profiles {",
        "    //! Pinned driver profile identifiers for this platform.",
    ]
    for cname, pid, _raw, _ver, _ros in profiles:
        lines.append(f"    pub const {cname}: u32 = {pid}u32;")
    lines += [
        "}",
        "",
        "pub mod wire_types {",
        "    //! Pinned ROS / vendor wire type identifiers for this platform.",
    ]
    for cname, tid, _hid, _raw in wire_types:
        lines.append(f"    pub const {cname}: u32 = {tid}u32;")
    lines += [
        "}",
        "",
        "pub mod official_constants {",
        "    //! All official IDL / SDK constants registered for this platform.",
    ]
    for oc in pm["constants"]:
        if oc["kind"] == "str":
            lines.append(f"    pub const {oc['cname']}: &str = {c_string_literal(oc['value'])};")
        else:
            lines.append(f"    pub const {oc['cname']}: i32 = {oc['value']}i32;")
    lines += [
        "}",
        "",
        "const OFFICIAL_RECORD_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in pm["record_chunks"]],
        "];",
        "const ROUTE_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in pm["route_chunks"]],
        "];",
        "const FEEDBACK_ROUTE_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in pm["feedback_route_chunks"]],
        "];",
        "const COMMAND_ROUTE_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in pm["command_route_chunks"]],
        "];",
        "",
        "fn chunk_contains(chunks: &[&str], name: &str) -> bool {",
        "    let nb = name.as_bytes();",
        "    if nb.is_empty() || nb.contains(&b',') { return false; }",
        "    for &chunk in chunks {",
        "        let cb = chunk.as_bytes();",
        "        if cb.len() < nb.len() + 2 { continue; }",
        "        let limit = cb.len() - nb.len() - 1;",
        "        let mut pos = 0usize;",
        "        while pos < limit {",
        "            let Some(rel) = cb[pos..limit].iter().position(|&b| b == b',') else { break; };",
        "            let idx = pos + rel;",
        "            if &cb[idx + 1..idx + 1 + nb.len()] == nb && cb[idx + 1 + nb.len()] == b',' {",
        "                return true;",
        "            }",
        "            pos = idx + 1;",
        "        }",
        "    }",
        "    false",
        "}",
        "",
        "pub fn has_official_record(name: &str) -> bool { chunk_contains(OFFICIAL_RECORD_CHUNKS, name) }",
        "pub fn has_route(endpoint: &str) -> bool { chunk_contains(ROUTE_CHUNKS, endpoint) }",
        "pub fn route_role(endpoint: &str) -> Option<&'static str> {",
        '    if chunk_contains(FEEDBACK_ROUTE_CHUNKS, endpoint) { return Some("feedback"); }',
        '    if chunk_contains(COMMAND_ROUTE_CHUNKS, endpoint) { return Some("command"); }',
        "    None",
        "}",
        "pub fn agp_page_count(total_len: u64, page_cap: u32) -> u64 {",
        "    if total_len == 0 || page_cap == 0 { return 0; }",
        "    let cap = page_cap as u64;",
        "    (total_len - 1) / cap + 1",
        "}",
        "",
        "pub fn rt_op_name(type_id: u32) -> Option<&'static str> {",
    ]
    if pm["rt_ops"]:
        lines.append("    match type_id {")
        seen_rt_r: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_r:
                continue
            seen_rt_r.add(tid)
            lines.append(f"        {tid}u32 => Some({c_string_literal(str(op['op_name']))}),")
        lines += ["        _ => None,", "    }"]
    else:
        lines.append("    let _ = type_id; None")
    lines += [
        "}",
        "",
        "/// AGP\\1 24-byte attachment paging frame: [AGP\\1 | flags_u32 | total_len_u64 | page_offset_u32 | page_len_u32 | payload].",
        "#[derive(Debug, Copy, Clone, PartialEq, Eq)]",
        "pub struct AgpPage<'a> {",
        "    pub flags: u32,",
        "    pub total_len: u64,",
        "    pub page_offset: u32,",
        "    pub page_len: u32,",
        "    pub payload: &'a [u8],",
        "}",
        "",
        "impl<'a> AgpPage<'a> {",
        "    pub const HEADER_LEN: usize = 24;",
        "    pub const MAGIC: [u8; 4] = [0x41, 0x47, 0x50, 0x01];",
        "",
        "    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: &[u8], out: &mut [u8]) -> Option<usize> {",
        "        let plen_u64 = payload.len() as u64;",
        "        if plen_u64 > (u32::MAX as u64) { return None; }",
        "        let end = (page_offset as u64).checked_add(plen_u64)?;",
        "        if end > total_len { return None; }",
        "        let need = 24usize.checked_add(payload.len())?;",
        "        if out.len() < need { return None; }",
        "        out[0..4].copy_from_slice(&Self::MAGIC);",
        "        out[4..8].copy_from_slice(&flags.to_le_bytes());",
        "        out[8..16].copy_from_slice(&total_len.to_le_bytes());",
        "        out[16..20].copy_from_slice(&page_offset.to_le_bytes());",
        "        out[20..24].copy_from_slice(&(payload.len() as u32).to_le_bytes());",
        "        out[24..need].copy_from_slice(payload);",
        "        Some(need)",
        "    }",
        "",
        "    pub fn decode(frame: &'a [u8]) -> Option<Self> {",
        "        if frame.len() < 24 || frame[0..4] != Self::MAGIC { return None; }",
        "        let flags = u32::from_le_bytes(frame[4..8].try_into().ok()?);",
        "        let total_len = u64::from_le_bytes(frame[8..16].try_into().ok()?);",
        "        let page_offset = u32::from_le_bytes(frame[16..20].try_into().ok()?);",
        "        let page_len = u32::from_le_bytes(frame[20..24].try_into().ok()?);",
        "        if 24u64.checked_add(page_len as u64)? != (frame.len() as u64) { return None; }",
        "        if (page_offset as u64).checked_add(page_len as u64)? > total_len { return None; }",
        "        Some(Self { flags, total_len, page_offset, page_len, payload: &frame[24..] })",
        "    }",
        "}",
        "",
        "pub mod raw {",
        f'    //! Raw Wasm host imports for module `{ext_mod}`.',
        f'    #[link(wasm_import_module = "{ext_mod}")]',
        '    extern "C" {',
        "        pub fn version() -> u32;",
    ]
    if has_prof:
        lines.append("        pub fn profile() -> u32;")
    lines += [
        f'        #[link_name = "{dec_fn}"]',
        "        pub fn decode(type_id: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;",
        f'        #[link_name = "{enc_fn}"]',
        "        pub fn encode(type_and_order: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;",
    ]
    if has_rt:
        lines += [
            '        #[link_name = "rt.compute"]',
            "        pub fn rt_compute(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;",
            '        #[link_name = "rt.validate"]',
            "        pub fn rt_validate(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64) -> u32;",
        ]
    lines += [
        '        #[link_name = "feedback.submit"]',
        "        pub fn feedback_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;",
        '        #[link_name = "feedback.take"]',
        "        pub fn feedback_take(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;",
        '        #[link_name = "command.submit"]',
        "        pub fn command_submit(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;",
        '        #[link_name = "command.result"]',
        "        pub fn command_result(cap: u64, memory: u32, req: u64, size: u64, out: u64, cap_out: u64, written: u64) -> u32;",
        "    }",
        "}",
        "",
        "/// Canonical sample wire frame for offline verification.",
        f"pub const SAMPLE_FRAME: [u8; {len(sample)}] = [",
        "    " + ", ".join(f"0x{b:02x}" for b in sample),
        "];",
        "",
        "#[derive(Debug, Copy, Clone, PartialEq)]",
        "pub struct ObservationRecord {",
        f"    wire: [u8; {wire_capacity(record)}],",
        f"    positions: [usize; {len(offsets)}],",
        '    wire_len: usize,',
    ]
    for r in offsets:
        fname = safe_field_name("rust", r["name"])
        lines.append(f"    pub {fname}: {RUST_TYPE[r['field_type']]},")
    lines += [
        "}",
        "",
        "impl ObservationRecord {",
        f"    pub const SAMPLE_LEN: usize = {len(sample)};",
        "",
        "    pub const fn sample() -> Self {",
        "        Self {",
        f"            wire: [0; {wire_capacity(record)}], wire_len: 0, positions: [0; {len(offsets)}],",
    ]
    for r in offsets:
        fname = safe_field_name("rust", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            lit = "true" if v else "false"
        elif ft == "f32":
            lit = f"{float(v)!r}f32"
        elif ft == "f64":
            lit = f"{float(v)!r}f64"
        else:
            lit = f"{int(v)}{RUST_TYPE[ft]}"
        lines.append(f"            {fname}: {lit},")
    lines += [
        "        }",
        "    }",
        "",
        "    pub fn decode(data: &[u8]) -> Option<Self> {",
    ]
    if offsets:
        lines.append(f"        const REQS: [(usize, usize); {len(offsets)}] = [")
        for r in offsets:
            idx_val = (1 * r["step"] + r["base"]) if (r["indexed"] and r["step"] != 1) else (1 if r["indexed"] else 0)
            lines.append(f"            ({r['field_number']}, {idx_val}),")
        lines += [
            "        ];",
            f"        let mut bits = [0u64; {len(offsets)}];",
        f"        let mut positions = [0usize; {len(offsets)}];",
        f"        let mut wire = [0u8; {wire_capacity(record)}];",
            '        wire.get_mut(..data.len())?.copy_from_slice(data);',
            "        if !super::project_batch_obs(data, &REQS, &mut bits, &mut positions) { return None; }",
            "        Some(Self {",
            '            wire, positions, wire_len: data.len(),',
        ]
        for i, r in enumerate(offsets):
            fname = safe_field_name("rust", r["name"])
            ft = r["field_type"]
            if ft == "bool":
                expr = f"bits[{i}] != 0"
            elif ft == "f32":
                expr = f"f32::from_bits(bits[{i}] as u32)"
            elif ft == "f64":
                expr = f"f64::from_bits(bits[{i}])"
            elif ft == "u64":
                expr = f"bits[{i}]"
            else:
                expr = f"bits[{i}] as {RUST_TYPE[ft]}"
            lines.append(f"            {fname}: {expr},")
        lines.append("        })")
    else:
        lines.append("        let _ = data; Some(Self::sample())")
    lines += [
        "    }",
        "",
        "    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {",
        "        let frame = if self.wire_len == 0 { &SAMPLE_FRAME[..] } else { &self.wire[..self.wire_len] };",
        "        out.get_mut(..frame.len())?.copy_from_slice(frame);",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("rust", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        lines.append(f"        let at{i} = if self.wire_len == 0 {{ {r['byte_offset']} }} else {{ self.positions[{i}] }};")
        be = r["big_endian"]
        end_fn = "to_be_bytes" if be else "to_le_bytes"
        if ft == "bool":
            lines.append(f"        out[{boff}] = if self.{fname} {{ 1 }} else {{ 0 }};")
        else:
            lines.append(f"        out[{boff}..{boff} + {fw}].copy_from_slice(&self.{fname}.{end_fn}());")
            if fw > 1 and record.mode in (1, 3):
                cond = "frame.len() != 32 && " if record.mode == 3 else ""
                lines.append(f"        if {cond}frame[1] == 0 {{ out[{boff}..{boff} + {fw}].reverse(); }}")
    lines += [
        "        Some(frame.len())",
        "    }",
        "}",
        "",
        "pub struct DriverEnvelope;",
        "",
        "impl DriverEnvelope {",
        "    pub fn encode_command(sequence: u64, payload: &[u8], out: &mut [u8]) -> Option<usize> {",
        "        let need = 8usize.checked_add(payload.len())?;",
        "        if out.len() < need { return None; }",
        "        out[..8].copy_from_slice(&sequence.to_le_bytes());",
        "        out[8..need].copy_from_slice(payload);",
        "        Some(need)",
        "    }",
        "",
        "    pub fn decode_feedback(frame: &[u8]) -> Option<(u64, &[u8])> {",
        "        if frame.len() < 8 { return None; }",
        "        let seq = u64::from_le_bytes(frame[..8].try_into().ok()?);",
        "        Some((seq, &frame[8..]))",
        "    }",
        "}",
        "",
        "#[derive(Debug, Copy, Clone, PartialEq, Eq)]",
        "pub struct IoResult {",
        "    pub status: u32,",
        "    pub written: usize,",
        "}",
        "",
        "#[derive(Debug, Copy, Clone)]",
        "pub struct RobotClient {",
        "    pub memory_index: u32,",
        "    pub capability: u64,",
        "}",
        "",
        "impl RobotClient {",
        "    pub const fn new(memory_index: u32, capability: u64) -> Self {",
        "        Self { memory_index, capability }",
        "    }",
        "",
        "    pub fn version(&self) -> u32 {",
        "        unsafe { raw::version() }",
        "    }",
        "",
        "    pub fn profile(&self) -> u32 {",
    ]
    if has_prof:
        lines.append("        unsafe { raw::profile() }")
    else:
        lines.append("        0")
    lines.append("    }")
    operations = [("encode_wire", "encode"), ("decode_wire", "decode")]
    if has_rt:
        operations.extend((name, name) for name in ("rt_compute", "rt_validate"))
    for name in ("feedback_submit", "feedback_take", "command_submit", "command_result"):
        operations.append((name, name))
    for method, operation in operations:
        explicit = operation in ("encode", "decode", "rt_compute", "rt_validate")
        parameter = "selector: u64, " if explicit else ""
        first = "selector" if explicit else "self.capability"
        lines += [
            "",
            "    /// Use full addresses in this client's selected module memory.",
            "    ///",
            "    /// # Safety",
            "    /// Keep the ranges live, non-overlapping and synchronized for the call.",
            f"    pub unsafe fn {method}_at(&self, {parameter}src: u64, size: u64, dst: u64, capacity: u64, written: u64) -> u32 {{",
            f"        unsafe {{ raw::{operation}({first}, self.memory_index, src, size, dst, capacity, written) }}",
            "    }",
        ]
    lines += [
        "",
        "    #[inline(always)]",
        "    fn io_addrs(src: &[u8], dst: &mut [u8], dummy: &mut [u8; 1]) -> (u64, u64, u64, u64) {",
        "        let s_ptr = if src.is_empty() { dummy.as_ptr() } else { src.as_ptr() };",
        "        let d_ptr = if dst.is_empty() { dummy.as_mut_ptr() } else { dst.as_mut_ptr() };",
        "        (s_ptr as usize as u64, src.len() as u64, d_ptr as usize as u64, dst.len() as u64)",
        "    }",
        "",
        "    pub fn encode_wire(&self, type_id: u32, big_endian: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
        "        let mut dummy = [0u8; 1];",
        "        let mut written: u64 = 0;",
        "        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);",
        "        let sel = (type_id as u64) | if big_endian { BIG_ENDIAN_CDR_FLAG } else { 0 };",
        "        if self.memory_index != 0 { return Err(22); }",
        "        let st = unsafe { raw::encode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };",
        "        if st == 0 { Ok(written as usize) } else { Err(st) }",
        "    }",
        "",
        "    pub fn decode_wire(&self, type_id: u32, rmw_buffer: bool, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
        "        let mut dummy = [0u8; 1];",
        "        let mut written: u64 = 0;",
        "        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);",
        "        let sel = (type_id as u64) | if rmw_buffer { RMW_BUFFER_FLAG } else { 0 };",
        "        if self.memory_index != 0 { return Err(22); }",
        "        let st = unsafe { raw::decode(sel, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };",
        "        if st == 0 { Ok(written as usize) } else { Err(st) }",
        "    }",
    ]
    if has_rt:
        lines += [
            "",
            "    pub fn rt_compute(&self, selector: u64, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
            "        let mut dummy = [0u8; 1];",
            "        let mut written: u64 = 0;",
            "        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);",
            "        if self.memory_index != 0 { return Err(22); }",
            "        let st = unsafe { raw::rt_compute(selector, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };",
            "        if st == 0 { Ok(written as usize) } else { Err(st) }",
            "    }",
            "",
            "    pub fn rt_validate(&self, selector: u64, src: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
            "        let mut dummy = [0u8; 1];",
            "        let mut written: u64 = 0;",
            "        let (sp, sl, dp, dl) = Self::io_addrs(src, dst, &mut dummy);",
            "        if self.memory_index != 0 { return Err(22); }",
            "        let st = unsafe { raw::rt_validate(selector, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) };",
            "        if st == 0 { Ok(written as usize) } else { Err(st) }",
            "    }",
        ]
    for m in ("feedback_submit", "feedback_take", "command_submit", "command_result"):
        lines += [
            "",
            f"    pub fn {m}_io(&self, req: &[u8], dst: &mut [u8]) -> IoResult {{",
            "        let mut dummy = [0u8; 1];",
            "        let mut written: u64 = 0;",
            "        let (sp, sl, dp, dl) = Self::io_addrs(req, dst, &mut dummy);",
            "        if self.memory_index != 0 { return IoResult { status: 22, written: 0 }; }",
            f"        let st = unsafe {{ raw::{m}(self.capability, self.memory_index, sp, sl, dp, dl, (&mut written as *mut u64) as usize as u64) }};",
            "        IoResult { status: st, written: written as usize }",
            "    }",
            "",
            f"    pub fn {m}(&self, req: &[u8], dst: &mut [u8]) -> Result<usize, u32> {{",
            f"        let r = self.{m}_io(req, dst);",
            "        if r.status == 0 { Ok(r.written) } else { Err(r.status) }",
            "    }",
        ]
    lines += [
        "",
        "    pub fn submit_command_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {",
        "        let mut env = [0u8; 520];",
        "        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };",
        "        self.command_submit_io(&env[..n], dst)",
        "    }",
        "",
        "    pub fn submit_feedback_seq_io(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> IoResult {",
        "        let mut env = [0u8; 520];",
        "        let Some(n) = DriverEnvelope::encode_command(seq, payload, &mut env) else { return IoResult { status: 22, written: 0 }; };",
        "        self.feedback_submit_io(&env[..n], dst)",
        "    }",
        "",
        "    pub fn submit_command_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
        "        let r = self.submit_command_seq_io(seq, payload, dst);",
        "        if r.status == 0 { Ok(r.written) } else { Err(r.status) }",
        "    }",
        "",
        "    pub fn submit_feedback_seq(&self, seq: u64, payload: &[u8], dst: &mut [u8]) -> Result<usize, u32> {",
        "        let r = self.submit_feedback_seq_io(seq, payload, dst);",
        "        if r.status == 0 { Ok(r.written) } else { Err(r.status) }",
        "    }",
        "",
        "    pub fn encode_observation_wire(&self, rec: &ObservationRecord, type_id: u32, big_endian: bool, dst: &mut [u8]) -> Result<usize, u32> {",
        f"        let mut raw = [0u8; {wire_capacity(record)}];",
        "        let n = rec.encode(&mut raw).ok_or(22u32)?;",
        "        self.encode_wire(type_id, big_endian, &raw[..n], dst)",
        "    }",
        "",
        "    pub fn decode_observation(&self, data: &[u8]) -> Option<ObservationRecord> {",
        "        ObservationRecord::decode(data)",
        "    }",
        "",
        "    pub fn encode_observation(&self, rec: &ObservationRecord, out: &mut [u8]) -> Option<usize> {",
        "        rec.encode(out)",
        "    }",
        "}",
        "",
        *emit_rust_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/rust/robot.rs"] = "\n".join(lines)
    if p == "unitree":
        from bindings import rust_header

        base_rs = rust_header(record)
        extra_go2 = "\n".join([
            "",
            "#[derive(Debug, Copy, Clone, PartialEq)]",
            "pub struct LowState {",
            "    pub tick: u32,",
            "    pub first_joint_position: f32,",
            "}",
            "",
            "/// Encode the complete driver.submit envelope for one 16-byte buffer.read.",
            "pub fn encode_read(sequence: u64, deadline_ns: u64) -> [u8; 48] {",
            "    let mut result = [0u8; 48];",
            "    let words = [sequence, deadline_ns, 24, 1, 0, 16];",
            "    for (destination, word) in result.chunks_exact_mut(8).zip(words) {",
            "        destination.copy_from_slice(&word.to_le_bytes());",
            "    }",
            "    result",
            "}",
            "",
            "/// Decode the 40-byte successful driver.result and its finite joint position.",
            "pub fn decode_result(frame: &[u8]) -> Option<LowState> {",
            "    let frame = <&[u8; 40]>::try_from(frame).ok()?;",
            "    let word = |offset: usize| u64::from_le_bytes(frame[offset..offset + 8].try_into().unwrap());",
            "    if word(0) != 0 || word(8) != 24 || word(16) != 16 { return None; }",
            "    let tick = u32::try_from(word(24)).ok()?;",
            "    let position = f32::from_bits(u32::try_from(word(32)).ok()?);",
            "    position.is_finite().then_some(LowState { tick, first_joint_position: position })",
            "}",
            "",
        ])
        out[f"include/u2rosv2/platform/{p}/rust/lib.rs"] = base_rs + extra_go2


def _emit_zig(record, contract: dict, root: Path, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    # Note: on universal_robots, root.zig holds rich dashboard CDR structs (must stay untouched!)
    # and does NOT import observation accessors, so robot.zig embeds standalone bounds-checked reader for all 36 platforms!
    fields_zig = ", ".join(f".{{ .w = {f.width}, .r = {f.repeat}, .k = {f.kind} }}" for f in record.fields)
    z = [
        f"//! Complete {p} Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.",
        "",
        f'pub const extension_module = "{ext_mod}";',
        f"pub const default_version: u32 = {def_ver};",
        f"pub const default_profile_id: u32 = {def_prof};",
        f"pub const has_profile: bool = {'true' if has_prof else 'false'};",
        f"pub const has_rt: bool = {'true' if has_rt else 'false'};",
        "pub const big_endian_cdr_flag: u64 = 1 << 32;",
        "pub const rmw_buffer_flag: u64 = 1 << 33;",
        f"pub const wire_type_count: usize = {len(wire_types)};",
        f"pub const profile_count: usize = {len(profiles)};",
        f"pub const official_record_count: usize = {pm['official_record_count']};",
        f"pub const official_constant_count: usize = {pm['official_constant_count']};",
        f"pub const route_count: usize = {pm['route_count']};",
        f"pub const route_sample_count: usize = {pm['route_sample_count']};",
        f"pub const feedback_route_count: usize = {pm['feedback_route_count']};",
        f"pub const command_route_count: usize = {pm['command_route_count']};",
        f"pub const rt_op_count: usize = {pm['rt_op_count']};",
        f"pub const native_method_count: usize = {pm['native_method_count']};",
        "",
        "pub const profiles = struct {",
    ]
    for cname, pid, _raw, _ver, _ros in profiles:
        z.append(f"    pub const {cname}: u32 = {pid};")
    z += [
        "};",
        "",
        "pub const wire_types = struct {",
    ]
    for cname, tid, _hid, _raw in wire_types:
        z.append(f"    pub const {cname}: u32 = {tid};")
    z += [
        "};",
        "",
        "pub const official_constants = struct {",
    ]
    for oc in pm["constants"]:
        if oc["kind"] == "str":
            z.append(f"    pub const {oc['cname']}: []const u8 = {c_string_literal(oc['value'])};")
        else:
            z.append(f"    pub const {oc['cname']}: i32 = {oc['value']};")
    z += [
        "};",
        "",
        "const official_record_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in pm["record_chunks"]],
        "};",
        "const route_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in pm["route_chunks"]],
        "};",
        "const feedback_route_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in pm["feedback_route_chunks"]],
        "};",
        "const command_route_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in pm["command_route_chunks"]],
        "};",
        "",
        "fn chunkContains(chunks: []const []const u8, name: []const u8) bool {",
        "    if (name.len == 0 or std.mem.indexOfScalar(u8, name, ',') != null) return false;",
        "    for (chunks) |ch| {",
        "        if (ch.len < name.len + 2) continue;",
        "        const limit = ch.len - name.len - 1;",
        "        var pos: usize = 0;",
        "        while (pos < limit) {",
        "            const rel = std.mem.indexOfScalar(u8, ch[pos..limit], ',') orelse break;",
        "            const idx = pos + rel;",
        "            if (std.mem.eql(u8, ch[idx + 1 .. idx + 1 + name.len], name) and ch[idx + 1 + name.len] == ',') return true;",
        "            pos = idx + 1;",
        "        }",
        "    }",
        "    return false;",
        "}",
        "",
        "pub fn hasOfficialRecord(name: []const u8) bool { return chunkContains(&official_record_chunks, name); }",
        "pub fn hasRoute(endpoint: []const u8) bool { return chunkContains(&route_chunks, endpoint); }",
        "pub fn routeRole(endpoint: []const u8) ?[]const u8 {",
        '    if (chunkContains(&feedback_route_chunks, endpoint)) return "feedback";',
        '    if (chunkContains(&command_route_chunks, endpoint)) return "command";',
        "    return null;",
        "}",
        "pub fn agpPageCount(total_len: u64, page_cap: u32) u64 {",
        "    if (total_len == 0 or page_cap == 0) return 0;",
        "    const cap: u64 = @intCast(page_cap);",
        "    return (total_len - 1) / cap + 1;",
        "}",
        "",
        "pub fn rtOpName(type_id: u32) ?[]const u8 {",
    ]
    if pm["rt_ops"]:
        z.append("    return switch (type_id) {")
        seen_rt_z: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_z:
                continue
            seen_rt_z.add(tid)
            z.append(f"        {tid} => {c_string_literal(str(op['op_name']))},")
        z += ["        else => null,", "    };"]
    else:
        z.append("    _ = type_id; return null;")
    z += [
        "}",
        "",
        "pub const AgpPage = struct {",
        "    pub const header_len: usize = 24;",
        "    flags: u32,",
        "    total_len: u64,",
        "    page_offset: u32,",
        "    page_len: u32,",
        "    payload: []const u8,",
        "",
        "    pub fn encode(flags: u32, total_len: u64, page_offset: u32, payload: []const u8, out: []u8) ?usize {",
        "        if (@as(u64, payload.len) > 0xffffffff) return null;",
        "        if (@as(u64, page_offset) + @as(u64, payload.len) > total_len) return null;",
        "        if (@as(u64, out.len) < 24 + @as(u64, payload.len)) return null;",
        "        const need: usize = 24 + payload.len;",
        "        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;",
        "        std.mem.writeInt(u32, out[4..8], flags, .little);",
        "        std.mem.writeInt(u64, out[8..16], total_len, .little);",
        "        std.mem.writeInt(u32, out[16..20], page_offset, .little);",
        "        std.mem.writeInt(u32, out[20..24], @intCast(payload.len), .little);",
        "        if (payload.len > 0) @memcpy(out[24..need], payload);",
        "        return need;",
        "    }",
        "",
        "    pub fn decode(frame: []const u8) ?AgpPage {",
        "        if (frame.len < 24 or frame[0] != 0x41 or frame[1] != 0x47 or frame[2] != 0x50 or frame[3] != 0x01) return null;",
        "        const flags = std.mem.readInt(u32, frame[4..8], .little);",
        "        const total_len = std.mem.readInt(u64, frame[8..16], .little);",
        "        const off = std.mem.readInt(u32, frame[16..20], .little);",
        "        const plen = std.mem.readInt(u32, frame[20..24], .little);",
        "        if (24 + @as(u64, plen) != @as(u64, frame.len)) return null;",
        "        if (@as(u64, off) + @as(u64, plen) > total_len) return null;",
        "        return .{ .flags = flags, .total_len = total_len, .page_offset = off, .page_len = plen, .payload = frame[24..] };",
        "    }",
        "};",
        "",
        "pub const ext = struct {",
        f'    pub extern "{ext_mod}" fn version() u32;',
    ]
    if has_prof:
        z.append(f'    pub extern "{ext_mod}" fn profile() u32;')
    if dec_fn == "cdr.decode":
        z += [
            f'    pub extern "{ext_mod}" fn @"cdr.decode"(u64, u32, u64, u64, u64, u64, u64) u32;',
            f'    pub extern "{ext_mod}" fn @"cdr.encode"(u64, u32, u64, u64, u64, u64, u64) u32;',
            "    pub const decode = @\"cdr.decode\";",
            "    pub const encode = @\"cdr.encode\";",
        ]
    else:
        z += [
            f'    pub extern "{ext_mod}" fn @"wire.decode"(u64, u32, u64, u64, u64, u64, u64) u32;',
            f'    pub extern "{ext_mod}" fn @"wire.encode"(u64, u32, u64, u64, u64, u64, u64) u32;',
            "    pub const decode = @\"wire.decode\";",
            "    pub const encode = @\"wire.encode\";",
        ]
    if has_rt:
        z += [
            f'    pub extern "{ext_mod}" fn @"rt.compute"(u64, u32, u64, u64, u64, u64, u64) u32;',
            f'    pub extern "{ext_mod}" fn @"rt.validate"(u64, u32, u64, u64, u64, u64, u64) u32;',
            "    pub const rtCompute = @\"rt.compute\";",
            "    pub const rtValidate = @\"rt.validate\";",
        ]
    z += [
        f'    pub extern "{ext_mod}" fn @"feedback.submit"(u64, u32, u64, u64, u64, u64, u64) u32;',
        f'    pub extern "{ext_mod}" fn @"feedback.take"(u64, u32, u64, u64, u64, u64, u64) u32;',
        f'    pub extern "{ext_mod}" fn @"command.submit"(u64, u32, u64, u64, u64, u64, u64) u32;',
        f'    pub extern "{ext_mod}" fn @"command.result"(u64, u32, u64, u64, u64, u64, u64) u32;',
        "    pub const feedbackSubmit = @\"feedback.submit\";",
        "    pub const feedbackTake = @\"feedback.take\";",
        "    pub const commandSubmit = @\"command.submit\";",
        "    pub const commandResult = @\"command.result\";",
        "};",
        "",
        "const Field = struct { w: u8, r: i16, k: u8 };",
        f"const layout = [_]Field{{ {fields_zig} }};",
        f"pub const sample_frame = [_]u8{{ {', '.join(f'0x{b:02x}' for b in sample)} }};",
        "",
        "fn word(b: []const u8, w: usize, big_e: bool) u64 {",
        "    const end: std.builtin.Endian = if (big_e) .big else .little;",
        "    return switch (w) {",
        "        1 => b[0],",
        "        2 => std.mem.readInt(u16, b[0..2], end),",
        "        4 => std.mem.readInt(u32, b[0..4], end),",
        "        8 => std.mem.readInt(u64, b[0..8], end),",
        "        else => blk: {",
        "            var res: u64 = 0;",
        "            var i: usize = 0;",
        "            while (i < w) : (i += 1) {",
        "                const byte = b[if (big_e) w - 1 - i else i];",
        "                res |= (@as(u64, byte) << @intCast(8 * i));",
        "            }",
        "            break :blk res;",
        "        },",
        "    };",
        "}",
        "",
        "fn obsValidUtf8(s: []const u8, forbid_nul: bool) bool {",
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
        "fn projectBatch(data: []const u8, fmt: u8, reqs: []const [2]usize, results: []u64, positions: ?[]usize) bool {",
        "    if (results.len < reqs.len) return false;",
        "    const cdr = (fmt == 1) or (fmt == 3 and data.len != 32);",
        "    var big_e = (fmt == 2);",
        "    var prefix: usize = 0;",
        "    var tail: usize = 0;",
        "    if (cdr) {",
        "        if (data.len < 4 or data[0] != 0 or data[1] > 1 or data[2] != 0 or data[3] > 3) return false;",
        "        big_e = (data[1] == 0);",
        "        prefix = 4;",
        "        tail = data[3];",
        "    } else if (fmt == 2) {",
        "        if (data.len < 8 or word(data[0..8], 8, true) != 0x4abec52f17edd11f) return false;",
        "        prefix = 8;",
        "    }",
        "    const body = data[prefix..];",
        "    var off: usize = 0;",
        "    var saved: usize = 0;",
        "    var found_total: usize = 0;",
        "    for (layout, 0..) |f, j| {",
        "        if (f.w != 0 and f.w != 1 and f.w != 2 and f.w != 4 and f.w != 8) return false;",
        "        var count: usize = 0;",
        "        if (f.r > 0) { count = @intCast(f.r); }",
        "        else if (f.r == 0) {",
        "            const pad = if (cdr) (0 -% off) & 3 else 0;",
        "            if (pad > body.len - off) return false;",
        "            off += pad;",
        "            if (4 > body.len - off) return false;",
        "            const cu = word(body[off..off+4], 4, big_e);",
        "            if (cu > 0x7fffffff) return false;",
        "            count = @intCast(cu);",
        "            off += 4;",
        "        } else if (f.r == -1) { count = saved; }",
        "        else {",
        "            if (f.w == 0 or f.r == -32768) return false;",
        "            const stride: usize = @as(usize, @intCast(-1 - @as(i32, f.r))) * f.w;",
        "            if (stride == 0 or (body.len - off) % stride != 0) return false;",
        "            count = (body.len - off) / f.w;",
        "        }",
        "        if (f.w == 0) {",
        "            var s: usize = 0;",
        "            while (s < count) : (s += 1) {",
        "                const pad = if (cdr) (0 -% off) & 3 else 0;",
        "                if (pad > body.len - off) return false;",
        "                off += pad;",
        "                if (4 > body.len - off) return false;",
        "                const slen_u = word(body[off..off+4], 4, big_e);",
        "                off += 4;",
        "                if (slen_u > body.len - off) return false;",
        "                const slen: usize = @intCast(slen_u);",
        "                if (cdr) {",
        "                    if (slen == 0 or body[off + slen - 1] != 0) return false;",
        "                    if (!obsValidUtf8(body[off .. off + slen - 1], true)) return false;",
        "                } else if (!obsValidUtf8(body[off .. off + slen], false)) return false;",
        "                off += slen;",
        "            }",
        "            continue;",
        "        }",
        "        if (count == 0) continue;",
        "        const pad = if (cdr) (0 -% off) & (f.w - 1) else 0;",
        "        if (pad > body.len - off) return false;",
        "        off += pad;",
        "        if (count > (body.len - off) / f.w) return false;",
        "        const elems = body[off .. off + count * f.w];",
        "        off += count * f.w;",
        "        if (f.k == 2) {",
        "            if (f.w != 4) return false;",
        "            const c = word(elems[0..4], 4, big_e);",
        "            if (c > 0x7fffffff) return false;",
        "            saved = @intCast(c);",
        "        } else if (f.k == 1) {",
        "            for (elems) |eb| { if (eb > 1) return false; }",
        "        }",
        "        for (reqs, 0..) |req, q| {",
        "            if (req[0] == j and req[1] < count) {",
        "                results[q] = word(elems[req[1] * f.w .. req[1] * f.w + f.w], f.w, big_e);",
        '                if (positions) |pos| pos[q] = prefix + off - elems.len + req[1] * f.w;',
        "                found_total += 1;",
        "            }",
        "        }",
        "    }",
        "    const left = body.len - off;",
        "    const exp_tail = (0 -% off) & 3;",
        "    if (found_total != reqs.len or left != tail or (tail != 0 and tail != exp_tail)) return false;",
        "    return true;",
        "}",
        "",
        "fn project(data: []const u8, fmt: u8, wanted: usize, index: usize) ?u64 {",
        "    var res = [_]u64{0};",
        "    const reqs = [_][2]usize{.{ wanted, index }};",
        "    if (!projectBatch(data, fmt, &reqs, &res, null)) return null;",
        "    return res[0];",
        "}",
        "",
        "pub const ObservationRecord = struct {",
        f"    wire: [{wire_capacity(record)}]u8 = @splat(0),",
        f"    positions: [{len(offsets)}]usize = @splat(0),",
        '    wire_len: usize = 0,',
    ]
    for r in offsets:
        fname = safe_field_name("zig", r["name"])
        z.append(f"    {fname}: {ZIG_TYPE[r['field_type']]},")
    z += [
        "",
        "    pub fn sample() ObservationRecord {",
        "        return .{",
    ]
    for r in offsets:
        fname = safe_field_name("zig", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        lit = ("true" if v else "false") if ft == "bool" else (repr(float(v)) if ft in ("f32", "f64") else str(int(v)))
        z.append(f"            .{fname} = {lit},")
    z += [
        "        };",
        "    }",
        "",
        "    pub fn decode(data: []const u8) ?ObservationRecord {",
    ]
    if offsets:
        req_items = ", ".join(
            f".{{ {r['field_number']}, {1 * r['step'] + r['base'] if (r['indexed'] and r['step'] != 1) else (1 if r['indexed'] else 0)} }}"
            for r in offsets
        )
        z += [
            f"        const reqs = [_][2]usize{{ {req_items} }};",
            f"        var bits: [{len(offsets)}]u64 = undefined;",
        f"        var positions: [{len(offsets)}]usize = undefined;",
        f"        var wire: [{wire_capacity(record)}]u8 = @splat(0);",
            '        if (data.len > wire.len) return null;',
            '        @memcpy(wire[0..data.len], data);',
            f"        if (!projectBatch(data, {record.mode}, &reqs, &bits, &positions)) return null;",
            "        return .{",
            '            .wire = wire, .positions = positions, .wire_len = data.len,',
        ]
        for i, r in enumerate(offsets):
            fname = safe_field_name("zig", r["name"])
            ft = r["field_type"]
            if ft == "bool":
                z.append(f"            .{fname} = (bits[{i}] != 0),")
            elif ft == "f32":
                z.append(f"            .{fname} = @as(f32, @bitCast(@as(u32, @truncate(bits[{i}])))),")
            elif ft == "f64":
                z.append(f"            .{fname} = @as(f64, @bitCast(bits[{i}])),")
            elif ft in ("u8", "u16", "u32", "u64"):
                z.append(f"            .{fname} = @as({ZIG_TYPE[ft]}, @truncate(bits[{i}])),")
            else:
                ut = "u" + ZIG_TYPE[ft][1:]
                z.append(f"            .{fname} = @as({ZIG_TYPE[ft]}, @bitCast(@as({ut}, @truncate(bits[{i}])))),")
        z.append("        };")
    else:
        z.append("        _ = data; return .{};")
    z += [
        "    }",
        "",
        "    pub fn encode(self: ObservationRecord, out: []u8) ?usize {",
        "        if (self.wire_len > self.wire.len) return null;",
        "        const frame: []const u8 = if (self.wire_len == 0) &sample_frame else self.wire[0..self.wire_len];",
        "        if (out.len < frame.len) return null;",
        "        @memcpy(out[0..frame.len], frame);",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("zig", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        z.append(f"        const at{i}: usize = if (self.wire_len == 0) {r['byte_offset']} else self.positions[{i}];")
        z.append(f"        if (at{i} > frame.len or {r['width']} > frame.len - at{i}) return null;")
        be = r["big_endian"]
        order = ".big" if be else ".little"
        if ft == "bool":
            z.append(f"        out[{boff}] = if (self.{fname}) 1 else 0;")
        elif ft == "f32":
            z.append(f"        std.mem.writeInt(u32, out[{boff}..][0..{fw}], @bitCast(self.{fname}), {order});")
        elif ft == "f64":
            z.append(f"        std.mem.writeInt(u64, out[{boff}..][0..{fw}], @bitCast(self.{fname}), {order});")
        elif ft in ("i8", "u8"):
            expr = f"@bitCast(self.{fname})" if ft == "i8" else f"self.{fname}"
            z.append(f"        out[{boff}] = {expr};")
        else:
            z.append(f"        std.mem.writeInt({ZIG_TYPE[ft]}, out[{boff}..][0..{fw}], self.{fname}, {order});")
        if fw > 1 and record.mode in (1, 3):
            cond = "frame.len != 32 and " if record.mode == 3 else ""
            z.append(f"        if ({cond}frame[1] == 0) std.mem.reverse(u8, out[{boff}..][0..{fw}]);")
    z += [
        "        return frame.len;",
        "    }",
        "};",
        "",
        "const std = @import(\"std\");",
        "",
        "pub const DriverEnvelope = struct {",
        "    pub fn encodeCommand(sequence: u64, payload: []const u8, out: []u8) ?usize {",
        "        if (out.len < 8 or payload.len > out.len - 8) return null;",
        "        std.mem.writeInt(u64, out[0..8], sequence, .little);",
        "        if (payload.len > 0) @memcpy(out[8 .. 8 + payload.len], payload);",
        "        return 8 + payload.len;",
        "    }",
        "",
        "    pub fn decodeFeedback(frame: []const u8) ?struct { seq: u64, payload: []const u8 } {",
        "        if (frame.len < 8) return null;",
        "        const seq = std.mem.readInt(u64, frame[0..8], .little);",
        "        return .{ .seq = seq, .payload = frame[8..] };",
        "    }",
        "};",
        "",
        "pub const IoResult = struct {",
        "    status: u32,",
        "    written: usize,",
        "};",
        "",
        "pub const RobotClient = struct {",
        "    memory_index: u32 = 0,",
        "    capability: u64 = 0,",
        "",
        "    pub fn init(memory_index: u32, capability: u64) RobotClient {",
        "        return .{ .memory_index = memory_index, .capability = capability };",
        "    }",
        "",
        "    pub fn version(_: RobotClient) u32 {",
        "        return ext.version();",
        "    }",
        "",
        "    pub fn profile(_: RobotClient) u32 {",
        "        return ext.profile();" if has_prof else "        return 0;",
        "    }",
        "",
        "    pub fn encodeWire(self: RobotClient, type_id: u32, big_endian: bool, src: []const u8, dst: []u8) !usize {",
        "        var dummy = [_]u8{0};",
        "        var written: u64 = 0;",
        "        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);",
        "        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
        "        const sel: u64 = @as(u64, type_id) | (if (big_endian) big_endian_cdr_flag else 0);",
        "        if (self.memory_index != 0) return error.HostError;",
        "        const st = ext.encode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));",
        "        if (st != 0) return error.HostError;",
        "        return @intCast(written);",
        "    }",
        "",
        "    pub fn decodeWire(self: RobotClient, type_id: u32, rmw_buffer: bool, src: []const u8, dst: []u8) !usize {",
        "        var dummy = [_]u8{0};",
        "        var written: u64 = 0;",
        "        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);",
        "        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
        "        const sel: u64 = @as(u64, type_id) | (if (rmw_buffer) rmw_buffer_flag else 0);",
        "        if (self.memory_index != 0) return error.HostError;",
        "        const st = ext.decode(sel, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));",
        "        if (st != 0) return error.HostError;",
        "        return @intCast(written);",
        "    }",
    ]
    if has_rt:
        z += [
            "",
            "    pub fn rtCompute(self: RobotClient, selector: u64, src: []const u8, dst: []u8) !usize {",
            "        var dummy = [_]u8{0};",
            "        var written: u64 = 0;",
            "        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);",
            "        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
            "        if (self.memory_index != 0) return error.HostError;",
            "        const st = ext.rtCompute(selector, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));",
            "        if (st != 0) return error.HostError;",
            "        return @intCast(written);",
            "    }",
            "",
            "    pub fn rtValidate(self: RobotClient, selector: u64, src: []const u8, dst: []u8) !usize {",
            "        var dummy = [_]u8{0};",
            "        var written: u64 = 0;",
            "        const sp: u64 = @intFromPtr(if (src.len == 0) &dummy[0] else &src[0]);",
            "        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
            "        if (self.memory_index != 0) return error.HostError;",
            "        const st = ext.rtValidate(selector, self.memory_index, sp, src.len, dp, dst.len, @intFromPtr(&written));",
            "        if (st != 0) return error.HostError;",
            "        return @intCast(written);",
            "    }",
        ]
    for zname, extname in (
        ("feedbackSubmit", "feedbackSubmit"),
        ("feedbackTake", "feedbackTake"),
        ("commandSubmit", "commandSubmit"),
        ("commandResult", "commandResult"),
    ):
        z += [
            "",
            f"    pub fn {zname}Io(self: RobotClient, req: []const u8, dst: []u8) IoResult {{",
            "        var dummy = [_]u8{0};",
            "        var written: u64 = 0;",
            "        const sp: u64 = @intFromPtr(if (req.len == 0) &dummy[0] else &req[0]);",
            "        const dp: u64 = @intFromPtr(if (dst.len == 0) &dummy[0] else &dst[0]);",
            "        if (self.memory_index != 0) return .{ .status = 22, .written = 0 };",
            f"        const st = ext.{extname}(self.capability, self.memory_index, sp, req.len, dp, dst.len, @intFromPtr(&written));",
            "        return .{ .status = st, .written = @intCast(written) };",
            "    }",
            "",
            f"    pub fn {zname}(self: RobotClient, req: []const u8, dst: []u8) !usize {{",
            f"        const r = self.{zname}Io(req, dst);",
            "        if (r.status != 0) return error.HostError;",
            "        return r.written;",
            "    }",
        ]
    z += [
        "",
        "    pub fn submitCommandSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {",
        "        var env: [520]u8 = undefined;",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };",
        "        return self.commandSubmitIo(env[0..n], dst);",
        "    }",
        "",
        "    pub fn submitFeedbackSeqIo(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) IoResult {",
        "        var env: [520]u8 = undefined;",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return .{ .status = 22, .written = 0 };",
        "        return self.feedbackSubmitIo(env[0..n], dst);",
        "    }",
        "",
        "    pub fn submitCommandSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {",
        "        var env: [520]u8 = undefined;",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;",
        "        return self.commandSubmit(env[0..n], dst);",
        "    }",
        "",
        "    pub fn submitFeedbackSeq(self: RobotClient, seq: u64, payload: []const u8, dst: []u8) !usize {",
        "        var env: [520]u8 = undefined;",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, &env) orelse return error.InvalidInput;",
        "        return self.feedbackSubmit(env[0..n], dst);",
        "    }",
        "",
        "    pub fn encodeObservationWire(self: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) !usize {",
        f"        var raw: [{wire_capacity(record)}]u8 = undefined;",
        "        const n = rec.encode(&raw) orelse return error.InvalidInput;",
        "        return self.encodeWire(type_id, big_endian, raw[0..n], dst);",
        "    }",
        "",
        "    pub fn decodeObservation(_: RobotClient, data: []const u8) ?ObservationRecord {",
        "        return ObservationRecord.decode(data);",
        "    }",
        "",
        "    pub fn encodeObservation(_: RobotClient, rec: ObservationRecord, out: []u8) ?usize {",
        "        return rec.encode(out);",
        "    }",
        "};",
        "",
        *emit_zig_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/zig/robot.zig"] = "\n".join(z)

    # Preserve universal_robots dashboard root.zig intact; safely ensure marker re-export exists
    ur_root = root / f"include/u2rosv2/platform/{p}/zig/root.zig"
    marker = "// --- WROS PLATFORM EXTENSION & CLIENT RE-EXPORT ---"
    if p == "universal_robots" and ur_root.is_file():
        existing = ur_root.read_text(encoding="utf-8").split(marker)[0].rstrip()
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
        out[f"include/u2rosv2/platform/{p}/zig/root.zig"] = existing + "\n" + add_blk
        out[f"include/u2rosv2/platform/{p}/zig/cdr.zig"] = (
            root / "src/platform/universal_robots/zig_cdr.zig.in"
        ).read_text(encoding="utf-8")
    elif ur_root.is_file():
        existing = ur_root.read_text(encoding="utf-8").split(marker)[0].rstrip()
        add_blk = "\n".join([
            "",
            marker,
            'pub const robot = @import("robot.zig");',
            "pub const extension_module = robot.extension_module;",
            "pub const default_version = robot.default_version;",
            "pub const default_profile_id = robot.default_profile_id;",
            "pub const profiles = robot.profiles;",
            "pub const wire_types = robot.wire_types;",
            "pub const official_constants = robot.official_constants;",
            "pub const wire_type_count = robot.wire_type_count;",
            "pub const profile_count = robot.profile_count;",
            "pub const official_record_count = robot.official_record_count;",
            "pub const official_constant_count = robot.official_constant_count;",
            "pub const route_count = robot.route_count;",
            "pub const feedback_route_count = robot.feedback_route_count;",
            "pub const command_route_count = robot.command_route_count;",
            "pub const rt_op_count = robot.rt_op_count;",
            "pub const native_method_count = robot.native_method_count;",
            "pub const native_group_count = robot.native_group_count;",
            "pub const hasOfficialRecord = robot.hasOfficialRecord;",
            "pub const hasNativeMethod = robot.hasNativeMethod;",
            "pub const hasNativeGroup = robot.hasNativeGroup;",
            "pub const mujoco_submit_bytes = robot.mujoco_submit_bytes;",
            "pub const mujoco_result_bytes = robot.mujoco_result_bytes;",
            "pub const mujoco_status_out_of_range = robot.mujoco_status_out_of_range;",
            "pub const mujoco_nq = robot.mujoco_nq;",
            "pub const mujoco_nv = robot.mujoco_nv;",
            "pub const mujoco_nu = robot.mujoco_nu;",
            "pub const mujoco_direct_steps = robot.mujoco_direct_steps;",
            "pub const mujoco_direct_pos_urad = robot.mujoco_direct_pos_urad;",
            "pub const mujocoAdmitTargetMrad = robot.mujocoAdmitTargetMrad;",
            "pub const mujocoComputePdMilli = robot.mujocoComputePdMilli;",
            "pub const mujocoEncodeDriverSubmit = robot.mujocoEncodeDriverSubmit;",
            "pub const MujocoDriverResult = robot.MujocoDriverResult;",
            "pub const mujocoDecodeDriverResult = robot.mujocoDecodeDriverResult;",
            "pub const hasRoute = robot.hasRoute;",
            "pub const routeRole = robot.routeRole;",
            "pub const agpPageCount = robot.agpPageCount;",
            "pub const rtOpName = robot.rtOpName;",
            "pub const AgpPage = robot.AgpPage;",
            "pub const ObservationRecord = robot.ObservationRecord;",
            "pub const DriverEnvelope = robot.DriverEnvelope;",
            "pub const RobotClient = robot.RobotClient;",
            "",
        ])
        out[f"include/u2rosv2/platform/{p}/zig/root.zig"] = existing + "\n" + add_blk


def _emit_odin(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    lines = [
        "package platform",
        "",
        f'EXTENSION_MODULE :: "{ext_mod}"',
        f"DEFAULT_VERSION :: u32({def_ver})",
        f"DEFAULT_PROFILE_ID :: u32({def_prof})",
        f"HAS_PROFILE :: {'true' if has_prof else 'false'}",
        f"HAS_RT :: {'true' if has_rt else 'false'}",
        "BIG_ENDIAN_CDR_FLAG :: u64(1) << 32",
        "RMW_BUFFER_FLAG :: u64(1) << 33",
        f"WIRE_TYPE_COUNT :: {len(wire_types)}",
        f"PROFILE_COUNT :: {len(profiles)}",
        f"OFFICIAL_RECORD_COUNT :: {pm['official_record_count']}",
        f"OFFICIAL_CONSTANT_COUNT :: {pm['official_constant_count']}",
        f"ROUTE_COUNT :: {pm['route_count']}",
        f"ROUTE_SAMPLE_COUNT :: {pm['route_sample_count']}",
        f"FEEDBACK_ROUTE_COUNT :: {pm['feedback_route_count']}",
        f"COMMAND_ROUTE_COUNT :: {pm['command_route_count']}",
        f"RT_OP_COUNT :: {pm['rt_op_count']}",
        f"NATIVE_METHOD_COUNT :: {pm['native_method_count']}",
        "",
    ]
    used_odin = {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR_FLAG", "RMW_BUFFER_FLAG",
        "WIRE_TYPE_COUNT", "PROFILE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        used_odin.add(cname)
        lines.append(f"{cname} :: u32({pid})")
    for cname, tid, _hid, _raw in wire_types:
        used_odin.add(cname)
        lines.append(f"{cname} :: u32({tid})")
    for oc in pm["constants"]:
        oname = dedupe_name(oc["cname"], used_odin)
        if oc["kind"] == "str":
            lines.append(f"{oname} :: {c_string_literal(oc['value'])}")
        else:
            lines.append(f"{oname} :: i32({oc['value']})")

    lines += [
        "",
        "record_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(pm["record_chunks"])],
        "    }",
        '    return ""',
        "}",
        "route_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(pm["route_chunks"])],
        "    }",
        '    return ""',
        "}",
        "feedback_route_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(pm["feedback_route_chunks"])],
        "    }",
        '    return ""',
        "}",
        "command_route_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(pm["command_route_chunks"])],
        "    }",
        '    return ""',
        "}",
        f"RECORD_CHUNK_COUNT :: {len(pm['record_chunks'])}",
        f"ROUTE_CHUNK_COUNT :: {len(pm['route_chunks'])}",
        f"FEEDBACK_ROUTE_CHUNK_COUNT :: {len(pm['feedback_route_chunks'])}",
        f"COMMAND_ROUTE_CHUNK_COUNT :: {len(pm['command_route_chunks'])}",
        "",
        "chunk_contains :: proc(nchunks: int, getter: proc(int) -> string, name: string) -> bool {",
        "    nlen := len(name)",
        "    if nlen == 0 do return false",
        "    for k := 0; k < nlen; k += 1 { if name[k] == ',' do return false }",
        "    for c := 0; c < nchunks; c += 1 {",
        "        ch := getter(c)",
        "        if len(ch) < nlen + 2 do continue",
        "        limit := len(ch) - nlen - 1",
        "        for pos := 0; pos < limit; pos += 1 {",
        "            if ch[pos] == ',' && ch[pos + 1 + nlen] == ',' && ch[pos + 1 : pos + 1 + nlen] == name { return true }",
        "        }",
        "    }",
        "    return false",
        "}",
        "",
        "has_official_record :: proc(name: string) -> bool { return chunk_contains(RECORD_CHUNK_COUNT, record_chunk, name) }",
        "has_route :: proc(endpoint: string) -> bool { return chunk_contains(ROUTE_CHUNK_COUNT, route_chunk, endpoint) }",
        'route_role :: proc(endpoint: string) -> string { if chunk_contains(FEEDBACK_ROUTE_CHUNK_COUNT, feedback_route_chunk, endpoint) do return "feedback"; if chunk_contains(COMMAND_ROUTE_CHUNK_COUNT, command_route_chunk, endpoint) do return "command"; return "" }',
        "agp_page_count :: proc(total_len: u64, page_cap: u32) -> u64 { if total_len == 0 || page_cap == 0 do return 0; c := u64(page_cap); return (total_len - 1) / c + 1 }",
        "",
        "rt_op_name :: proc(type_id: u32) -> (string, bool) {",
    ]
    if pm["rt_ops"]:
        lines.append("    switch type_id {")
        seen_rt_od: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_od:
                continue
            seen_rt_od.add(tid)
            lines.append(f"    case {tid}: return {c_string_literal(str(op['op_name']))}, true")
        lines += ["    }", '    return "", false']
    else:
        lines.append('    return "", false')
    lines += [
        "}",
        "",
        "AgpPage :: struct {",
        "    flags: u32,",
        "    total_len: u64,",
        "    page_offset: u32,",
        "    page_len: u32,",
        "    payload: []u8,",
        "}",
        "",
        "agp_encode_page :: proc(flags: u32, total_len: u64, page_offset: u32, payload: []u8, out: []u8) -> (int, bool) {",
        "    if u64(len(payload)) > 0xffffffff do return 0, false",
        "    if u64(page_offset) + u64(len(payload)) > total_len do return 0, false",
        "    if u64(len(out)) < 24 + u64(len(payload)) do return 0, false",
        "    out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01",
        "    for i := 0; i < 4; i += 1 do out[4 + i] = u8((flags >> uint(8 * i)) & 0xff)",
        "    for i := 0; i < 8; i += 1 do out[8 + i] = u8((total_len >> uint(8 * i)) & 0xff)",
        "    for i := 0; i < 4; i += 1 do out[16 + i] = u8((page_offset >> uint(8 * i)) & 0xff)",
        "    plen := u32(len(payload))",
        "    for i := 0; i < 4; i += 1 do out[20 + i] = u8((plen >> uint(8 * i)) & 0xff)",
        "    for i := 0; i < len(payload); i += 1 do out[24 + i] = payload[i]",
        "    return 24 + len(payload), true",
        "}",
        "",
        "agp_decode_page :: proc(frame: []u8) -> (AgpPage, bool) {",
        "    res: AgpPage",
        "    if len(frame) < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 do return res, false",
        "    flags: u32 = 0; total_len: u64 = 0; off: u32 = 0; plen: u32 = 0",
        "    for i := 0; i < 4; i += 1 do flags |= u32(frame[4 + i]) << uint(8 * i)",
        "    for i := 0; i < 8; i += 1 do total_len |= u64(frame[8 + i]) << uint(8 * i)",
        "    for i := 0; i < 4; i += 1 do off |= u32(frame[16 + i]) << uint(8 * i)",
        "    for i := 0; i < 4; i += 1 do plen |= u32(frame[20 + i]) << uint(8 * i)",
        "    if 24 + u64(plen) != u64(len(frame)) do return res, false",
        "    if u64(off) + u64(plen) > total_len do return res, false",
        "    res = AgpPage{ flags = flags, total_len = total_len, page_offset = off, page_len = plen, payload = frame[24:] }",
        "    return res, true",
        "}",
    ]
    lines += [
        "",
        f'foreign import plat_ext "{ext_mod}"',
        "foreign plat_ext {",
        '    @(link_name="version")',
        '    host_version :: proc "c" () -> u32 ---',
    ]
    if has_prof:
        lines += [
            '    @(link_name="profile")',
            '    host_profile :: proc "c" () -> u32 ---',
        ]
    lines += [
        f'    @(link_name="{enc_fn}")',
        '    host_encode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        f'    @(link_name="{dec_fn}")',
        '    host_decode :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        '    @(link_name="feedback.submit")',
        '    host_feedback_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        '    @(link_name="feedback.take")',
        '    host_feedback_take :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        '    @(link_name="command.submit")',
        '    host_command_submit :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        '    @(link_name="command.result")',
        '    host_command_result :: proc "c" (cap: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
    ]
    if has_rt:
        lines += [
            '    @(link_name="rt.compute")',
            '    host_rt_compute :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
            '    @(link_name="rt.validate")',
            '    host_rt_validate :: proc "c" (selector: u64, memory: u32, src: u64, src_len: u64, dst: u64, dst_cap: u64, written: u64) -> u32 ---',
        ]
    lines += [
        "}",
        "",
        "ObservationRecord :: struct {",
        f"    wire: [{wire_capacity(record)}]u8,",
        f"    positions: [{len(offsets)}]int,",
        '    wire_len: int,',
    ]
    for r in offsets:
        fname = safe_field_name("odin", r["name"])
        lines.append(f"    {fname}: {ODIN_TYPE[r['field_type']]},")
    lines += [
        "}",
        "",
        "observation_sample :: proc() -> ObservationRecord {",
        "    return ObservationRecord{",
    ]
    for r in offsets:
        fname = safe_field_name("odin", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        lit = ("true" if v else "false") if ft == "bool" else (repr(float(v)) if ft in ("f32", "f64") else str(int(v)))
        lines.append(f"        {fname} = {lit},")
    lines += [
        "    }",
        "}",
        "",
        "observation_decode :: proc(data: []u8) -> (ObservationRecord, bool) {",
        "    rec: ObservationRecord",
        '    if len(data) > len(rec.wire) do return rec, false',
        '    rec.wire_len = copy(rec.wire[:], data)',
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("odin", r["name"])
        idx = ", 1" if r["indexed"] else ""
        lines += [
            f"    v_{r['name']}, ok_{r['name']} := read_{r['name']}(data{idx}, &rec.positions[{i}])",
            f"    if !ok_{r['name']} do return rec, false",
            f"    rec.{fname} = v_{r['name']}",
        ]
    lines += [
        "    return rec, true",
        "}",
        "",
        "observation_encode :: proc(rec: ObservationRecord, out: []u8) -> (int, bool) {",
        "    size := rec.wire_len if rec.wire_len != 0 else len(SAMPLE_FRAME)",
        "    if size < 0 || size > len(rec.wire) || len(out) < size do return 0, false",
        "    for i in 0..<size do out[i] = rec.wire[i] if rec.wire_len != 0 else SAMPLE_FRAME[i]",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("odin", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        lines.append(f"    at{i} := rec.positions[{i}] if rec.wire_len != 0 else {r['byte_offset']}")
        lines.append(f"    if at{i} < 0 || at{i} > size - {r['width']} do return 0, false")
        be = r["big_endian"]
        if ft == "bool":
            lines.append(f"    out[{boff}] = 1 if rec.{fname} else 0")
        elif fw == 1:
            lines.append(f"    out[{boff}] = u8(rec.{fname})")
        else:
            if ft == "f32":
                lines.append(f"    b_{fname} := transmute(u32)rec.{fname}")
                src_e = f"u64(b_{fname})"
            elif ft == "f64":
                lines.append(f"    b_{fname} := transmute(u64)rec.{fname}")
                src_e = f"b_{fname}"
            else:
                src_e = f"u64(rec.{fname})"
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                lines.append(f"    out[{boff} + {k}] = u8(({src_e} >> uint({sh})) & 0xff)")
            if record.mode in (1, 3):
                cond = "size != 32 && " if record.mode == 3 else ""
                lines.append(f"    if {cond}out[1] == 0 {{")
                lines.append(f"        for k in 0..<{fw // 2} {{")
                lines.append(f"            out[{boff}+k], out[{boff}+{fw-1}-k] = out[{boff}+{fw-1}-k], out[{boff}+k]")
                lines += ["        }", "    }"]
    lines += [
        "    return size, true",
        "}",
        "",
        "driver_encode_command :: proc(sequence: u64, payload: []u8, out: []u8) -> (int, bool) {",
        "    if len(out) < 8 || len(payload) > len(out) - 8 do return 0, false",
        "    for i := 0; i < 8; i += 1 do out[i] = u8((sequence >> uint(8 * i)) & 0xff)",
        "    for i := 0; i < len(payload); i += 1 do out[8 + i] = payload[i]",
        "    return 8 + len(payload), true",
        "}",
        "",
        "driver_decode_feedback :: proc(frame: []u8) -> (u64, []u8, bool) {",
        "    if len(frame) < 8 do return 0, frame[:0], false",
        "    seq: u64 = 0",
        "    for i := 0; i < 8; i += 1 do seq |= u64(frame[i]) << uint(8 * i)",
        "    return seq, frame[8:], true",
        "}",
        "",
        "RobotClient :: struct {",
        "    memory_index: u32,",
        "    capability: u64,",
        "}",
        "",
        "client_init :: proc(memory_index: u32 = 0, capability: u64 = 0) -> RobotClient {",
        "    return RobotClient{ memory_index = memory_index, capability = capability }",
        "}",
        "",
        "client_version :: proc(c: RobotClient) -> u32 {",
        "    return host_version()",
        "}",
        "",
        "client_profile :: proc(c: RobotClient) -> u32 {",
        "    return host_profile()" if has_prof else "    return 0",
        "}",
        "",
        "client_encode_wire :: proc(c: RobotClient, type_id: u32, big_endian: bool, src: []u8, dst: []u8) -> (int, u32) {",
        "    dummy := [1]u8{0}",
        "    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))",
        "    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))",
        "    written: u64 = 0",
        "    sel := u64(type_id) | (BIG_ENDIAN_CDR_FLAG if big_endian else u64(0))",
        "    if c.memory_index != 0 do return 0, 22",
        "    st := host_encode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))",
        "    return int(written), st",
        "}",
        "",
        "client_decode_wire :: proc(c: RobotClient, type_id: u32, rmw_buffer: bool, src: []u8, dst: []u8) -> (int, u32) {",
        "    dummy := [1]u8{0}",
        "    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))",
        "    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))",
        "    written: u64 = 0",
        "    sel := u64(type_id) | (RMW_BUFFER_FLAG if rmw_buffer else u64(0))",
        "    if c.memory_index != 0 do return 0, 22",
        "    st := host_decode(sel, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))",
        "    return int(written), st",
        "}",
    ]
    if has_rt:
        lines += [
            "",
            "client_rt_compute :: proc(c: RobotClient, selector: u64, src: []u8, dst: []u8) -> (int, u32) {",
            "    dummy := [1]u8{0}",
            "    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))",
            "    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))",
            "    written: u64 = 0",
            "    if c.memory_index != 0 do return 0, 22",
            "    st := host_rt_compute(selector, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))",
            "    return int(written), st",
            "}",
            "",
            "client_rt_validate :: proc(c: RobotClient, selector: u64, src: []u8, dst: []u8) -> (int, u32) {",
            "    dummy := [1]u8{0}",
            "    sp := u64(uintptr(&src[0])) if len(src) > 0 else u64(uintptr(&dummy[0]))",
            "    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))",
            "    written: u64 = 0",
            "    if c.memory_index != 0 do return 0, 22",
            "    st := host_rt_validate(selector, c.memory_index, sp, u64(len(src)), dp, u64(len(dst)), u64(uintptr(&written)))",
            "    return int(written), st",
            "}",
        ]
    for m in ("feedback_submit", "feedback_take", "command_submit", "command_result"):
        lines += [
            "",
            f"client_{m} :: proc(c: RobotClient, req: []u8, dst: []u8) -> (int, u32) {{",
            "    dummy := [1]u8{0}",
            "    sp := u64(uintptr(&req[0])) if len(req) > 0 else u64(uintptr(&dummy[0]))",
            "    dp := u64(uintptr(&dst[0])) if len(dst) > 0 else u64(uintptr(&dummy[0]))",
            "    written: u64 = 0",
            "    if c.memory_index != 0 do return 0, 22",
            f"    st := host_{m}(c.capability, c.memory_index, sp, u64(len(req)), dp, u64(len(dst)), u64(uintptr(&written)))",
            "    return int(written), st",
            "}",
        ]
    lines += [
        "",
        "client_submit_command_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {",
        "    env: [520]u8",
        "    n, ok := driver_encode_command(seq, payload, env[:])",
        "    if !ok do return 0, 22",
        "    return client_command_submit(c, env[:n], dst)",
        "}",
        "",
        "client_submit_feedback_seq :: proc(c: RobotClient, seq: u64, payload: []u8, dst: []u8) -> (int, u32) {",
        "    env: [520]u8",
        "    n, ok := driver_encode_command(seq, payload, env[:])",
        "    if !ok do return 0, 22",
        "    return client_feedback_submit(c, env[:n], dst)",
        "}",
        "",
        "client_encode_observation_wire :: proc(c: RobotClient, rec: ObservationRecord, type_id: u32, big_endian: bool, dst: []u8) -> (int, u32) {",
        f"    raw: [{wire_capacity(record)}]u8",
        "    n, ok := observation_encode(rec, raw[:])",
        "    if !ok do return 0, 22",
        "    return client_encode_wire(c, type_id, big_endian, raw[:n], dst)",
        "}",
        "",
        *emit_odin_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/odin/robot.odin"] = "\n".join(lines)


def _emit_d_and_nim(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    # D C bridge + robot.d
    d_c = [
        f"#include <uwrosv2/{ident}/robot.h>",
        f"uint32_t uwrosv2_d_plat_{ident}_version(void) {{ return uwrosv2_{ident}_client_version(); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_profile(void) {{ return uwrosv2_{ident}_client_profile(); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_encode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) {{ return u2ros_{ident}_encode(sel, mem, src, sz, dst, cap, wr); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_decode(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) {{ return u2ros_{ident}_decode(sel, mem, src, sz, dst, cap, wr); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_feedback_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) {{ return u2ros_{ident}_feedback_submit(cap, mem, req, sz, dst, cap_out, wr); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_feedback_take(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) {{ return u2ros_{ident}_feedback_take(cap, mem, req, sz, dst, cap_out, wr); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_command_submit(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) {{ return u2ros_{ident}_command_submit(cap, mem, req, sz, dst, cap_out, wr); }}",
        f"uint32_t uwrosv2_d_plat_{ident}_command_result(uint64_t cap, uint32_t mem, uint64_t req, uint64_t sz, uint64_t dst, uint64_t cap_out, uint64_t wr) {{ return u2ros_{ident}_command_result(cap, mem, req, sz, dst, cap_out, wr); }}",
    ]
    if has_rt:
        d_c += [
            f"uint32_t uwrosv2_d_plat_{ident}_rt_compute(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) {{ return u2ros_{ident}_rt_compute(sel, mem, src, sz, dst, cap, wr); }}",
            f"uint32_t uwrosv2_d_plat_{ident}_rt_validate(uint64_t sel, uint32_t mem, uint64_t src, uint64_t sz, uint64_t dst, uint64_t cap, uint64_t wr) {{ return u2ros_{ident}_rt_validate(sel, mem, src, sz, dst, cap, wr); }}",
        ]
    out[f"include/u2rosv2/platform/{p}/d/wros_platform_imports.c"] = "\n".join(d_c) + "\n"

    d_mod = [
        f"module uwrosv2.{ident}.robot;",
        f"public import uwrosv2.{ident}.observation;",
        "",
        f'enum string EXTENSION_MODULE = "{ext_mod}";',
        f"enum uint DEFAULT_VERSION = {def_ver}u;",
        f"enum uint DEFAULT_PROFILE_ID = {def_prof}u;",
        f"enum bool HAS_PROFILE = {'true' if has_prof else 'false'};",
        f"enum bool HAS_RT = {'true' if has_rt else 'false'};",
        "enum ulong BIG_ENDIAN_CDR_FLAG = 1UL << 32;",
        "enum ulong RMW_BUFFER_FLAG = 1UL << 33;",
        f"enum size_t WIRE_TYPE_COUNT = {len(wire_types)};",
        f"enum size_t PROFILE_COUNT = {len(profiles)};",
        f"enum size_t OFFICIAL_RECORD_COUNT = {pm['official_record_count']};",
        f"enum size_t OFFICIAL_CONSTANT_COUNT = {pm['official_constant_count']};",
        f"enum size_t ROUTE_COUNT = {pm['route_count']};",
        f"enum size_t ROUTE_SAMPLE_COUNT = {pm['route_sample_count']};",
        f"enum size_t FEEDBACK_ROUTE_COUNT = {pm['feedback_route_count']};",
        f"enum size_t COMMAND_ROUTE_COUNT = {pm['command_route_count']};",
        f"enum size_t RT_OP_COUNT = {pm['rt_op_count']};",
        f"enum size_t NATIVE_METHOD_COUNT = {pm['native_method_count']};",
    ]
    used_d = {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR_FLAG", "RMW_BUFFER_FLAG",
        "WIRE_TYPE_COUNT", "PROFILE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        used_d.add(cname)
        d_mod.append(f"enum uint {cname} = {pid}u;")
    for cname, tid, _hid, _raw in wire_types:
        used_d.add(cname)
        d_mod.append(f"enum uint {cname} = {tid}u;")
    for oc in pm["constants"]:
        dname = dedupe_name(oc["cname"], used_d)
        if oc["kind"] == "str":
            d_mod.append(f"enum string {dname} = {c_string_literal(oc['value'])};")
        else:
            d_mod.append(f"enum int {dname} = {oc['value']};")
    d_rec_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["record_chunks"])
    d_rt_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["route_chunks"])
    d_mod += [
        "",
        "@nogc nothrow bool wrosChunkContains(scope const(string)[] chunks, scope const(char)[] name) {",
        "    if (name.length == 0) return false;",
        "    foreach (k; 0 .. name.length) if (name[k] == ',') return false;",
        "    foreach (c; 0 .. chunks.length) {",
        "        auto ch = chunks[c];",
        "        if (ch.length < name.length + 2) continue;",
        "        foreach (pos; 0 .. ch.length - name.length - 1) {",
        "            if (ch[pos] == ',' && ch[pos + 1 + name.length] == ',' && ch[pos + 1 .. pos + 1 + name.length] == name) return true;",
        "        }",
        "    }",
        "    return false;",
        "}",
        "@nogc nothrow bool hasOfficialRecord(scope const(char)[] name) {",
        f"    static immutable string[{len(pm['record_chunks'])}] chunks = [",
        f"        {d_rec_lits}",
        "    ];",
        "    return wrosChunkContains(chunks[], name);",
        "}",
    ]
    d_fb_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["feedback_route_chunks"])
    d_cmd_lits = ",\n        ".join(c_string_literal(ch) for ch in pm["command_route_chunks"])
    d_mod += [
        "@nogc nothrow bool hasRoute(scope const(char)[] endpoint) {",
        f"    static immutable string[{len(pm['route_chunks'])}] chunks = [",
        f"        {d_rt_lits}",
        "    ];",
        "    return wrosChunkContains(chunks[], endpoint);",
        "}",
        "@nogc nothrow string routeRole(scope const(char)[] endpoint) {",
        f"    static immutable string[{len(pm['feedback_route_chunks'])}] fb = [",
        f"        {d_fb_lits}",
        "    ];",
        f"    static immutable string[{len(pm['command_route_chunks'])}] cmd = [",
        f"        {d_cmd_lits}",
        "    ];",
        '    if (wrosChunkContains(fb[], endpoint)) return "feedback";',
        '    if (wrosChunkContains(cmd[], endpoint)) return "command";',
        '    return "";',
        "}",
        "@nogc nothrow ulong agpPageCount(ulong totalLen, uint pageCap) {",
        "    if (totalLen == 0 || pageCap == 0) return 0;",
        "    ulong c = cast(ulong)pageCap;",
        "    return (totalLen - 1) / c + 1;",
        "}",
        "@nogc nothrow string rtOpName(uint typeId) {",
    ]
    if pm["rt_ops"]:
        d_mod.append("    switch (typeId) {")
        seen_rt_d: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_d:
                continue
            seen_rt_d.add(tid)
            d_mod.append(f"        case {tid}u: return {c_string_literal(str(op['op_name']))};")
        d_mod += ['        default: return "";', "    }"]
    else:
        d_mod.append('    return "";')
    d_mod += [
        "}",
        "",
        "struct AgpPage {",
        "    uint flags;",
        "    ulong totalLen;",
        "    uint pageOffset;",
        "    uint pageLen;",
        "    const(ubyte)[] payload;",
        "    @nogc nothrow static size_t encode(uint flags, ulong totalLen, uint pageOffset, scope const(ubyte)[] payload, scope ubyte[] outBuf) {",
        "        if (cast(ulong)payload.length > 0xffffffffUL) return 0;",
        "        if (cast(ulong)pageOffset + cast(ulong)payload.length > totalLen) return 0;",
        "        if (cast(ulong)outBuf.length < 24UL + cast(ulong)payload.length) return 0;",
        "        size_t need = 24 + payload.length;",
        "        outBuf[0] = 0x41; outBuf[1] = 0x47; outBuf[2] = 0x50; outBuf[3] = 0x01;",
        "        foreach (i; 0 .. 4) outBuf[4 + i] = cast(ubyte)((flags >> (8 * i)) & 0xffu);",
        "        foreach (i; 0 .. 8) outBuf[8 + i] = cast(ubyte)((totalLen >> (8 * i)) & 0xffUL);",
        "        foreach (i; 0 .. 4) outBuf[16 + i] = cast(ubyte)((pageOffset >> (8 * i)) & 0xffu);",
        "        uint plen = cast(uint)payload.length;",
        "        foreach (i; 0 .. 4) outBuf[20 + i] = cast(ubyte)((plen >> (8 * i)) & 0xffu);",
        "        if (payload.length) outBuf[24 .. need] = payload[];",
        "        return need;",
        "    }",
        "    @nogc nothrow static bool decode(scope const(ubyte)[] frame, out AgpPage res) {",
        "        res = AgpPage.init;",
        "        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return false;",
        "        uint flags = 0, off = 0, plen = 0; ulong tlen = 0;",
        "        foreach (i; 0 .. 4) flags |= cast(uint)frame[4 + i] << (8 * i);",
        "        foreach (i; 0 .. 8) tlen |= cast(ulong)frame[8 + i] << (8 * i);",
        "        foreach (i; 0 .. 4) off |= cast(uint)frame[16 + i] << (8 * i);",
        "        foreach (i; 0 .. 4) plen |= cast(uint)frame[20 + i] << (8 * i);",
        "        if (24UL + cast(ulong)plen != cast(ulong)frame.length) return false;",
        "        if (cast(ulong)off + cast(ulong)plen > tlen) return false;",
        "        res.flags = flags; res.totalLen = tlen; res.pageOffset = off; res.pageLen = plen; res.payload = frame[24 .. $];",
        "        return true;",
        "    }",
        "}",
    ]

    d_mod += [
        "",
        'extern(C) @nogc nothrow {',
        f"    uint uwrosv2_d_plat_{ident}_version();",
        f"    uint uwrosv2_d_plat_{ident}_profile();",
        f"    uint uwrosv2_d_plat_{ident}_encode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);",
        f"    uint uwrosv2_d_plat_{ident}_decode(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);",
        f"    uint uwrosv2_d_plat_{ident}_feedback_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);",
        f"    uint uwrosv2_d_plat_{ident}_feedback_take(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);",
        f"    uint uwrosv2_d_plat_{ident}_command_submit(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);",
        f"    uint uwrosv2_d_plat_{ident}_command_result(ulong cap, uint mem, ulong req, ulong sz, ulong dst, ulong capOut, ulong wr);",
    ]
    if has_rt:
        d_mod += [
            f"    uint uwrosv2_d_plat_{ident}_rt_compute(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);",
            f"    uint uwrosv2_d_plat_{ident}_rt_validate(ulong sel, uint mem, ulong src, ulong sz, ulong dst, ulong cap, ulong wr);",
        ]
    d_mod += [
        "}",
        "",
        "struct ObservationRecord {",
        f"    private ubyte[{wire_capacity(record)}] wire;",
        f"    private size_t[{len(offsets)}] positions;",
        '    private size_t wireSize;',
    ]
    for r in offsets:
        fname = safe_field_name("d", r["name"])
        d_mod.append(f"    {D_TYPE[r['field_type']]} {fname};")
    d_mod += [
        "    @nogc nothrow static ObservationRecord sample() {",
        "        ObservationRecord rec;",
    ]
    for r in offsets:
        fname = safe_field_name("d", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        lit = ("true" if v else "false") if ft == "bool" else (f"{v!r}f" if ft == "f32" else f"{float(v)!r}" if ft == "f64" else (f"{int(v)}UL" if ft == "u64" else f"{int(v)}L" if ft == "i64" else str(int(v))))
        d_mod.append(f"        rec.{fname} = {lit};")
    d_mod += [
        "        return rec;",
        "    }",
        "    @nogc nothrow static bool decode(scope const(ubyte)[] data, out ObservationRecord rec) {",
        "        rec = ObservationRecord.init;",
        '        if (data.length > rec.wire.length) return false;',
        '        rec.wire[0 .. data.length] = data[];',
        '        rec.wireSize = data.length;',
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("d", r["name"])
        idx = ", 1" if r["indexed"] else ""
        d_mod.append(f"        if (!read_{r['name']}(data{idx}, rec.{fname}, &rec.positions[{i}])) return false;")
    d_mod += [
        "        return true;",
        "    }",
        "    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {",
        "        auto frame = wireSize ? wire[0 .. wireSize] : SAMPLE_FRAME[];",
        "        if (outBuf.length < frame.length) return 0;",
        "        outBuf[0 .. frame.length] = frame;",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("d", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        d_mod.append(f"        size_t at{i} = wireSize ? positions[{i}] : {r['byte_offset']};")
        be = r["big_endian"]
        if ft == "bool":
            d_mod.append(f"        outBuf[{boff}] = {fname} ? cast(ubyte)1 : cast(ubyte)0;")
        elif fw == 1:
            d_mod.append(f"        outBuf[{boff}] = cast(ubyte){fname};")
        else:
            d_mod.append("        {")
            if ft == "f32":
                d_mod.append(f"            union U32F {{ float f; uint u; }} U32F cv; cv.f = {fname}; ulong rawB = cv.u;")
            elif ft == "f64":
                d_mod.append(f"            union U64D {{ double d; ulong u; }} U64D cv; cv.d = {fname}; ulong rawB = cv.u;")
            else:
                d_mod.append(f"            ulong rawB = cast(ulong){fname};")
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                d_mod.append(f"            outBuf[{boff} + {k}] = cast(ubyte)((rawB >> {sh}) & 0xffUL);")
            d_mod.append("        }")
            if record.mode in (1, 3):
                cond = "frame.length != 32 && " if record.mode == 3 else ""
                d_mod.append(f"        if ({cond}frame[1] == 0) foreach (k; 0 .. {fw // 2}) {{")
                d_mod.append(f"            auto t = outBuf[{boff}+k]; outBuf[{boff}+k] = outBuf[{boff}+{fw-1}-k]; outBuf[{boff}+{fw-1}-k] = t;")
                d_mod.append("        }")
    d_mod += [
        "        return frame.length;",
        "    }",
        "}",
        "",
        "struct DriverEnvelope {",
        "    @nogc nothrow static size_t encodeCommand(ulong sequence, scope const(ubyte)[] payload, scope ubyte[] outBuf) {",
        "        if (outBuf.length < 8 || payload.length > outBuf.length - 8) return 0;",
        "        foreach (i; 0 .. 8) outBuf[i] = cast(ubyte)((sequence >> (8 * i)) & 0xffUL);",
        "        if (payload.length) outBuf[8 .. 8 + payload.length] = payload[];",
        "        return 8 + payload.length;",
        "    }",
        "    @nogc nothrow static bool decodeFeedback(scope const(ubyte)[] frame, out ulong sequence, out const(ubyte)[] payload) {",
        "        sequence = 0; payload = frame[0 .. 0];",
        "        if (frame.length < 8) return false;",
        "        foreach (i; 0 .. 8) sequence |= cast(ulong)frame[i] << (8 * i);",
        "        payload = frame[8 .. $];",
        "        return true;",
        "    }",
        "}",
        "",
        "struct RobotClient {",
        "    uint memoryIndex = 0;",
        "    ulong capability = 0;",
        f"    @nogc nothrow uint hostVersion() const {{ return uwrosv2_d_plat_{ident}_version(); }}",
        f"    @nogc nothrow uint hostProfile() const {{ return uwrosv2_d_plat_{ident}_profile(); }}",
        "    @nogc nothrow uint encodeWire(uint typeId, bool bigEndian, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {",
        "        ubyte[1] dummy = [0]; written = 0;",
        "        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;",
        "        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;",
        "        ulong sel = cast(ulong)typeId | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0UL);",
        "        if (memoryIndex != 0) return 22;",
        f"        return uwrosv2_d_plat_{ident}_encode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);",
        "    }",
        "    @nogc nothrow uint decodeWire(uint typeId, bool rmwBuffer, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {",
        "        ubyte[1] dummy = [0]; written = 0;",
        "        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr;",
        "        ubyte* dp = dst.length ? dst.ptr : dummy.ptr;",
        "        ulong sel = cast(ulong)typeId | (rmwBuffer ? RMW_BUFFER_FLAG : 0UL);",
        "        if (memoryIndex != 0) return 22;",
        f"        return uwrosv2_d_plat_{ident}_decode(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);",
        "    }",
    ]
    if has_rt:
        d_mod += [
            "    @nogc nothrow uint rtCompute(ulong sel, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {",
            "        ubyte[1] dummy = [0]; written = 0;",
            "        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;",
            "        if (memoryIndex != 0) return 22;",
            f"        return uwrosv2_d_plat_{ident}_rt_compute(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);",
            "    }",
            "    @nogc nothrow uint rtValidate(ulong sel, scope const(ubyte)[] src, scope ubyte[] dst, out ulong written) const {",
            "        ubyte[1] dummy = [0]; written = 0;",
            "        const(ubyte)* sp = src.length ? src.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;",
            "        if (memoryIndex != 0) return 22;",
            f"        return uwrosv2_d_plat_{ident}_rt_validate(sel, memoryIndex, cast(ulong)sp, src.length, cast(ulong)dp, dst.length, cast(ulong)&written);",
            "    }",
        ]
    for dm, cf in (
        ("feedbackSubmit", "feedback_submit"),
        ("feedbackTake", "feedback_take"),
        ("commandSubmit", "command_submit"),
        ("commandResult", "command_result"),
    ):
        d_mod += [
            f"    @nogc nothrow uint {dm}(scope const(ubyte)[] req, scope ubyte[] dst, out ulong written) const {{",
            "        ubyte[1] dummy = [0]; written = 0;",
            "        const(ubyte)* sp = req.length ? req.ptr : dummy.ptr; ubyte* dp = dst.length ? dst.ptr : dummy.ptr;",
            "        if (memoryIndex != 0) return 22;",
            f"        return uwrosv2_d_plat_{ident}_{cf}(capability, memoryIndex, cast(ulong)sp, req.length, cast(ulong)dp, dst.length, cast(ulong)&written);",
            "    }",
        ]
    d_mod += [
        "    @nogc nothrow uint submitCommandSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {",
        "        written = 0;",
        "        if (payload.length > 512) return 22u;",
        "        ubyte[520] env;",
        "        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);",
        "        if (n == 0) return 22u;",
        "        return commandSubmit(env[0 .. n], dst, written);",
        "    }",
        "    @nogc nothrow uint submitFeedbackSeq(ulong seq, scope const(ubyte)[] payload, scope ubyte[] dst, out ulong written) const {",
        "        written = 0;",
        "        if (payload.length > 512) return 22u;",
        "        ubyte[520] env;",
        "        size_t n = DriverEnvelope.encodeCommand(seq, payload, env[]);",
        "        if (n == 0) return 22u;",
        "        return feedbackSubmit(env[0 .. n], dst, written);",
        "    }",
        "    @nogc nothrow uint encodeObservationWire(ref const ObservationRecord rec, uint typeId, bool bigEndian, scope ubyte[] dst, out ulong written) const {",
        "        written = 0;",
        f"        ubyte[{wire_capacity(record)}] raw;",
        "        size_t n = rec.encode(raw[]);",
        "        if (n == 0) return 22u;",
        "        return encodeWire(typeId, bigEndian, raw[0 .. n], dst, written);",
        "    }",
        "}",
        "",
        *emit_d_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/d/uwrosv2/{ident}/robot.d"] = "\n".join(d_mod)

    # Nim wros_platform_robot.nim
    nim = [
        f"# Complete {p} Wasm extension imports, ObservationRecord, DriverEnvelope, and RobotClient.",
        "import wros_platform_obs",
        "",
        f'const ExtensionModule* = "{ext_mod}"',
        f"const DefaultVersion* = {def_ver}'u32",
        f"const DefaultProfileId* = {def_prof}'u32",
        f"const HasProfile* = {'true' if has_prof else 'false'}",
        f"const HasRt* = {'true' if has_rt else 'false'}",
        "const BigEndianCdrFlag* = 1'u64 shl 32",
        "const RmwBufferFlag* = 1'u64 shl 33",
        f"const WireTypeCount* = {len(wire_types)}",
        f"const ProfileCount* = {len(profiles)}",
        f"const OfficialRecordCount* = {pm['official_record_count']}",
        f"const OfficialConstantCount* = {pm['official_constant_count']}",
        f"const RouteCount* = {pm['route_count']}",
        f"const RouteSampleCount* = {pm['route_sample_count']}",
        f"const FeedbackRouteCount* = {pm['feedback_route_count']}",
        f"const CommandRouteCount* = {pm['command_route_count']}",
        f"const RtOpCount* = {pm['rt_op_count']}",
        f"const NativeMethodCount* = {pm['native_method_count']}",
        "",
    ]
    def _nim_norm(s: str) -> str:
        return s[:1] + s[1:].replace("_", "").lower()
    used_nim_norms: set[str] = {
        _nim_norm(x) for x in (
            "ExtensionModule", "DefaultVersion", "DefaultProfileId",
            "HasProfile", "HasRt", "BigEndianCdrFlag", "RmwBufferFlag",
            "WireTypeCount", "ProfileCount", "OfficialRecordCount",
            "OfficialConstantCount", "RouteCount", "RouteSampleCount",
            "FeedbackRouteCount", "CommandRouteCount",
            "RtOpCount", "NativeMethodCount", "ObservationRecord", "RobotClient", "AgpPage",
        )
    }
    def _nim_unique(raw: str) -> str:
        cand = raw
        if _nim_norm(cand) in used_nim_norms:
            idx = 2
            while _nim_norm(f"{cand}_{idx}") in used_nim_norms:
                idx += 1
            cand = f"{cand}_{idx}"
        used_nim_norms.add(_nim_norm(cand))
        return cand
    for cname, pid, _raw, _ver, _ros in profiles:
        nim.append(f"const {_nim_unique(cname)}* = {pid}'u32")
    for cname, tid, _hid, _raw in wire_types:
        nim.append(f"const {_nim_unique(cname)}* = {tid}'u32")
    for oc in pm["constants"]:
        nm = _nim_unique(oc["cname"])
        if oc["kind"] == "str":
            nim.append(f"const {nm}* = {c_string_literal(oc['value'])}")
        else:
            nim.append(f"const {nm}* = {oc['value']}'i32")
    nim += [
        "",
        "const OfficialRecordChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in pm["record_chunks"]],
        "]",
        "const RouteChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in pm["route_chunks"]],
        "]",
        "const FeedbackRouteChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in pm["feedback_route_chunks"]],
        "]",
        "const CommandRouteChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in pm["command_route_chunks"]],
        "]",
        "",
        "proc wrosChunkContains(chunks: openArray[string], name: string): bool =",
        "  if name.len == 0: return false",
        "  for k in 0 ..< name.len:",
        "    if name[k] == ',': return false",
        "  for ch in chunks:",
        "    if ch.len < name.len + 2: continue",
        "    for pos in 0 ..< ch.len - name.len - 1:",
        "      if ch[pos] == ',' and ch[pos + 1 + name.len] == ',':",
        "        var ok = true",
        "        for k in 0 ..< name.len:",
        "          if ch[pos + 1 + k] != name[k]:",
        "            ok = false",
        "            break",
        "        if ok: return true",
        "  false",
        "",
        "proc hasOfficialRecord*(name: string): bool = wrosChunkContains(OfficialRecordChunks, name)",
        "proc hasRoute*(endpoint: string): bool = wrosChunkContains(RouteChunks, endpoint)",
        'proc routeRole*(endpoint: string): string =',
        '  if wrosChunkContains(FeedbackRouteChunks, endpoint): return "feedback"',
        '  if wrosChunkContains(CommandRouteChunks, endpoint): return "command"',
        '  ""',
        "proc agpPageCount*(totalLen: uint64, pageCap: uint32): uint64 =",
        "  if totalLen == 0'u64 or pageCap == 0'u32: return 0'u64",
        "  let c = uint64(pageCap)",
        "  (totalLen - 1'u64) div c + 1'u64",
        "",
        "proc rtOpName*(typeId: uint32): string =",
    ]
    if pm["rt_ops"]:
        nim.append("  case typeId")
        seen_rt_nim: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_nim:
                continue
            seen_rt_nim.add(tid)
            nim.append(f"  of {tid}'u32: {c_string_literal(str(op['op_name']))}")
        nim.append('  else: ""')
    else:
        nim.append('  ""')
    nim += [
        "",
        "type AgpPage* = object",
        "  flags*: uint32",
        "  totalLen*: uint64",
        "  pageOffset*: uint32",
        "  pageLen*: uint32",
        "  payload*: seq[byte]",
        "",
        "proc agpEncodePage*(flags: uint32, totalLen: uint64, pageOffset: uint32, payload: openArray[byte], outBuf: var openArray[byte]): int =",
        "  if uint64(payload.len) > 0xffffffff'u64: return 0",
        "  if uint64(pageOffset) + uint64(payload.len) > totalLen: return 0",
        "  if uint64(outBuf.len) < 24'u64 + uint64(payload.len): return 0",
        "  outBuf[0] = 0x41'u8; outBuf[1] = 0x47'u8; outBuf[2] = 0x50'u8; outBuf[3] = 0x01'u8",
        "  for i in 0 ..< 4: outBuf[4 + i] = uint8((flags shr (8 * i)) and 0xff'u32)",
        "  for i in 0 ..< 8: outBuf[8 + i] = uint8((totalLen shr (8 * i)) and 0xff'u64)",
        "  for i in 0 ..< 4: outBuf[16 + i] = uint8((pageOffset shr (8 * i)) and 0xff'u32)",
        "  let plen = uint32(payload.len)",
        "  for i in 0 ..< 4: outBuf[20 + i] = uint8((plen shr (8 * i)) and 0xff'u32)",
        "  for i in 0 ..< payload.len: outBuf[24 + i] = payload[i]",
        "  24 + payload.len",
        "",
        "proc agpDecodePage*(frame: openArray[byte], pageOut: var AgpPage): bool =",
        "  if frame.len < 24 or frame[0] != 0x41'u8 or frame[1] != 0x47'u8 or frame[2] != 0x50'u8 or frame[3] != 0x01'u8: return false",
        "  var fl = 0'u32; var tl = 0'u64; var off = 0'u32; var pl = 0'u32",
        "  for i in 0 ..< 4: fl = fl or (uint32(frame[4 + i]) shl (8 * i))",
        "  for i in 0 ..< 8: tl = tl or (uint64(frame[8 + i]) shl (8 * i))",
        "  for i in 0 ..< 4: off = off or (uint32(frame[16 + i]) shl (8 * i))",
        "  for i in 0 ..< 4: pl = pl or (uint32(frame[20 + i]) shl (8 * i))",
        "  if 24'u64 + uint64(pl) != uint64(frame.len): return false",
        "  if uint64(off) + uint64(pl) > tl: return false",
        "  var pay: seq[byte] = @[]",
        "  for i in 24 ..< frame.len: pay.add(frame[i])",
        "  pageOut = AgpPage(flags: fl, totalLen: tl, pageOffset: off, pageLen: pl, payload: pay)",
        "  true",
        "",
        '{.emit: "#include <stdint.h>".}',
        f'{{.emit: """__attribute__((import_module("{ext_mod}"), import_name("version"))) extern uint32_t uwrosv2_nim_plat_{ident}_version(void);""".}}',
        f'proc rawVersionImpl(): uint32 {{.importc: "uwrosv2_nim_plat_{ident}_version", cdecl.}}',
        'proc rawVersion*(): uint32 {.cdecl.} = rawVersionImpl()',
    ]
    if has_prof:
        nim += [
            f'{{.emit: """__attribute__((import_module("{ext_mod}"), import_name("profile"))) extern uint32_t uwrosv2_nim_plat_{ident}_profile(void);""".}}',
            f'proc rawProfileImpl(): uint32 {{.importc: "uwrosv2_nim_plat_{ident}_profile", cdecl.}}',
            'proc rawProfile*(): uint32 {.cdecl.} = rawProfileImpl()',
        ]
    for nname, wname in (
        ("rawEncode", enc_fn),
        ("rawDecode", dec_fn),
        ("rawFeedbackSubmit", "feedback.submit"),
        ("rawFeedbackTake", "feedback.take"),
        ("rawCommandSubmit", "command.submit"),
        ("rawCommandResult", "command.result"),
        *((("rawRtCompute", "rt.compute"), ("rawRtValidate", "rt.validate")) if has_rt else ()),
    ):
        cs = fn_sym(wname)
        nim += [
            f'{{.emit: """__attribute__((import_module("{ext_mod}"), import_name("{wname}"))) extern uint32_t uwrosv2_nim_plat_{ident}_{cs}(uint64_t, uint32_t, uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);""".}}',
            f'proc {nname}Impl(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {{.importc: "uwrosv2_nim_plat_{ident}_{cs}", cdecl.}}',
            f'proc {nname}*(a0: uint64, a1: uint32, a2: uint64, a3: uint64, a4: uint64, a5: uint64, a6: uint64): uint32 {{.cdecl.}} = {nname}Impl(a0, a1, a2, a3, a4, a5, a6)',
        ]

    nim += [
        "",
        "type",
        "  ObservationRecord* = object",
        f"    wire: array[{wire_capacity(record)}, byte]",
        f"    positions: array[{len(offsets)}, int]",
        '    wireSize: int',
    ]
    for r in offsets:
        fname = safe_field_name("nim", r["name"])
        nim.append(f"    {fname}*: {NIM_TYPE[r['field_type']]}")
    nim += [
        "  RobotClient* = object",
        "    memoryIndex*: uint32",
        "    capability*: uint64",
        "",
        "proc sampleObservation*(): ObservationRecord =",
    ]
    for r in offsets:
        fname = safe_field_name("nim", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            lit = "true" if v else "false"
        elif ft == "f32":
            lit = f"{float(v)!r}'f32"
        elif ft == "f64":
            lit = f"{float(v)!r}'f64"
        else:
            lit = f"{NIM_TYPE[ft]}({int(v)})"
        nim.append(f"  result.{fname} = {lit}")
    nim += [
        "",
        "proc decodeObservation*(data: openArray[byte], recOut: var ObservationRecord): bool =",
        '  if data.len > recOut.wire.len: return false',
        '  recOut.wireSize = data.len',
        '  for i in 0 ..< data.len: recOut.wire[i] = data[i]',
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("nim", r["name"])
        idx = ", 1" if r["indexed"] else ""
        nim += [
            f"  var v_{r['name']}: {NIM_TYPE[r['field_type']]}",
            f"  if not read_{r['name']}(data{idx}, v_{r['name']}, addr recOut.positions[{i}]): return false",
            f"  recOut.{fname} = v_{r['name']}",
        ]
    nim += [
        "  return true",
        "",
        "proc encodeObservation*(rec: ObservationRecord, outBuf: var openArray[byte]): int =",
        "  let size = if rec.wireSize == 0: sampleFrame.len else: rec.wireSize",
        "  if outBuf.len < size: return 0",
        "  for i in 0 ..< size: outBuf[i] = if rec.wireSize == 0: sampleFrame[i] else: rec.wire[i]",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("nim", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        nim.append(f"  let at{i} = if rec.wireSize == 0: {r['byte_offset']} else: rec.positions[{i}]")
        be = r["big_endian"]
        if ft == "bool":
            nim.append(f"  outBuf[{boff}] = if rec.{fname}: 1'u8 else: 0'u8")
        elif fw == 1:
            nim.append(f"  outBuf[{boff}] = cast[uint8](rec.{fname})")
        else:
            if ft == "f32":
                nim.append(f"  let u_{fname} = uint64(cast[uint32](rec.{fname}))")
            elif ft == "f64":
                nim.append(f"  let u_{fname} = cast[uint64](rec.{fname})")
            elif ft.startswith("i"):
                nim.append(f"  let u_{fname} = uint64(cast[uint{fw * 8}](rec.{fname}))")
            else:
                nim.append(f"  let u_{fname} = uint64(rec.{fname})")
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                nim.append(f"  outBuf[{boff} + {k}] = uint8((u_{fname} shr {sh}) and 0xff'u64)")
            if record.mode in (1, 3):
                cond = "size != 32 and " if record.mode == 3 else ""
                nim.append(f"  if {cond}outBuf[1] == 0:")
                nim.append(f"    for k in 0 ..< {fw//2}: swap(outBuf[{boff}+k], outBuf[{boff}+{fw-1}-k])")
    nim += [
        "  return size",
        "",
        "proc driverEncodeCommand*(sequence: uint64, payload: openArray[byte], outBuf: var openArray[byte]): int =",
        "  if outBuf.len < 8 or payload.len > outBuf.len - 8: return 0",
        "  for i in 0 ..< 8: outBuf[i] = uint8((sequence shr (8 * i)) and 0xff'u64)",
        "  for i in 0 ..< payload.len: outBuf[8 + i] = payload[i]",
        "  return 8 + payload.len",
        "",
        "proc driverDecodeFeedback*(frame: openArray[byte], seqOut: var uint64, payloadOut: var seq[byte]): bool =",
        "  if frame.len < 8: return false",
        "  var sq = 0'u64",
        "  for i in 0 ..< 8: sq = sq or (uint64(frame[i]) shl (8 * i))",
        "  seqOut = sq",
        "  payloadOut = @[]",
        "  for i in 8 ..< frame.len: payloadOut.add(frame[i])",
        "  return true",
        "",
        "proc initRobotClient*(memoryIndex: uint32 = 0'u32, capability: uint64 = 0'u64): RobotClient =",
        "  RobotClient(memoryIndex: memoryIndex, capability: capability)",
        "",
        "proc version*(c: RobotClient): uint32 = rawVersion()",
        "proc profile*(c: RobotClient): uint32 = " + ("rawProfile()" if has_prof else "0'u32"),
        "",
        "proc encodeWire*(c: RobotClient, typeId: uint32, bigEndian: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
        "  var dummy: array[1, byte] = [0'u8]",
        "  writtenOut = 0'u64",
        "  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])",
        "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
        "  let sel = uint64(typeId) or (if bigEndian: BigEndianCdrFlag else: 0'u64)",
        "  if c.memoryIndex != 0: return 22",
        "  rawEncode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))",
        "",
        "proc decodeWire*(c: RobotClient, typeId: uint32, rmwBuffer: bool, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
        "  var dummy: array[1, byte] = [0'u8]",
        "  writtenOut = 0'u64",
        "  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])",
        "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
        "  let sel = uint64(typeId) or (if rmwBuffer: RmwBufferFlag else: 0'u64)",
        "  if c.memoryIndex != 0: return 22",
        "  rawDecode(sel, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))",
    ]
    if has_rt:
        nim += [
            "",
            "proc rtCompute*(c: RobotClient, selector: uint64, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
            "  var dummy: array[1, byte] = [0'u8]",
            "  writtenOut = 0'u64",
            "  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])",
            "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
            "  if c.memoryIndex != 0: return 22",
            "  rawRtCompute(selector, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))",
            "",
            "proc rtValidate*(c: RobotClient, selector: uint64, src: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
            "  var dummy: array[1, byte] = [0'u8]",
            "  writtenOut = 0'u64",
            "  let sp = if src.len > 0: cast[uint64](unsafeAddr src[0]) else: cast[uint64](addr dummy[0])",
            "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
            "  if c.memoryIndex != 0: return 22",
            "  rawRtValidate(selector, c.memoryIndex, sp, uint64(src.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))",
        ]
    for nm, rf in (
        ("feedbackSubmit", "rawFeedbackSubmit"),
        ("feedbackTake", "rawFeedbackTake"),
        ("commandSubmit", "rawCommandSubmit"),
        ("commandResult", "rawCommandResult"),
    ):
        nim += [
            "",
            f"proc {nm}*(c: RobotClient, req: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
            "  var dummy: array[1, byte] = [0'u8]",
            "  writtenOut = 0'u64",
            "  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])",
            "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
            "  if c.memoryIndex != 0: return 22",
            f"  {rf}(c.capability, c.memoryIndex, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr writtenOut))",
        ]
    nim += [
        "",
        "proc submitCommandSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
        "  writtenOut = 0'u64",
        "  if payload.len > 512: return 22'u32",
        "  var env: array[520, byte]",
        "  let n = driverEncodeCommand(seq, payload, env)",
        "  if n <= 0: return 22'u32",
        "  c.commandSubmit(env[0 ..< n], dst, writtenOut)",
        "",
        "proc submitFeedbackSeq*(c: RobotClient, seq: uint64, payload: openArray[byte], dst: var openArray[byte], writtenOut: var uint64): uint32 =",
        "  writtenOut = 0'u64",
        "  if payload.len > 512: return 22'u32",
        "  var env: array[520, byte]",
        "  let n = driverEncodeCommand(seq, payload, env)",
        "  if n <= 0: return 22'u32",
        "  c.feedbackSubmit(env[0 ..< n], dst, writtenOut)",
        "",
        "proc encodeObservationWire*(c: RobotClient, rec: ObservationRecord, typeId: uint32, bigEndian: bool, dst: var openArray[byte], writtenOut: var uint64): uint32 =",
        "  writtenOut = 0'u64",
        f"  var raw: array[{wire_capacity(record)}, byte]",
        "  let n = encodeObservation(rec, raw)",
        "  if n <= 0: return 22'u32",
        "  c.encodeWire(typeId, bigEndian, raw[0 ..< n], dst, writtenOut)",
        "",
        *emit_nim_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/nim/wros_platform_robot.nim"] = "\n".join(nim)


def _c_bridge_source(record, contract: dict) -> str:
    """Shared C bridge compiled by wrc for Fortran, Pascal, Ada, Swift, and MoonBit."""
    p, ident = record.platform, record.ident
    upper = ident.upper()
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)

    # The signed selector is the zero-based reading ordinal. -1 validates
    # and re-encodes all readings. The replacement is a raw scalar bit pattern.
    recode = [
        "size_t wros_plat_recode_observation(const uint8_t *src, size_t n, uint8_t *dst, size_t cap, int32_t reading, uint64_t bits) {",
        f"    uwrosv2_{ident}_observation_t rec;",
        f"    if (!dst || cap < n || !uwrosv2_{ident}_observation_decode(src, n, &rec)) return 0;",
        "    switch (reading) {",
        "    case -1: break;",
    ]
    for i, r in enumerate(record.readings):
        width = r.field.width * 8
        recode.append(f"    case {i}: {{ /* {r.name} */")
        if width < 64:
            limit = 1 if r.field.type == "bool" else (1 << width) - 1
            recode.append(f"        if (bits > {limit}ULL) return 0;")
        recode += [
            f"        uint{width}_t value = (uint{width}_t)bits;",
            f"        memcpy(&rec.{r.name}, &value, sizeof value);",
            "        break;",
            "    }",
        ]
    recode += [
        "    default: return 0;",
        "    }",
        f"    return uwrosv2_{ident}_observation_encode(&rec, dst, cap);",
        "}",
    ]

    lines = [
        f"#include <uwrosv2/{ident}/robot.h>",
        *recode,
        "static const uint8_t wros_plat_sample[] = {",
        hex_c_array(sample),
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
            f"    return uwrosv2_{ident}_read_{r.name}(data, size{idx_arg}, out);",
            "}",
        ]
        if r.field.type in ("i64", "u64"):
            lines += [
                f"int32_t wros_plat_read_{r.name}_words(const uint8_t *data, size_t size{idx_decl}, uint32_t *lo, uint32_t *hi) {{",
                f"    {t} v = 0;",
                f"    if (!uwrosv2_{ident}_read_{r.name}(data, size{idx_arg}, &v)) return 0;",
                "    uint64_t u = (uint64_t)v;",
                "    *lo = (uint32_t)(u & 0xffffffffu);",
                "    *hi = (uint32_t)(u >> 32);",
                "    return 1;",
                "}",
            ]

    lines += [
        "",
        "int32_t wros_pas_verify_sample(int32_t truncate_one) {",
        "    size_t sz = sizeof wros_plat_sample - (truncate_one ? 1u : 0u);",
    ]
    for r in record.readings:
        t = C_TYPE[r.field.type]
        idx = ", 1u" if r.indexed else ""
        val = _c_literal(r.field.type, r.sample)
        lines += [
            f"    {{ {t} v = 0; int ok = wros_plat_read_{r.name}(wros_plat_sample, sz{idx}, &v);",
            f"      if (truncate_one ? (ok != 0) : (!ok || v != {val})) return 0; }}",
        ]
    lines += [
        "    return 1;",
        "}",
        "",
        "uint32_t wros_plat_default_version(void) { return UWROSV2_" + upper + "_DEFAULT_VERSION; }",
        "uint32_t wros_plat_default_profile(void) { return UWROSV2_" + upper + "_DEFAULT_PROFILE_ID; }",
        "uint32_t wros_plat_wire_type_count(void) { return (uint32_t)UWROSV2_" + upper + "_WIRE_TYPE_COUNT; }",
        "uint32_t wros_plat_profile_count(void) { return (uint32_t)UWROSV2_" + upper + "_PROFILE_COUNT; }",
        "uint32_t wros_plat_official_record_count(void) { return (uint32_t)UWROSV2_" + upper + "_OFFICIAL_RECORD_COUNT; }",
        "uint32_t wros_plat_official_constant_count(void) { return (uint32_t)UWROSV2_" + upper + "_OFFICIAL_CONSTANT_COUNT; }",
        "uint32_t wros_plat_route_count(void) { return (uint32_t)UWROSV2_" + upper + "_ROUTE_COUNT; }",
        "uint32_t wros_plat_route_sample_count(void) { return (uint32_t)UWROSV2_" + upper + "_ROUTE_SAMPLE_COUNT; }",
        "uint32_t wros_plat_feedback_route_count(void) { return (uint32_t)UWROSV2_" + upper + "_FEEDBACK_ROUTE_COUNT; }",
        "uint32_t wros_plat_command_route_count(void) { return (uint32_t)UWROSV2_" + upper + "_COMMAND_ROUTE_COUNT; }",
        "uint32_t wros_plat_rt_op_count(void) { return (uint32_t)UWROSV2_" + upper + "_RT_OP_COUNT; }",
        "uint32_t wros_plat_native_method_count(void) { return (uint32_t)UWROSV2_" + upper + "_NATIVE_METHOD_COUNT; }",
        "int32_t wros_plat_has_official_record(const char *name) {",
        f"    return uwrosv2_{ident}_has_official_record(name);",
        "}",
        "int32_t wros_plat_has_official_record_n(const char *name, size_t n) {",
        "    if (!name || n == 0u || n >= 256u) return 0;",
        "    char buf[256]; memcpy(buf, name, n); buf[n] = '\\0';",
        f"    return uwrosv2_{ident}_has_official_record(buf);",
        "}",
        "int32_t wros_plat_has_route(const char *ep) {",
        f"    return uwrosv2_{ident}_has_route(ep);",
        "}",
        "int32_t wros_plat_has_route_n(const char *ep, size_t n) {",
        "    if (!ep || n == 0u || n >= 256u) return 0;",
        "    char buf[256]; memcpy(buf, ep, n); buf[n] = '\\0';",
        f"    return uwrosv2_{ident}_has_route(buf);",
        "}",
        "const char *wros_plat_route_role(const char *ep) {",
        f"    return uwrosv2_{ident}_route_role(ep);",
        "}",
        "uint64_t wros_plat_agp_page_count(uint64_t total_len, uint32_t page_cap) {",
        f"    return uwrosv2_{ident}_agp_page_count(total_len, page_cap);",
        "}",
        "size_t wros_plat_agp_encode_page(uint32_t flags, uint64_t total_len, uint32_t off, const uint8_t *pay, uint32_t plen, uint8_t *out, size_t cap) {",
        f"    return uwrosv2_{ident}_agp_encode_page(flags, total_len, off, pay, plen, out, cap);",
        "}",
        "int32_t wros_plat_agp_decode_page(const uint8_t *frame, size_t flen, uint32_t *flags_out, uint64_t *total_out, uint32_t *off_out, uint32_t *plen_out) {",
        f"    uwrosv2_{ident}_agp_page_t page;",
        f"    if (!uwrosv2_{ident}_agp_decode_page(frame, flen, &page)) return 0;",
        "    if (flags_out) *flags_out = page.flags;",
        "    if (total_out) *total_out = page.total_len;",
        "    if (off_out) *off_out = page.page_offset;",
        "    if (plen_out) *plen_out = page.page_len;",
        "    return 1;",
        "}",
        "int32_t wros_plat_verify_agp(void) {",
        "    const uint8_t pay[4] = {0xaaU, 0xbbU, 0xccU, 0xddU}; uint8_t fr[28];",
        "    if (wros_plat_agp_encode_page(1u, UINT64_C(4), 0u, pay, 4u, fr, sizeof fr) != 28u) return 0;",
        "    uint32_t fl = 0u, off = 0u, pl = 0u; uint64_t tl = 0u;",
        "    if (!wros_plat_agp_decode_page(fr, 28u, &fl, &tl, &off, &pl) || fl != 1u || tl != UINT64_C(4) || pl != 4u) return 0;",
        "    fr[0] = 0x42u;",
        "    if (wros_plat_agp_decode_page(fr, 28u, &fl, &tl, &off, &pl)) return 0;",
        "    if (wros_plat_agp_decode_page(fr, 23u, &fl, &tl, &off, &pl)) return 0;",
        "    return 1;",
        "}",
        "int32_t wros_plat_verify_parity(void) {",
        "    if (!wros_plat_verify_agp()) return 0;",
        f"    if (wros_plat_wire_type_count() != {pm['wire_type_count']}u) return 0;",
        f"    if (wros_plat_official_record_count() != {pm['official_record_count']}u) return 0;",
        f"    if (wros_plat_has_official_record(\"__wros_nonexistent__\")) return 0;",
        f"    if (wros_plat_has_route(\"/__wros_nonexistent__\")) return 0;",
    ]
    if pm["record_names"]:
        lines.append(f"    if (!wros_plat_has_official_record({c_string_literal(pm['record_names'][0])})) return 0;")
    if pm["route_endpoints"]:
        lines.append(f"    if (!wros_plat_has_route({c_string_literal(pm['route_endpoints'][0])})) return 0;")
    lines += [
        "    return 1;",
        "}",
        f"uint32_t wros_plat_version(void) {{ return uwrosv2_{ident}_client_version(); }}",
        f"uint32_t wros_plat_profile(void) {{ return uwrosv2_{ident}_client_profile(); }}",
        f"uint32_t wros_plat_encode_wire(uint32_t type_id, uint32_t big_endian, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        f"    return uwrosv2_{ident}_client_encode_wire(&c, type_id, (int)big_endian, src, src_len, dst, dst_cap, written);",
        "}",
        f"uint32_t wros_plat_decode_wire(uint32_t type_id, uint32_t rmw_buffer, const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        f"    return uwrosv2_{ident}_client_decode_wire(&c, type_id, (int)rmw_buffer, src, src_len, dst, dst_cap, written);",
        "}",
        f"uint32_t wros_plat_feedback_submit(uint64_t cap, const uint8_t *req, size_t req_len, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, cap);",
        f"    return uwrosv2_{ident}_client_feedback_submit(&c, req, req_len, dst, dst_cap, written);",
        "}",
        f"uint32_t wros_plat_submit_command_seq(uint64_t cap, uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, cap);",
        f"    return uwrosv2_{ident}_client_submit_command_seq(&c, seq, payload, plen, dst, dst_cap, written);",
        "}",
        f"uint32_t wros_plat_submit_feedback_seq(uint64_t cap, uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, cap);",
        f"    return uwrosv2_{ident}_client_submit_feedback_seq(&c, seq, payload, plen, dst, dst_cap, written);",
        "}",
        f"uint32_t wros_plat_encode_observation_wire(uint32_t type_id, uint32_t big_endian, const uint8_t *obs_raw, uint8_t *dst, size_t dst_cap, uint64_t *written) {{",
        f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        "    const uint8_t *src = obs_raw ? obs_raw : wros_plat_sample;",
        f"    return uwrosv2_{ident}_client_encode_wire(&c, type_id, (int)big_endian, src, sizeof wros_plat_sample, dst, dst_cap, written);",
        "}",
        "size_t wros_plat_driver_encode_cmd(uint64_t seq, const uint8_t *payload, size_t plen, uint8_t *out, size_t cap) {",
        f"    return uwrosv2_{ident}_driver_encode_command(seq, payload, plen, out, cap);",
        "}",
        "int32_t wros_plat_driver_decode_fb(const uint8_t *frame, size_t flen, uint64_t *seq_out) {",
        f"    return uwrosv2_{ident}_driver_decode_feedback(frame, flen, seq_out, NULL, NULL);",
        "}",
        "int32_t wros_plat_verify_robot(void) {",
        f"    uwrosv2_{ident}_observation_t obs;",
        f"    if (!uwrosv2_{ident}_observation_decode(wros_plat_sample, sizeof wros_plat_sample, &obs)) return 0;",
        "    uint8_t obuf[sizeof wros_plat_sample];",
        f"    if (uwrosv2_{ident}_observation_encode(&obs, obuf, sizeof obuf) != sizeof wros_plat_sample) return 0;",
        "    if (memcmp(obuf, wros_plat_sample, sizeof wros_plat_sample) != 0) return 0;",
    ]
    if big is not None:
        lines += [
            "    static const uint8_t sample_be[] = {",
            hex_c_array(big, "        "),
            "    };",
            f"    if (!uwrosv2_{ident}_observation_decode(sample_be, sizeof sample_be, &obs)) return 0;",
        ]
    lines += [
        "    const uint8_t cmd_payload[4] = {1u, 2u, 3u, 4u}; uint8_t env[12];",
        f"    size_t elen = uwrosv2_{ident}_driver_encode_command(UINT64_C(7), cmd_payload, 4u, env, sizeof env);",
        "    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;",
        f"    if (!uwrosv2_{ident}_driver_decode_feedback(env, elen, &seq, &back, &blen) || seq != UINT64_C(7) || blen != 4u || memcmp(back, cmd_payload, 4u) != 0) return 0;",
        f"    uwrosv2_{ident}_client_t client = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        f"    if (uwrosv2_{ident}_client_version() != UWROSV2_{upper}_DEFAULT_VERSION) return 0;",
        f"    if ({'uwrosv2_' + ident + '_client_profile() != UWROSV2_' + upper + '_DEFAULT_PROFILE_ID' if has_prof else 'uwrosv2_' + ident + '_client_profile() != 0u'}) return 0;",
        "    static const uint8_t ws_guest[] = {",
        hex_c_array(ws["guest"], "        "),
        "    };",
        "    static const uint8_t ws_wire[] = {",
        hex_c_array(ws["wire"], "        "),
        "    };",
        "    static const uint8_t ws_bad[] = {",
        hex_c_array(ws["bad_wire"], "        "),
        "    };",
        "    uint8_t gbuf[sizeof ws_guest + 64u]; uint8_t wbuf[sizeof ws_wire + 64u];",
        "    uint64_t gw = 0u; uint64_t ww = 0u;",
        f"    if (uwrosv2_{ident}_client_decode_wire(&client, UINT32_C({ws['type_id']}), 0, ws_wire, sizeof ws_wire, gbuf, sizeof gbuf, &gw) != 0u) return 0;",
        "    if (gw != sizeof ws_guest || memcmp(gbuf, ws_guest, sizeof ws_guest) != 0) return 0;",
        f"    if (uwrosv2_{ident}_client_encode_wire(&client, UINT32_C({ws['type_id']}), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) return 0;",
        "    if (ww != sizeof ws_wire || memcmp(wbuf, ws_wire, sizeof ws_wire) != 0) return 0;",
        f"    if (uwrosv2_{ident}_client_decode_wire(&client, UINT32_C({ws['type_id']}), 0, ws_bad, sizeof ws_bad, gbuf, sizeof gbuf, &gw) == 0u) return 0;",
        "    uint64_t rw = 0u; uint8_t rb[8] = {0};",
        f"    if (uwrosv2_{ident}_client_feedback_submit(&client, ws_guest, sizeof ws_guest, rb, sizeof rb, &rw) == 0u) return 0;",
        "    return 1;",
        "}",
        "",
        *emit_c_bridge_domain(ident, upper, contract),
    ]
    return "\n".join(lines)


def _indexed_platform_bridge(contract: dict) -> dict[str, list[str]]:
    """Expose every buffer import with integer offsets, independent of native pointer size."""
    lines = {key: [] for key in ("c", "fortran", "ada", "pascal", "swift", "moonbit")}
    ident = contract["ident"]
    for op in contract["host_imports"]:
        if op in ("version", "profile"):
            continue
        name = {contract["encode_fn"]: "encode", contract["decode_fn"]: "decode"}.get(op, op.replace(".", "_"))
        symbol = f"wros_plat_{name}_at"
        lines["c"] += [
            f"uint32_t {symbol}(uint64_t key, uint32_t memory, uint64_t req, uint64_t size,",
            "    uint64_t output, uint64_t capacity, uint64_t written) {",
            f"    return u2ros_{ident}_{name}(key, memory, req, size, output, capacity, written);",
            "}",
        ]
        lines["fortran"] += [
            f"    function {symbol}(key, mem, req, n, dst, cap, wr) result(st) bind(c)",
            "      import c_int32_t, c_int64_t",
            "      integer(c_int64_t), value :: key, req, n, dst, cap, wr",
            "      integer(c_int32_t), value :: mem",
            "      integer(c_int32_t) :: st",
            "    end function",
        ]
        lines["pascal"] += [
            f"function {symbol}(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;",
        ]
        lines["ada"] += [
            f"   function {symbol} (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;",
            "      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32",
            f'     with Import, Convention => C, External_Name => "{symbol}";',
        ]
        lines["swift"] += [
            f'@_extern(c, "{symbol}")',
            f"public func {symbol}(_ key: UInt64, _ memory: UInt32, _ req: UInt64, _ n: UInt64,",
            "    _ dst: UInt64, _ capacity: UInt64, _ written: UInt64) -> UInt32",
        ]
        lines["moonbit"] += [
            f'pub extern "C" fn {symbol}(key : UInt64, memory : UInt, req : UInt64, n : UInt64, '
            f'dst : UInt64, capacity : UInt64, written : UInt64) -> UInt = "{symbol}"',
        ]
    return lines


def _emit_c_bridge_langs(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    at = _indexed_platform_bridge(contract)
    c_bridge = _c_bridge_source(record, contract) + "\n" + "\n".join(at["c"]) + "\n"
    pm = parity_context(contract)

    # 1. Fortran
    out[f"include/u2rosv2/platform/{p}/fortran/wros_platform_c.c"] = c_bridge
    f_dom_decl, f_dom_iface = emit_fortran_domain(contract)
    f90 = [
        f"! Complete {p} Wasm extension, DriverEnvelope, and RobotClient bindings",
        "module wros_platform_robot",
        "  use, intrinsic :: iso_c_binding",
        "  use wros_platform_obs",
        "  implicit none",
        f"  integer(c_int32_t), parameter :: WROS_PROFILE_CNT = {pm['profile_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_WIRE_TYPE_CNT = {pm['wire_type_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_RECORD_CNT = {pm['official_record_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_CONST_CNT = {pm['official_constant_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_ROUTE_CNT = {pm['route_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_RT_OP_CNT = {pm['rt_op_count']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_NATIVE_CNT = {pm['native_method_count']}_c_int32_t",
        *f_dom_decl,
        "  interface",
        "    function wros_plat_version() result(v) bind(c, name=\"wros_plat_version\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_profile() result(v) bind(c, name=\"wros_plat_profile\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_default_version() result(v) &",
        "      bind(c, name=\"wros_plat_default_version\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_default_profile() result(v) &",
        "      bind(c, name=\"wros_plat_default_profile\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_wire_type_count() result(v) &",
        "      bind(c, name=\"wros_plat_wire_type_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_official_record_count() result(v) &",
        "      bind(c, name=\"wros_plat_official_record_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_official_constant_count() result(v) &",
        "      bind(c, name=\"wros_plat_official_constant_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_route_count() result(v) &",
        "      bind(c, name=\"wros_plat_route_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_feedback_route_count() result(v) &",
        "      bind(c, name=\"wros_plat_feedback_route_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_command_route_count() result(v) &",
        "      bind(c, name=\"wros_plat_command_route_count\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_agp_page_count(total_len, page_cap) result(v) &",
        "      bind(c, name=\"wros_plat_agp_page_count\")",
        "      import c_int64_t, c_int32_t",
        "      integer(c_int64_t), value :: total_len",
        "      integer(c_int32_t), value :: page_cap",
        "      integer(c_int64_t) :: v",
        "    end function",
        "    function wros_plat_verify_robot() result(ok) &",
        "      bind(c, name=\"wros_plat_verify_robot\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_verify_agp() result(ok) &",
        "      bind(c, name=\"wros_plat_verify_agp\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_verify_parity() result(ok) &",
        "      bind(c, name=\"wros_plat_verify_parity\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_driver_encode_cmd(seq, payload, plen, out_buf, cap) &",
        "      result(n) bind(c, name=\"wros_plat_driver_encode_cmd\")",
        "      import c_int64_t, c_int8_t, c_size_t",
        "      integer(c_int64_t), value :: seq",
        "      integer(c_int8_t), intent(in) :: payload(*)",
        "      integer(c_size_t), value :: plen",
        "      integer(c_int8_t), intent(out) :: out_buf(*)",
        "      integer(c_size_t), value :: cap",
        "      integer(c_size_t) :: n",
        "    end function",
        "    function wros_plat_driver_decode_fb(frame, flen, seq_out) &",
        "      result(ok) bind(c, name=\"wros_plat_driver_decode_fb\")",
        "      import c_int8_t, c_int32_t, c_int64_t, c_size_t",
        "      integer(c_int8_t), intent(in) :: frame(*)",
        "      integer(c_size_t), value :: flen",
        "      integer(c_int64_t), intent(out) :: seq_out",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_encode_wire(type_id, big_e, src, slen, dst, dcap, wr) &",
        "      result(st) bind(c, name=\"wros_plat_encode_wire\")",
        "      import c_int32_t, c_int8_t, c_int64_t, c_size_t",
        "      integer(c_int32_t), value :: type_id, big_e",
        "      integer(c_int8_t), intent(in) :: src(*)",
        "      integer(c_size_t), value :: slen",
        "      integer(c_int8_t), intent(out) :: dst(*)",
        "      integer(c_size_t), value :: dcap",
        "      integer(c_int64_t), intent(out) :: wr",
        "      integer(c_int32_t) :: st",
        "    end function",
        "    function wros_plat_decode_wire(type_id, rmw, src, slen, dst, dcap, wr) &",
        "      result(st) bind(c, name=\"wros_plat_decode_wire\")",
        "      import c_int32_t, c_int8_t, c_int64_t, c_size_t",
        "      integer(c_int32_t), value :: type_id, rmw",
        "      integer(c_int8_t), intent(in) :: src(*)",
        "      integer(c_size_t), value :: slen",
        "      integer(c_int8_t), intent(out) :: dst(*)",
        "      integer(c_size_t), value :: dcap",
        "      integer(c_int64_t), intent(out) :: wr",
        "      integer(c_int32_t) :: st",
        "    end function",
        "    function wros_plat_submit_command_seq(cap, seq, payload, plen, dst, dcap, wr) &",
        "      result(st) bind(c, name=\"wros_plat_submit_command_seq\")",
        "      import c_int32_t, c_int8_t, c_int64_t, c_size_t",
        "      integer(c_int64_t), value :: cap, seq",
        "      integer(c_int8_t), intent(in) :: payload(*)",
        "      integer(c_size_t), value :: plen",
        "      integer(c_int8_t), intent(out) :: dst(*)",
        "      integer(c_size_t), value :: dcap",
        "      integer(c_int64_t), intent(out) :: wr",
        "      integer(c_int32_t) :: st",
        "    end function",
        "    function wros_plat_submit_feedback_seq(cap, seq, payload, plen, dst, dcap, wr) &",
        "      result(st) bind(c, name=\"wros_plat_submit_feedback_seq\")",
        "      import c_int32_t, c_int8_t, c_int64_t, c_size_t",
        "      integer(c_int64_t), value :: cap, seq",
        "      integer(c_int8_t), intent(in) :: payload(*)",
        "      integer(c_size_t), value :: plen",
        "      integer(c_int8_t), intent(out) :: dst(*)",
        "      integer(c_size_t), value :: dcap",
        "      integer(c_int64_t), intent(out) :: wr",
        "      integer(c_int32_t) :: st",
        "    end function",
        *f_dom_iface,
        *at["fortran"],
        "  end interface",
        "end module wros_platform_robot",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/fortran/wros_platform_robot.f90"] = "\n".join(f90)

    # 2. Pascal
    out[f"include/u2rosv2/platform/{p}/pascal/wros_platform_c.c"] = c_bridge
    pas_inc = [
        f"{{ WROS Pascal platform bridge for {p} ({contract['extension_module']}) }}",
        f"{{ Default version: {contract['default_version']}, profile: {contract['default_profile_id']} }}",
        f"{{ WireTypes={pm['wire_type_count']}, Profiles={pm['profile_count']}, Records={pm['official_record_count']}, Constants={pm['official_constant_count']}, Routes={pm['route_count']} (feedback={pm['feedback_route_count']}, command={pm['command_route_count']}), RtOps={pm['rt_op_count']}; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }}",
        "function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;",
        *emit_pascal_domain(contract),
        *at["pascal"],
    ]
    out[f"include/u2rosv2/platform/{p}/pascal/wros_platform.inc"] = "\n".join(pas_inc) + "\n"

    # 3. Ada (case-insensitive, double-underscore forbidden)
    out[f"include/u2rosv2/platform/{p}/ada/wros_platform_c.c"] = c_bridge
    out[f"include/u2rosv2/platform/{p}/ada/wros_platform.ads"] = "\n".join([
        "with Interfaces.C;",
        "package Wros_Platform with Pure is",
        "   function Verify_Sample (Truncate_One : Interfaces.C.int) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_pas_verify_sample";',
        "end Wros_Platform;",
        "",
    ])
    def _ada_id(raw: str, used_a: set[str]) -> str:
        s = "_".join(seg for seg in raw.split("_") if seg)
        if not s or s[0].isdigit():
            s = "N_" + s
        cand = s
        if cand.lower() in used_a:
            idx = 2
            while f"{cand}_{idx}".lower() in used_a:
                idx += 1
            cand = f"{cand}_{idx}"
        used_a.add(cand.lower())
        return cand
    used_ada = {x.lower() for x in (
        "Extension_Module", "Default_Version", "Default_Profile_Id",
        "Profile_Count", "Wire_Type_Count", "Official_Record_Count",
        "Official_Constant_Count", "Route_Count", "Route_Sample_Count",
        "Feedback_Route_Count", "Command_Route_Count", "Agp_Page_Count",
        "Rt_Op_Count", "Native_Method_Count", "Version", "Profile",
        "Verify_Robot_Client", "Verify_Agp", "Verify_Parity",
    )}
    ada_lines = [
        f"--  Complete {p} RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.",
        "with System;",
        "with Interfaces;",
        "with Interfaces.C;",
        "package Wros_Robot is",
        # Make unary minus visible for signed platform constants.
        *(["   use type Interfaces.Integer_32;"] if any(
            oc["kind"] != "str" and int(oc["value"]) < 0 for oc in pm["constants"]) else []),
        f'   Extension_Module        : constant String := "{contract["extension_module"]}";',
        f"   Default_Version         : constant Interfaces.Unsigned_32 := {contract['default_version']};",
        f"   Default_Profile_Id      : constant Interfaces.Unsigned_32 := {contract['default_profile_id']};",
        f"   Profile_Count           : constant Interfaces.Unsigned_32 := {pm['profile_count']};",
        f"   Wire_Type_Count         : constant Interfaces.Unsigned_32 := {pm['wire_type_count']};",
        f"   Official_Record_Count   : constant Interfaces.Unsigned_32 := {pm['official_record_count']};",
        f"   Official_Constant_Count : constant Interfaces.Unsigned_32 := {pm['official_constant_count']};",
        f"   Route_Count             : constant Interfaces.Unsigned_32 := {pm['route_count']};",
        f"   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := {pm['feedback_route_count']};",
        f"   Command_Route_Count     : constant Interfaces.Unsigned_32 := {pm['command_route_count']};",
        f"   Rt_Op_Count             : constant Interfaces.Unsigned_32 := {pm['rt_op_count']};",
        f"   Native_Method_Count     : constant Interfaces.Unsigned_32 := {pm['native_method_count']};",
    ]
    for cname, pid, _raw, _ver, _ros in pm["profiles"]:
        ada_lines.append(f"   {_ada_id(cname, used_ada)} : constant Interfaces.Unsigned_32 := {pid};")
    for cname, tid, _hid, _raw in pm["wire_types"]:
        ada_lines.append(f"   {_ada_id(cname, used_ada)} : constant Interfaces.Unsigned_32 := {tid};")
    for oc in pm["constants"]:
        ac = _ada_id(oc["cname"], used_ada)
        if oc["kind"] == "str":
            ada_lines.append(f"   {ac} : constant String := {c_string_literal(oc['value'])};")
        else:
            ada_lines.append(f"   {ac} : constant Interfaces.Integer_32 := {oc['value']};")
    ada_lines += [
        "",
        "   function Version return Interfaces.Unsigned_32",
        '     with Import, Convention => C, External_Name => "wros_plat_version";',
        "   function Profile return Interfaces.Unsigned_32",
        '     with Import, Convention => C, External_Name => "wros_plat_profile";',
        "   function Recode_Observation (Src : System.Address; N : Interfaces.C.size_t;",
        "      Dst : System.Address; Cap : Interfaces.C.size_t; Reading : Interfaces.C.int;",
        "      Bits : Interfaces.Unsigned_64) return Interfaces.C.size_t",
        '     with Import, Convention => C, External_Name => "wros_plat_recode_observation";', 
        "   function Verify_Robot_Client return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_verify_robot";',
        "   function Verify_Agp return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_verify_agp";',
        "   function Verify_Parity return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_verify_parity";',
        "   function Agp_Page_Count (Total_Len : Interfaces.Unsigned_64; Page_Cap : Interfaces.Unsigned_32) return Interfaces.Unsigned_64",
        '     with Import, Convention => C, External_Name => "wros_plat_agp_page_count";',
        *emit_ada_domain(contract),
        *at["ada"],
        "end Wros_Robot;",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/ada/wros_robot.ads"] = "\n".join(ada_lines)

    # 4. Swift
    out[f"include/u2rosv2/platform/{p}/swift/wros_platform_c.c"] = c_bridge
    out[f"include/u2rosv2/platform/{p}/swift/Observation.swift"] = "\n".join([
        '@_extern(c, "wros_pas_verify_sample")',
        "public func wrosVerifyPlatformSample(_ truncateOne: Int32) -> Int32",
        "",
    ])
    used_sw = {
        "wrosExtensionModule", "wrosDefaultVersion", "wrosDefaultProfileId",
        "wrosProfileCount", "wrosWireTypeCount", "wrosOfficialRecordCount",
        "wrosOfficialConstantCount", "wrosRouteCount", "wrosFeedbackRouteCount",
        "wrosCommandRouteCount", "wrosRtOpCount", "wrosNativeMethodCount",
    }
    sw_lines = [
        f"// Complete {p} RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Swift bindings.",
        '@_extern(c, "wros_plat_version")',
        "public func wrosPlatformVersion() -> UInt32",
        '@_extern(c, "wros_plat_profile")',
        "public func wrosPlatformProfile() -> UInt32",
        '@_extern(c, "wros_plat_agp_page_count")',
        "public func wrosAgpPageCount(_ totalLen: UInt64, _ pageCap: UInt32) -> UInt64",
        '@_extern(c, "wros_plat_recode_observation")',
        "public func wrosRecodeObservation(_ src: UnsafeRawPointer, _ size: UInt,",
        "    _ dst: UnsafeMutableRawPointer, _ capacity: UInt, _ reading: Int32, _ bits: UInt64) -> UInt",
        '@_extern(c, "wros_plat_verify_robot")',
        "public func wrosVerifyRobotClient() -> Int32",
        '@_extern(c, "wros_plat_verify_agp")',
        "public func wrosVerifyAgp() -> Int32",
        '@_extern(c, "wros_plat_verify_parity")',
        "public func wrosVerifyParity() -> Int32",
        "",
        f'public let wrosExtensionModule: StaticString = "{contract["extension_module"]}"',
        f"public let wrosDefaultVersion: UInt32 = {contract['default_version']}",
        f"public let wrosDefaultProfileId: UInt32 = {contract['default_profile_id']}",
        f"public let wrosProfileCount: UInt32 = {pm['profile_count']}",
        f"public let wrosWireTypeCount: UInt32 = {pm['wire_type_count']}",
        f"public let wrosOfficialRecordCount: UInt32 = {pm['official_record_count']}",
        f"public let wrosOfficialConstantCount: UInt32 = {pm['official_constant_count']}",
        f"public let wrosRouteCount: UInt32 = {pm['route_count']}",
        f"public let wrosFeedbackRouteCount: UInt32 = {pm['feedback_route_count']}",
        f"public let wrosCommandRouteCount: UInt32 = {pm['command_route_count']}",
        f"public let wrosRtOpCount: UInt32 = {pm['rt_op_count']}",
        f"public let wrosNativeMethodCount: UInt32 = {pm['native_method_count']}",
    ]
    for cname, pid, _raw, _ver, _ros in pm["profiles"]:
        sw_lines.append(f"public let {dedupe_name('WROS_' + cname, used_sw)}: UInt32 = {pid}")
    for cname, tid, _hid, _raw in pm["wire_types"]:
        sw_lines.append(f"public let {dedupe_name('WROS_' + cname, used_sw)}: UInt32 = {tid}")
    for oc in pm["constants"]:
        sn = dedupe_name("WROS_" + oc["cname"], used_sw)
        if oc["kind"] == "str":
            sw_lines.append(f"public let {sn}: StaticString = {c_string_literal(oc['value'])}")
        else:
            sw_lines.append(f"public let {sn}: Int32 = {oc['value']}")
    sw_lines += [*emit_swift_domain(contract), *at["swift"], ""]
    out[f"include/u2rosv2/platform/{p}/swift/Robot.swift"] = "\n".join(sw_lines)

    # 5. MoonBit (`wros_platform_imports.c` + `robot.mbt`)
    out[f"include/u2rosv2/platform/{p}/moonbit/wros_platform_imports.c"] = c_bridge
    used_mbt = {
        "extension_module", "default_version", "default_profile_id",
        "profile_count", "wire_type_count", "official_record_count",
        "official_constant_count", "route_count", "feedback_route_count",
        "command_route_count", "rt_op_count", "native_method_count",
    }
    mbt = [
        f"// Complete {p} RobotClient, ObservationRecord, Official Parity, and DriverEnvelope for MoonBit",
        f'pub let extension_module : String = "{contract["extension_module"]}"',
        f"pub let default_version : UInt = {contract['default_version']}U",
        f"pub let default_profile_id : UInt = {contract['default_profile_id']}U",
        f"pub let profile_count : Int = {pm['profile_count']}",
        f"pub let wire_type_count : Int = {pm['wire_type_count']}",
        f"pub let official_record_count : Int = {pm['official_record_count']}",
        f"pub let official_constant_count : Int = {pm['official_constant_count']}",
        f"pub let route_count : Int = {pm['route_count']}",
        f"pub let feedback_route_count : Int = {pm['feedback_route_count']}",
        f"pub let command_route_count : Int = {pm['command_route_count']}",
        f"pub let rt_op_count : Int = {pm['rt_op_count']}",
        f"pub let native_method_count : Int = {pm['native_method_count']}",
    ]
    for cname, pid, _raw, _ver, _ros in pm["profiles"]:
        mbt.append(f"pub let {dedupe_name(cname.lower(), used_mbt)} : UInt = {pid}U")
    for cname, tid, _hid, _raw in pm["wire_types"]:
        mbt.append(f"pub let {dedupe_name(cname.lower(), used_mbt)} : UInt = {tid}U")
    for oc in pm["constants"]:
        mn = dedupe_name(oc["cname"].lower(), used_mbt)
        if oc["kind"] == "str":
            mbt.append(f"pub let {mn} : String = {c_string_literal(oc['value'])}")
        else:
            mbt.append(f"pub let {mn} : Int = {oc['value']}")
    mbt += [
        "",
        'extern "c" fn wros_mbt_version() -> UInt = "wros_plat_version"',
        'extern "c" fn wros_mbt_profile() -> UInt = "wros_plat_profile"',
        'extern "c" fn wros_mbt_verify_robot() -> Int = "wros_plat_verify_robot"',
        'extern "c" fn wros_mbt_verify_agp() -> Int = "wros_plat_verify_agp"',
        'extern "c" fn wros_mbt_verify_parity() -> Int = "wros_plat_verify_parity"',
        "",
        "pub fn client_version() -> UInt { wros_mbt_version() }",
        "pub fn client_profile() -> UInt { wros_mbt_profile() }",
        "pub fn verify_robot_client() -> Bool { wros_mbt_verify_robot() == 1 }",
        "pub fn verify_agp() -> Bool { wros_mbt_verify_agp() == 1 }",
        "pub fn verify_parity() -> Bool { wros_mbt_verify_parity() == 1 }",
        "",
        "pub fn agp_encode_page(flags : UInt, total_len : UInt64, page_offset : UInt, payload : Array[Int]) -> Array[Int]? {",
        "  if page_offset.to_uint64() + payload.length().to_uint64() > total_len { return None }",
        "  let out : Array[Int] = [0x41, 0x47, 0x50, 0x01]",
        "  for i = 0; i < 4; i = i + 1 { out.push(((flags >> (8 * i)) & 0xffU).to_int()) }",
        "  for i = 0; i < 8; i = i + 1 { out.push(((total_len >> (8 * i)) & 0xffUL).to_int()) }",
        "  for i = 0; i < 4; i = i + 1 { out.push(((page_offset >> (8 * i)) & 0xffU).to_int()) }",
        "  let plen = payload.length().to_uint()",
        "  for i = 0; i < 4; i = i + 1 { out.push(((plen >> (8 * i)) & 0xffU).to_int()) }",
        "  for i = 0; i < payload.length(); i = i + 1 { out.push(payload[i] & 0xff) }",
        "  Some(out)",
        "}",
        "",
        "pub fn agp_decode_page(frame : Array[Int]) -> (UInt, UInt64, UInt, Array[Int])? {",
        "  if frame.length() < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 { return None }",
        "  let mut fl : UInt = 0U; let mut tl : UInt64 = 0UL; let mut off : UInt = 0U; let mut pl : UInt = 0U",
        "  for i = 0; i < 4; i = i + 1 { fl = fl | ((frame[4 + i] & 0xff).to_uint() << (8 * i)) }",
        "  for i = 0; i < 8; i = i + 1 { tl = tl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i)) }",
        "  for i = 0; i < 4; i = i + 1 { off = off | ((frame[16 + i] & 0xff).to_uint() << (8 * i)) }",
        "  for i = 0; i < 4; i = i + 1 { pl = pl | ((frame[20 + i] & 0xff).to_uint() << (8 * i)) }",
        "  if 24UL + pl.to_uint64() != frame.length().to_uint64() { return None }",
        "  if off.to_uint64() + pl.to_uint64() > tl { return None }",
        "  let pay : Array[Int] = []",
        "  for i = 24; i < frame.length(); i = i + 1 { pay.push(frame[i] & 0xff) }",
        "  Some((fl, tl, off, pay))",
        "}",
        "",
        "pub fn agp_page_count(total_len : UInt64, page_cap : UInt) -> UInt64 {",
        "  if total_len == 0UL || page_cap == 0U { return 0UL }",
        "  let c = page_cap.to_uint64()",
        "  (total_len + c - 1UL) / c",
        "}",
        "",
        "pub fn driver_encode_command(seq : UInt64, payload : Array[Int]) -> Array[Int] {",
        "  let out : Array[Int] = []",
        "  for i = 0; i < 8; i = i + 1 {",
        "    out.push(((seq >> (8 * i)) & 0xffUL).to_int())",
        "  }",
        "  for i = 0; i < payload.length(); i = i + 1 {",
        "    out.push(payload[i] & 0xff)",
        "  }",
        "  out",
        "}",
        "",
        "pub fn driver_decode_feedback(frame : Array[Int]) -> (UInt64, Array[Int])? {",
        "  if frame.length() < 8 { return None }",
        "  let mut seq : UInt64 = 0",
        "  for i = 0; i < 8; i = i + 1 {",
        "    seq = seq | ((frame[i] & 0xff).to_uint64() << (8 * i))",
        "  }",
        "  let payload : Array[Int] = []",
        "  for i = 8; i < frame.length(); i = i + 1 {",
        "    payload.push(frame[i] & 0xff)",
        "  }",
        "  Some((seq, payload))",
        "}",
        "",
        *emit_moonbit_domain(contract),
        *at["moonbit"],
    ]
    out[f"include/u2rosv2/platform/{p}/moonbit/robot.mbt"] = "\n".join(mbt)


def render_c_sys_platform(record, contract: dict, root: Path) -> dict[str, str]:
    """Emit all 14 native/C-family language robot & client libraries for one platform."""
    out: dict[str, str] = {}
    _emit_c_and_cpp(record, contract, root, out)
    _emit_objc_and_objcpp(record, contract, out)
    _emit_rust(record, contract, out)
    _emit_zig(record, contract, root, out)
    _emit_odin(record, contract, out)
    _emit_d_and_nim(record, contract, out)
    _emit_c_bridge_langs(record, contract, out)
    return out
