"""Emit complete platform interfaces and RobotClient wrappers for managed, Wasm, JS/TS, and Python languages.

Covers 12 languages across all 36 non-generic platforms:
go, tinygo, java, kotlin, csharp, fsharp, visual-basic, as, js, typescript, py, wat.
"""
from __future__ import annotations

import json
from pathlib import Path

_ABI_CONTRACT = json.loads((Path(__file__).resolve().parents[1] / "abi/contract.json").read_text(encoding="utf-8"))

from contracts_loader import (
    compute_reading_offsets,
    fn_sym,
    named_profiles,
    named_wire_types,
    pascal_case,
    safe_field_name,
    sample_observation_bytes,
)
from domain_sdk_emitters import (
    emit_as_domain,
    emit_csharp_domain,
    emit_fsharp_domain,
    emit_go_domain,
    emit_java_and_kotlin_domain,
    emit_js_and_ts_domain,
    emit_python_domain,
    emit_vb_domain,
    emit_wat_domain,
)
from official_parity import (
    c_string_literal,
    dedupe_name,
    parity_context,
    wrap_code_items,
)

GO_TYPE = {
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

JAVA_TYPE = {
    "bool": "boolean",
    "i8": "int",
    "u8": "int",
    "i16": "int",
    "u16": "int",
    "i32": "int",
    "u32": "long",
    "i64": "long",
    "u64": "long",
    "f32": "float",
    "f64": "double",
}

CS_TYPE = {
    "bool": "bool",
    "i8": "sbyte",
    "u8": "byte",
    "i16": "short",
    "u16": "ushort",
    "i32": "int",
    "u32": "uint",
    "i64": "long",
    "u64": "ulong",
    "f32": "float",
    "f64": "double",
}

FS_TYPE = {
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
    "f64": "float",
}

VB_TYPE = {
    "bool": "Boolean",
    "i8": "SByte",
    "u8": "Byte",
    "i16": "Short",
    "u16": "UShort",
    "i32": "Integer",
    "u32": "UInteger",
    "i64": "Long",
    "u64": "ULong",
    "f32": "Single",
    "f64": "Double",
}

AS_TYPE = {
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

TS_TYPE = {
    "bool": "boolean",
    "i8": "number",
    "u8": "number",
    "i16": "number",
    "u16": "number",
    "i32": "number",
    "u32": "number",
    "i64": "bigint",
    "u64": "bigint",
    "f32": "number",
    "f64": "number",
}


def _go_camel(name: str) -> str:
    """Match all_languages_platform_native.camel(name, upper=True) for Go symbols."""
    parts = [part for part in name.replace("-", "_").split("_") if part]
    return "".join(part.capitalize() for part in parts) if parts else name


def _emit_unitree_go_obs(record, out: dict[str, str]) -> None:
    """Ensure unitree/go/observation/observation.go exists without modifying unitree/go/go.mod."""
    p = record.platform
    sample = record.example()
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
        "    case 1: return uint64(b[0])",
        "    case 2:",
        "        if big { return (uint64(b[0]) << 8) | uint64(b[1]) }",
        "        return uint64(b[0]) | (uint64(b[1]) << 8)",
        "    case 4:",
        "        if big { return (uint64(b[0]) << 24) | (uint64(b[1]) << 16) | (uint64(b[2]) << 8) | uint64(b[3]) }",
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
        "var SampleFrame = []byte{" + ", ".join(f"0x{b:02x}" for b in sample) + "}",
    ]
    for r in record.readings:
        t = GO_TYPE[r.field.type]
        fn_name = "Read" + _go_camel(r.name)
        idx_param = ", index int" if r.indexed else ""
        idx_expr = (f"index*{r.step} + {r.base}" if (r.indexed and r.step != 1) else ("index" if r.indexed else "0"))
        obs.append(f"func {fn_name}(data []byte{idx_param}) ({t}, bool) {{")
        if r.indexed:
            obs.append(f"    if index < 0 || index > 0x0fffffff {{ var z {t}; return z, false }}")
        obs.append(f"    bits, ok := project(data, {record.mode}, {r.number}, {idx_expr})")
        obs.append(f"    if !ok {{ var z {t}; return z, false }}")
        if r.field.type == "bool":
            obs.append("    return bits != 0, true")
        elif r.field.type == "f32":
            obs.append("    return math.Float32frombits(uint32(bits)), true")
        elif r.field.type == "f64":
            obs.append("    return math.Float64frombits(bits), true")
        else:
            obs.append(f"    return {t}(bits), true")
        obs.append("}")
    obs.append("")
    out[f"include/u2rosv2/platform/{p}/go/observation/observation.go"] = "\n".join(obs)


def _dedupe_const_name(raw_name: str, used: set[str]) -> str:
    name = raw_name
    if name in used:
        idx = 2
        while f"{name}_{idx}" in used:
            idx += 1
        name = f"{name}_{idx}"
    used.add(name)
    return name


def _emit_go_and_tinygo(record, contract: dict, root: Path, out: dict[str, str]) -> None:
    p = record.platform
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

    if p == "unitree":
        _emit_unitree_go_obs(record, out)

    wasm_go = [
        "//go:build wasm",
        "",
        f"// Package robot provides Wasm host extension bindings and RobotClient for {p}.",
        "package robot",
        "",
        f"//go:wasmimport {ext_mod} version",
        "func RawVersion() uint32",
        "",
    ]
    if has_prof:
        wasm_go += [
            f"//go:wasmimport {ext_mod} profile",
            "func RawProfile() uint32",
            "",
        ]
    wasm_go += [
        f"//go:wasmimport {ext_mod} {dec_fn}",
        "func RawDecode(typeID uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
        "",
        f"//go:wasmimport {ext_mod} {enc_fn}",
        "func RawEncode(typeAndOrder uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
        "",
    ]
    if has_rt:
        wasm_go += [
            f"//go:wasmimport {ext_mod} rt.compute",
            "func RawRtCompute(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
            "",
            f"//go:wasmimport {ext_mod} rt.validate",
            "func RawRtValidate(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
            "",
        ]
    for sym, go_fn in (
        ("feedback.submit", "RawFeedbackSubmit"),
        ("feedback.take", "RawFeedbackTake"),
        ("command.submit", "RawCommandSubmit"),
        ("command.result", "RawCommandResult"),
    ):
        wasm_go += [
            f"//go:wasmimport {ext_mod} {sym}",
            f"func {go_fn}(capability uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32",
            "",
        ]
    wasm_go += [
        "func Version() uint32 { return RawVersion() }",
        "func Profile() uint32 {" + (" return RawProfile() }" if has_prof else " return 0 }"),
        "func Encode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {",
        "    return RawEncode(selector, memory, input, size, output, capacity, resultSize)",
        "}",
        "func Decode(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {",
        "    return RawDecode(selector, memory, input, size, output, capacity, resultSize)",
        "}",
    ]
    if has_rt:
        wasm_go += [
            "func Compute(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {",
            "    return RawRtCompute(selector, memory, input, size, output, capacity, resultSize)",
            "}",
            "func Validate(selector uint64, memory uint32, input, size, output, capacity, resultSize uint64) uint32 {",
            "    return RawRtValidate(selector, memory, input, size, output, capacity, resultSize)",
            "}",
        ]
    wasm_go.append("")
    out[f"include/u2rosv2/platform/{p}/go/robot/robot_wasm.go"] = "\n".join(wasm_go)

    cl = [
        "//go:build wasm",
        "",
        "package robot",
        "",
        "import (",
        '    "math"',
    ]
    cl += [
        '    "strings"',
        '    "unsafe"',
        f'    "github.com/UlteSoft/uwvm2-ros-sdk-v2/{p}/observation"',
        ")",
        "",
        "const (",
        f'    ExtensionModule  = "{ext_mod}"',
        f"    DefaultVersion   = uint32({def_ver})",
        f"    DefaultProfileID = uint32({def_prof})",
        f"    HasProfile       = {'true' if has_prof else 'false'}",
        f"    HasRT            = {'true' if has_rt else 'false'}",
        "    BigEndianCDRFlag = uint64(1) << 32",
        "    RMWBufferFlag    = uint64(1) << 33",
        f"    ProfileCount          = {pm['profile_count']}",
        f"    WireTypeCount         = {pm['wire_type_count']}",
        f"    OfficialRecordCount   = {pm['official_record_count']}",
        f"    OfficialConstantCount = {pm['official_constant_count']}",
        f"    RouteCount            = {pm['route_count']}",
        f"    RouteSampleCount      = {pm['route_sample_count']}",
        f"    FeedbackRouteCount    = {pm['feedback_route_count']}",
        f"    CommandRouteCount     = {pm['command_route_count']}",
        f"    RtOpCount             = {pm['rt_op_count']}",
        f"    NativeMethodCount     = {pm['native_method_count']}",
    ]
    used_go = {
        "ExtensionModule", "DefaultVersion", "DefaultProfileID",
        "HasProfile", "HasRT", "BigEndianCDRFlag", "RMWBufferFlag",
        "ProfileCount", "WireTypeCount", "OfficialRecordCount",
        "OfficialConstantCount", "RouteCount", "RouteSampleCount",
        "FeedbackRouteCount", "CommandRouteCount",
        "RtOpCount", "NativeMethodCount",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        go_cname = _dedupe_const_name(pascal_case(cname), used_go)
        cl.append(f"    {go_cname} = uint32({pid})")
    for cname, tid, _hid, _raw in wire_types:
        go_cname = _dedupe_const_name(pascal_case(cname), used_go)
        cl.append(f"    {go_cname} = uint32({tid})")
    for oc in pm["constants"]:
        go_cname = _dedupe_const_name(pascal_case(oc["cname"]), used_go)
        if oc["kind"] == "str":
            cl.append(f"    {go_cname} = {c_string_literal(oc['value'])}")
        else:
            cl.append(f"    {go_cname} = int32({oc['value']})")
    cl += [
        ")",
        "",
        "var sampleFrameBytes = []byte{" + ", ".join(f"0x{b:02x}" for b in sample) + "}",
        "",
        "func SampleFrame() []byte {",
        "    cp := make([]byte, len(sampleFrameBytes))",
        "    copy(cp, sampleFrameBytes)",
        "    return cp",
        "}",
        "",
        "type ObservationRecord struct {",
        '    wire []byte',
        f"    positions [{len(offsets)}]int",
    ]
    for r in offsets:
        cl.append(f"    {_go_camel(r['name'])} {GO_TYPE[r['field_type']]}")
    cl += [
        "}",
        "",
        "func SampleObservation() ObservationRecord {",
        "    return ObservationRecord{",
    ]
    for r in offsets:
        ft = r["field_type"]
        v = r["sample"]
        lit = ("true" if v else "false") if ft == "bool" else (f"{GO_TYPE[ft]}({float(v)!r})" if ft in ("f32", "f64") else f"{GO_TYPE[ft]}({int(v)})")
        cl.append(f"        {_go_camel(r['name'])}: {lit},")
    cl += [
        "    }",
        "}",
        "",
        "func DecodeObservation(data []byte) (ObservationRecord, bool) {",
        "    var rec ObservationRecord",
    ]
    if offsets:
        reqs_go = ", ".join(
            f"{{{r['field_number']}, {1 * r['step'] + r['base'] if r['indexed'] else 0}}}"
            for r in offsets
        )
        cl = cl[:-2] + [
            f"var sampleObsReqs = [][2]int{{{reqs_go}}}",
            "",
            "func DecodeObservation(data []byte) (ObservationRecord, bool) {",
            "    var rec ObservationRecord",
            f"    var bits [{len(offsets)}]uint64",
            '    data = append([]byte(nil), data...)',
            f"    if !observation.ProjectBatchAt(data, {record.mode}, sampleObsReqs, bits[:], rec.positions[:]) {{ return rec, false }}",
            '    rec.wire = data',
        ]
        for i, r in enumerate(offsets):
            ft = r["field_type"]
            conv = {
                "bool": f"bits[{i}] != 0",
                "f32": f"math.Float32frombits(uint32(bits[{i}]))",
                "f64": f"math.Float64frombits(bits[{i}])",
            }.get(ft, f"{GO_TYPE[ft]}(bits[{i}])")
            cl.append(f"    rec.{_go_camel(r['name'])} = {conv}")
    cl += [
        "    return rec, true",
        "}",
        "",
        "func (rec ObservationRecord) Encode(out []byte) (int, bool) {",
        "    wire := rec.wire",
        "    if wire == nil { wire = sampleFrameBytes }",
        "    if len(out) < len(wire) { return 0, false }",
        "    copy(out, wire)",
    ]
    for i, r in enumerate(offsets):
        fld = f"rec.{_go_camel(r['name'])}"
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        cl.append(f"    at{i} := {r['byte_offset']}")
        cl.append(f"    if rec.wire != nil {{ at{i} = rec.positions[{i}] }}")
        if ft == "bool":
            cl.append(f"    if {fld} {{ out[{boff}] = 1 }} else {{ out[{boff}] = 0 }}")
        elif fw == 1:
            cl.append(f"    out[{boff}] = byte({fld})")
        else:
            if ft == "f32":
                bits_expr = f"uint64(math.Float32bits({fld}))"
            elif ft == "f64":
                bits_expr = f"math.Float64bits({fld})"
            else:
                bits_expr = f"uint64({fld})"
            cl.append(f"    {{ bw := {bits_expr}")
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                cl.append(f"      out[{boff}+{k}] = byte(bw >> {sh})")
            cl.append("    }")
        if fw > 1 and record.mode in (1, 3):
            guard = "len(wire) != 32 && " if record.mode == 3 else ""
            cl.append(f"    if {guard}wire[1] == 0 {{ for a, b := {boff}, {boff}+{fw-1}; a < b; a, b = a+1, b-1 {{ out[a], out[b] = out[b], out[a] }} }}")
    cl += [
        "    return len(wire), true",
        "}",
        "",
        "func EncodeCommandEnvelope(seq uint64, payload, out []byte) (int, bool) {",
        "    need := 8 + len(payload)",
        "    if len(out) < need { return 0, false }",
        "    out[0], out[1], out[2], out[3] = byte(seq), byte(seq>>8), byte(seq>>16), byte(seq>>24)",
        "    out[4], out[5], out[6], out[7] = byte(seq>>32), byte(seq>>40), byte(seq>>48), byte(seq>>56)",
        "    copy(out[8:need], payload)",
        "    return need, true",
        "}",
        "",
        "func DecodeFeedbackEnvelope(frame []byte) (uint64, []byte, bool) {",
        "    if len(frame) < 8 { return 0, nil, false }",
        "    seq := uint64(frame[0]) | (uint64(frame[1]) << 8) | (uint64(frame[2]) << 16) | (uint64(frame[3]) << 24) |",
        "        (uint64(frame[4]) << 32) | (uint64(frame[5]) << 40) | (uint64(frame[6]) << 48) | (uint64(frame[7]) << 56)",
        "    cp := make([]byte, len(frame)-8)",
        "    copy(cp, frame[8:])",
        "    return seq, cp, true",
        "}",
        "",
        "type RobotClient struct {",
        "    MemoryIndex uint32",
        "    Capability  uint64",
        "}",
        "",
        "func NewClient(memoryIndex uint32, capability uint64) RobotClient {",
        "    return RobotClient{MemoryIndex: memoryIndex, Capability: capability}",
        "}",
        "",
        "func (c RobotClient) Version() uint32 { return RawVersion() }",
        "func (c RobotClient) Profile() uint32 { return Profile() }",
        "",
        "var wrosKeepAliveSink any",
        "",
        "//go:noinline",
        "func wrosKeepAlive(v any) {",
        "    wrosKeepAliveSink = v",
        "    wrosKeepAliveSink = nil",
        "}",
        "",
        "func sliceAddr(b []byte, dummy *[1]byte) (uint64, uint64) {",
        "    if len(b) == 0 {",
        "        return uint64(uintptr(unsafe.Pointer(&dummy[0]))), 0",
        "    }",
        "    return uint64(uintptr(unsafe.Pointer(&b[0]))), uint64(len(b))",
        "}",
        "",
        "func (c RobotClient) EncodeWire(typeID uint32, bigEndian bool, src, dst []byte) (int, uint32) {",
        "    var d1, d2 [1]byte",
        "    var written uint64",
        "    sp, sl := sliceAddr(src, &d1)",
        "    dp, dl := sliceAddr(dst, &d2)",
        "    sel := uint64(typeID)",
        "    if bigEndian { sel |= BigEndianCDRFlag }",
        "    if c.MemoryIndex != 0 { return 0, 22 }",
        "    st := RawEncode(sel, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))",
        "    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)",
        "    return int(written), st",
        "}",
        "",
        "func (c RobotClient) DecodeWire(typeID uint32, rmwBuffer bool, src, dst []byte) (int, uint32) {",
        "    var d1, d2 [1]byte",
        "    var written uint64",
        "    sp, sl := sliceAddr(src, &d1)",
        "    dp, dl := sliceAddr(dst, &d2)",
        "    sel := uint64(typeID)",
        "    if rmwBuffer { sel |= RMWBufferFlag }",
        "    if c.MemoryIndex != 0 { return 0, 22 }",
        "    st := RawDecode(sel, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))",
        "    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)",
        "    return int(written), st",
        "}",
    ]
    if has_rt:
        for m_name, raw_fn in (("RtCompute", "RawRtCompute"), ("RtValidate", "RawRtValidate")):
            cl += [
                "",
                f"func (c RobotClient) {m_name}(selector uint64, src, dst []byte) (int, uint32) {{",
                "    var d1, d2 [1]byte",
                "    var written uint64",
                "    sp, sl := sliceAddr(src, &d1)",
                "    dp, dl := sliceAddr(dst, &d2)",
                "    if c.MemoryIndex != 0 { return 0, 22 }",
                f"    st := {raw_fn}(selector, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))",
                "    wrosKeepAlive(src); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)",
                "    return int(written), st",
                "}",
            ]
    for m_name, raw_fn in (
        ("FeedbackSubmit", "RawFeedbackSubmit"),
        ("FeedbackTake", "RawFeedbackTake"),
        ("CommandSubmit", "RawCommandSubmit"),
        ("CommandResult", "RawCommandResult"),
    ):
        cl += [
            "",
            f"func (c RobotClient) {m_name}(req, dst []byte) (int, uint32) {{",
            "    var d1, d2 [1]byte",
            "    var written uint64",
            "    sp, sl := sliceAddr(req, &d1)",
            "    dp, dl := sliceAddr(dst, &d2)",
            "    if c.MemoryIndex != 0 { return 0, 22 }",
            f"    st := {raw_fn}(c.Capability, c.MemoryIndex, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))",
            "    wrosKeepAlive(req); wrosKeepAlive(dst); wrosKeepAlive(&d1); wrosKeepAlive(&d2); wrosKeepAlive(&written)",
            "    return int(written), st",
            "}",
        ]
    cl += [
        "",
        "var officialRecordChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in pm["record_chunks"]],
        "}",
        "var routeChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in pm["route_chunks"]],
        "}",
        "var feedbackRouteChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in pm["feedback_route_chunks"]],
        "}",
        "var commandRouteChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in pm["command_route_chunks"]],
        "}",
        "",
        "func buildChunkSet(chunks []string) map[string]struct{} {",
        "    m := make(map[string]struct{})",
        "    for _, ch := range chunks {",
        "        for _, part := range strings.Split(ch, \",\") {",
        "            if part != \"\" { m[part] = struct{}{} }",
        "        }",
        "    }",
        "    return m",
        "}",
        "",
        "var officialRecordSet = buildChunkSet(officialRecordChunks)",
        "var routeSet = buildChunkSet(routeChunks)",
        "var feedbackRouteSet = buildChunkSet(feedbackRouteChunks)",
        "var commandRouteSet = buildChunkSet(commandRouteChunks)",
        "",
        "func HasOfficialRecord(name string) bool { _, ok := officialRecordSet[name]; return ok }",
        "func HasRoute(endpoint string) bool { _, ok := routeSet[endpoint]; return ok }",
        "func RouteRole(endpoint string) string {",
        "    if _, ok := feedbackRouteSet[endpoint]; ok { return \"feedback\" }",
        "    if _, ok := commandRouteSet[endpoint]; ok { return \"command\" }",
        "    return \"\"",
        "}",
        "func AgpPageCount(totalLen uint64, pageCap uint32) uint64 {",
        "    if totalLen == 0 || pageCap == 0 { return 0 }",
        "    c := uint64(pageCap)",
        "    return (totalLen - 1) / c + 1",
        "}",
        "",
        "func RtOpName(typeID uint32) (string, bool) {",
    ]
    if pm["rt_ops"]:
        cl.append("    switch typeID {")
        seen_rt_go: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_go:
                continue
            seen_rt_go.add(tid)
            cl.append(f"    case {tid}: return {c_string_literal(str(op['op_name']))}, true")
        cl += ["    }", '    return "", false']
    else:
        cl.append('    return "", false')
    cl += [
        "}",
        "",
        "type AgpPage struct {",
        "    Flags      uint32",
        "    TotalLen   uint64",
        "    PageOffset uint32",
        "    PageLen    uint32",
        "    Payload    []byte",
        "}",
        "",
        "func EncodeAgpPage(flags uint32, totalLen uint64, pageOffset uint32, payload, out []byte) (int, bool) {",
        "    if uint64(len(payload)) > 0xffffffff { return 0, false }",
        "    if uint64(pageOffset)+uint64(len(payload)) > totalLen { return 0, false }",
        "    need := 24 + len(payload)",
        "    if len(out) < need { return 0, false }",
        "    out[0], out[1], out[2], out[3] = 0x41, 0x47, 0x50, 0x01",
        "    out[4], out[5], out[6], out[7] = byte(flags), byte(flags>>8), byte(flags>>16), byte(flags>>24)",
        "    out[8], out[9], out[10], out[11] = byte(totalLen), byte(totalLen>>8), byte(totalLen>>16), byte(totalLen>>24)",
        "    out[12], out[13], out[14], out[15] = byte(totalLen>>32), byte(totalLen>>40), byte(totalLen>>48), byte(totalLen>>56)",
        "    out[16], out[17], out[18], out[19] = byte(pageOffset), byte(pageOffset>>8), byte(pageOffset>>16), byte(pageOffset>>24)",
        "    plen := uint32(len(payload))",
        "    out[20], out[21], out[22], out[23] = byte(plen), byte(plen>>8), byte(plen>>16), byte(plen>>24)",
        "    copy(out[24:need], payload)",
        "    return need, true",
        "}",
        "",
        "func DecodeAgpPage(frame []byte) (AgpPage, bool) {",
        "    var res AgpPage",
        "    if len(frame) < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01 {",
        "        return res, false",
        "    }",
        "    flags := uint32(frame[4]) | (uint32(frame[5]) << 8) | (uint32(frame[6]) << 16) | (uint32(frame[7]) << 24)",
        "    totalLen := uint64(frame[8]) | (uint64(frame[9]) << 8) | (uint64(frame[10]) << 16) | (uint64(frame[11]) << 24) |",
        "        (uint64(frame[12]) << 32) | (uint64(frame[13]) << 40) | (uint64(frame[14]) << 48) | (uint64(frame[15]) << 56)",
        "    off := uint32(frame[16]) | (uint32(frame[17]) << 8) | (uint32(frame[18]) << 16) | (uint32(frame[19]) << 24)",
        "    plen := uint32(frame[20]) | (uint32(frame[21]) << 8) | (uint32(frame[22]) << 16) | (uint32(frame[23]) << 24)",
        "    if 24+uint64(plen) != uint64(len(frame)) { return res, false }",
        "    if uint64(off)+uint64(plen) > totalLen { return res, false }",
        "    cp := make([]byte, plen)",
        "    copy(cp, frame[24:])",
        "    return AgpPage{Flags: flags, TotalLen: totalLen, PageOffset: off, PageLen: plen, Payload: cp}, true",
        "}",
        "",
        "func (c RobotClient) DecodeObservation(data []byte) (ObservationRecord, bool) { return DecodeObservation(data) }",
        "func (c RobotClient) EncodeObservation(rec ObservationRecord, out []byte) (int, bool) { return rec.Encode(out) }",
        "func (c RobotClient) SubmitCommandSeq(seq uint64, payload, dst []byte) (int, uint32) {",
        "    env := make([]byte, 8+len(payload))",
        "    n, ok := EncodeCommandEnvelope(seq, payload, env)",
        "    if !ok { return 0, 22 }",
        "    return c.CommandSubmit(env[:n], dst)",
        "}",
        "func (c RobotClient) SubmitFeedbackSeq(seq uint64, payload, dst []byte) (int, uint32) {",
        "    env := make([]byte, 8+len(payload))",
        "    n, ok := EncodeCommandEnvelope(seq, payload, env)",
        "    if !ok { return 0, 22 }",
        "    return c.FeedbackSubmit(env[:n], dst)",
        "}",
        "func (c RobotClient) EncodeObservationWire(rec ObservationRecord, typeID uint32, bigEndian bool, dst []byte) (int, uint32) {",
        "    size := len(sampleFrameBytes)",
        "    if rec.wire != nil { size = len(rec.wire) }",
        "    raw := make([]byte, size)",
        "    n, ok := rec.Encode(raw)",
        "    if !ok { return 0, 22 }",
        "    return c.EncodeWire(typeID, bigEndian, raw[:n], dst)",
        "}",
        "",
        *emit_go_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/go/robot/client.go"] = "\n".join(cl)


def _emit_java_and_kotlin(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_sym = fn_sym(contract["encode_fn"])
    dec_sym = fn_sym(contract["decode_fn"])
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    j = [
        f"package u2rosv2.platform.{ident};",
        "",
        "import org.teavm.interop.Address;",
        "import org.teavm.interop.Import;",
        "",
        f"/** Complete Wasm extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for {p}. */",
        "public final class Robot {",
        "    private Robot() {}",
        "",
        f'    public static final String EXTENSION_MODULE = "{ext_mod}";',
        f"    public static final int DEFAULT_VERSION = (int)({def_ver}L);",
        f"    public static final int DEFAULT_PROFILE_ID = (int)({def_prof}L);",
        f"    public static final boolean HAS_PROFILE = {'true' if has_prof else 'false'};",
        f"    public static final boolean HAS_RT = {'true' if has_rt else 'false'};",
        "    public static final long BIG_ENDIAN_CDR_FLAG = 1L << 32;",
        "    public static final long RMW_BUFFER_FLAG = 1L << 33;",
        f"    public static final int PROFILE_COUNT = {pm['profile_count']};",
        f"    public static final int WIRE_TYPE_COUNT = {pm['wire_type_count']};",
        f"    public static final int OFFICIAL_RECORD_COUNT = {pm['official_record_count']};",
        f"    public static final int OFFICIAL_CONSTANT_COUNT = {pm['official_constant_count']};",
        f"    public static final int ROUTE_COUNT = {pm['route_count']};",
        f"    public static final int ROUTE_SAMPLE_COUNT = {pm['route_sample_count']};",
        f"    public static final int FEEDBACK_ROUTE_COUNT = {pm['feedback_route_count']};",
        f"    public static final int COMMAND_ROUTE_COUNT = {pm['command_route_count']};",
        f"    public static final int RT_OP_COUNT = {pm['rt_op_count']};",
        f"    public static final int NATIVE_METHOD_COUNT = {pm['native_method_count']};",
    ]
    used_java = {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR_FLAG", "RMW_BUFFER_FLAG",
        "PROFILE_COUNT", "WIRE_TYPE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        jc = _dedupe_const_name(cname, used_java)
        j.append(f"    public static final int {jc} = (int)({pid}L);")
    for cname, tid, _hid, _raw in wire_types:
        jc = _dedupe_const_name(cname, used_java)
        j.append(f"    public static final int {jc} = (int)({tid}L);")
    for oc in pm["constants"]:
        jc = _dedupe_const_name(oc["cname"], used_java)
        if oc["kind"] == "str":
            j.append(f"    public static final String {jc} = {c_string_literal(oc['value'])};")
        else:
            j.append(f"    public static final int {jc} = {oc['value']};")
    j += [
        "",
        "    private static String officialRecordChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["record_chunks"])],
        '            default: return "";',
        "        }",
        "    }",
        "    private static String routeChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["route_chunks"])],
        '            default: return "";',
        "        }",
        "    }",
        "    private static String feedbackRouteChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["feedback_route_chunks"])],
        '            default: return "";',
        "        }",
        "    }",
        "    private static String commandRouteChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["command_route_chunks"])],
        '            default: return "";',
        "        }",
        "    }",
        "    private static void fillChunkSet(java.util.HashSet<String> set, String ch) {",
        "        int s = 0, n = ch.length();",
        "        while (s < n) {",
        "            int c = ch.indexOf(',', s);",
        "            if (c < 0) c = n;",
        "            if (c > s) set.add(ch.substring(s, c));",
        "            s = c + 1;",
        "        }",
        "    }",
        "    private static final java.util.HashSet<String> OFFICIAL_RECORD_SET = new java.util.HashSet<>();",
        "    private static final java.util.HashSet<String> ROUTE_SET = new java.util.HashSet<>();",
        "    private static final java.util.HashSet<String> FEEDBACK_ROUTE_SET = new java.util.HashSet<>();",
        "    private static final java.util.HashSet<String> COMMAND_ROUTE_SET = new java.util.HashSet<>();",
        "    static {",
        f"        for (int i = 0; i < {len(pm['record_chunks'])}; ++i) fillChunkSet(OFFICIAL_RECORD_SET, officialRecordChunk(i));",
        f"        for (int i = 0; i < {len(pm['route_chunks'])}; ++i) fillChunkSet(ROUTE_SET, routeChunk(i));",
        f"        for (int i = 0; i < {len(pm['feedback_route_chunks'])}; ++i) fillChunkSet(FEEDBACK_ROUTE_SET, feedbackRouteChunk(i));",
        f"        for (int i = 0; i < {len(pm['command_route_chunks'])}; ++i) fillChunkSet(COMMAND_ROUTE_SET, commandRouteChunk(i));",
        "    }",
        "    public static boolean hasOfficialRecord(String name) {",
        "        return name != null && !name.isEmpty() && OFFICIAL_RECORD_SET.contains(name);",
        "    }",
        "    public static boolean hasRoute(String endpoint) {",
        "        return endpoint != null && !endpoint.isEmpty() && ROUTE_SET.contains(endpoint);",
        "    }",
        "    public static String routeRole(String endpoint) {",
        '        if (endpoint == null || endpoint.isEmpty()) return null;',
        '        if (FEEDBACK_ROUTE_SET.contains(endpoint)) return "feedback";',
        '        if (COMMAND_ROUTE_SET.contains(endpoint)) return "command";',
        "        return null;",
        "    }",
        "    public static long agpPageCount(long totalLen, int pageCap) {",
        "        if (totalLen == 0L || pageCap == 0) return 0L;",
        "        long c = pageCap & 0xFFFFFFFFL;",
        "        return Long.divideUnsigned(totalLen - 1L, c) + 1L;",
        "    }",
        "    public static String rtOpName(int typeId) {",
    ]
    if pm["rt_ops"]:
        j.append("        switch (typeId) {")
        seen_rt_j: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_j:
                continue
            seen_rt_j.add(tid)
            signed_tid = tid if tid < (1 << 31) else tid - (1 << 32)
            j.append(f"            case {signed_tid}: return {c_string_literal(str(op['op_name']))};")
        j += ["            default: return null;", "        }"]
    else:
        j.append("        return null;")
    j += [
        "    }",
        "",
        "    public static final class AgpPage {",
        "        public final int flags;",
        "        public final long totalLen;",
        "        public final int pageOffset;",
        "        public final int pageLen;",
        "        public final byte[] payload;",
        "        public AgpPage(int flags, long totalLen, int pageOffset, int pageLen, byte[] payload) {",
        "            this.flags = flags; this.totalLen = totalLen; this.pageOffset = pageOffset;",
        "            this.pageLen = pageLen; this.payload = payload;",
        "        }",
        "        public static int encode(int flags, long totalLen, int pageOffset, byte[] payload, byte[] out) {",
        "            int plen = payload == null ? 0 : payload.length;",
        "            long offU = ((long)pageOffset) & 0xffffffffL;",
        "            if (Long.compareUnsigned(offU + (long)plen, totalLen) > 0 || out == null || (long)out.length < 24L + (long)plen) return -1;",
        "            out[0] = (byte)0x41; out[1] = (byte)0x47; out[2] = (byte)0x50; out[3] = (byte)0x01;",
        "            out[4] = (byte)flags; out[5] = (byte)(flags >>> 8); out[6] = (byte)(flags >>> 16); out[7] = (byte)(flags >>> 24);",
        "            out[8] = (byte)totalLen; out[9] = (byte)(totalLen >>> 8); out[10] = (byte)(totalLen >>> 16); out[11] = (byte)(totalLen >>> 24);",
        "            out[12] = (byte)(totalLen >>> 32); out[13] = (byte)(totalLen >>> 40); out[14] = (byte)(totalLen >>> 48); out[15] = (byte)(totalLen >>> 56);",
        "            out[16] = (byte)pageOffset; out[17] = (byte)(pageOffset >>> 8); out[18] = (byte)(pageOffset >>> 16); out[19] = (byte)(pageOffset >>> 24);",
        "            out[20] = (byte)plen; out[21] = (byte)(plen >>> 8); out[22] = (byte)(plen >>> 16); out[23] = (byte)(plen >>> 24);",
        "            if (plen > 0) System.arraycopy(payload, 0, out, 24, plen);",
        "            return 24 + plen;",
        "        }",
        "        public static AgpPage decode(byte[] frame) {",
        "            if (frame == null || frame.length < 24 || frame[0] != (byte)0x41 || frame[1] != (byte)0x47 || frame[2] != (byte)0x50 || frame[3] != (byte)0x01) return null;",
        "            int flags = (frame[4] & 0xff) | ((frame[5] & 0xff) << 8) | ((frame[6] & 0xff) << 16) | ((frame[7] & 0xff) << 24);",
        "            long tlen = (frame[8] & 0xffL) | ((long)(frame[9] & 0xff) << 8) | ((long)(frame[10] & 0xff) << 16) | ((long)(frame[11] & 0xff) << 24) |",
        "                ((long)(frame[12] & 0xff) << 32) | ((long)(frame[13] & 0xff) << 40) | ((long)(frame[14] & 0xff) << 48) | ((long)(frame[15] & 0xff) << 56);",
        "            int off = (frame[16] & 0xff) | ((frame[17] & 0xff) << 8) | ((frame[18] & 0xff) << 16) | ((frame[19] & 0xff) << 24);",
        "            int plen = (frame[20] & 0xff) | ((frame[21] & 0xff) << 8) | ((frame[22] & 0xff) << 16) | ((frame[23] & 0xff) << 24);",
        "            long plenU = ((long)plen) & 0xffffffffL;",
        "            long offU = ((long)off) & 0xffffffffL;",
        "            if (24L + plenU != (long)frame.length || Long.compareUnsigned(offU + plenU, tlen) > 0) return null;",
        "            byte[] pay = new byte[frame.length - 24];",
        "            if (pay.length > 0) System.arraycopy(frame, 24, pay, 0, pay.length);",
        "            return new AgpPage(flags, tlen, off, plen, pay);",
        "        }",
        "    }",
    ]

    j += [
        "",
        '    @Import(name = "wros_java_addr")',
        "    private static native long addrOf(Address p);",
        "",
        f'    @Import(name = "wros_java_plat_{ident}_version")',
        "    public static native int rawVersion();",
    ]
    if has_prof:
        j += [
            f'    @Import(name = "wros_java_plat_{ident}_profile")',
            "    public static native int rawProfile();",
        ]
    else:
        j.append("    public static int rawProfile() { return 0; }")

    j += [
        f'    @Import(name = "wros_java_plat_{ident}_{dec_sym}")',
        "    public static native int rawDecode(long typeId, int memory, long src, long size, long out, long cap, long written);",
        f'    @Import(name = "wros_java_plat_{ident}_{enc_sym}")',
        "    public static native int rawEncode(long typeAndOrder, int memory, long src, long size, long out, long cap, long written);",
    ]
    if has_rt:
        j += [
            f'    @Import(name = "wros_java_plat_{ident}_rt_compute")',
            "    public static native int rawRtCompute(long selector, int memory, long src, long size, long out, long cap, long written);",
            f'    @Import(name = "wros_java_plat_{ident}_rt_validate")',
            "    public static native int rawRtValidate(long selector, int memory, long src, long size, long out, long cap, long written);",
        ]
    for c_sym, j_fn in (
        ("feedback_submit", "rawFeedbackSubmit"),
        ("feedback_take", "rawFeedbackTake"),
        ("command_submit", "rawCommandSubmit"),
        ("command_result", "rawCommandResult"),
    ):
        j += [
            f'    @Import(name = "wros_java_plat_{ident}_{c_sym}")',
            f"    public static native int {j_fn}(long cap, int memory, long req, long size, long out, long capOut, long written);",
        ]

    sample_java = ", ".join(f"(byte)0x{b:02x}" for b in sample)
    j += [
        "",
        f"    private static final byte[] SAMPLE_FRAME_BYTES = new byte[]{{{sample_java}}};",
        "    public static byte[] sampleFrame() {",
        "        return SAMPLE_FRAME_BYTES.clone();",
        "    }",
        "",
        "    public static final class ObservationRecord {",
        '        private byte[] wire;',
        '        private int[] positions;',
        '        public int encodedSize() { return wire == null ? SAMPLE_FRAME_BYTES.length : wire.length; }',
    ]
    for r in offsets:
        fname = safe_field_name("java", r["name"])
        j.append(f"        public {JAVA_TYPE[r['field_type']]} {fname};")
    j += [
        "",
        "        public static ObservationRecord sample() {",
        "            ObservationRecord rec = new ObservationRecord();",
    ]
    for r in offsets:
        fname = safe_field_name("java", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            lit = "true" if v else "false"
        elif ft == "f32":
            lit = f"{float(v)!r}f"
        elif ft == "f64":
            lit = f"{float(v)!r}"
        elif ft in ("u32", "i64"):
            lit = f"{int(v)}L"
        elif ft == "u64":
            u = int(v)
            s64 = u - (1 << 64) if u >= (1 << 63) else u
            lit = "-9223372036854775808L" if s64 == -(1 << 63) else f"{s64}L"
        else:
            lit = str(int(v))
        j.append(f"            rec.{fname} = {lit};")
    j += [
        "            return rec;",
        "        }",
        "",
    ]
    if offsets:
        reqs_java = ", ".join(
            f"{r['field_number']}, {1 * r['step'] + r['base'] if r['indexed'] else 0}"
            for r in offsets
        )
        j += [
            f"        private static final int[] OBS_REQS_FLAT = new int[]{{{reqs_java}}};",
            "",
            "        public static ObservationRecord decode(byte[] data) {",
            "            if (data == null) return null;",
            f"            long[] bits = new long[{len(offsets)}];",
            '            data = data.clone();',
            '            int[] positions = new int[bits.length];',
            f"            if (!Observation.projectBatch(data, data.length, {record.mode}, OBS_REQS_FLAT, bits, positions)) return null;",
            "            ObservationRecord rec = new ObservationRecord();",
            '            rec.wire = data; rec.positions = positions;',
        ]
        for i, r in enumerate(offsets):
            fname = safe_field_name("java", r["name"])
            ft = r["field_type"]
            bv = f"bits[{i}]"
            conv = {
                "bool": f"({bv} != 0L)",
                "i8": f"(int)(byte)({bv} & 0xffL)",
                "u8": f"(int)({bv} & 0xffL)",
                "i16": f"(int)(short)({bv} & 0xffffL)",
                "u16": f"(int)({bv} & 0xffffL)",
                "i32": f"(int)({bv} & 0xffffffffL)",
                "u32": f"({bv} & 0xffffffffL)",
                "i64": bv,
                "u64": bv,
                "f32": f"Float.intBitsToFloat((int)({bv} & 0xffffffffL))",
                "f64": f"Double.longBitsToDouble({bv})",
            }[ft]
            j.append(f"            rec.{fname} = {conv};")
    else:
        j += [
            "        public static ObservationRecord decode(byte[] data) {",
            "            if (data == null) return null;",
            "            ObservationRecord rec = new ObservationRecord();",
        ]
    j += [
        "            return rec;",
        "        }",
        "",
        "        public int encode(byte[] out) {",
        '            byte[] frame = wire == null ? SAMPLE_FRAME_BYTES : wire;',
        "            if (out == null || out.length < frame.length) return -1;",
        "            System.arraycopy(frame, 0, out, 0, frame.length);",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("java", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        j.append(f"            int at{i} = wire == null ? {r['byte_offset']} : positions[{i}];")
        if ft == "bool":
            j.append(f"            out[{boff}] = (byte)(this.{fname} ? 1 : 0);")
        elif fw == 1:
            j.append(f"            out[{boff}] = (byte)(this.{fname} & 0xff);")
        else:
            if ft == "f32":
                bits_e = f"(Float.floatToRawIntBits(this.{fname}) & 0xffffffffL)"
            elif ft == "f64":
                bits_e = f"Double.doubleToRawLongBits(this.{fname})"
            else:
                bits_e = f"((long)this.{fname})"
            j.append(f"            {{ long bw = {bits_e};")
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                j.append(f"              out[{boff} + {k}] = (byte)((bw >>> {sh}) & 0xffL);")
            j.append("            }")
        if fw > 1 and record.mode in (1, 3):
            cond = "frame.length != 32 && " if record.mode == 3 else ""
            j.append(f"            if ({cond}frame[1] == 0) {{")
            j.append(f"                for (int a = {boff}, b = {boff} + {fw-1}; a < b; ++a, --b) {{")
            j.append("                    byte tmp = out[a]; out[a] = out[b]; out[b] = tmp;")
            j.append("                }")
            j.append("            }")
    j += [
        "            return frame.length;",
        "        }",
        "    }",
        "",
        "    public static final class DriverEnvelope {",
        "        private DriverEnvelope() {}",
        "",
        "        public static int encodeCommand(long sequence, byte[] payload, byte[] out) {",
        "            int plen = payload == null ? 0 : payload.length;",
        "            if (out == null || (long)out.length < 8L + (long)plen) return -1;",
        "            out[0] = (byte)sequence; out[1] = (byte)(sequence >>> 8); out[2] = (byte)(sequence >>> 16); out[3] = (byte)(sequence >>> 24);",
        "            out[4] = (byte)(sequence >>> 32); out[5] = (byte)(sequence >>> 40); out[6] = (byte)(sequence >>> 48); out[7] = (byte)(sequence >>> 56);",
        "            if (plen > 0) System.arraycopy(payload, 0, out, 8, plen);",
        "            return 8 + plen;",
        "        }",
        "",
        "        public static long decodeFeedbackSeq(byte[] frame) {",
        "            if (frame == null || frame.length < 8) return -1L;",
        "            return (frame[0] & 0xffL) | ((long)(frame[1] & 0xff) << 8) | ((long)(frame[2] & 0xff) << 16) | ((long)(frame[3] & 0xff) << 24) |",
        "                ((long)(frame[4] & 0xff) << 32) | ((long)(frame[5] & 0xff) << 40) | ((long)(frame[6] & 0xff) << 48) | ((long)(frame[7] & 0xff) << 56);",
        "        }",
        "",
        "        public static byte[] decodeFeedbackPayload(byte[] frame) {",
        "            if (frame == null || frame.length < 8) return null;",
        "            byte[] out = new byte[frame.length - 8];",
        "            System.arraycopy(frame, 8, out, 0, out.length);",
        "            return out;",
        "        }",
        "    }",
        "",
        "    public static final class IoResult {",
        "        public final int status;",
        "        public final int written;",
        "        public IoResult(int status, int written) { this.status = status; this.written = written; }",
        "    }",
        "",
        "    public static final class RobotClient {",
        "        public final int memoryIndex;",
        "        public final long capability;",
        "        public int lastStatus;",
        "        public int lastWritten;",
        "",
        "        public RobotClient(int memoryIndex, long capability) {",
        "            this.memoryIndex = memoryIndex;",
        "            this.capability = capability;",
        "        }",
        "",
        "        public int version() { return rawVersion(); }",
        "        public int profile() { return rawProfile(); }",
        "",
        "        public int encodeWire(int typeId, boolean bigEndian, byte[] src, byte[] dst) {",
        "            byte[] s = (src != null && src.length > 0) ? src : new byte[1];",
        "            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];",
        "            long sLen = src == null ? 0L : (long)src.length;",
        "            long dLen = dst == null ? 0L : (long)dst.length;",
        "            long[] written = new long[1];",
        "            long sel = (((long)typeId) & 0xffffffffL) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0L);",
        "            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
        "            int st = rawEncode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));",
        "            this.lastStatus = st;",
        "            this.lastWritten = (int)written[0];",
        "            return st == 0 ? this.lastWritten : -st;",
        "        }",
        "",
        "        public int decodeWire(int typeId, boolean rmwBuffer, byte[] src, byte[] dst) {",
        "            byte[] s = (src != null && src.length > 0) ? src : new byte[1];",
        "            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];",
        "            long sLen = src == null ? 0L : (long)src.length;",
        "            long dLen = dst == null ? 0L : (long)dst.length;",
        "            long[] written = new long[1];",
        "            long sel = (((long)typeId) & 0xffffffffL) | (rmwBuffer ? RMW_BUFFER_FLAG : 0L);",
        "            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
        "            int st = rawDecode(sel, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));",
        "            this.lastStatus = st;",
        "            this.lastWritten = (int)written[0];",
        "            return st == 0 ? this.lastWritten : -st;",
        "        }",
    ]
    if has_rt:
        for j_m, raw_m in (("rtCompute", "rawRtCompute"), ("rtValidate", "rawRtValidate")):
            j += [
                "",
                f"        public int {j_m}(long selector, byte[] src, byte[] dst) {{",
                "            byte[] s = (src != null && src.length > 0) ? src : new byte[1];",
                "            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];",
                "            long sLen = src == null ? 0L : (long)src.length;",
                "            long dLen = dst == null ? 0L : (long)dst.length;",
                "            long[] written = new long[1];",
                "            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
                f"            int st = {raw_m}(selector, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));",
                "            this.lastStatus = st;",
                "            this.lastWritten = (int)written[0];",
                "            return st == 0 ? this.lastWritten : -st;",
                "        }",
            ]
    for j_m, raw_m in (
        ("feedbackSubmit", "rawFeedbackSubmit"),
        ("feedbackTake", "rawFeedbackTake"),
        ("commandSubmit", "rawCommandSubmit"),
        ("commandResult", "rawCommandResult"),
    ):
        j += [
            "",
            f"        public IoResult {j_m}Io(byte[] req, byte[] dst) {{",
            "            byte[] s = (req != null && req.length > 0) ? req : new byte[1];",
            "            byte[] d = (dst != null && dst.length > 0) ? dst : new byte[1];",
            "            long sLen = req == null ? 0L : (long)req.length;",
            "            long dLen = dst == null ? 0L : (long)dst.length;",
            "            long[] written = new long[1];",
            "            if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }",
            f"            int st = {raw_m}(this.capability, this.memoryIndex, addrOf(Address.ofData(s)), sLen, addrOf(Address.ofData(d)), dLen, addrOf(Address.ofData(written)));",
            "            this.lastStatus = st;",
            "            this.lastWritten = (int)written[0];",
            "            return new IoResult(st, this.lastWritten);",
            "        }",
            "",
            f"        public int {j_m}(byte[] req, byte[] dst) {{",
            f"            IoResult r = {j_m}Io(req, dst);",
            "            return r.status == 0 ? r.written : -r.status;",
            "        }",
        ]
    j += [
        "",
        "        public ObservationRecord decodeObservation(byte[] data) { return ObservationRecord.decode(data); }",
        "        public int encodeObservation(ObservationRecord rec, byte[] out) { return rec.encode(out); }",
        "        public IoResult submitCommandSeqIo(long seq, byte[] payload, byte[] dst) {",
        "            int plen = payload == null ? 0 : payload.length;",
        "            byte[] env = new byte[8 + plen];",
        "            DriverEnvelope.encodeCommand(seq, payload, env);",
        "            return commandSubmitIo(env, dst);",
        "        }",
        "        public IoResult submitFeedbackSeqIo(long seq, byte[] payload, byte[] dst) {",
        "            int plen = payload == null ? 0 : payload.length;",
        "            byte[] env = new byte[8 + plen];",
        "            DriverEnvelope.encodeCommand(seq, payload, env);",
        "            return feedbackSubmitIo(env, dst);",
        "        }",
        "        public int submitCommandSeq(long seq, byte[] payload, byte[] dst) {",
        "            IoResult r = submitCommandSeqIo(seq, payload, dst);",
        "            return r.status == 0 ? r.written : -r.status;",
        "        }",
        "        public int submitFeedbackSeq(long seq, byte[] payload, byte[] dst) {",
        "            IoResult r = submitFeedbackSeqIo(seq, payload, dst);",
        "            return r.status == 0 ? r.written : -r.status;",
        "        }",
        "        public int encodeObservationWire(ObservationRecord rec, int typeId, boolean bigEndian, byte[] dst) {",
        "            if (rec == null) { this.lastStatus = 22; return -22; }",
        "            byte[] raw = new byte[rec.encodedSize()];",
        "            int n = rec.encode(raw);",
        "            if (n <= 0) { this.lastStatus = 22; return -22; }",
        "            return encodeWire(typeId, bigEndian, raw, dst);",
        "        }",
        "    }",
    ]
    j_dom, kt_dom = emit_java_and_kotlin_domain(contract)
    j += [
        *j_dom,
        "}",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/java/src/u2rosv2/platform/{ident}/Robot.java"] = "\n".join(j)

    kt = [
        f"package u2rosv2.platform.{ident}",
        "",
        "class KotlinRobotClient(val memoryIndex: Int = 0, val capability: Long = 0L) {",
        "    private val inner = Robot.RobotClient(memoryIndex, capability)",
        "    val lastStatus: Int get() = inner.lastStatus",
        "    val lastWritten: Int get() = inner.lastWritten",
        "    val wireTypeCount: Int get() = Robot.WIRE_TYPE_COUNT",
        "    val profileCount: Int get() = Robot.PROFILE_COUNT",
        "    val officialRecordCount: Int get() = Robot.OFFICIAL_RECORD_COUNT",
        "    val officialConstantCount: Int get() = Robot.OFFICIAL_CONSTANT_COUNT",
        "    val routeCount: Int get() = Robot.ROUTE_COUNT",
        "    val feedbackRouteCount: Int get() = Robot.FEEDBACK_ROUTE_COUNT",
        "    val commandRouteCount: Int get() = Robot.COMMAND_ROUTE_COUNT",
        "    val rtOpCount: Int get() = Robot.RT_OP_COUNT",
        "    val nativeMethodCount: Int get() = Robot.NATIVE_METHOD_COUNT",
        "    val mujocoSubmitBytes: Int get() = Robot.MUJOCO_SUBMIT_BYTES",
        "    val mujocoResultBytes: Int get() = Robot.MUJOCO_RESULT_BYTES",
        "    fun hasNativeMethod(name: String): Boolean = Robot.hasNativeMethod(name)",
        "    fun hasNativeGroup(name: String): Boolean = Robot.hasNativeGroup(name)",
        "    fun mujocoAdmitTargetMrad(angleMrad: Int): Boolean = Robot.mujocoAdmitTargetMrad(angleMrad)",
        "    fun mujocoComputePdMilli(targetMrad: Int, qposMrad: Int, qvelMradS: Int): Int = Robot.mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS)",
        "    fun mujocoEncodeDriverSubmit(seq: Long, deadlineNs: Long, angleMrad: Int, out: ByteArray): Int = Robot.mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out)",
        "    fun mujocoDecodeDriverResult(frame: ByteArray): Robot.MujocoDriverResult? = Robot.mujocoDecodeDriverResult(frame)",
        "    fun hasOfficialRecord(name: String): Boolean = Robot.hasOfficialRecord(name)",
        "    fun hasRoute(endpoint: String): Boolean = Robot.hasRoute(endpoint)",
        "    fun routeRole(endpoint: String): String? = Robot.routeRole(endpoint)",
        "    fun agpPageCount(totalLen: Long, pageCap: Int): Long = Robot.agpPageCount(totalLen, pageCap)",
        "    fun rtOpName(typeId: Int): String? = Robot.rtOpName(typeId)",
        "    fun encodeAgpPage(flags: Int, totalLen: Long, pageOffset: Int, payload: ByteArray, out: ByteArray): Int = Robot.AgpPage.encode(flags, totalLen, pageOffset, payload, out)",
        "    fun decodeAgpPage(frame: ByteArray): Robot.AgpPage? = Robot.AgpPage.decode(frame)",
        "    fun version(): Int = inner.version()",
        "    fun profile(): Int = inner.profile()",
        "    fun encodeWire(typeId: Int, bigEndian: Boolean, src: ByteArray, dst: ByteArray): Int = inner.encodeWire(typeId, bigEndian, src, dst)",
        "    fun decodeWire(typeId: Int, rmwBuffer: Boolean, src: ByteArray, dst: ByteArray): Int = inner.decodeWire(typeId, rmwBuffer, src, dst)",
    ]
    if has_rt:
        kt += [
            "    fun rtCompute(selector: Long, src: ByteArray, dst: ByteArray): Int = inner.rtCompute(selector, src, dst)",
            "    fun rtValidate(selector: Long, src: ByteArray, dst: ByteArray): Int = inner.rtValidate(selector, src, dst)",
        ]
    # These are Wasm bit patterns. Never derive a secondary-memory address
    # from a JVM array or narrow it through the platform's native pointer size.
    for op in contract["host_imports"]:
        if op in ("version", "profile"):
            continue
        method = {contract["encode_fn"]: "encode", contract["decode_fn"]: "decode"}.get(op, op)
        suffix = "".join(part.capitalize() for part in method.split("."))
        selected = method in ("encode", "decode") or method.startswith("rt.")
        key = "selector" if selected else "capability"
        prefix = "selector: Long, " if selected else ""
        member = suffix[:1].lower() + suffix[1:] + ("Wire" if method in ("encode", "decode") else "")
        kt += [
            f"    fun {member}At({prefix}request: Long, size: Long, output: Long, capacity: Long, written: Long): Int =",
            f"        Robot.raw{suffix}({key}, memoryIndex, request, size, output, capacity, written)",
        ]
    kt += [
        "    fun feedbackSubmitIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.feedbackSubmitIo(req, dst)",
        "    fun feedbackTakeIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.feedbackTakeIo(req, dst)",
        "    fun commandSubmitIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.commandSubmitIo(req, dst)",
        "    fun commandResultIo(req: ByteArray, dst: ByteArray): Robot.IoResult = inner.commandResultIo(req, dst)",
        "    fun feedbackSubmit(req: ByteArray, dst: ByteArray): Int = inner.feedbackSubmit(req, dst)",
        "    fun feedbackTake(req: ByteArray, dst: ByteArray): Int = inner.feedbackTake(req, dst)",
        "    fun commandSubmit(req: ByteArray, dst: ByteArray): Int = inner.commandSubmit(req, dst)",
        "    fun commandResult(req: ByteArray, dst: ByteArray): Int = inner.commandResult(req, dst)",
        "    fun sampleObservation(): Robot.ObservationRecord = Robot.ObservationRecord.sample()",
        "    fun decodeObservation(data: ByteArray): Robot.ObservationRecord? = Robot.ObservationRecord.decode(data)",
        "    fun encodeObservation(rec: Robot.ObservationRecord, out: ByteArray): Int = rec.encode(out)",
        "    fun submitCommandSeqIo(seq: Long, payload: ByteArray, dst: ByteArray): Robot.IoResult = inner.submitCommandSeqIo(seq, payload, dst)",
        "    fun submitFeedbackSeqIo(seq: Long, payload: ByteArray, dst: ByteArray): Robot.IoResult = inner.submitFeedbackSeqIo(seq, payload, dst)",
        "    fun submitCommandSeq(seq: Long, payload: ByteArray, dst: ByteArray): Int = inner.submitCommandSeq(seq, payload, dst)",
        "    fun submitFeedbackSeq(seq: Long, payload: ByteArray, dst: ByteArray): Int = inner.submitFeedbackSeq(seq, payload, dst)",
        "    fun encodeObservationWire(rec: Robot.ObservationRecord, typeId: Int, bigEndian: Boolean, dst: ByteArray): Int = inner.encodeObservationWire(rec, typeId, bigEndian, dst)",
        "}",
        "",
        *kt_dom,
    ]
    out[f"include/u2rosv2/platform/{p}/kotlin/src/u2rosv2/platform/{ident}/KotlinRobot.kt"] = "\n".join(kt)


def _dotnet_c_imports(ident: str, contract: dict) -> str:
    ext_mod = contract["extension_module"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    enc_sym = fn_sym(enc_fn)
    dec_sym = fn_sym(dec_fn)

    blocks = [
        "\n".join([
            f'__attribute__((import_module("{ext_mod}"), import_name("version")))',
            f"extern uint32_t _raw_{ident}_version(void);",
            f"uint32_t wros_plat_{ident}_version(void) {{ return _raw_{ident}_version(); }}",
        ])
    ]
    if has_prof:
        blocks.append("\n".join([
            f'__attribute__((import_module("{ext_mod}"), import_name("profile")))',
            f"extern uint32_t _raw_{ident}_profile(void);",
            f"uint32_t wros_plat_{ident}_profile(void) {{ return _raw_{ident}_profile(); }}",
        ]))
    seven = "uint64_t a0, uint32_t a1, uint64_t a2, uint64_t a3, uint64_t a4, uint64_t a5, uint64_t a6"
    args = "a0, a1, a2, a3, a4, a5, a6"
    ops = [
        (dec_fn, dec_sym),
        (enc_fn, enc_sym),
    ]
    if has_rt:
        ops += [("rt.compute", "rt_compute"), ("rt.validate", "rt_validate")]
    ops += [
        ("feedback.submit", "feedback_submit"),
        ("feedback.take", "feedback_take"),
        ("command.submit", "command_submit"),
        ("command.result", "command_result"),
    ]
    for imp_name, sym in ops:
        blocks.append("\n".join([
            f'__attribute__((import_module("{ext_mod}"), import_name("{imp_name}")))',
            f"extern uint32_t _raw_{ident}_{sym}({seven});",
            f"uint32_t wros_plat_{ident}_{sym}({seven}) {{ return _raw_{ident}_{sym}({args}); }}",
        ]))
    u_mod = _ABI_CONTRACT["module"]
    for u_row in _ABI_CONTRACT["operations"]:
        u_name = u_row["name"]
        u_sym = u_name.replace(".", "_").replace("-", "_")
        u_params = u_row["parameters"]
        u_decl = ", ".join(f"uint{p['type'][1:]}_t a{i}" for i, p in enumerate(u_params)) or "void"
        u_args = ", ".join(f"a{i}" for i in range(len(u_params)))
        blocks.append("\n".join([
            f'__attribute__((import_module("{u_mod}"), import_name("{u_name}")))',
            f"extern uint32_t _raw_u2r_{u_sym}({u_decl});",
            f"uint32_t wros_plat_u2r_{u_sym}({u_decl}) {{ return _raw_u2r_{u_sym}({u_args}); }}",
        ]))
    return "\n\n".join(blocks) + "\n"


def _emit_dotnet(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_sym = fn_sym(contract["encode_fn"])
    dec_sym = fn_sym(contract["decode_fn"])
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    c_src = _dotnet_c_imports(ident, contract)
    for dlang in ("csharp", "fsharp", "visual-basic"):
        out[f"include/u2rosv2/platform/{p}/{dlang}/wros_platform_imports.c"] = c_src

    # 1. C# (`Robot.cs`)
    cs = [
        "using System;",
        "using System.Runtime.InteropServices;",
        "",
        "namespace UwRosV2.Platform {",
        "    public sealed class ObservationRecord {",
        '        private byte[] wire;',
        '        public int EncodedSize => wire?.Length ?? Observation.SampleFrame().Length;',
        f"        private readonly int[] positions = new int[{len(offsets)}];",
    ]
    for r in offsets:
        fname = pascal_case(r["name"])
        cs.append(f"        public {CS_TYPE[r['field_type']]} {fname};")
    cs += [
        "",
        "        public static ObservationRecord Sample() {",
        "            ObservationRecord rec = new ObservationRecord();",
    ]
    for r in offsets:
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        v = r["sample"]
        lit = (
            ("true" if v else "false") if ft == "bool"
            else f"{float(v)!r}f" if ft == "f32"
            else f"{float(v)!r}" if ft == "f64"
            else f"{int(v)}UL" if ft == "u64"
            else f"{int(v)}L" if ft == "i64"
            else f"{int(v)}u" if ft == "u32"
            else f"({CS_TYPE[ft]})({int(v)})"
        )
        cs.append(f"            rec.{fname} = {lit};")
    cs += [
        "            return rec;",
        "        }",
        "",
        "        public static ObservationRecord Decode(byte[] data) {",
        "            if (data == null) return null;",
        "            ObservationRecord rec = new ObservationRecord();",
        '            rec.wire = data = (byte[])data.Clone();',
        "            ulong bits;",
    ]
    for i, r in enumerate(offsets):
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        idx_v = (1 * r["step"] + r["base"]) if r["indexed"] else 0
        cs.append(f"            if (!Observation.ProjectAt(data, data.Length, {record.mode}, {r['field_number']}, {idx_v}, out bits, out rec.positions[{i}])) return null;")
        conv = {
            "bool": "bits != 0UL",
            "i8": "unchecked((sbyte)(byte)bits)",
            "u8": "unchecked((byte)bits)",
            "i16": "unchecked((short)(ushort)bits)",
            "u16": "unchecked((ushort)bits)",
            "i32": "unchecked((int)(uint)bits)",
            "u32": "unchecked((uint)bits)",
            "i64": "unchecked((long)bits)",
            "u64": "bits",
            "f32": "BitConverter.ToSingle(BitConverter.GetBytes(unchecked((uint)bits)), 0)",
            "f64": "BitConverter.ToDouble(BitConverter.GetBytes(bits), 0)",
        }[ft]
        cs.append(f"            rec.{fname} = {conv};")
    cs += [
        "            return rec;",
        "        }",
        "",
        "        public int Encode(byte[] dst) {",
        "            byte[] baseFrame = wire ?? Observation.SampleFrame();",
        "            if (dst == null || dst.Length < baseFrame.Length) return -1;",
        "            Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length);",
    ]
    for i, r in enumerate(offsets):
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        cs.append(f"            int at{i} = wire == null ? {r['byte_offset']} : positions[{i}];")
        if ft == "bool":
            cs.append(f"            dst[{boff}] = this.{fname} ? (byte)1 : (byte)0;")
        elif fw == 1:
            cs.append(f"            dst[{boff}] = unchecked((byte)this.{fname});")
        else:
            cs.append(f"            {{ byte[] fb = BitConverter.GetBytes(this.{fname});")
            if be:
                cs.append("              if (BitConverter.IsLittleEndian) Array.Reverse(fb);")
            else:
                cs.append("              if (!BitConverter.IsLittleEndian) Array.Reverse(fb);")
            cs.append(f"              Array.Copy(fb, 0, dst, {boff}, {fw}); }}")
            if record.mode in (1, 3):
                cond = "baseFrame.Length != 32 && " if record.mode == 3 else ""
                cs.append(f"            if ({cond}baseFrame[1] == 0) Array.Reverse(dst, {boff}, {fw});")
    cs += [
        "            return baseFrame.Length;",
        "        }",
        "    }",
        "",
        "    public static class DriverEnvelope {",
        "        public static int EncodeCommand(ulong seq, byte[] payload, byte[] dst) {",
        "            int plen = payload == null ? 0 : payload.Length;",
        "            if (dst == null || dst.Length < 8 + plen) return -1;",
        "            for (int i = 0; i < 8; ++i) dst[i] = (byte)((seq >> (i * 8)) & 0xffUL);",
        "            if (plen > 0) Array.Copy(payload, 0, dst, 8, plen);",
        "            return 8 + plen;",
        "        }",
        "",
        "        public static bool DecodeFeedback(byte[] frame, out ulong seq, out byte[] payload) {",
        "            seq = 0UL; payload = null;",
        "            if (frame == null || frame.Length < 8) return false;",
        "            for (int i = 0; i < 8; ++i) seq |= ((ulong)frame[i]) << (i * 8);",
        "            payload = new byte[frame.Length - 8];",
        "            if (payload.Length > 0) Array.Copy(frame, 8, payload, 0, payload.Length);",
        "            return true;",
        "        }",
        "    }",
        "",
        "    public sealed class RobotClient {",
        f'        public const string ExtensionModule = "{ext_mod}";',
        f"        public const uint DefaultVersion = {def_ver}u;",
        f"        public const uint DefaultProfileId = {def_prof}u;",
        f"        public const bool HasProfile = {'true' if has_prof else 'false'};",
        f"        public const bool HasRt = {'true' if has_rt else 'false'};",
        "        public const ulong BigEndianCdrFlag = 1UL << 32;",
        "        public const ulong RmwBufferFlag = 1UL << 33;",
        f"        public const int ProfileCount = {pm['profile_count']};",
        f"        public const int WireTypeCount = {pm['wire_type_count']};",
        f"        public const int OfficialRecordCount = {pm['official_record_count']};",
        f"        public const int OfficialConstantCount = {pm['official_constant_count']};",
        f"        public const int RouteCount = {pm['route_count']};",
        f"        public const int RouteSampleCount = {pm['route_sample_count']};",
        f"        public const int FeedbackRouteCount = {pm['feedback_route_count']};",
        f"        public const int CommandRouteCount = {pm['command_route_count']};",
        f"        public const int RtOpCount = {pm['rt_op_count']};",
        f"        public const int NativeMethodCount = {pm['native_method_count']};",
    ]
    used_cs = {
        "ExtensionModule", "DefaultVersion", "DefaultProfileId",
        "HasProfile", "HasRt", "BigEndianCdrFlag", "RmwBufferFlag",
        "ProfileCount", "WireTypeCount", "OfficialRecordCount",
        "OfficialConstantCount", "RouteCount", "RouteSampleCount",
        "FeedbackRouteCount", "CommandRouteCount",
        "RtOpCount", "NativeMethodCount",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        cs.append(f"        public const uint {_dedupe_const_name(cname, used_cs)} = {pid}u;")
    for cname, tid, _hid, _raw in wire_types:
        cs.append(f"        public const uint {_dedupe_const_name(cname, used_cs)} = {tid}u;")
    for oc in pm["constants"]:
        cc = _dedupe_const_name(oc["cname"], used_cs)
        if oc["kind"] == "str":
            cs.append(f"        public const string {cc} = {c_string_literal(oc['value'])};")
        else:
            cs.append(f"        public const int {cc} = {oc['value']};")
    cs += [
        "",
        "        private static string OfficialRecordChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["record_chunks"])],
        '                default: return "";',
        "            }",
        "        }",
        "        private static string RouteChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["route_chunks"])],
        '                default: return "";',
        "            }",
        "        }",
        "        private static string FeedbackRouteChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["feedback_route_chunks"])],
        '                default: return "";',
        "            }",
        "        }",
        "        private static string CommandRouteChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["command_route_chunks"])],
        '                default: return "";',
        "            }",
        "        }",
        "        public static bool HasOfficialRecord(string name) {",
        '            if (string.IsNullOrEmpty(name) || name.IndexOf(\',\') >= 0) return false;',
        '            string needle = "," + name + ",";',
        f"            for (int i = 0; i < {len(pm['record_chunks'])}; ++i) if (OfficialRecordChunk(i).Contains(needle)) return true;",
        "            return false;",
        "        }",
        "        public static bool HasRoute(string endpoint) {",
        '            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(\',\') >= 0) return false;',
        '            string needle = "," + endpoint + ",";',
        f"            for (int i = 0; i < {len(pm['route_chunks'])}; ++i) if (RouteChunk(i).Contains(needle)) return true;",
        "            return false;",
        "        }",
        "        public static string RouteRole(string endpoint) {",
        '            if (string.IsNullOrEmpty(endpoint) || endpoint.IndexOf(\',\') >= 0) return null;',
        '            string needle = "," + endpoint + ",";',
        f'            for (int i = 0; i < {len(pm["feedback_route_chunks"])}; ++i) if (FeedbackRouteChunk(i).Contains(needle)) return "feedback";',
        f'            for (int i = 0; i < {len(pm["command_route_chunks"])}; ++i) if (CommandRouteChunk(i).Contains(needle)) return "command";',
        "            return null;",
        "        }",
        "        public static ulong AgpPageCount(ulong totalLen, uint pageCap) {",
        "            if (totalLen == 0UL || pageCap == 0u) return 0UL;",
        "            ulong c = pageCap;",
        "            return (totalLen - 1UL) / c + 1UL;",
        "        }",
        "        public static string RtOpName(uint typeId) {",
    ]
    if pm["rt_ops"]:
        cs.append("            switch (typeId) {")
        seen_rt_cs: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_cs:
                continue
            seen_rt_cs.add(tid)
            cs.append(f"                case {tid}u: return {c_string_literal(str(op['op_name']))};")
        cs += ["                default: return null;", "            }"]
    else:
        cs.append("            return null;")
    cs += [
        "        }",
    ]
    cs += [
        "",
        f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_version")]',
        "        public static extern uint RawVersion();",
    ]
    if has_prof:
        cs += [
            f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_profile")]',
            "        public static extern uint RawProfile();",
        ]
    else:
        cs.append("        private static uint RawProfile() { return 0u; }")
    cs += [
        f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{dec_sym}")]',
        "        public static extern uint RawDecode(ulong typeId, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);",
        f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{enc_sym}")]',
        "        public static extern uint RawEncode(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);",
    ]
    if has_rt:
        cs += [
            f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_rt_compute")]',
            "        public static extern uint RawRtCompute(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);",
            f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_rt_validate")]',
            "        public static extern uint RawRtValidate(ulong sel, uint memory, ulong src, ulong size, ulong dst, ulong cap, ulong written);",
        ]
    for c_sym, cs_fn in (
        ("feedback_submit", "RawFeedbackSubmit"),
        ("feedback_take", "RawFeedbackTake"),
        ("command_submit", "RawCommandSubmit"),
        ("command_result", "RawCommandResult"),
    ):
        cs += [
            f'        [DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{c_sym}")]',
            f"        public static extern uint {cs_fn}(ulong cap, uint memory, ulong src, ulong size, ulong dst, ulong capOut, ulong written);",
        ]
    cs += [
        "",
        "        public readonly uint MemoryIndex;",
        "        public readonly ulong Capability;",
        "",
        "        public RobotClient(uint memoryIndex = 0u, ulong capability = 0UL) {",
        "            this.MemoryIndex = memoryIndex;",
        "            this.Capability = capability;",
        "        }",
        "",
        "        public uint Version() => RawVersion();",
        "        public uint Profile() => RawProfile();",
        "",
        "        private delegate uint NativeCall(ulong arg0, uint mem, ulong s, ulong sl, ulong d, ulong dl, ulong w);",
        "",
        "        private uint InvokeIo(ulong arg0, byte[] src, byte[] dst, out int writtenOut, NativeCall fn) {",
        "            writtenOut = 0;",
        "            if (this.MemoryIndex != 0) return 22u;",
        "            int sLen = src == null ? 0 : src.Length;",
        "            int dLen = dst == null ? 0 : dst.Length;",
        "            IntPtr sPtr = Marshal.AllocHGlobal(Math.Max(1, sLen));",
        "            IntPtr dPtr = Marshal.AllocHGlobal(Math.Max(1, dLen));",
        "            IntPtr wPtr = Marshal.AllocHGlobal(8);",
        "            try {",
        "                if (sLen > 0) Marshal.Copy(src, 0, sPtr, sLen);",
        "                Marshal.WriteInt64(wPtr, 0L);",
        "                ulong sAddr = unchecked((ulong)sPtr.ToInt64());",
        "                ulong dAddr = unchecked((ulong)dPtr.ToInt64());",
        "                ulong wAddr = unchecked((ulong)wPtr.ToInt64());",
        "                uint st = fn(arg0, this.MemoryIndex, sAddr, (ulong)sLen, dAddr, (ulong)dLen, wAddr);",
        "                int got = (int)Marshal.ReadInt64(wPtr);",
        "                writtenOut = got;",
        "                if (got > 0 && dst != null) Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen));",
        "                return st;",
        "            } finally {",
        "                Marshal.FreeHGlobal(wPtr);",
        "                Marshal.FreeHGlobal(dPtr);",
        "                Marshal.FreeHGlobal(sPtr);",
        "            }",
        "        }",
        "",
        "        public uint EncodeWire(uint typeId, bool bigEndian, byte[] src, byte[] dst, out int written) {",
        "            ulong sel = ((ulong)typeId) | (bigEndian ? BigEndianCdrFlag : 0UL);",
        "            return InvokeIo(sel, src, dst, out written, RawEncode);",
        "        }",
        "",
        "        public uint DecodeWire(uint typeId, bool rmwBuffer, byte[] src, byte[] dst, out int written) {",
        "            ulong sel = ((ulong)typeId) | (rmwBuffer ? RmwBufferFlag : 0UL);",
        "            return InvokeIo(sel, src, dst, out written, RawDecode);",
        "        }",
    ]
    if has_rt:
        cs += [
            "        public uint RtCompute(ulong selector, byte[] src, byte[] dst, out int written) => InvokeIo(selector, src, dst, out written, RawRtCompute);",
            "        public uint RtValidate(ulong selector, byte[] src, byte[] dst, out int written) => InvokeIo(selector, src, dst, out written, RawRtValidate);",
        ]
    cs += [
        "        public uint FeedbackSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackSubmit);",
        "        public uint FeedbackTake(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawFeedbackTake);",
        "        public uint CommandSubmit(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandSubmit);",
        "        public uint CommandResult(byte[] req, byte[] dst, out int written) => InvokeIo(this.Capability, req, dst, out written, RawCommandResult);",
        "        public uint SubmitCommandSeq(ulong seq, byte[] payload, byte[] dst, out int written) {",
        "            int plen = payload == null ? 0 : payload.Length;",
        "            byte[] env = new byte[8 + plen];",
        "            DriverEnvelope.EncodeCommand(seq, payload, env);",
        "            return CommandSubmit(env, dst, out written);",
        "        }",
        "        public uint SubmitFeedbackSeq(ulong seq, byte[] payload, byte[] dst, out int written) {",
        "            int plen = payload == null ? 0 : payload.Length;",
        "            byte[] env = new byte[8 + plen];",
        "            DriverEnvelope.EncodeCommand(seq, payload, env);",
        "            return FeedbackSubmit(env, dst, out written);",
        "        }",
        "        public uint EncodeObservationWire(ObservationRecord rec, uint typeId, bool bigEndian, byte[] dst, out int written) {",
        "            written = 0;",
        "            if (rec == null) return 22u;",
        "            byte[] raw = new byte[rec.EncodedSize];",
        "            int n = rec.Encode(raw);",
        "            if (n <= 0) return 22u;",
        "            return EncodeWire(typeId, bigEndian, raw, dst, out written);",
        "        }",
        "    }",
        "",
        "    public sealed class AgpPage {",
        "        public uint Flags; public ulong TotalLen; public uint PageOffset; public uint PageLen; public byte[] Payload;",
        "        public static int Encode(uint flags, ulong totalLen, uint pageOffset, byte[] payload, byte[] dst) {",
        "            int plen = payload == null ? 0 : payload.Length;",
        "            if ((ulong)pageOffset + (ulong)plen > totalLen || dst == null || dst.Length < 24 + plen) return -1;",
        "            dst[0] = 0x41; dst[1] = 0x47; dst[2] = 0x50; dst[3] = 0x01;",
        "            for (int i = 0; i < 4; ++i) dst[4 + i] = (byte)((flags >> (i * 8)) & 0xffu);",
        "            for (int i = 0; i < 8; ++i) dst[8 + i] = (byte)((totalLen >> (i * 8)) & 0xffUL);",
        "            for (int i = 0; i < 4; ++i) dst[16 + i] = (byte)((pageOffset >> (i * 8)) & 0xffu);",
        "            uint plU = unchecked((uint)plen);",
        "            for (int i = 0; i < 4; ++i) dst[20 + i] = (byte)((plU >> (i * 8)) & 0xffu);",
        "            if (plen > 0) Array.Copy(payload, 0, dst, 24, plen);",
        "            return 24 + plen;",
        "        }",
        "        public static AgpPage Decode(byte[] frame) {",
        "            if (frame == null || frame.Length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;",
        "            uint fl = 0u, off = 0u, pl = 0u; ulong tl = 0UL;",
        "            for (int i = 0; i < 4; ++i) fl |= ((uint)frame[4 + i]) << (i * 8);",
        "            for (int i = 0; i < 8; ++i) tl |= ((ulong)frame[8 + i]) << (i * 8);",
        "            for (int i = 0; i < 4; ++i) off |= ((uint)frame[16 + i]) << (i * 8);",
        "            for (int i = 0; i < 4; ++i) pl |= ((uint)frame[20 + i]) << (i * 8);",
        "            if (24UL + (ulong)pl != (ulong)frame.Length || (ulong)off + (ulong)pl > tl) return null;",
        "            byte[] pay = new byte[frame.Length - 24];",
        "            if (pay.Length > 0) Array.Copy(frame, 24, pay, 0, pay.Length);",
        "            return new AgpPage { Flags = fl, TotalLen = tl, PageOffset = off, PageLen = pl, Payload = pay };",
        "        }",
        "    }",
        *emit_csharp_domain(contract),
        "}",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/csharp/Robot.cs"] = "\n".join(cs)

    # 2. F# (`Robot.fs`)
    fs = [
        "module UwRosV2.PlatformRobot",
        "open System",
        "open System.Runtime.InteropServices",
        "",
        f'let extensionModule = "{ext_mod}"',
        f"let defaultVersion = {def_ver}u",
        f"let defaultProfileId = {def_prof}u",
        f"let hasProfile = {'true' if has_prof else 'false'}",
        f"let hasRt = {'true' if has_rt else 'false'}",
        "let bigEndianCdrFlag = 1UL <<< 32",
        "let rmwBufferFlag = 1UL <<< 33",
        f"let profileCount = {pm['profile_count']}",
        f"let wireTypeCount = {pm['wire_type_count']}",
        f"let officialRecordCount = {pm['official_record_count']}",
        f"let officialConstantCount = {pm['official_constant_count']}",
        f"let routeCount = {pm['route_count']}",
        f"let routeSampleCount = {pm['route_sample_count']}",
        f"let feedbackRouteCount = {pm['feedback_route_count']}",
        f"let commandRouteCount = {pm['command_route_count']}",
        f"let rtOpCount = {pm['rt_op_count']}",
        f"let nativeMethodCount = {pm['native_method_count']}",
    ]
    used_fs = {
        "extensionModule", "defaultVersion", "defaultProfileId",
        "hasProfile", "hasRt", "bigEndianCdrFlag", "rmwBufferFlag",
        "profileCount", "wireTypeCount", "officialRecordCount",
        "officialConstantCount", "routeCount", "routeSampleCount",
        "feedbackRouteCount", "commandRouteCount",
        "rtOpCount", "nativeMethodCount",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        fs.append(f"let {_dedupe_const_name(cname, used_fs)} = {pid}u")
    for cname, tid, _hid, _raw in wire_types:
        fs.append(f"let {_dedupe_const_name(cname, used_fs)} = {tid}u")
    for oc in pm["constants"]:
        fc = _dedupe_const_name(oc["cname"], used_fs)
        if oc["kind"] == "str":
            fs.append(f"let {fc} = {c_string_literal(oc['value'])}")
        else:
            fs.append(f"let {fc} = {oc['value']}")
    fs += [
        "",
        "let private officialRecordChunk (idx: int) : string =",
        "    match idx with",
        *[f"    | {idx} -> {c_string_literal(ch)}" for idx, ch in enumerate(pm["record_chunks"])],
        '    | _ -> ""',
        "",
        "let private routeChunk (idx: int) : string =",
        "    match idx with",
        *[f"    | {idx} -> {c_string_literal(ch)}" for idx, ch in enumerate(pm["route_chunks"])],
        '    | _ -> ""',
        "",
        "let private feedbackRouteChunk (idx: int) : string =",
        "    match idx with",
        *[f"    | {idx} -> {c_string_literal(ch)}" for idx, ch in enumerate(pm["feedback_route_chunks"])],
        '    | _ -> ""',
        "",
        "let private commandRouteChunk (idx: int) : string =",
        "    match idx with",
        *[f"    | {idx} -> {c_string_literal(ch)}" for idx, ch in enumerate(pm["command_route_chunks"])],
        '    | _ -> ""',
        "",
        "let hasOfficialRecord (name: string) : bool =",
        '    if String.IsNullOrEmpty(name) || name.Contains(",") then false else',
        '    let needle = "," + name + ","',
        f"    let rec loop i = if i >= {len(pm['record_chunks'])} then false elif (officialRecordChunk i).Contains(needle) then true else loop (i + 1)",
        "    loop 0",
        "",
        "let hasRoute (endpoint: string) : bool =",
        '    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then false else',
        '    let needle = "," + endpoint + ","',
        f"    let rec loop i = if i >= {len(pm['route_chunks'])} then false elif (routeChunk i).Contains(needle) then true else loop (i + 1)",
        "    loop 0",
        "",
        "let routeRole (endpoint: string) : string option =",
        '    if String.IsNullOrEmpty(endpoint) || endpoint.Contains(",") then None else',
        '    let needle = "," + endpoint + ","',
        f"    let rec loopFb i = if i >= {len(pm['feedback_route_chunks'])} then false elif (feedbackRouteChunk i).Contains(needle) then true else loopFb (i + 1)",
        f"    let rec loopCmd i = if i >= {len(pm['command_route_chunks'])} then false elif (commandRouteChunk i).Contains(needle) then true else loopCmd (i + 1)",
        '    if loopFb 0 then Some "feedback" elif loopCmd 0 then Some "command" else None',
        "",
        "let agpPageCount (totalLen: uint64) (pageCap: uint32) : uint64 =",
        "    if totalLen = 0UL || pageCap = 0u then 0UL else",
        "    let c = uint64 pageCap",
        "    (totalLen - 1UL) / c + 1UL",
        "",
        "let rtOpName (typeId: uint32) : string option =",
    ]
    if pm["rt_ops"]:
        fs.append("    match typeId with")
        seen_rt_fs: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_fs:
                continue
            seen_rt_fs.add(tid)
            fs.append(f"    | {tid}u -> Some {c_string_literal(str(op['op_name']))}")
        fs.append("    | _ -> None")
    else:
        fs.append("    None")
    fs += [
        "",
        "type AgpPage = { Flags: uint32; TotalLen: uint64; PageOffset: uint32; PageLen: uint32; Payload: byte array }",
        "",
        "let encodeAgpPage (flags: uint32) (totalLen: uint64) (pageOffset: uint32) (payload: byte array) (dst: byte array) : int =",
        "    let plen = if isNull payload then 0 else payload.Length",
        "    if (uint64 pageOffset) + (uint64 plen) > totalLen || isNull dst || dst.Length < 24 + plen then -1 else",
        "    dst.[0] <- 0x41uy; dst.[1] <- 0x47uy; dst.[2] <- 0x50uy; dst.[3] <- 0x01uy",
        "    for i = 0 to 3 do dst.[4 + i] <- byte ((flags >>> (i * 8)) &&& 0xffu)",
        "    for i = 0 to 7 do dst.[8 + i] <- byte ((totalLen >>> (i * 8)) &&& 0xffUL)",
        "    for i = 0 to 3 do dst.[16 + i] <- byte ((pageOffset >>> (i * 8)) &&& 0xffu)",
        "    let plU = uint32 plen",
        "    for i = 0 to 3 do dst.[20 + i] <- byte ((plU >>> (i * 8)) &&& 0xffu)",
        "    if plen > 0 then Array.Copy(payload, 0, dst, 24, plen)",
        "    24 + plen",
        "",
        "let decodeAgpPage (frame: byte array) : AgpPage option =",
        "    if isNull frame || frame.Length < 24 || frame.[0] <> 0x41uy || frame.[1] <> 0x47uy || frame.[2] <> 0x50uy || frame.[3] <> 0x01uy then None else",
        "    let mutable fl = 0u",
        "    let mutable tl = 0UL",
        "    let mutable off = 0u",
        "    let mutable pl = 0u",
        "    for i = 0 to 3 do fl <- fl ||| ((uint32 frame.[4 + i]) <<< (i * 8))",
        "    for i = 0 to 7 do tl <- tl ||| ((uint64 frame.[8 + i]) <<< (i * 8))",
        "    for i = 0 to 3 do off <- off ||| ((uint32 frame.[16 + i]) <<< (i * 8))",
        "    for i = 0 to 3 do pl <- pl ||| ((uint32 frame.[20 + i]) <<< (i * 8))",
        "    if 24UL + (uint64 pl) <> (uint64 frame.Length) || (uint64 off) + (uint64 pl) > tl then None else",
        "    let pay = Array.zeroCreate<byte> (frame.Length - 24)",
        "    if pay.Length > 0 then Array.Copy(frame, 24, pay, 0, pay.Length)",
        "    Some { Flags = fl; TotalLen = tl; PageOffset = off; PageLen = pl; Payload = pay }",
    ]
    fs += [
        "",
        f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_version")>]',
        "extern uint32 rawVersion()",
    ]
    if has_prof:
        fs += [
            f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_profile")>]',
            "extern uint32 rawProfile()",
        ]
    else:
        fs.append("let private rawProfile () : uint32 = 0u")
    fs += [
        f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{dec_sym}")>]',
        "extern uint32 rawDecode(uint64 typeId, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)",
        f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{enc_sym}")>]',
        "extern uint32 rawEncode(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)",
    ]
    if has_rt:
        fs += [
            f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_rt_compute")>]',
            "extern uint32 rawRtCompute(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)",
            f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_rt_validate")>]',
            "extern uint32 rawRtValidate(uint64 sel, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 cap, uint64 written)",
        ]
    for c_sym, fs_fn in (
        ("feedback_submit", "rawFeedbackSubmit"),
        ("feedback_take", "rawFeedbackTake"),
        ("command_submit", "rawCommandSubmit"),
        ("command_result", "rawCommandResult"),
    ):
        fs += [
            f'[<DllImport("wros_platform", EntryPoint = "wros_plat_{ident}_{c_sym}")>]',
            f"extern uint32 {fs_fn}(uint64 cap, uint32 memory, uint64 src, uint64 size, uint64 dst, uint64 capOut, uint64 written)",
        ]

    fs_pre, fs_post = emit_fsharp_domain(contract)
    fs += ["", *fs_pre, "", "type ObservationRecord = {"]
    fs += ["    WireFrame: byte array", "    Positions: int array"]
    for r in offsets:
        fs.append(f"    {pascal_case(r['name'])}: {FS_TYPE[r['field_type']]}")
    fs += ["}", "", "let sampleObservation () : ObservationRecord = {"]
    fs += ["    WireFrame = UwRosV2.PlatformObservation.sampleFrame", "    Positions = [| " + "; ".join(str(r["byte_offset"]) for r in offsets) + " |]"]
    for r in offsets:
        ft = r["field_type"]
        v = r["sample"]
        lit = (
            ("true" if v else "false") if ft == "bool"
            else f"{float(v)!r}f" if ft == "f32"
            else f"{float(v)!r}" if ft == "f64"
            else f"{int(v)}UL" if ft == "u64"
            else f"{int(v)}L" if ft == "i64"
            else f"{int(v)}u" if ft == "u32"
            else f"{FS_TYPE[ft]} ({int(v)})"
        )
        fs.append(f"    {pascal_case(r['name'])} = {lit}")
    fs += [
        "}",
        "",
        "let decodeObservation (data: byte array) : ObservationRecord option =",
        "    if isNull data then None else",
        '    let data = Array.copy data',
    ]
    for r in offsets:
        idx_v = (1 * r["step"] + r["base"]) if r["indexed"] else 0
        fs.append(f"    match UwRosV2.PlatformObservation.projectAt data data.Length {record.mode} {r['field_number']} {idx_v} with")
        fs.append("    | None -> None")
        fs.append(f"    | Some (b_{r['name']}, at_{r['name']}) ->")
    fs.append("    Some {")
    fs += ["        WireFrame = data", "        Positions = [| " + "; ".join(f"at_{r['name']}" for r in offsets) + " |]"]
    for r in offsets:
        ft = r["field_type"]
        bv = f"b_{r['name']}"
        conv = {
            "bool": f"({bv} <> 0UL)",
            "i8": f"int8 (byte ({bv} &&& 0xffUL))",
            "u8": f"byte ({bv} &&& 0xffUL)",
            "i16": f"BitConverter.ToInt16(BitConverter.GetBytes({bv}), 0)",
            "u16": f"BitConverter.ToUInt16(BitConverter.GetBytes({bv}), 0)",
            "i32": f"BitConverter.ToInt32(BitConverter.GetBytes({bv}), 0)",
            "u32": f"BitConverter.ToUInt32(BitConverter.GetBytes({bv}), 0)",
            "i64": f"BitConverter.ToInt64(BitConverter.GetBytes({bv}), 0)",
            "u64": bv,
            "f32": f"BitConverter.ToSingle(BitConverter.GetBytes({bv}), 0)",
            "f64": f"BitConverter.ToDouble(BitConverter.GetBytes({bv}), 0)",
        }[ft]
        fs.append(f"        {pascal_case(r['name'])} = {conv}")
    fs += [
        "    }",
        "",
        "let encodeObservation (recVal: ObservationRecord) (dst: byte array) : int =",
        "    let baseFrame = recVal.WireFrame",
        "    if isNull dst || dst.Length < baseFrame.Length then -1 else",
        "    Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)",
    ]
    for i, r in enumerate(offsets):
        fld = f"recVal.{pascal_case(r['name'])}"
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        fs.append(f"    let at{i} = recVal.Positions.[{i}]")
        if ft == "bool":
            fs.append(f"    dst.[{boff}] <- (if {fld} then 1uy else 0uy)")
        elif fw == 1:
            fs.append(f"    dst.[{boff}] <- byte {fld}")
        else:
            fs.append(f"    let fb_{r['name']} = BitConverter.GetBytes({fld})")
            if be:
                fs.append(f"    if BitConverter.IsLittleEndian then Array.Reverse(fb_{r['name']})")
            else:
                fs.append(f"    if not BitConverter.IsLittleEndian then Array.Reverse(fb_{r['name']})")
            fs.append(f"    Array.Copy(fb_{r['name']}, 0, dst, {boff}, {fw})")
            if record.mode in (1, 3):
                cond = "baseFrame.Length <> 32 && " if record.mode == 3 else ""
                fs.append(f"    if {cond}baseFrame.[1] = 0uy then Array.Reverse(dst, {boff}, {fw})")
    fs += [
        "    baseFrame.Length",
        "",
        "let encodeCommandEnvelope (seq: uint64) (payload: byte array) (dst: byte array) : int =",
        "    let plen = if isNull payload then 0 else payload.Length",
        "    if isNull dst || dst.Length < 8 + plen then -1 else",
        "    for i = 0 to 7 do dst.[i] <- byte ((seq >>> (i * 8)) &&& 0xffUL)",
        "    if plen > 0 then Array.Copy(payload, 0, dst, 8, plen)",
        "    8 + plen",
        "",
        "let decodeFeedbackEnvelope (frame: byte array) : (uint64 * byte array) option =",
        "    if isNull frame || frame.Length < 8 then None else",
        "    let mutable seq = 0UL",
        "    for i = 0 to 7 do seq <- seq ||| (uint64 frame.[i] <<< (i * 8))",
        "    let p = Array.zeroCreate<byte> (frame.Length - 8)",
        "    if p.Length > 0 then Array.Copy(frame, 8, p, 0, p.Length)",
        "    Some (seq, p)",
        "",
        "let private invokeIo (memIdx: uint32) (arg0: uint64) (src: byte array) (dst: byte array) (fn: uint64 * uint32 * uint64 * uint64 * uint64 * uint64 * uint64 -> uint32) : (uint32 * int) =",
        "    let sLen = if isNull src then 0 else src.Length",
        "    let dLen = if isNull dst then 0 else dst.Length",
        "    let sPtr = Marshal.AllocHGlobal(max 1 sLen)",
        "    let dPtr = Marshal.AllocHGlobal(max 1 dLen)",
        "    let wPtr = Marshal.AllocHGlobal(8)",
        "    try",
        "        if sLen > 0 then Marshal.Copy(src, 0, sPtr, sLen)",
        "        Marshal.WriteInt64(wPtr, 0L)",
        "        let sAddr = uint64 (sPtr.ToInt64())",
        "        let dAddr = uint64 (dPtr.ToInt64())",
        "        let wAddr = uint64 (wPtr.ToInt64())",
        "        let st = if memIdx <> 0u then 22u else fn(arg0, memIdx, sAddr, uint64 sLen, dAddr, uint64 dLen, wAddr)",
        "        let got = int (Marshal.ReadInt64(wPtr))",
        "        if got > 0 && not (isNull dst) then Marshal.Copy(dPtr, dst, 0, min got dLen)",
        "        (st, got)",
        "    finally",
        "        Marshal.FreeHGlobal(wPtr)",
        "        Marshal.FreeHGlobal(dPtr)",
        "        Marshal.FreeHGlobal(sPtr)",
        "",
        "type RobotClient(memoryIndex: uint32, capability: uint64) =",
        "    new() = RobotClient(0u, 0UL)",
        "    member _.Version() = rawVersion()",
        "    member _.Profile() = rawProfile()",
        "    member _.EncodeWire(typeId: uint32, bigEndian: bool, src: byte array, dst: byte array) =",
        "        let sel = (uint64 typeId) ||| (if bigEndian then bigEndianCdrFlag else 0UL)",
        "        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawEncode(a, m, s, sl, d, dl, w))",
        "    member _.DecodeWire(typeId: uint32, rmwBuffer: bool, src: byte array, dst: byte array) =",
        "        let sel = (uint64 typeId) ||| (if rmwBuffer then rmwBufferFlag else 0UL)",
        "        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawDecode(a, m, s, sl, d, dl, w))",
    ]
    if has_rt:
        fs += [
            "    member _.RtCompute(sel: uint64, src: byte array, dst: byte array) =",
            "        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawRtCompute(a, m, s, sl, d, dl, w))",
            "    member _.RtValidate(sel: uint64, src: byte array, dst: byte array) =",
            "        invokeIo memoryIndex sel src dst (fun (a, m, s, sl, d, dl, w) -> rawRtValidate(a, m, s, sl, d, dl, w))",
        ]
    for m_name, raw_m in (
        ("FeedbackSubmit", "rawFeedbackSubmit"),
        ("FeedbackTake", "rawFeedbackTake"),
        ("CommandSubmit", "rawCommandSubmit"),
        ("CommandResult", "rawCommandResult"),
    ):
        fs += [
            f"    member _.{m_name}(req: byte array, dst: byte array) =",
            f"        invokeIo memoryIndex capability req dst (fun (a, m, s, sl, d, dl, w) -> {raw_m}(a, m, s, sl, d, dl, w))",
        ]
    fs += [
        "    member this.SubmitCommandSeq(seq: uint64, payload: byte array, dst: byte array) =",
        "        let plen = if isNull payload then 0 else payload.Length",
        "        let env = Array.zeroCreate<byte> (8 + plen)",
        "        let n = encodeCommandEnvelope seq payload env",
        "        if n <= 0 then (22u, 0) else this.CommandSubmit(env, dst)",
        "    member this.SubmitFeedbackSeq(seq: uint64, payload: byte array, dst: byte array) =",
        "        let plen = if isNull payload then 0 else payload.Length",
        "        let env = Array.zeroCreate<byte> (8 + plen)",
        "        let n = encodeCommandEnvelope seq payload env",
        "        if n <= 0 then (22u, 0) else this.FeedbackSubmit(env, dst)",
        "    member this.EncodeObservationWire(recVal: ObservationRecord, typeId: uint32, bigEndian: bool, dst: byte array) =",
        "        let raw = Array.zeroCreate<byte> recVal.WireFrame.Length",
        "        let n = encodeObservation recVal raw",
        "        if n <= 0 then (22u, 0) else this.EncodeWire(typeId, bigEndian, raw, dst)",
    ]
    fs += [*fs_post, ""]
    out[f"include/u2rosv2/platform/{p}/fsharp/Robot.fs"] = "\n".join(fs)

    # 3. Visual Basic (`Robot.vb`)
    vb = [
        "Option Strict On",
        "Imports System",
        "Imports System.Runtime.InteropServices",
        "",
        "Public Class VbObservationRecord",
        '    Friend Wire As Byte()',
        f"    Friend Positions({len(offsets)-1}) As Integer",
    ]
    for r in offsets:
        vb.append(f"    Public {pascal_case(r['name'])} As {VB_TYPE[r['field_type']]}")
    vb += ["End Class", "", "Public Module UwRosV2VbRobot"]
    vb += [
        f'    Public Const ExtensionModule As String = "{ext_mod}"',
        f"    Public Const DefaultVersion As UInteger = {def_ver}UI",
        f"    Public Const DefaultProfileId As UInteger = {def_prof}UI",
        f"    Public Const HasProfile As Boolean = {'True' if has_prof else 'False'}",
        f"    Public Const HasRt As Boolean = {'True' if has_rt else 'False'}",
        "    Public Const BigEndianCdrFlag As ULong = 1UL << 32",
        "    Public Const RmwBufferFlag As ULong = 1UL << 33",
        f"    Public Const ProfileCount As Integer = {pm['profile_count']}",
        f"    Public Const WireTypeCount As Integer = {pm['wire_type_count']}",
        f"    Public Const OfficialRecordCount As Integer = {pm['official_record_count']}",
        f"    Public Const OfficialConstantCount As Integer = {pm['official_constant_count']}",
        f"    Public Const RouteCount As Integer = {pm['route_count']}",
        f"    Public Const RouteSampleCount As Integer = {pm['route_sample_count']}",
        f"    Public Const FeedbackRouteCount As Integer = {pm['feedback_route_count']}",
        f"    Public Const CommandRouteCount As Integer = {pm['command_route_count']}",
        f"    Public Const RtOpCount As Integer = {pm['rt_op_count']}",
        f"    Public Const NativeMethodCount As Integer = {pm['native_method_count']}",
    ]
    used_vb = {
        x.lower() for x in (
            "ExtensionModule", "DefaultVersion", "DefaultProfileId",
            "HasProfile", "HasRt", "BigEndianCdrFlag", "RmwBufferFlag",
            "ProfileCount", "WireTypeCount", "OfficialRecordCount",
            "OfficialConstantCount", "RouteCount", "RouteSampleCount",
            "FeedbackRouteCount", "CommandRouteCount",
            "RtOpCount", "NativeMethodCount",
        )
    }
    def _vb_unique(raw: str) -> str:
        cand = raw
        if cand.lower() in used_vb:
            idx = 2
            while f"{cand}_{idx}".lower() in used_vb:
                idx += 1
            cand = f"{cand}_{idx}"
        used_vb.add(cand.lower())
        return cand
    for cname, pid, _raw, _ver, _ros in profiles:
        vb.append(f"    Public Const {_vb_unique(cname)} As UInteger = {pid}UI")
    for cname, tid, _hid, _raw in wire_types:
        vb.append(f"    Public Const {_vb_unique(cname)} As UInteger = {tid}UI")
    for oc in pm["constants"]:
        vc = _vb_unique(oc["cname"])
        if oc["kind"] == "str":
            v_lit = '"' + oc["value"].replace('"', '""') + '"'
            vb.append(f"    Public Const {vc} As String = {v_lit}")
        else:
            vb.append(f"    Public Const {vc} As Integer = {oc['value']}")
    vb += [
        "",
        "    Private Function OfficialRecordChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(pm["record_chunks"])],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "",
        "    Private Function RouteChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(pm["route_chunks"])],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "",
        "    Private Function FeedbackRouteChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(pm["feedback_route_chunks"])],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "",
        "    Private Function CommandRouteChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(pm["command_route_chunks"])],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "",
        "    Public Function HasOfficialRecord(ByVal name As String) As Boolean",
        '        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False',
        '        Dim needle As String = "," & name & ","',
        f"        For i As Integer = 0 To {len(pm['record_chunks']) - 1}",
        "            If OfficialRecordChunk(i).Contains(needle) Then Return True",
        "        Next",
        "        Return False",
        "    End Function",
        "",
        "    Public Function HasRoute(ByVal endpoint As String) As Boolean",
        '        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return False',
        '        Dim needle As String = "," & endpoint & ","',
        f"        For i As Integer = 0 To {len(pm['route_chunks']) - 1}",
        "            If RouteChunk(i).Contains(needle) Then Return True",
        "        Next",
        "        Return False",
        "    End Function",
        "",
        "    Public Function RouteRole(ByVal endpoint As String) As String",
        '        If String.IsNullOrEmpty(endpoint) OrElse endpoint.IndexOf(","c) >= 0 Then Return Nothing',
        '        Dim needle As String = "," & endpoint & ","',
        f"        For i As Integer = 0 To {len(pm['feedback_route_chunks']) - 1}",
        '            If FeedbackRouteChunk(i).Contains(needle) Then Return "feedback"',
        "        Next",
        f"        For i As Integer = 0 To {len(pm['command_route_chunks']) - 1}",
        '            If CommandRouteChunk(i).Contains(needle) Then Return "command"',
        "        Next",
        "        Return Nothing",
        "    End Function",
        "",
        "    Public Function AgpPageCount(ByVal totalLen As ULong, ByVal pageCap As UInteger) As ULong",
        "        If totalLen = 0UL OrElse pageCap = 0UI Then Return 0UL",
        "        Dim c As ULong = CULng(pageCap)",
        "        Return (totalLen - 1UL) \\ c + 1UL",
        "    End Function",
        "",
        "    Public Function RtOpName(ByVal typeId As UInteger) As String",
        *(
            [
                "        Select Case typeId",
                *[
                    f"            Case {tid}UI : Return {c_string_literal(nm)}"
                    for tid, nm in sorted({int(op['type_id']): str(op['op_name']) for op in pm['rt_ops']}.items())
                ],
                '            Case Else : Return ""',
                "        End Select",
            ]
            if pm["rt_ops"] else ['        Return ""']
        ),
        "    End Function",
        "",
        "    Public Function EncodeAgpPage(ByVal flags As UInteger, ByVal totalLen As ULong, ByVal pageOffset As UInteger, ByVal payload As Byte(), ByVal dst As Byte()) As Integer",
        "        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)",
        "        If CULng(pageOffset) + CULng(plen) > totalLen OrElse dst Is Nothing OrElse dst.Length < 24 + plen Then Return -1",
        "        dst(0) = &H41 : dst(1) = &H47 : dst(2) = &H50 : dst(3) = &H01",
        "        For i As Integer = 0 To 3 : dst(4 + i) = CByte((flags >> (i * 8)) And &HFFUI) : Next",
        "        For i As Integer = 0 To 7 : dst(8 + i) = CByte((totalLen >> (i * 8)) And &HFFUL) : Next",
        "        For i As Integer = 0 To 3 : dst(16 + i) = CByte((pageOffset >> (i * 8)) And &HFFUI) : Next",
        "        Dim plU As UInteger = CUInt(plen)",
        "        For i As Integer = 0 To 3 : dst(20 + i) = CByte((plU >> (i * 8)) And &HFFUI) : Next",
        "        If plen > 0 Then Array.Copy(payload, 0, dst, 24, plen)",
        "        Return 24 + plen",
        "    End Function",
        "",
        "    Public Function DecodeAgpPage(ByVal frame As Byte(), ByRef flagsOut As UInteger, ByRef totalLenOut As ULong, ByRef pageOffsetOut As UInteger, ByRef payloadOut As Byte()) As Boolean",
        "        flagsOut = 0UI : totalLenOut = 0UL : pageOffsetOut = 0UI : payloadOut = Nothing",
        "        If frame Is Nothing OrElse frame.Length < 24 OrElse frame(0) <> &H41 OrElse frame(1) <> &H47 OrElse frame(2) <> &H50 OrElse frame(3) <> &H01 Then Return False",
        "        Dim fl As UInteger = 0UI, off As UInteger = 0UI, pl As UInteger = 0UI",
        "        Dim tl As ULong = 0UL",
        "        For i As Integer = 0 To 3 : fl = fl Or (CUInt(frame(4 + i)) << (i * 8)) : Next",
        "        For i As Integer = 0 To 7 : tl = tl Or (CULng(frame(8 + i)) << (i * 8)) : Next",
        "        For i As Integer = 0 To 3 : off = off Or (CUInt(frame(16 + i)) << (i * 8)) : Next",
        "        For i As Integer = 0 To 3 : pl = pl Or (CUInt(frame(20 + i)) << (i * 8)) : Next",
        "        If 24UL + CULng(pl) <> CULng(frame.Length) OrElse CULng(off) + CULng(pl) > tl Then Return False",
        "        If frame.Length = 24 Then",
        "            payloadOut = New Byte() {}",
        "        Else",
        "            ReDim payloadOut(frame.Length - 25)",
        "            Array.Copy(frame, 24, payloadOut, 0, frame.Length - 24)",
        "        End If",
        "        flagsOut = fl : totalLenOut = tl : pageOffsetOut = off",
        "        Return True",
        "    End Function",
    ]

    vb += [
        "",
        f'    <DllImport("wros_platform", EntryPoint:="wros_plat_{ident}_version")>',
        "    Public Function RawVersion() As UInteger",
        "    End Function",
    ]
    if has_prof:
        vb += [
            f'    <DllImport("wros_platform", EntryPoint:="wros_plat_{ident}_profile")>',
            "    Public Function RawProfile() As UInteger",
            "    End Function",
        ]
    else:
        vb += [
            "    Public Function RawProfile() As UInteger",
            "        Return 0UI",
            "    End Function",
        ]
    seven_vb = "ByVal a0 As ULong, ByVal mem As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong"
    vb_ops = [(dec_sym, "RawDecode"), (enc_sym, "RawEncode")]
    if has_rt:
        vb_ops += [("rt_compute", "RawRtCompute"), ("rt_validate", "RawRtValidate")]
    vb_ops += [
        ("feedback_submit", "RawFeedbackSubmit"),
        ("feedback_take", "RawFeedbackTake"),
        ("command_submit", "RawCommandSubmit"),
        ("command_result", "RawCommandResult"),
    ]
    for c_sym, vb_fn in vb_ops:
        vb += [
            f'    <DllImport("wros_platform", EntryPoint:="wros_plat_{ident}_{c_sym}")>',
            f"    Public Function {vb_fn}({seven_vb}) As UInteger",
            "    End Function",
        ]

    vb += [
        "",
        "    Public Function SampleObservation() As VbObservationRecord",
        "        Dim rec As New VbObservationRecord()",
    ]
    for r in offsets:
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            lit = "True" if v else "False"
        elif ft == "f32":
            lit = f"CSng({float(v)!r})"
        elif ft == "f64":
            lit = f"CDbl({float(v)!r})"
        elif ft == "u64":
            lit = f"{int(v)}UL"
        elif ft == "i64":
            lit = "(-9223372036854775807L - 1L)" if int(v) == -(1 << 63) else f"{int(v)}L"
        elif ft == "u32":
            lit = f"{int(v)}UI"
        elif ft == "i32":
            lit = f"{int(v)}"
        else:
            lit = {
                "i16": f"CShort({int(v)})",
                "u16": f"CUShort({int(v)})",
                "i8": f"CSByte({int(v)})",
                "u8": f"CByte({int(v)})",
            }[ft]
        vb.append(f"        rec.{fname} = {lit}")
    vb += [
        "        Return rec",
        "    End Function",
        "",
        "    Public Function DecodeObservation(ByVal data As Byte()) As VbObservationRecord",
        "        If data Is Nothing Then Return Nothing",
        "        Dim rec As New VbObservationRecord()",
        '        data = DirectCast(data.Clone(), Byte())',
        '        rec.Wire = data',
        "        Dim bits As ULong = 0UL",
        "        Dim raw As Byte()",
    ]
    for i, r in enumerate(offsets):
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        idx_v = (1 * r["step"] + r["base"]) if r["indexed"] else 0
        vb.append(f"        If Not UwRosV2VbObs.ProjectAt(data, data.Length, {record.mode}, {r['field_number']}, {idx_v}, bits, rec.Positions({i})) Then Return Nothing")
        vb.append("        raw = BitConverter.GetBytes(bits)")
        conv = {
            "bool": "(raw(0) <> 0)",
            "u8": "raw(0)",
            "i8": "If(raw(0) >= 128, CSByte(CInt(raw(0)) - 256), CSByte(raw(0)))",
            "u16": "BitConverter.ToUInt16(raw, 0)",
            "i16": "BitConverter.ToInt16(raw, 0)",
            "u32": "BitConverter.ToUInt32(raw, 0)",
            "i32": "BitConverter.ToInt32(raw, 0)",
            "u64": "bits",
            "i64": "BitConverter.ToInt64(raw, 0)",
            "f32": "BitConverter.ToSingle(raw, 0)",
            "f64": "BitConverter.ToDouble(raw, 0)",
        }[ft]
        vb.append(f"        rec.{fname} = {conv}")
    vb += [
        "        Return rec",
        "    End Function",
        "",
        "    Public Function EncodeObservation(ByVal rec As VbObservationRecord, ByVal dst As Byte()) As Integer",
        "        If rec Is Nothing Then Return -1",
        "        Dim baseFrame As Byte() = If(rec.Wire, UwRosV2VbObs.SampleFrame())",
        "        If rec Is Nothing OrElse dst Is Nothing OrElse dst.Length < baseFrame.Length Then Return -1",
        "        Array.Copy(baseFrame, 0, dst, 0, baseFrame.Length)",
        "        Dim fb As Byte()",
    ]
    for i, r in enumerate(offsets):
        fname = pascal_case(r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        vb.append(f"        Dim at{i} As Integer = If(rec.Wire Is Nothing, {r['byte_offset']}, rec.Positions({i}))")
        if ft == "bool":
            vb.append(f"        dst({boff}) = If(rec.{fname}, CByte(1), CByte(0))")
        elif ft == "u8":
            vb.append(f"        dst({boff}) = rec.{fname}")
        elif ft == "i8":
            vb.append(f"        dst({boff}) = If(rec.{fname} < 0, CByte(CInt(rec.{fname}) + 256), CByte(rec.{fname}))")
        else:
            vb.append(f"        fb = BitConverter.GetBytes(rec.{fname})")
            if be:
                vb.append("        If BitConverter.IsLittleEndian Then Array.Reverse(fb)")
            else:
                vb.append("        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)")
            vb.append(f"        Array.Copy(fb, 0, dst, {boff}, {fw})")
            if record.mode in (1, 3):
                cond = "baseFrame.Length <> 32 AndAlso " if record.mode == 3 else ""
                vb.append(f"        If {cond}baseFrame(1) = 0 Then Array.Reverse(dst, {boff}, {fw})")
    vb += [
        "        Return baseFrame.Length",
        "    End Function",
        "",
        "    Public Function EncodeCommandEnvelope(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte()) As Integer",
        "        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)",
        "        If dst Is Nothing OrElse dst.Length < 8 + plen Then Return -1",
        "        Dim sb As Byte() = BitConverter.GetBytes(seq)",
        "        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)",
        "        Array.Copy(sb, 0, dst, 0, 8)",
        "        If plen > 0 Then Array.Copy(payload, 0, dst, 8, plen)",
        "        Return 8 + plen",
        "    End Function",
        "",
        "    Public Function DecodeFeedbackEnvelope(ByVal frame As Byte(), ByRef seq As ULong, ByRef payload As Byte()) As Boolean",
        "        seq = 0UL : payload = Nothing",
        "        If frame Is Nothing OrElse frame.Length < 8 Then Return False",
        "        Dim sb(7) As Byte",
        "        Array.Copy(frame, 0, sb, 0, 8)",
        "        If Not BitConverter.IsLittleEndian Then Array.Reverse(sb)",
        "        seq = BitConverter.ToUInt64(sb, 0)",
        "        If frame.Length = 8 Then",
        "            payload = New Byte() {}",
        "        Else",
        "            ReDim payload(frame.Length - 9)",
        "            Array.Copy(frame, 8, payload, 0, frame.Length - 8)",
        "        End If",
        "        Return True",
        "    End Function",
        "",
        "    Public Function PtrToU64(ByVal p As IntPtr) As ULong",
        "        Return BitConverter.ToUInt64(BitConverter.GetBytes(p.ToInt64()), 0)",
        "    End Function",
        *emit_vb_domain(contract)[0],
        "End Module",
        "",
        "Public Class VbRobotClient",
        "    Public ReadOnly MemoryIndex As UInteger",
        "    Public ReadOnly Capability As ULong",
        "",
        "    Public Sub New(Optional ByVal memoryIndex As UInteger = 0UI, Optional ByVal capability As ULong = 0UL)",
        "        Me.MemoryIndex = memoryIndex",
        "        Me.Capability = capability",
        "    End Sub",
        "",
        "    Public Function Version() As UInteger",
        "        Return UwRosV2VbRobot.RawVersion()",
        "    End Function",
        "",
        "    Public Function Profile() As UInteger",
        "        Return UwRosV2VbRobot.RawProfile()",
        "    End Function",
        "",
        "    Private Delegate Function NativeCall(ByVal a0 As ULong, ByVal m As UInteger, ByVal s As ULong, ByVal sl As ULong, ByVal d As ULong, ByVal dl As ULong, ByVal w As ULong) As UInteger",
        "",
        "    Private Function InvokeIo(ByVal a0 As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer, ByVal fn As NativeCall) As UInteger",
        "        written = 0",
        "        If Me.MemoryIndex <> 0UI Then Return 22UI",
        "        Dim sLen As Integer = If(src Is Nothing, 0, src.Length)",
        "        Dim dLen As Integer = If(dst Is Nothing, 0, dst.Length)",
        "        Dim sPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, sLen))",
        "        Dim dPtr As IntPtr = Marshal.AllocHGlobal(Math.Max(1, dLen))",
        "        Dim wPtr As IntPtr = Marshal.AllocHGlobal(8)",
        "        Try",
        "            If sLen > 0 Then Marshal.Copy(src, 0, sPtr, sLen)",
        "            Marshal.WriteInt64(wPtr, 0L)",
        "            Dim st As UInteger = fn(a0, Me.MemoryIndex, UwRosV2VbRobot.PtrToU64(sPtr), CULng(sLen), UwRosV2VbRobot.PtrToU64(dPtr), CULng(dLen), UwRosV2VbRobot.PtrToU64(wPtr))",
        "            Dim got As Integer = CInt(Marshal.ReadInt64(wPtr))",
        "            written = got",
        "            If got > 0 AndAlso dst IsNot Nothing Then Marshal.Copy(dPtr, dst, 0, Math.Min(got, dLen))",
        "            Return st",
        "        Finally",
        "            Marshal.FreeHGlobal(wPtr)",
        "            Marshal.FreeHGlobal(dPtr)",
        "            Marshal.FreeHGlobal(sPtr)",
        "        End Try",
        "    End Function",
        "",
        "    Public Function EncodeWire(ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
        "        Dim sel As ULong = CULng(typeId) Or If(bigEndian, UwRosV2VbRobot.BigEndianCdrFlag, 0UL)",
        "        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawEncode)",
        "    End Function",
        "",
        "    Public Function DecodeWire(ByVal typeId As UInteger, ByVal rmwBuffer As Boolean, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
        "        Dim sel As ULong = CULng(typeId) Or If(rmwBuffer, UwRosV2VbRobot.RmwBufferFlag, 0UL)",
        "        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawDecode)",
        "    End Function",
    ]
    if has_rt:
        vb += [
            "    Public Function RtCompute(ByVal sel As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
            "        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawRtCompute)",
            "    End Function",
            "    Public Function RtValidate(ByVal sel As ULong, ByVal src As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
            "        Return InvokeIo(sel, src, dst, written, AddressOf UwRosV2VbRobot.RawRtValidate)",
            "    End Function",
        ]
    for vb_m, raw_m in (
        ("FeedbackSubmit", "RawFeedbackSubmit"),
        ("FeedbackTake", "RawFeedbackTake"),
        ("CommandSubmit", "RawCommandSubmit"),
        ("CommandResult", "RawCommandResult"),
    ):
        vb += [
            f"    Public Function {vb_m}(ByVal req As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
            f"        Return InvokeIo(Me.Capability, req, dst, written, AddressOf UwRosV2VbRobot.{raw_m})",
            "    End Function",
        ]
    vb += [
        "    Public Function SubmitCommandSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
        "        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)",
        "        Dim env(7 + plen) As Byte",
        "        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)",
        "        Return CommandSubmit(env, dst, written)",
        "    End Function",
        "    Public Function SubmitFeedbackSeq(ByVal seq As ULong, ByVal payload As Byte(), ByVal dst As Byte(), ByRef written As Integer) As UInteger",
        "        Dim plen As Integer = If(payload Is Nothing, 0, payload.Length)",
        "        Dim env(7 + plen) As Byte",
        "        UwRosV2VbRobot.EncodeCommandEnvelope(seq, payload, env)",
        "        Return FeedbackSubmit(env, dst, written)",
        "    End Function",
        "    Public Function EncodeObservationWire(ByVal rec As VbObservationRecord, ByVal typeId As UInteger, ByVal bigEndian As Boolean, ByVal dst As Byte(), ByRef written As Integer) As UInteger",
        "        written = 0",
        "        If rec Is Nothing Then Return 22UI",
        "        Dim raw(If(rec.Wire, UwRosV2VbObs.SampleFrame()).Length - 1) As Byte",
        "        Dim n As Integer = UwRosV2VbRobot.EncodeObservation(rec, raw)",
        "        If n <= 0 Then Return 22UI",
        "        Return EncodeWire(typeId, bigEndian, raw, dst, written)",
        "    End Function",
    ]
    vb += ["End Class", *emit_vb_domain(contract)[1], ""]
    out[f"include/u2rosv2/platform/{p}/visual-basic/Robot.vb"] = "\n".join(vb)


def _emit_assemblyscript(record, contract: dict, out: dict[str, str]) -> None:
    p = record.platform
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

    layout_w = ", ".join(str(f.width) for f in record.fields)
    layout_r = ", ".join(str(f.repeat) for f in record.fields)
    layout_k = ", ".join(str(f.kind) for f in record.fields)

    lines = [
        f"/** Self-contained Wasm64/WasmMTE platform bindings, ObservationRecord, DriverEnvelope, and RobotClient for {p}. */",
        "",
        f'export const EXTENSION_MODULE: string = "{ext_mod}";',
        f"export const DEFAULT_VERSION: u32 = {def_ver};",
        f"export const DEFAULT_PROFILE_ID: u32 = {def_prof};",
        f"export const HAS_PROFILE: bool = {'true' if has_prof else 'false'};",
        f"export const HAS_RT: bool = {'true' if has_rt else 'false'};",
        "export const BIG_ENDIAN_CDR_FLAG: u64 = (<u64>1) << 32;",
        "export const RMW_BUFFER_FLAG: u64 = (<u64>1) << 33;",
        f"export const PROFILE_COUNT: i32 = {pm['profile_count']};",
        f"export const WIRE_TYPE_COUNT: i32 = {pm['wire_type_count']};",
        f"export const OFFICIAL_RECORD_COUNT: i32 = {pm['official_record_count']};",
        f"export const OFFICIAL_CONSTANT_COUNT: i32 = {pm['official_constant_count']};",
        f"export const ROUTE_COUNT: i32 = {pm['route_count']};",
        f"export const ROUTE_SAMPLE_COUNT: i32 = {pm['route_sample_count']};",
        f"export const FEEDBACK_ROUTE_COUNT: i32 = {pm['feedback_route_count']};",
        f"export const COMMAND_ROUTE_COUNT: i32 = {pm['command_route_count']};",
        f"export const RT_OP_COUNT: i32 = {pm['rt_op_count']};",
        f"export const NATIVE_METHOD_COUNT: i32 = {pm['native_method_count']};",
    ]
    used_as = {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR_FLAG", "RMW_BUFFER_FLAG",
        "PROFILE_COUNT", "WIRE_TYPE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT",
    }
    for cname, pid, _raw, _ver, _ros in profiles:
        lines.append(f"export const {_dedupe_const_name(cname, used_as)}: u32 = {pid};")
    for cname, tid, _hid, _raw in wire_types:
        lines.append(f"export const {_dedupe_const_name(cname, used_as)}: u32 = {tid};")
    for oc in pm["constants"]:
        ac = _dedupe_const_name(oc["cname"], used_as)
        if oc["kind"] == "str":
            lines.append(f"export const {ac}: string = {c_string_literal(oc['value'])};")
        else:
            lines.append(f"export const {ac}: i32 = {oc['value']};")
    lines += [
        "",
        "function officialRecordChunk(idx: i32): string {",
        "    switch (idx) {",
        *[f"        case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["record_chunks"])],
        '        default: return "";',
        "    }",
        "}",
        "function routeChunk(idx: i32): string {",
        "    switch (idx) {",
        *[f"        case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["route_chunks"])],
        '        default: return "";',
        "    }",
        "}",
        "function feedbackRouteChunk(idx: i32): string {",
        "    switch (idx) {",
        *[f"        case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["feedback_route_chunks"])],
        '        default: return "";',
        "    }",
        "}",
        "function commandRouteChunk(idx: i32): string {",
        "    switch (idx) {",
        *[f"        case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(pm["command_route_chunks"])],
        '        default: return "";',
        "    }",
        "}",
        "export function hasOfficialRecord(name: string): bool {",
        '    if (name.length == 0 || name.includes(",")) return false;',
        '    const needle = "," + name + ",";',
        f"    for (let i: i32 = 0; i < {len(pm['record_chunks'])}; ++i) if (officialRecordChunk(i).includes(needle)) return true;",
        "    return false;",
        "}",
        "export function hasRoute(endpoint: string): bool {",
        '    if (endpoint.length == 0 || endpoint.includes(",")) return false;',
        '    const needle = "," + endpoint + ",";',
        f"    for (let i: i32 = 0; i < {len(pm['route_chunks'])}; ++i) if (routeChunk(i).includes(needle)) return true;",
        "    return false;",
        "}",
        "export function routeRole(endpoint: string): string {",
        '    if (endpoint.length == 0 || endpoint.includes(",")) return "";',
        '    const needle = "," + endpoint + ",";',
        f'    for (let i: i32 = 0; i < {len(pm["feedback_route_chunks"])}; ++i) if (feedbackRouteChunk(i).includes(needle)) return "feedback";',
        f'    for (let i: i32 = 0; i < {len(pm["command_route_chunks"])}; ++i) if (commandRouteChunk(i).includes(needle)) return "command";',
        '    return "";',
        "}",
        "export function agpPageCount(totalLen: u64, pageCap: u32): u64 {",
        "    if (totalLen == 0 || pageCap == 0) return 0;",
        "    const c: u64 = <u64>pageCap;",
        "    return (totalLen - 1) / c + 1;",
        "}",
        "export function rtOpName(typeId: u32): string {",
    ]
    if pm["rt_ops"]:
        lines.append("    switch (typeId) {")
        seen_rt_as: set[int] = set()
        for op in pm["rt_ops"]:
            tid = int(op["type_id"])
            if tid in seen_rt_as:
                continue
            seen_rt_as.add(tid)
            lines.append(f"        case {tid}: return {c_string_literal(str(op['op_name']))};")
        lines += ['        default: return "";', "    }"]
    else:
        lines.append('    return "";')
    lines += [
        "}",
        "",
        "export class AgpPage {",
        "    flags: u32 = 0;",
        "    totalLen: u64 = 0;",
        "    pageOffset: u32 = 0;",
        "    pageLen: u32 = 0;",
        "    payload: Uint8Array = new Uint8Array(0);",
        "",
        "    static encode(flags: u32, totalLen: u64, pageOffset: u32, payload: Uint8Array, out: Uint8Array): i32 {",
        "        const plen = payload.length;",
        "        if ((<u64>pageOffset) + (<u64>plen) > totalLen) return -1;",
        "        const need = 24 + plen;",
        "        if (out.length < need) return -1;",
        "        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;",
        "        for (let i = 0; i < 4; ++i) out[4 + i] = <u8>((flags >> (<u32>(i * 8))) & 0xff);",
        "        for (let i = 0; i < 8; ++i) out[8 + i] = <u8>((totalLen >> (<u64>(i * 8))) & 0xff);",
        "        for (let i = 0; i < 4; ++i) out[16 + i] = <u8>((pageOffset >> (<u32>(i * 8))) & 0xff);",
        "        for (let i = 0; i < 4; ++i) out[20 + i] = <u8>(((<u32>plen) >> (<u32>(i * 8))) & 0xff);",
        "        for (let i = 0; i < plen; ++i) out[24 + i] = payload[i];",
        "        return need;",
        "    }",
        "",
        "    static decode(frame: Uint8Array): AgpPage | null {",
        "        if (frame.length < 24 || frame[0] != 0x41 || frame[1] != 0x47 || frame[2] != 0x50 || frame[3] != 0x01) return null;",
        "        let fl: u32 = 0; let tl: u64 = 0; let off: u32 = 0; let pl: u32 = 0;",
        "        for (let i = 0; i < 4; ++i) fl |= (<u32>frame[4 + i]) << (<u32>(i * 8));",
        "        for (let i = 0; i < 8; ++i) tl |= (<u64>frame[8 + i]) << (<u64>(i * 8));",
        "        for (let i = 0; i < 4; ++i) off |= (<u32>frame[16 + i]) << (<u32>(i * 8));",
        "        for (let i = 0; i < 4; ++i) pl |= (<u32>frame[20 + i]) << (<u32>(i * 8));",
        "        if (<u64>24 + <u64>pl != <u64>frame.length || <u64>off + <u64>pl > tl) return null;",
        "        const res = new AgpPage();",
        "        res.flags = fl; res.totalLen = tl; res.pageOffset = off; res.pageLen = pl;",
        "        const pay = new Uint8Array(frame.length - 24);",
        "        for (let i = 0; i < pay.length; ++i) pay[i] = frame[24 + i];",
        "        res.payload = pay;",
        "        return res;",
        "    }",
        "}",
    ]

    lines += [
        "",
        f'@external("{ext_mod}", "version")',
        "export declare function rawVersion(): u32;",
    ]
    if has_prof:
        lines += [
            f'@external("{ext_mod}", "profile")',
            "export declare function rawProfile(): u32;",
        ]
    else:
        lines.append("export function rawProfile(): u32 { return 0; }")

    lines += [
        f'@external("{ext_mod}", "{dec_fn}")',
        "export declare function rawDecode(typeId: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;",
        f'@external("{ext_mod}", "{enc_fn}")',
        "export declare function rawEncode(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;",
    ]
    if has_rt:
        lines += [
            f'@external("{ext_mod}", "rt.compute")',
            "export declare function rawRtCompute(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;",
            f'@external("{ext_mod}", "rt.validate")',
            "export declare function rawRtValidate(sel: u64, memory: u32, src: u64, size: u64, out: u64, cap: u64, written: u64): u32;",
        ]
    for imp, fn_n in (
        ("feedback.submit", "rawFeedbackSubmit"),
        ("feedback.take", "rawFeedbackTake"),
        ("command.submit", "rawCommandSubmit"),
        ("command.result", "rawCommandResult"),
    ):
        lines += [
            f'@external("{ext_mod}", "{imp}")',
            f"export declare function {fn_n}(cap: u64, memory: u32, req: u64, size: u64, out: u64, capOut: u64, written: u64): u32;",
        ]

    sample_vals = ", ".join(f"0x{b:02x}" for b in sample)
    lines += [
        "",
        f"const LAYOUT_W: StaticArray<i32> = [{layout_w}];",
        f"const LAYOUT_R: StaticArray<i32> = [{layout_r}];",
        f"const LAYOUT_K: StaticArray<i32> = [{layout_k}];",
        f"const SAMPLE_STATIC: StaticArray<u8> = [{sample_vals}];",
        "let lastProjectedBits: u64 = 0;",
        "const _dummyBuf = new Uint8Array(1);",
        "const _wBuf8 = new Uint8Array(8);",
        "",
        "export function sampleFrame(): Uint8Array {",
        "    const out = new Uint8Array(SAMPLE_STATIC.length);",
        "    for (let i = 0; i < SAMPLE_STATIC.length; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);",
        "    return out;",
        "}",
        "",
        "function readWord(data: Uint8Array, off: i32, w: i32, big: bool): u64 {",
        "    let res: u64 = 0;",
        "    for (let i = 0; i < w; ++i) {",
        "        const idx = big ? (off + w - 1 - i) : (off + i);",
        "        res |= (<u64>data[idx]) << (<u64>(8 * i));",
        "    }",
        "    return res;",
        "}",
        "",
        "function obsValidUtf8(data: Uint8Array, start: i32, slen: i32, forbidNul: bool): bool {",
        "    let i: i32 = 0;",
        "    while (i < slen) {",
        "        const b = data[start + i];",
        "        if (b < 0x80) {",
        "            if (forbidNul && b == 0) return false;",
        "            i += 1;",
        "        } else if (b >= 0xc2 && b <= 0xdf) {",
        "            if (i + 2 > slen || (data[start + i + 1] & 0xc0) != 0x80) return false;",
        "            i += 2;",
        "        } else if (b >= 0xe0 && b <= 0xef) {",
        "            if (i + 3 > slen) return false;",
        "            const b1 = data[start + i + 1];",
        "            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xe0 && b1 < 0xa0) || (b == 0xed && b1 >= 0xa0)) return false;",
        "            i += 3;",
        "        } else if (b >= 0xf0 && b <= 0xf4) {",
        "            if (i + 4 > slen) return false;",
        "            const b1 = data[start + i + 1];",
        "            if ((b1 & 0xc0) != 0x80 || (data[start + i + 2] & 0xc0) != 0x80 || (data[start + i + 3] & 0xc0) != 0x80) return false;",
        "            if ((b == 0xf0 && b1 < 0x90) || (b == 0xf4 && b1 > 0x8f)) return false;",
        "            i += 4;",
        "        } else return false;",
        "    }",
        "    return true;",
        "}",
        "",
        "let lastPosition: i32 = 0;",
        "export function projectBits(data: Uint8Array, fmt: i32, wanted: i32, index: i32): bool {",
        "    const len = data.length;",
        "    if (index < 0) return false;",
        "    const cdr = (fmt == 1) || (fmt == 3 && len != 32);",
        "    let big = (fmt == 2);",
        "    let prefix = 0;",
        "    let tail = 0;",
        "    if (cdr) {",
        "        if (len < 4 || data[0] != 0 || data[1] > 1 || data[2] != 0 || data[3] > 3) return false;",
        "        big = (data[1] == 0); prefix = 4; tail = <i32>data[3];",
        "    } else if (fmt == 2) {",
        "        if (len < 8 || readWord(data, 0, 8, true) != 0x4abec52f17edd11f) return false;",
        "        prefix = 8;",
        "    }",
        "    const bodyLen = len - prefix;",
        "    let off = 0;",
        "    let saved = 0;",
        "    let val: u64 = 0;",
        "    let found = false;",
        "    for (let j = 0; j < LAYOUT_W.length; ++j) {",
        "        const fw = unchecked(LAYOUT_W[j]);",
        "        const fr = unchecked(LAYOUT_R[j]);",
        "        const fk = unchecked(LAYOUT_K[j]);",
        "        if (fw != 0 && fw != 1 && fw != 2 && fw != 4 && fw != 8) return false;",
        "        let count = 0;",
        "        if (fr > 0) count = fr;",
        "        else if (fr == 0) {",
        "            const pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "            if (pad > bodyLen - off) return false; off += pad;",
        "            if (4 > bodyLen - off) return false;",
        "            const c = readWord(data, prefix + off, 4, big); off += 4;",
        "            if (c > 0x7fffffff) return false;",
        "            count = <i32>c;",
        "        } else if (fr == -1) count = saved;",
        "        else {",
        "            if (fw == 0 || fr < -32767) return false;",
        "            const stride = (-1 - fr) * fw;",
        "            if (stride <= 0 || (bodyLen - off) % stride != 0) return false;",
        "            count = (bodyLen - off) / fw;",
        "        }",
        "        if (fw == 0) {",
        "            for (let s = 0; s < count; ++s) {",
        "                const pad = cdr ? ((4 - (off & 3)) & 3) : 0;",
        "                if (pad > bodyLen - off) return false; off += pad;",
        "                if (4 > bodyLen - off) return false;",
        "                const sl = readWord(data, prefix + off, 4, big); off += 4;",
        "                if (sl > <u64>(bodyLen - off)) return false;",
        "                const slen = <i32>sl;",
        "                if (cdr) {",
        "                    if (slen == 0 || data[prefix + off + slen - 1] != 0) return false;",
        "                    if (!obsValidUtf8(data, prefix + off, slen - 1, true)) return false;",
        "                } else if (!obsValidUtf8(data, prefix + off, slen, false)) return false;",
        "                off += slen;",
        "            }",
        "            continue;",
        "        }",
        "        if (count == 0) continue;",
        "        const pad2 = cdr ? ((fw - (off & (fw - 1))) & (fw - 1)) : 0;",
        "        if (pad2 > bodyLen - off) return false; off += pad2;",
        "        if (count > (bodyLen - off) / fw) return false;",
        "        const baseOff = prefix + off; off += count * fw;",
        "        if (fk == 2) {",
        "            if (fw != 4) return false;",
        "            const sc = readWord(data, baseOff, 4, big);",
        "            if (sc > 0x7fffffff) return false;",
        "            saved = <i32>sc;",
        "        } else if (fk == 1) {",
        "            for (let k = 0; k < count * fw; ++k) if (data[baseOff + k] > 1) return false;",
        "        }",
        "        if (j == wanted && index < count) {",
        "            val = readWord(data, baseOff + index * fw, fw, big);",
        '            lastPosition = baseOff + index * fw;',
        "            found = true;",
        "        }",
        "    }",
        "    const left = bodyLen - off;",
        "    const expTail = (4 - (off & 3)) & 3;",
        "    if (!found || left != tail || (tail != 0 && tail != expTail)) return false;",
        "    lastProjectedBits = val;",
        "    return true;",
        "}",
        "",
        "export class ObservationRecord {",
        '    private wire: Uint8Array | null = null;',
        '    encodedSize(): i32 { const w = this.wire; return w ? w.length : SAMPLE_STATIC.length; }',
        f"    private positions: StaticArray<i32> = new StaticArray<i32>({len(offsets)});",
    ]
    for r in offsets:
        fname = safe_field_name("as", r["name"])
        ft = r["field_type"]
        z = "false" if ft == "bool" else ("0.0" if ft in ("f32", "f64") else "0")
        lines.append(f"    {fname}: {AS_TYPE[ft]} = <{AS_TYPE[ft]}>{z};")
    lines += [
        "",
        "    static sample(): ObservationRecord {",
        "        const rec = new ObservationRecord();",
    ]
    for r in offsets:
        fname = safe_field_name("as", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            lit = "true" if v else "false"
        elif ft in ("f32", "f64"):
            lit = f"<{AS_TYPE[ft]}>({float(v)!r})"
        else:
            lit = f"<{AS_TYPE[ft]}>({int(v)})"
        lines.append(f"        rec.{fname} = {lit};")
    lines += [
        "        return rec;",
        "    }",
        "",
        "    static decode(data: Uint8Array): ObservationRecord | null {",
        "        const rec = new ObservationRecord();",
        '        data = data.slice();',
        '        rec.wire = data;',
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("as", r["name"])
        ft = r["field_type"]
        idx_v = (1 * r["step"] + r["base"]) if r["indexed"] else 0
        lines.append(f"        if (!projectBits(data, {record.mode}, {r['field_number']}, {idx_v})) return null;")
        lines.append(f"        rec.positions[{i}] = lastPosition;")
        conv = (
            "(lastProjectedBits != 0)" if ft == "bool"
            else "reinterpret<f32>(<u32>lastProjectedBits)" if ft == "f32"
            else "reinterpret<f64>(lastProjectedBits)" if ft == "f64"
            else f"<{AS_TYPE[ft]}>lastProjectedBits"
        )
        lines.append(f"        rec.{fname} = {conv};")
    lines += [
        "        return rec;",
        "    }",
        "",
        "    encode(out: Uint8Array): i32 {",
        "        const frame = this.wire;",
        "        const size = this.encodedSize();",
        "        if (out.length < size) return -1;",
        "        if (frame) out.set(frame!);",
        "        else for (let i = 0; i < size; ++i) out[i] = unchecked(SAMPLE_STATIC[i]);",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("as", r["name"])
        ft = r["field_type"]
        fw = r["width"]
        boff = f"at{i}"
        be = r["big_endian"]
        lines.append(f"        const at{i} = frame ? this.positions[{i}] : {r['byte_offset']};")
        if ft == "bool":
            lines.append(f"        out[{boff}] = this.{fname} ? 1 : 0;")
        elif fw == 1:
            lines.append(f"        out[{boff}] = <u8>this.{fname};")
        else:
            bits_e = (
                f"<u64>reinterpret<u32>(this.{fname})" if ft == "f32"
                else f"reinterpret<u64>(this.{fname})" if ft == "f64"
                else f"<u64>this.{fname}"
            )
            lines.append(f"        {{ const bw: u64 = {bits_e};")
            for k in range(fw):
                sh = (fw - 1 - k) * 8 if be else k * 8
                lines.append(f"          out[{boff} + {k}] = <u8>((bw >> {sh}) & 0xff);")
            lines.append("        }")
        if fw > 1 and record.mode in (1, 3):
            cond = "frame.length != 32 && " if record.mode == 3 else ""
            lines.append(f"            if (frame && {cond}frame[1] == 0) {{")
            lines.append(f"                for (let a = {boff}, b = {boff} + {fw-1}; a < b; ++a, --b) {{")
            lines.append("                    const tmp = out[a]; out[a] = out[b]; out[b] = tmp;")
            lines.append("                }")
            lines.append("            }")
    lines += [
        "        return size;",
        "    }",
        "}",
        "",
        "export class DriverEnvelope {",
        "    static encodeCommand(seq: u64, payload: Uint8Array, out: Uint8Array): i32 {",
        "        const need = 8 + payload.length;",
        "        if (out.length < need) return -1;",
        "        for (let i = 0; i < 8; ++i) out[i] = <u8>((seq >> (<u64>(i * 8))) & 0xff);",
        "        for (let i = 0; i < payload.length; ++i) out[8 + i] = payload[i];",
        "        return need;",
        "    }",
        "",
        "    static decodeFeedbackSeq(frame: Uint8Array): u64 {",
        "        if (frame.length < 8) return 0;",
        "        let seq: u64 = 0;",
        "        for (let i = 0; i < 8; ++i) seq |= (<u64>frame[i]) << (<u64>(i * 8));",
        "        return seq;",
        "    }",
        "",
        "    static decodeFeedbackPayload(frame: Uint8Array): Uint8Array | null {",
        "        if (frame.length < 8) return null;",
        "        const out = new Uint8Array(frame.length - 8);",
        "        for (let i = 0; i < out.length; ++i) out[i] = frame[8 + i];",
        "        return out;",
        "    }",
        "}",
        "",
        "export class IoResult {",
        "    status: u32;",
        "    written: i32;",
        "    constructor(status: u32, written: i32) { this.status = status; this.written = written; }",
        "}",
        "",
        "export class RobotClient {",
        "    memoryIndex: u32;",
        "    capability: u64;",
        "    lastStatus: u32 = 0;",
        "    lastWritten: i32 = 0;",
        "",
        "    constructor(memoryIndex: u32 = 0, capability: u64 = 0) {",
        "        this.memoryIndex = memoryIndex;",
        "        this.capability = capability;",
        "    }",
        "",
        "    version(): u32 { return rawVersion(); }",
        "    profile(): u32 { return rawProfile(); }",
        "",
        "    private readWritten(wBuf: Uint8Array): i32 {",
        "        let w: u64 = 0;",
        "        for (let i = 0; i < 8; ++i) w |= (<u64>wBuf[i]) << (<u64>(i * 8));",
        "        return <i32>w;",
        "    }",
        "",
        "    encodeWire(typeId: u32, bigEndian: bool, src: Uint8Array, dst: Uint8Array): i32 {",
        "        const s = src.length > 0 ? src : _dummyBuf;",
        "        const d = dst.length > 0 ? dst : _dummyBuf;",
        "        const sel: u64 = (<u64>typeId) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0);",
        "        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
        "        const st = rawEncode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));",
        "        this.lastStatus = st;",
        "        this.lastWritten = this.readWritten(_wBuf8);",
        "        return st == 0 ? this.lastWritten : -(<i32>st);",
        "    }",
        "",
        "    decodeWire(typeId: u32, rmwBuffer: bool, src: Uint8Array, dst: Uint8Array): i32 {",
        "        const s = src.length > 0 ? src : _dummyBuf;",
        "        const d = dst.length > 0 ? dst : _dummyBuf;",
        "        const sel: u64 = (<u64>typeId) | (rmwBuffer ? RMW_BUFFER_FLAG : 0);",
        "        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
        "        const st = rawDecode(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));",
        "        this.lastStatus = st;",
        "        this.lastWritten = this.readWritten(_wBuf8);",
        "        return st == 0 ? this.lastWritten : -(<i32>st);",
        "    }",
    ]
    if has_rt:
        for as_m, raw_m in (("rtCompute", "rawRtCompute"), ("rtValidate", "rawRtValidate")):
            lines += [
                "",
                f"    {as_m}(sel: u64, src: Uint8Array, dst: Uint8Array): i32 {{",
                "        const s = src.length > 0 ? src : _dummyBuf;",
                "        const d = dst.length > 0 ? dst : _dummyBuf;",
                "        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return -22; }",
                f"        const st = {raw_m}(sel, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>src.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));",
                "        this.lastStatus = st;",
                "        this.lastWritten = this.readWritten(_wBuf8);",
                "        return st == 0 ? this.lastWritten : -(<i32>st);",
                "    }",
            ]
    for as_m, raw_m in (
        ("feedbackSubmit", "rawFeedbackSubmit"),
        ("feedbackTake", "rawFeedbackTake"),
        ("commandSubmit", "rawCommandSubmit"),
        ("commandResult", "rawCommandResult"),
    ):
        lines += [
            "",
            f"    {as_m}Io(req: Uint8Array, dst: Uint8Array): IoResult {{",
            "        const s = req.length > 0 ? req : _dummyBuf;",
            "        const d = dst.length > 0 ? dst : _dummyBuf;",
            "        if (this.memoryIndex != 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }",
            f"        const st = {raw_m}(this.capability, this.memoryIndex, <u64>changetype<usize>(s.dataStart), <u64>req.length, <u64>changetype<usize>(d.dataStart), <u64>dst.length, <u64>changetype<usize>(_wBuf8.dataStart));",
            "        this.lastStatus = st;",
            "        this.lastWritten = this.readWritten(_wBuf8);",
            "        return new IoResult(st, this.lastWritten);",
            "    }",
            "",
            f"    {as_m}(req: Uint8Array, dst: Uint8Array): i32 {{",
            f"        const r = this.{as_m}Io(req, dst);",
            "        return r.status == 0 ? r.written : -(<i32>r.status);",
            "    }",
        ]
    lines += [
        "",
        "    decodeObservation(data: Uint8Array): ObservationRecord | null { return ObservationRecord.decode(data); }",
        "    encodeObservation(rec: ObservationRecord, out: Uint8Array): i32 { return rec.encode(out); }",
        "    submitCommandSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {",
        "        const env = new Uint8Array(8 + payload.length);",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, env);",
        "        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }",
        "        return this.commandSubmitIo(env, dst);",
        "    }",
        "    submitFeedbackSeqIo(seq: u64, payload: Uint8Array, dst: Uint8Array): IoResult {",
        "        const env = new Uint8Array(8 + payload.length);",
        "        const n = DriverEnvelope.encodeCommand(seq, payload, env);",
        "        if (n <= 0) { this.lastStatus = 22; this.lastWritten = 0; return new IoResult(22, 0); }",
        "        return this.feedbackSubmitIo(env, dst);",
        "    }",
        "    submitCommandSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {",
        "        const r = this.submitCommandSeqIo(seq, payload, dst);",
        "        return r.status == 0 ? r.written : -(<i32>r.status);",
        "    }",
        "    submitFeedbackSeq(seq: u64, payload: Uint8Array, dst: Uint8Array): i32 {",
        "        const r = this.submitFeedbackSeqIo(seq, payload, dst);",
        "        return r.status == 0 ? r.written : -(<i32>r.status);",
        "    }",
        "    encodeObservationWire(rec: ObservationRecord, typeId: u32, bigEndian: bool, dst: Uint8Array): i32 {",
        "        const raw = new Uint8Array(rec.encodedSize());",
        "        const n = rec.encode(raw);",
        "        if (n <= 0) { this.lastStatus = 22; return -22; }",
        "        return this.encodeWire(typeId, bigEndian, raw, dst);",
        "    }",
        "}",
        "",
        *emit_as_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/as/robot.ts"] = "\n".join(lines)


def _emit_js_and_typescript(record, contract: dict, out: dict[str, str]) -> None:
    p, ident = record.platform, record.ident
    ext_mod = contract["extension_module"]
    def_ver = contract["default_version"]
    def_prof = contract["default_profile_id"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    operations = [enc_fn, dec_fn, "feedback.submit", "feedback.take", "command.submit", "command.result"]
    if has_rt:
        operations += ["rt.compute", "rt.validate"]
    indexed_ops = [f"{ident}.{op}" for op in operations]
    profiles = named_profiles(contract)
    wire_types = named_wire_types(contract)
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    offsets = compute_reading_offsets(contract["observation"], p)

    if p == "unitree":
        js_fields = ",\n".join(f'    ["{f.type}", {f.repeat}, {f.kind}]' for f in record.fields)
        u_mjs = [
            f'/** Read-only projections of {record.spec["type"]}. */',
            'import { project, projectBatch } from "../../shared/reader.mjs";',
            "const fields = [",
            js_fields,
            "];",
            f"export function projectBatchObs(data, reqs, positions) {{ return projectBatch(data, {record.mode}, fields, reqs, positions); }}",
        ]
        u_dts = [
            f'/** Read-only projections of {record.spec["type"]}. */',
            "export function projectBatchObs(data: Uint8Array, reqs: Array<[number, number]>): Array<number | bigint | boolean> | null;",
        ]
        for r in record.readings:
            idx_arg = ", index" if r.indexed else ""
            idx_ts = ", index: number" if r.indexed else ""
            idx_expr = (f"index * {r.step} + {r.base}" if (r.indexed and r.step != 1) else ("index" if r.indexed else "0"))
            u_mjs += [
                f"export function read_{r.name}(data{idx_arg}) {{",
                f"    return project(data, {record.mode}, fields, {r.number}, {idx_expr});",
                "}",
            ]
            u_dts.append(f"export function read_{r.name}(data: Uint8Array{idx_ts}): {TS_TYPE[r.field.type]} | undefined;")
        out["include/u2rosv2/platform/unitree/js/observation.mjs"] = "\n".join(u_mjs) + "\n"
        out["include/u2rosv2/platform/unitree/typescript/observation.d.ts"] = "\n".join(u_dts) + "\n"

    dv_setter = {
        "bool": ("setUint8", True),
        "i8": ("setInt8", True),
        "u8": ("setUint8", True),
        "i16": ("setInt16", False),
        "u16": ("setUint16", False),
        "i32": ("setInt32", False),
        "u32": ("setUint32", False),
        "i64": ("setBigInt64", False),
        "u64": ("setBigUint64", False),
        "f32": ("setFloat32", False),
        "f64": ("setFloat64", False),
    }

    mjs = [
        f"/** Complete QuickJS WasmMTE platform extension bindings and RobotClient for {p}. */",
        'import * as obs from "./observation.mjs";',
        "",
        f'export const EXTENSION_MODULE = "{ext_mod}";',
        f"export const DEFAULT_VERSION = {def_ver};",
        f"export const DEFAULT_PROFILE_ID = {def_prof};",
        f"export const HAS_PROFILE = {'true' if has_prof else 'false'};",
        f"export const HAS_RT = {'true' if has_rt else 'false'};",
        "export const BIG_ENDIAN_CDR_FLAG = 1n << 32n;",
        "export const RMW_BUFFER_FLAG = 1n << 33n;",
        f"export const PROFILE_COUNT = {pm['profile_count']};",
        f"export const WIRE_TYPE_COUNT = {pm['wire_type_count']};",
        f"export const OFFICIAL_RECORD_COUNT = {pm['official_record_count']};",
        f"export const OFFICIAL_CONSTANT_COUNT = {pm['official_constant_count']};",
        f"export const ROUTE_COUNT = {pm['route_count']};",
        f"export const ROUTE_SAMPLE_COUNT = {pm['route_sample_count']};",
        f"export const FEEDBACK_ROUTE_COUNT = {pm['feedback_route_count']};",
        f"export const COMMAND_ROUTE_COUNT = {pm['command_route_count']};",
        f"export const RT_OP_COUNT = {pm['rt_op_count']};",
        f"export const NATIVE_METHOD_COUNT = {pm['native_method_count']};",
        "",
        "export const Profiles = Object.freeze({",
    ]
    used_p: set[str] = set()
    p_entries = []
    for cname, pid, _raw, _ver, _ros in profiles:
        k = _dedupe_const_name(cname, used_p)
        p_entries.append(k)
        mjs.append(f"    {k}: {pid},")
    mjs += ["});", "", "export const WireTypes = Object.freeze({"]
    used_w: set[str] = set()
    w_entries = []
    for cname, tid, _hid, _raw in wire_types:
        k = _dedupe_const_name(cname, used_w)
        w_entries.append(k)
        mjs.append(f"    {k}: {tid},")
    mjs += ["});", "", "export const OfficialConstants = Object.freeze({"]
    used_oc: set[str] = set()
    oc_entries: list[tuple[str, str]] = []
    for oc in pm["constants"]:
        k = _dedupe_const_name(oc["cname"], used_oc)
        oc_entries.append((k, "string" if oc["kind"] == "str" else "number"))
        v_lit = c_string_literal(oc["value"]) if oc["kind"] == "str" else str(oc["value"])
        mjs.append(f"    {k}: {v_lit},")
    mjs += [
        "});",
        "",
        "export const OFFICIAL_RECORDS = Object.freeze([",
        *wrap_code_items([c_string_literal(r) for r in pm["record_names"]], per_line=4, indent="    "),
        "]);",
        "export const ROUTES = Object.freeze([",
        *wrap_code_items([c_string_literal(r) for r in pm["route_endpoints"]], per_line=4, indent="    "),
        "]);",
        "export const FEEDBACK_ROUTES = Object.freeze([",
        *wrap_code_items([c_string_literal(r) for r in pm["feedback_route_endpoints"]], per_line=4, indent="    "),
        "]);",
        "export const COMMAND_ROUTES = Object.freeze([",
        *wrap_code_items([c_string_literal(r) for r in pm["command_route_endpoints"]], per_line=4, indent="    "),
        "]);",
        "export const RT_OPERATIONS = Object.freeze({",
        *[f"    {int(op['type_id'])}: {c_string_literal(str(op['op_name']))}," for op in pm["rt_ops"]],
        "});",
        "const OFFICIAL_RECORD_SET = new Set(OFFICIAL_RECORDS);",
        "const ROUTE_SET = new Set(ROUTES);",
        "const FEEDBACK_ROUTE_SET = new Set(FEEDBACK_ROUTES);",
        "const COMMAND_ROUTE_SET = new Set(COMMAND_ROUTES);",
        "export function hasOfficialRecord(name) { return OFFICIAL_RECORD_SET.has(name); }",
        "export function hasRoute(endpoint) { return ROUTE_SET.has(endpoint); }",
        "export function routeRole(endpoint) { return FEEDBACK_ROUTE_SET.has(endpoint) ? \"feedback\" : (COMMAND_ROUTE_SET.has(endpoint) ? \"command\" : null); }",
        "function _asU64(v) { return (typeof v === \"bigint\" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === \"number\" && Number.isSafeInteger(v) && v >= 0) ? BigInt(v) : null; }",
        "export function agpPageCount(totalLen, pageCap) { const tl = _asU64(totalLen); const pc = _asU64(pageCap); return (tl === null || pc === null || tl === 0n || pc === 0n || pc > 0xffffffffn) ? 0n : (tl - 1n) / pc + 1n; }",
        "export function rtOpName(typeId) { return Object.prototype.hasOwnProperty.call(RT_OPERATIONS, typeId) ? RT_OPERATIONS[typeId] : null; }",
        "",
        "const _dummyBuf1 = new ArrayBuffer(1);",
        "const _wBuf8 = new ArrayBuffer(8);",
        "const _wU8 = new Uint8Array(_wBuf8);",
        "const _wView8 = new DataView(_wBuf8);",
        "",
        "export class AgpPage {",
        "    static encode(flags, totalLen, pageOffset, payload, out) {",
        "        if (payload != null && !(payload instanceof Uint8Array)) return -1;",
        "        if (!Number.isInteger(flags) || flags < 0 || flags > 0xffffffff) return -1;",
        "        const pay = payload instanceof Uint8Array ? payload : null;",
        "        const plen = pay ? pay.length : 0;",
        "        if (!Number.isInteger(pageOffset) || pageOffset < 0 || pageOffset > 0xffffffff) return -1;",
        "        const tl = _asU64(totalLen);",
        "        if (tl === null) return -1;",
        "        const off = pageOffset >>> 0;",
        "        if (BigInt(off) + BigInt(plen) > tl) return -1;",
        "        const need = 24 + plen;",
        "        if (!(out instanceof Uint8Array) || out.length < need) return -1;",
        "        out[0] = 0x41; out[1] = 0x47; out[2] = 0x50; out[3] = 0x01;",
        "        const fl = flags >>> 0;",
        "        out[4] = fl & 0xff; out[5] = (fl >>> 8) & 0xff; out[6] = (fl >>> 16) & 0xff; out[7] = (fl >>> 24) & 0xff;",
        "        _wView8.setBigUint64(0, tl, true);",
        "        out[8] = _wU8[0]; out[9] = _wU8[1]; out[10] = _wU8[2]; out[11] = _wU8[3];",
        "        out[12] = _wU8[4]; out[13] = _wU8[5]; out[14] = _wU8[6]; out[15] = _wU8[7];",
        "        out[16] = off & 0xff; out[17] = (off >>> 8) & 0xff; out[18] = (off >>> 16) & 0xff; out[19] = (off >>> 24) & 0xff;",
        "        const pl = plen >>> 0;",
        "        out[20] = pl & 0xff; out[21] = (pl >>> 8) & 0xff; out[22] = (pl >>> 16) & 0xff; out[23] = (pl >>> 24) & 0xff;",
        "        if (pay && plen > 0) out.set(pay, 24);",
        "        return need;",
        "    }",
        "    static decode(frame) {",
        "        if (!(frame instanceof Uint8Array) || frame.length < 24 || frame[0] !== 0x41 || frame[1] !== 0x47 || frame[2] !== 0x50 || frame[3] !== 0x01) return null;",
        "        const flags = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;",
        "        const lo = (frame[8] | (frame[9] << 8) | (frame[10] << 16) | (frame[11] << 24)) >>> 0;",
        "        const hi = (frame[12] | (frame[13] << 8) | (frame[14] << 16) | (frame[15] << 24)) >>> 0;",
        "        const totalLen = (BigInt(hi) << 32n) | BigInt(lo);",
        "        const pageOffset = (frame[16] | (frame[17] << 8) | (frame[18] << 16) | (frame[19] << 24)) >>> 0;",
        "        const pageLen = (frame[20] | (frame[21] << 8) | (frame[22] << 16) | (frame[23] << 24)) >>> 0;",
        "        if (24 + pageLen !== frame.length || BigInt(pageOffset) + BigInt(pageLen) > totalLen) return null;",
        "        return { flags, totalLen, pageOffset, pageLen, payload: frame.slice(24) };",
        "    }",
        "}",
        "",
        f"export const SAMPLE_FRAME = new Uint8Array([{', '.join(f'0x{b:02x}' for b in sample)}]);",
    ]
    if offsets:
        reqs_lit = ", ".join(
            f"[{r['field_number']}, {1 * r['step'] + r['base'] if (r['indexed'] and r['step'] != 1) else (1 if r['indexed'] else 0)}]"
            for r in offsets
        )
        mjs.append(f"const _OBS_REQS = [{reqs_lit}];")
    mjs += [
        "",
        "const _originals = new WeakMap();",
        "export class ObservationRecord {",
        "    constructor(init = {}) {",
    ]
    for r in offsets:
        fname = safe_field_name("js", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        if ft == "bool":
            dflt = "true" if v else "false"
        elif ft in ("i64", "u64"):
            dflt = f"{int(v)}n"
        elif ft == "f32":
            dflt = f"Math.fround({float(v)!r})"
        elif ft == "f64":
            dflt = f"{float(v)!r}"
        else:
            dflt = str(int(v))
        mjs.append(f"        this.{fname} = init.{fname} !== undefined ? init.{fname} : {dflt};")
    mjs += [
        "    }",
        "",
        "    static sample() {",
        "        return new ObservationRecord();",
        "    }",
        "",
        "    static decode(data) {",
        "        if (!(data instanceof Uint8Array)) return null;",
    ]
    if offsets:
        mjs += [
            "        data = Uint8Array.from(data);",
            "        const positions = [];",
            "        const res = obs.projectBatchObs(data, _OBS_REQS, positions);",
            "        if (!res) return null;",
            "        const rec = Object.create(ObservationRecord.prototype);",
            "        _originals.set(rec, {data, positions});",
        ]
        for i, r in enumerate(offsets):
            fname = safe_field_name("js", r["name"])
            mjs.append(f"        rec.{fname} = res[{i}];")
        mjs.append("        return rec;")
    else:
        mjs.append("        return new ObservationRecord();")
    mjs += [
        "    }",
        "",
        "    encode(out) {",
        "        const saved = _originals.get(this);",
        "        const wire = saved ? saved.data : SAMPLE_FRAME;",
        "        if (!(out instanceof Uint8Array) || out.length < wire.length) return -1;",
        "        out.set(wire);",
        "        const view = new DataView(out.buffer, out.byteOffset, out.byteLength);",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("js", r["name"])
        setter, one_byte = dv_setter[r["field_type"]]
        val = f"this.{fname}"
        if r["field_type"] == "bool":
            val += " ? 1 : 0"
        little = "false" if r["big_endian"] else "true"
        mjs.append(f"        const [pos{i}, le{i}] = saved ? saved.positions[{i}] : [{r['byte_offset']}, {little}];")
        mjs.append(f"        view.{setter}(pos{i}, {val}, le{i});")
    mjs += [
        "        return wire.length;",
        "    }",
        "}",
        "",
        "export class DriverEnvelope {",
        "    static encodeCommand(sequence, payload, out) {",
        "        if (payload != null && !(payload instanceof Uint8Array)) return -1;",
        "        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);",
        "        const need = 8 + p.length;",
        "        if (!(out instanceof Uint8Array) || out.length < need) return -1;",
        "        const seq = _asU64(sequence);",
        "        if (seq === null) return -1;",
        "        _wView8.setBigUint64(0, seq, true);",
        "        out[0] = _wU8[0]; out[1] = _wU8[1]; out[2] = _wU8[2]; out[3] = _wU8[3];",
        "        out[4] = _wU8[4]; out[5] = _wU8[5]; out[6] = _wU8[6]; out[7] = _wU8[7];",
        "        out.set(p, 8);",
        "        return need;",
        "    }",
        "",
        "    static decodeFeedback(frame) {",
        "        if (!(frame instanceof Uint8Array) || frame.length < 8) return null;",
        "        const lo = (frame[0] | (frame[1] << 8) | (frame[2] << 16) | (frame[3] << 24)) >>> 0;",
        "        const hi = (frame[4] | (frame[5] << 8) | (frame[6] << 16) | (frame[7] << 24)) >>> 0;",
        "        return { sequence: (BigInt(hi) << 32n) | BigInt(lo), payload: frame.slice(8) };",
        "    }",
        "}",
        "",
        f"const indexedOps = new Set({json.dumps(indexed_ops)});",
        "export function callRawAt(opName, key, memory, input, size, output, capacity, written) {",
        "    if (!Number.isInteger(memory) || memory < 0 || memory > 0xffffffff) return 22;",
        "    for (const x of [key, input, size, output, capacity, written])",
        "        if (typeof x !== 'bigint' || x < 0n || x > 0xffffffffffffffffn) return 22;",
        "    if (!indexedOps.has(opName) || typeof globalThis.wros.raw[opName] !== 'function') return 22;",
        "    return globalThis.wros.raw[opName](key, memory, input, size, output, capacity, written);",
        "}",
        "",
        "function callRawIo(opName, arg0, memoryIndex, src, dst) {",
        "    if (memoryIndex !== 0) return { status: 22, written: 0 };",
        "    const sLen = src instanceof Uint8Array ? src.byteLength : 0;",
        "    const dLen = dst instanceof Uint8Array ? dst.byteLength : 0;",
        "    let sBuf = _dummyBuf1;",
        "    if (sLen > 0) { sBuf = new ArrayBuffer(sLen); new Uint8Array(sBuf).set(src); }",
        "    const dBuf = dLen > 0 ? new ArrayBuffer(dLen) : _dummyBuf1;",
        "    _wView8.setBigUint64(0, 0n, true);",
        "    const fn = globalThis.wros.raw[opName];",
        "    const st = fn(BigInt(arg0), memoryIndex >>> 0, globalThis.wros.addressOf(sBuf), BigInt(sLen), globalThis.wros.addressOf(dBuf), BigInt(dLen), globalThis.wros.addressOf(_wBuf8));",
        "    const got = Number(_wView8.getBigUint64(0, true));",
        "    if (st === 0 && got > 0 && dLen > 0) dst.set(new Uint8Array(dBuf, 0, Math.min(got, dLen)), 0);",
        "    return { status: st, written: got };",
        "}",
        "",
        "export class RobotClient {",
        "    constructor(memoryIndex = 0, capability = 0n) {",
        "        if (!Number.isInteger(memoryIndex) || memoryIndex < 0 || memoryIndex > 0xffffffff) throw new RangeError('memory index');",
        "        this.memoryIndex = memoryIndex;",
        "        this.capability = BigInt(capability);",
        "    }",
        "",
        f'    version() {{ return globalThis.wros.raw["{ident}.version"](); }}',
    ]
    if has_prof:
        mjs.append(f'    profile() {{ return globalThis.wros.raw["{ident}.profile"](); }}')
    else:
        mjs.append("    profile() { return 0; }")
    mjs += [
        "",
        "    encodeWire(typeId, bigEndian, src, dst) {",
        "        const sel = BigInt(typeId >>> 0) | (bigEndian ? BIG_ENDIAN_CDR_FLAG : 0n);",
        f'        return callRawIo("{ident}.{enc_fn}", sel, this.memoryIndex, src, dst);',
        "    }",
        "",
        "    decodeWire(typeId, rmwBuffer, src, dst) {",
        "        const sel = BigInt(typeId >>> 0) | (rmwBuffer ? RMW_BUFFER_FLAG : 0n);",
        f'        return callRawIo("{ident}.{dec_fn}", sel, this.memoryIndex, src, dst);',
        "    }",
    ]
    if has_rt:
        mjs += [
            f'    rtCompute(selector, src, dst) {{ return callRawIo("{ident}.rt.compute", BigInt(selector), this.memoryIndex, src, dst); }}',
            f'    rtValidate(selector, src, dst) {{ return callRawIo("{ident}.rt.validate", BigInt(selector), this.memoryIndex, src, dst); }}',
        ]
    mjs += [
        f'    feedbackSubmit(req, dst) {{ return callRawIo("{ident}.feedback.submit", this.capability, this.memoryIndex, req, dst); }}',
        f'    feedbackTake(req, dst) {{ return callRawIo("{ident}.feedback.take", this.capability, this.memoryIndex, req, dst); }}',
        f'    commandSubmit(req, dst) {{ return callRawIo("{ident}.command.submit", this.capability, this.memoryIndex, req, dst); }}',
        f'    commandResult(req, dst) {{ return callRawIo("{ident}.command.result", this.capability, this.memoryIndex, req, dst); }}',
        "    decodeObservation(data) { return ObservationRecord.decode(data); }",
        "    encodeObservation(rec, out) { return rec.encode(out); }",
        "    submitCommandSeq(seq, payload, dst) {",
        "        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };",
        "        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);",
        "        const env = new Uint8Array(8 + p.length);",
        "        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };",
        "        return this.commandSubmit(env, dst);",
        "    }",
        "    submitFeedbackSeq(seq, payload, dst) {",
        "        if (payload != null && !(payload instanceof Uint8Array)) return { status: 22, written: 0 };",
        "        const p = payload instanceof Uint8Array ? payload : new Uint8Array(0);",
        "        const env = new Uint8Array(8 + p.length);",
        "        if (DriverEnvelope.encodeCommand(seq, p, env) < 0) return { status: 22, written: 0 };",
        "        return this.feedbackSubmit(env, dst);",
        "    }",
        "    encodeObservationWire(rec, typeId, bigEndian, dst) {",
        "        if (!rec) return { status: 22, written: 0 };",
        "        const raw = new Uint8Array(_originals.get(rec)?.data.length ?? SAMPLE_FRAME.length);",
        "        const n = rec.encode(raw);",
        "        if (n <= 0) return { status: 22, written: 0 };",
        "        return this.encodeWire(typeId, bigEndian, raw, dst);",
        "    }",
        "}",
        "",
    ]
    mjs_dom, dts_dom = emit_js_and_ts_domain(contract)
    mjs += mjs_dom
    out[f"include/u2rosv2/platform/{p}/js/robot.mjs"] = "\n".join(mjs)

    dts = [
        f"/** Complete TypeScript declarations for uwrosv2/platform/{p}/robot. */",
        "export const EXTENSION_MODULE: string;",
        "export const DEFAULT_VERSION: number;",
        "export const DEFAULT_PROFILE_ID: number;",
        "export const HAS_PROFILE: boolean;",
        "export const HAS_RT: boolean;",
        "export const BIG_ENDIAN_CDR_FLAG: bigint;",
        "export const RMW_BUFFER_FLAG: bigint;",
        "export const PROFILE_COUNT: number;",
        "export const WIRE_TYPE_COUNT: number;",
        "export const OFFICIAL_RECORD_COUNT: number;",
        "export const OFFICIAL_CONSTANT_COUNT: number;",
        "export const ROUTE_COUNT: number;",
        "export const ROUTE_SAMPLE_COUNT: number;",
        "export const FEEDBACK_ROUTE_COUNT: number;",
        "export const COMMAND_ROUTE_COUNT: number;",
        "export const RT_OP_COUNT: number;",
        "export const NATIVE_METHOD_COUNT: number;",
        "export const Profiles: Readonly<{",
    ]
    for k in p_entries:
        dts.append(f"    {k}: number;")
    dts += ["}>;", "export const WireTypes: Readonly<{"]
    for k in w_entries:
        dts.append(f"    {k}: number;")
    dts += ["}>;", "export const OfficialConstants: Readonly<{"]
    for k, ts_t in oc_entries:
        dts.append(f"    {k}: {ts_t};")
    dts += [
        "}>;",
        "export const OFFICIAL_RECORDS: readonly string[];",
        "export const ROUTES: readonly string[];",
        "export const FEEDBACK_ROUTES: readonly string[];",
        "export const COMMAND_ROUTES: readonly string[];",
        "export const RT_OPERATIONS: Readonly<Record<number, string>>;",
        "export function hasOfficialRecord(name: string): boolean;",
        "export function hasRoute(endpoint: string): boolean;",
        "export function routeRole(endpoint: string): string | null;",
        "export function agpPageCount(totalLen: bigint | number, pageCap: number): bigint;",
        "export function rtOpName(typeId: number): string | null;",
        "export interface AgpPageData { flags: number; totalLen: bigint; pageOffset: number; pageLen: number; payload: Uint8Array; }",
        "export class AgpPage {",
        "    static encode(flags: number, totalLen: bigint | number, pageOffset: number, payload: Uint8Array, out: Uint8Array): number;",
        "    static decode(frame: Uint8Array): AgpPageData | null;",
        "}",
        "export const SAMPLE_FRAME: Uint8Array;",
        "export interface IoResult { status: number; written: number; }",
        "export interface FeedbackEnvelope { sequence: bigint; payload: Uint8Array; }",
        "export class ObservationRecord {",
    ]
    init_fields = []
    for r in offsets:
        fname = safe_field_name("typescript", r["name"])
        t = TS_TYPE[r["field_type"]]
        dts.append(f"    {fname}: {t};")
        init_fields.append(f"{fname}?: {t}")
    dts += [
        f"    constructor(init?: {{ {'; '.join(init_fields)} }});",
        "    static sample(): ObservationRecord;",
        "    static decode(data: Uint8Array): ObservationRecord | null;",
        "    encode(out: Uint8Array): number;",
        "}",
        "export class DriverEnvelope {",
        "    static encodeCommand(sequence: bigint | number, payload: Uint8Array, out: Uint8Array): number;",
        "    static decodeFeedback(frame: Uint8Array): FeedbackEnvelope | null;",
        "}",
        "export function callRawAt(opName: string, key: bigint, memory: number, input: bigint, size: bigint, output: bigint, capacity: bigint, written: bigint): number;",
        "export class RobotClient {",
        "    memoryIndex: number;",
        "    capability: bigint;",
        "    constructor(memoryIndex?: number, capability?: bigint | number);",
        "    version(): number;",
        "    profile(): number;",
        "    encodeWire(typeId: number, bigEndian: boolean, src: Uint8Array, dst: Uint8Array): IoResult;",
        "    decodeWire(typeId: number, rmwBuffer: boolean, src: Uint8Array, dst: Uint8Array): IoResult;",
    ]
    if has_rt:
        dts += [
            "    rtCompute(selector: bigint | number, src: Uint8Array, dst: Uint8Array): IoResult;",
            "    rtValidate(selector: bigint | number, src: Uint8Array, dst: Uint8Array): IoResult;",
        ]
    dts += [
        "    feedbackSubmit(req: Uint8Array, dst: Uint8Array): IoResult;",
        "    feedbackTake(req: Uint8Array, dst: Uint8Array): IoResult;",
        "    commandSubmit(req: Uint8Array, dst: Uint8Array): IoResult;",
        "    commandResult(req: Uint8Array, dst: Uint8Array): IoResult;",
        "    decodeObservation(data: Uint8Array): ObservationRecord | null;",
        "    encodeObservation(rec: ObservationRecord, out: Uint8Array): number;",
        "    submitCommandSeq(seq: bigint | number, payload: Uint8Array, dst: Uint8Array): IoResult;",
        "    submitFeedbackSeq(seq: bigint | number, payload: Uint8Array, dst: Uint8Array): IoResult;",
        "    encodeObservationWire(rec: ObservationRecord, typeId: number, bigEndian: boolean, dst: Uint8Array): IoResult;",
        "}",
        "",
        *dts_dom,
    ]
    out[f"include/u2rosv2/platform/{p}/typescript/robot.d.ts"] = "\n".join(dts)


def _emit_python(record, contract: dict, out: dict[str, str]) -> None:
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

    py_pack = {
        "bool": "?",
        "i8": "b",
        "u8": "B",
        "i16": "h",
        "u16": "H",
        "i32": "i",
        "u32": "I",
        "i64": "q",
        "u64": "Q",
        "f32": "f",
        "f64": "d",
    }

    py = [
        f'"""Complete CPython WasmMTE platform extension bindings, ObservationRecord, DriverEnvelope, and RobotClient for {p}."""',
        "import struct",
        "from _uwros_runtime import raw as _raw",
        "from uwrosv2.memory import Buffer",
        f"import {ident}_observation as _obs",
        "",
        f'EXTENSION_MODULE = "{ext_mod}"',
        f"DEFAULT_VERSION = {def_ver}",
        f"DEFAULT_PROFILE_ID = {def_prof}",
        f"HAS_PROFILE = {'True' if has_prof else 'False'}",
        f"HAS_RT = {'True' if has_rt else 'False'}",
        "BIG_ENDIAN_CDR_FLAG = 1 << 32",
        "RMW_BUFFER_FLAG = 1 << 33",
        f"PROFILE_COUNT = {pm['profile_count']}",
        f"WIRE_TYPE_COUNT = {pm['wire_type_count']}",
        f"OFFICIAL_RECORD_COUNT = {pm['official_record_count']}",
        f"OFFICIAL_CONSTANT_COUNT = {pm['official_constant_count']}",
        f"ROUTE_COUNT = {pm['route_count']}",
        f"ROUTE_SAMPLE_COUNT = {pm['route_sample_count']}",
        f"FEEDBACK_ROUTE_COUNT = {pm['feedback_route_count']}",
        f"COMMAND_ROUTE_COUNT = {pm['command_route_count']}",
        f"RT_OP_COUNT = {pm['rt_op_count']}",
        f"NATIVE_METHOD_COUNT = {pm['native_method_count']}",
        f"SAMPLE_FRAME = bytes([{', '.join(str(b) for b in sample)}])",
        "",
        "class Profiles:",
    ]
    used_pp: set[str] = set()
    for cname, pid, _raw, _ver, _ros in profiles:
        py.append(f"    {_dedupe_const_name(cname, used_pp)} = {pid}")
    if not profiles:
        py.append("    pass")
    py += ["", "class WireTypes:"]
    used_pw: set[str] = set()
    for cname, tid, _hid, _raw in wire_types:
        py.append(f"    {_dedupe_const_name(cname, used_pw)} = {tid}")
    if not wire_types:
        py.append("    pass")
    py += ["", "class OfficialConstants:"]
    used_po: set[str] = set()
    for oc in pm["constants"]:
        pk = _dedupe_const_name(oc["cname"], used_po)
        pv = c_string_literal(oc["value"]) if oc["kind"] == "str" else str(oc["value"])
        py.append(f"    {pk} = {pv}")
    if not pm["constants"]:
        py.append("    pass")
    py += [
        "",
        "OFFICIAL_RECORDS = (",
        *([f"    {c_string_literal(pm['record_names'][0])},"] if len(pm["record_names"]) == 1 else wrap_code_items([c_string_literal(r) for r in pm["record_names"]], per_line=4, indent="    ")),
        ")",
        "ROUTES = (",
        *([f"    {c_string_literal(pm['route_endpoints'][0])},"] if len(pm["route_endpoints"]) == 1 else wrap_code_items([c_string_literal(r) for r in pm["route_endpoints"]], per_line=4, indent="    ")),
        ")",
        "FEEDBACK_ROUTES = (",
        *([f"    {c_string_literal(pm['feedback_route_endpoints'][0])},"] if len(pm["feedback_route_endpoints"]) == 1 else wrap_code_items([c_string_literal(r) for r in pm["feedback_route_endpoints"]], per_line=4, indent="    ")),
        ")",
        "COMMAND_ROUTES = (",
        *([f"    {c_string_literal(pm['command_route_endpoints'][0])},"] if len(pm["command_route_endpoints"]) == 1 else wrap_code_items([c_string_literal(r) for r in pm["command_route_endpoints"]], per_line=4, indent="    ")),
        ")",
        "RT_OPERATIONS = {",
        *[f"    {int(op['type_id'])}: {c_string_literal(str(op['op_name']))}," for op in pm["rt_ops"]],
        "}",
        "_OFFICIAL_RECORD_SET = frozenset(OFFICIAL_RECORDS)",
        "_ROUTE_SET = frozenset(ROUTES)",
        "_FEEDBACK_ROUTE_SET = frozenset(FEEDBACK_ROUTES)",
        "_COMMAND_ROUTE_SET = frozenset(COMMAND_ROUTES)",
        "def has_official_record(name): return name in _OFFICIAL_RECORD_SET",
        "def has_route(endpoint): return endpoint in _ROUTE_SET",
        'def route_role(endpoint): return "feedback" if endpoint in _FEEDBACK_ROUTE_SET else ("command" if endpoint in _COMMAND_ROUTE_SET else None)',
        "def _wros_as_int(v): return isinstance(v, int) and not isinstance(v, bool)",
        "def _wros_as_bytes(raw):",
        "    if isinstance(raw, (bytes, bytearray, memoryview)): return raw",
        "    if isinstance(raw, (list, tuple)) and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in raw): return bytes(raw)",
        "    return None",
        "def agp_page_count(total_len, page_cap):",
        "    if not (_wros_as_int(total_len) and _wros_as_int(page_cap)): return 0",
        "    if total_len <= 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_cap <= 0 or page_cap > 0xFFFFFFFF: return 0",
        "    return (total_len - 1) // page_cap + 1",
        "def rt_op_name(type_id): return RT_OPERATIONS.get(type_id) if _wros_as_int(type_id) else None",
        "",
        "_AGP_HDR_ST = struct.Struct('<4sIQII')",
        "_AGP_VAL_ST = struct.Struct('<IQII')",
        "_U64_LE_ST = struct.Struct('<Q')",
        "class AgpPage:",
        "    HEADER_LEN = 24",
        '    MAGIC = b"AGP\\x01"',
        "    @staticmethod",
        "    def encode(flags, total_len, page_offset, payload=b'', out=None):",
        "        pay = _wros_as_bytes(payload)",
        "        if pay is None or not (_wros_as_int(flags) and _wros_as_int(total_len) and _wros_as_int(page_offset)):",
        "            return -1 if out is not None else None",
        "        plen = len(pay)",
        "        if flags < 0 or flags > 0xFFFFFFFF or page_offset < 0 or page_offset > 0xFFFFFFFF or total_len < 0 or total_len > 0xFFFFFFFFFFFFFFFF or page_offset + plen > total_len:",
        "            return -1 if out is not None else None",
        "        if out is not None:",
        "            if not isinstance(out, (bytearray, memoryview)) or len(out) < 24 + plen: return -1",
        "            try:",
        "                _AGP_HDR_ST.pack_into(out, 0, AgpPage.MAGIC, flags, total_len, page_offset, plen)",
        "                if plen: out[24 : 24 + plen] = pay",
        "            except TypeError: return -1",
        "            return 24 + plen",
        "        return _AGP_HDR_ST.pack(AgpPage.MAGIC, flags, total_len, page_offset, plen) + bytes(pay)",
        "    @staticmethod",
        "    def decode(frame):",
        "        mv = _wros_as_bytes(frame)",
        "        if mv is None or len(mv) < 24 or bytes(mv[:4]) != AgpPage.MAGIC:",
        "            return None",
        "        flags, total_len, page_offset, page_len = _AGP_VAL_ST.unpack_from(mv, 4)",
        "        if 24 + page_len != len(mv) or page_offset + page_len > total_len:",
        "            return None",
        "        return flags, total_len, page_offset, page_len, bytes(mv[24:])",
    ]

    if offsets:
        reqs_py = ", ".join(
            f"({r['field_number']}, {1 * r['step'] + r['base'] if r['indexed'] else 0}, "
            f"_obs._S_{r['name']}_LE, _obs._S_{r['name']}_BE, {'True' if r['field_type'] == 'bool' else 'False'})"
            for r in offsets
        )
        py.append(f"_OBS_REQS = ({reqs_py},)")
        for i, r in enumerate(offsets):
            end_c = ">" if r["big_endian"] else "<"
            py.append(f"_ENC_ST_{i} = struct.Struct('{end_c}{py_pack[r['field_type']]}')")

    ctor_args = []
    for r in offsets:
        fname = safe_field_name("py", r["name"])
        ft = r["field_type"]
        v = r["sample"]
        dflt = ("True" if v else "False") if ft == "bool" else (repr(float(v)) if ft in ("f32", "f64") else str(int(v)))
        ctor_args.append((fname, dflt))

    py += [
        "",
        "class ObservationRecord:",
        "    __slots__ = ('__dict__', '_wire', '_positions')",
        "    def __init__(self, " + ", ".join(f"{fn}={dv}" for fn, dv in ctor_args) + "):",
        "        self._wire, self._positions = SAMPLE_FRAME, None",
    ]
    for fn, _dv in ctor_args:
        py.append(f"        self.{fn} = {fn}")
    py += [
        "",
        "    @classmethod",
        "    def sample(cls):",
        "        return cls()",
        "",
        "    @classmethod",
        "    def decode(cls, data):",
        "        if not isinstance(data, (bytes, bytearray, memoryview)):",
        "            return None",
    ]
    if offsets:
        py += [
            "        data = bytes(data)",
            "        positions = [None] * len(_OBS_REQS)",
            f"        vals = _obs.project_batch_raw(data, {record.mode}, _OBS_REQS, positions)",
            "        if vals is None:",
            "            return None",
            "        rec = cls.__new__(cls)",
            "        rec._wire, rec._positions = data, tuple(positions)",
        ]
        for i, r in enumerate(offsets):
            fname = safe_field_name("py", r["name"])
            py.append(f"        rec.{fname} = vals[{i}]")
        py.append("        return rec")
    else:
        py.append("        return cls()")
    py += [
        "",
        "    def encode(self, out=None):",
        "        slen = len(self._wire)",
        "        if out is not None:",
        "            if len(out) < slen:",
        "                return -1",
        "            out[:slen] = self._wire",
        "            buf = out",
        "        else:",
        "            buf = bytearray(self._wire)",
    ]
    for i, r in enumerate(offsets):
        fname = safe_field_name("py", r["name"])
        boff = r["byte_offset"]
        py += [
            f"        pos, big = self._positions[{i}] if self._positions else ({boff}, {r['big_endian']!r})",
            f"        _ENC_ST_{i}.pack_into(buf, pos, self.{fname})",
        ]
        if r["width"] > 1:
            py += [
                f"        if big != {r['big_endian']!r}:",
                f"            buf[pos:pos+{r['width']}] = buf[pos:pos+{r['width']}][::-1]",
            ]
    py += [
        "        if out is not None:",
        "            return slen",
        "        return bytes(buf)",
        "",
        "class DriverEnvelope:",
        "    @staticmethod",
        "    def encode_command(sequence, payload=b''):",
        "        if not _wros_as_int(sequence) or sequence < 0 or sequence > 0xFFFFFFFFFFFFFFFF: return None",
        "        body = _wros_as_bytes(payload)",
        "        if body is None: return None",
        "        return _U64_LE_ST.pack(sequence) + bytes(body)",
        "",
        "    @staticmethod",
        "    def decode_feedback(frame):",
        "        mv = _wros_as_bytes(frame)",
        "        if mv is None or len(mv) < 8:",
        "            return None",
        "        seq = _U64_LE_ST.unpack_from(mv, 0)[0]",
        "        return seq, bytes(mv[8:])",
        "",
        f"_INDEXED_OPS = {tuple(ident + '.' + op for op in contract['host_imports'] if op not in ('version', 'profile'))!r}",
        "",
        "def call_raw_at(op_name, key, memory, request, size, output, capacity, written):",
        "    if type(op_name) is not str or op_name not in _INDEXED_OPS: return 22",
        "    if type(memory) is not int or not 0 <= memory < 1 << 32: return 22",
        "    for value in (key, request, size, output, capacity, written):",
        "        if type(value) is not int or not 0 <= value < 1 << 64: return 22",
        "    return _raw(op_name, key, memory, request, size, output, capacity, written)",
        "",
        "class RobotClient:",
        "    def __init__(self, memory_index=0, capability=0):",
        "        if type(memory_index) is not int or not 0 <= memory_index < 1 << 32:",
        "            raise ValueError('memory index')",
        "        self.memory_index = memory_index",
        "        self.capability = int(capability)",
        "",
        f'    def version(self): return _raw("{ident}.version")',
    ]
    if has_prof:
        py.append(f'    def profile(self): return _raw("{ident}.profile")')
    else:
        py.append("    def profile(self): return 0")
    py += [
        "",
        "    def _call_io(self, op_name, arg0, src, capacity):",
        "        if type(self.memory_index) is not int or self.memory_index != 0: return 22, b'', 0",
        "        s_bytes = bytes(src) if src is not None else b''",
        "        s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)",
        "        d_cap = max(0, int(capacity))",
        "        d_buf = Buffer(d_cap if d_cap > 0 else 1)",
        "        w_buf = Buffer(8)",
        "        st = _raw(op_name, int(arg0), 0, s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)",
        "        got = w_buf.word(0)",
        "        out_bytes = bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''",
        "        return st, out_bytes, got",
        "",
        "    def encode_wire(self, type_id, src, *, big_endian=False, capacity=512):",
        "        sel = (int(type_id) & 0xFFFFFFFF) | (BIG_ENDIAN_CDR_FLAG if big_endian else 0)",
        f'        return self._call_io("{ident}.{enc_fn}", sel, src, capacity)',
        "",
        "    def decode_wire(self, type_id, src, *, rmw_buffer=False, capacity=512):",
        "        sel = (int(type_id) & 0xFFFFFFFF) | (RMW_BUFFER_FLAG if rmw_buffer else 0)",
        f'        return self._call_io("{ident}.{dec_fn}", sel, src, capacity)',
    ]
    if has_rt:
        py += [
            f'    def rt_compute(self, selector, src, *, capacity=512): return self._call_io("{ident}.rt.compute", selector, src, capacity)',
            f'    def rt_validate(self, selector, src, *, capacity=512): return self._call_io("{ident}.rt.validate", selector, src, capacity)',
        ]
    py += [
        f'    def feedback_submit(self, req, *, capacity=256): return self._call_io("{ident}.feedback.submit", self.capability, req, capacity)',
        f'    def feedback_take(self, req, *, capacity=256): return self._call_io("{ident}.feedback.take", self.capability, req, capacity)',
        f'    def command_submit(self, req, *, capacity=256): return self._call_io("{ident}.command.submit", self.capability, req, capacity)',
        f'    def command_result(self, req, *, capacity=256): return self._call_io("{ident}.command.result", self.capability, req, capacity)',
        "    def submit_command_seq(self, seq, payload=b'', *, capacity=256): return self.command_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)",
        "    def submit_feedback_seq(self, seq, payload=b'', *, capacity=256): return self.feedback_submit(DriverEnvelope.encode_command(seq, payload), capacity=capacity)",
        "    def encode_observation_wire(self, rec, type_id, *, big_endian=False, capacity=512):",
        "        raw = rec.encode()",
        "        return (22, b'', 0) if raw is None else self.encode_wire(type_id, raw, big_endian=big_endian, capacity=capacity)",
        "    def decode_observation(self, data): return ObservationRecord.decode(data)",
        "    def encode_observation(self, rec, out=None): return rec.encode(out)",
        "",
        *emit_python_domain(contract),
    ]
    out[f"include/u2rosv2/platform/{p}/py/{ident}_robot.py"] = "\n".join(py)


def _emit_wat(record, contract: dict, out: dict[str, str]) -> None:
    p = record.platform
    ext_mod = contract["extension_module"]
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    enc_fn = contract["encode_fn"]
    dec_fn = contract["decode_fn"]
    pm = parity_context(contract)
    sample = sample_observation_bytes(contract)
    hex_esc = "".join(f"\\{b:02x}" for b in sample)

    w = [
        f";; Complete Wasm64 / Memory64 platform extension bindings and envelope module for {p} ({ext_mod}).",
        "(module",
        f'  (import "{ext_mod}" "version" (func $ext_version (result i32)))',
    ]
    if has_prof:
        w.append(f'  (import "{ext_mod}" "profile" (func $ext_profile (result i32)))')
    w += [
        f'  (import "{ext_mod}" "{dec_fn}" (func $ext_decode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        f'  (import "{ext_mod}" "{enc_fn}" (func $ext_encode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
    ]
    if has_rt:
        w += [
            f'  (import "{ext_mod}" "rt.compute" (func $ext_rt_compute (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
            f'  (import "{ext_mod}" "rt.validate" (func $ext_rt_validate (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        ]
    w += [
        f'  (import "{ext_mod}" "feedback.submit" (func $ext_feedback_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        f'  (import "{ext_mod}" "feedback.take" (func $ext_feedback_take (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        f'  (import "{ext_mod}" "command.submit" (func $ext_command_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        f'  (import "{ext_mod}" "command.result" (func $ext_command_result (param i64 i32 i64 i64 i64 i64 i64) (result i32)))',
        "",
        '  (memory (export "memory") i64 1)',
        f'  (data (i64.const 0) "{hex_esc}")',
        "",
        '  (func (export "robot_version") (result i32) (call $ext_version))',
        '  (func (export "robot_profile") (result i32) ' + ("(call $ext_profile))" if has_prof else "(i32.const 0))"),
        f'  (func (export "robot_profile_count") (result i32) (i32.const {pm["profile_count"]}))',
        f'  (func (export "robot_wire_type_count") (result i32) (i32.const {pm["wire_type_count"]}))',
        f'  (func (export "robot_official_record_count") (result i32) (i32.const {pm["official_record_count"]}))',
        f'  (func (export "robot_official_constant_count") (result i32) (i32.const {pm["official_constant_count"]}))',
        f'  (func (export "robot_route_count") (result i32) (i32.const {pm["route_count"]}))',
        f'  (func (export "robot_route_sample_count") (result i32) (i32.const {pm["route_sample_count"]}))',
        f'  (func (export "robot_feedback_route_count") (result i32) (i32.const {pm["feedback_route_count"]}))',
        f'  (func (export "robot_command_route_count") (result i32) (i32.const {pm["command_route_count"]}))',
        f'  (func (export "robot_rt_op_count") (result i32) (i32.const {pm["rt_op_count"]}))',
        f'  (func (export "robot_native_method_count") (result i32) (i32.const {pm["native_method_count"]}))',
        '  (func (export "robot_encode_wire") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_encode (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        '  (func (export "robot_decode_wire") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_decode (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
    ]
    if has_rt:
        w += [
            '  (func (export "robot_rt_compute") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
            "    (call $ext_rt_compute (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
            '  (func (export "robot_rt_validate") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
            "    (call $ext_rt_validate (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        ]
    w += [
        '  (func (export "robot_feedback_submit") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_feedback_submit (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        '  (func (export "robot_feedback_take") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_feedback_take (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        '  (func (export "robot_command_submit") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        '  (func (export "robot_command_result") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
        "    (call $ext_command_result (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))",
        "",
        f'  (func (export "observation_sample_len") (result i64) (i64.const {len(sample)}))',
        '  (func (export "observation_write_sample") (param $dst i64) (param $cap i64) (result i64)',
        f"    (if (i64.lt_u (local.get $cap) (i64.const {len(sample)})) (then (return (i64.const 0))))",
        f"    (memory.copy (local.get $dst) (i64.const 0) (i64.const {len(sample)}))",
        f"    (i64.const {len(sample)}))",
        '  (func (export "robot_encode_command_envelope") (param $seq i64) (param $payload i64) (param $plen i64) (param $dst i64) (param $cap i64) (result i64)',
        "    (if (i64.lt_u (local.get $cap) (i64.const 8)) (then (return (i64.const 0))))",
        "    (if (i64.gt_u (local.get $plen) (i64.sub (local.get $cap) (i64.const 8))) (then (return (i64.const 0))))",
        "    (i64.store (local.get $dst) (local.get $seq))",
        "    (if (i64.gt_u (local.get $plen) (i64.const 0))",
        "      (then (memory.copy (i64.add (local.get $dst) (i64.const 8)) (local.get $payload) (local.get $plen))))",
        "    (i64.add (i64.const 8) (local.get $plen)))",
        '  (func (export "robot_decode_feedback_seq") (param $frame i64) (param $flen i64) (result i64)',
        "    (if (i64.lt_u (local.get $flen) (i64.const 8)) (then (return (i64.const 0))))",
        "    (i64.load (local.get $frame)))",
        '  (func (export "agp_encode_page") (param $flags i32) (param $total_len i64) (param $page_offset i32) (param $payload i64) (param $page_len i32) (param $dst i64) (param $cap i64) (result i64)',
        "    (local $off64 i64) (local $plen64 i64) (local $need i64)",
        "    (local.set $off64 (i64.extend_i32_u (local.get $page_offset)))",
        "    (local.set $plen64 (i64.extend_i32_u (local.get $page_len)))",
        "    (if (i64.gt_u (i64.add (local.get $off64) (local.get $plen64)) (local.get $total_len)) (then (return (i64.const 0))))",
        "    (local.set $need (i64.add (i64.const 24) (local.get $plen64)))",
        "    (if (i64.lt_u (local.get $cap) (local.get $need)) (then (return (i64.const 0))))",
        "    (i32.store (local.get $dst) (i32.const 0x01504741))",
        "    (i32.store offset=4 (local.get $dst) (local.get $flags))",
        "    (i64.store offset=8 (local.get $dst) (local.get $total_len))",
        "    (i32.store offset=16 (local.get $dst) (local.get $page_offset))",
        "    (i32.store offset=20 (local.get $dst) (local.get $page_len))",
        "    (if (i64.gt_u (local.get $plen64) (i64.const 0))",
        "      (then (memory.copy (i64.add (local.get $dst) (i64.const 24)) (local.get $payload) (local.get $plen64))))",
        "    (local.get $need))",
        '  (func (export "agp_decode_page_check") (param $frame i64) (param $flen i64) (result i32)',
        "    (local $tlen i64) (local $off64 i64) (local $plen64 i64)",
        "    (if (i64.lt_u (local.get $flen) (i64.const 24)) (then (return (i32.const 0))))",
        "    (if (i32.ne (i32.load (local.get $frame)) (i32.const 0x01504741)) (then (return (i32.const 0))))",
        "    (local.set $tlen (i64.load offset=8 (local.get $frame)))",
        "    (local.set $off64 (i64.load32_u offset=16 (local.get $frame)))",
        "    (local.set $plen64 (i64.load32_u offset=20 (local.get $frame)))",
        "    (if (i64.ne (i64.add (i64.const 24) (local.get $plen64)) (local.get $flen)) (then (return (i32.const 0))))",
        "    (if (i64.gt_u (i64.add (local.get $off64) (local.get $plen64)) (local.get $tlen)) (then (return (i32.const 0))))",
        "    (i32.const 1))",
        '  (func (export "agp_page_count") (param $total_len i64) (param $page_cap i32) (result i64)',
        "    (local $c i64)",
        "    (if (i64.eq (local.get $total_len) (i64.const 0)) (then (return (i64.const 0))))",
        "    (if (i32.eq (local.get $page_cap) (i32.const 0)) (then (return (i64.const 0))))",
        "    (local.set $c (i64.extend_i32_u (local.get $page_cap)))",
        "    (i64.add (i64.div_u (i64.sub (local.get $total_len) (i64.const 1)) (local.get $c)) (i64.const 1)))",
        *emit_wat_domain(contract),
        ")",
        "",
    ]
    out[f"include/u2rosv2/platform/{p}/wat/robot.wat"] = "\n".join(w)


def render_managed_wasm_platform(record, contract: dict, root: Path) -> dict[str, str]:
    """Emit all 12 managed, Wasm, JS/TS, and Python robot & client libraries for one platform."""
    out: dict[str, str] = {}
    _emit_go_and_tinygo(record, contract, root, out)
    _emit_java_and_kotlin(record, contract, out)
    _emit_dotnet(record, contract, out)
    _emit_assemblyscript(record, contract, out)
    _emit_js_and_typescript(record, contract, out)
    _emit_python(record, contract, out)
    _emit_wat(record, contract, out)
    return out
