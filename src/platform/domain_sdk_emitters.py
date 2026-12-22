"""Multi-subsystem domain record & client emitters for all 33 SDK languages.

Each platform exposes:
  - Kinematic/control metadata (`DOMAIN_DOF`, `DOMAIN_CONTROL_HZ`)
  - 8 vendor domain enumerations (`domain_enums`)
  - 4 typed 24-byte LE binary domain records with physical safety bounds
    (`sample`, `validate`, `encode`, `decode`)
  - 4 vendor subsystem client facades wrapping `RobotClient` + monotonic sequencing
"""
from __future__ import annotations

from hashlib import sha256

from official_parity import c_string_literal, parity_context, sanitize_ident, wrap_code_items


def _native_c_index(ident: str, names: list[str]) -> list[str]:
    """Bounded open addressing. Hashes select candidates, never decide equality."""
    encoded = [n.encode("ascii") for n in names]
    if len(set(encoded)) != len(names) or len(names) > 65535 or any(
        not n or len(n) > 255 or b"," in n or b"\x00" in n for n in encoded
    ):
        raise ValueError(f"invalid native lookup in {ident}")
    size = 1 << (len(names) * 2 - 1).bit_length()
    slots = [0] * size
    maximum = 0
    for index, name in enumerate(encoded, 1):
        h = 2166136261
        for byte in name:
            h = ((h ^ byte) * 16777619) & 0xFFFFFFFF
        pos = h & (size - 1)
        probes = 1
        while slots[pos]:
            pos = (pos + 1) & (size - 1)
            probes += 1
        maximum = max(maximum, probes)
        slots[pos] = index
    return [
        f"static inline int uwrosv2_{ident}_has_native_method_n(const char *name, size_t n) {{",
        f"    if (!name || n == 0u || n > {max(map(len, encoded))}u) return 0;",
        "    static const uint16_t slots[] = {",
        *["        " + ", ".join(map(str, slots[i:i+16])) + "," for i in range(0,size,16)],
        "    };",
        "    static const struct { const char *text; uint8_t length; } keys[] = {",
        *[f"        {{ {c_string_literal(k)}, {len(k)}u }}," for k in names],
        "    };",
        "    uint32_t h = UINT32_C(2166136261);",
        "    for (size_t i = 0; i < n; ++i) h = (h ^ (uint8_t)name[i]) * UINT32_C(16777619);",
        f"    for (unsigned i = 0; i < {maximum}u; ++i) {{",
        f"        const uint16_t slot = slots[(h + i) & {size - 1}u];",
        "        if (!slot) return 0;",
        "        if (keys[slot - 1u].length == n && memcmp(name, keys[slot - 1u].text, n) == 0) return 1;",
        "    }",
        "    return 0;",
        "}",
        f"static inline int uwrosv2_{ident}_has_native_method(const char *name) {{",
        f"    return name && uwrosv2_{ident}_has_native_method_n(name, strlen(name));",
        "}",
    ]


def _domain_ctx(contract: dict) -> dict:
    pm = parity_context(contract)
    return {
        "dof": pm["domain_dof"],
        "hz": pm["domain_control_hz"],
        "vendor_sdk": pm["domain_vendor_sdk"],
        "protocol": pm["domain_protocol"],
        "enums": pm["domain_enums"],
        "records": pm["domain_records"],
        "subsystems": pm["domain_subsystems"],
        "native_methods": pm["native_methods"],
        "native_method_chunks": pm["native_method_chunks"],
        "native_groups": pm["native_groups"],
        "native_group_chunks": pm["native_group_chunks"],
        "mujoco": pm["mujoco_sim"],
        "mujoco_template_288": pm["mujoco_template_288"],
    }


def _mjc_meta(dctx: dict) -> dict:
    mj = dctx["mujoco"]
    return {
        "model": str(mj.get("model", "")),
        "joint": str(mj.get("joint", "")),
        "actuator": str(mj.get("actuator", "")),
        "actuation": str(mj.get("actuation", "")),
        "nq": int(mj.get("nq", 1)),
        "nv": int(mj.get("nv", 1)),
        "nu": int(mj.get("nu", 1)),
        "direct_steps": int(mj.get("direct_steps", 128)),
        "direct_pos_urad": int(mj.get("direct_final_pos_urad", 0)),
        "submit_bytes": int(mj.get("submit_bytes", 288)),
        "result_bytes": int(mj.get("result_bytes", 40)),
        "reject_status": int(mj.get("range_reject_status", 13)),
        "nm0": dctx["native_methods"][0],
        "ng0": dctx["native_groups"][0],
        "nm_cnt": len(dctx["native_methods"]),
        "ng_cnt": len(dctx["native_groups"]),
        "tmpl": dctx["mujoco_template_288"],
    }


def _tmpl_rows(tmpl: list[int], fmt_fn, *, per_line: int = 16, indent: str = "        ", sep: str = ", ", final_empty: bool = True) -> list[str]:
    rows: list[str] = []
    for i in range(0, len(tmpl), per_line):
        seg = sep.join(fmt_fn(b) for b in tmpl[i : i + per_line])
        if i + per_line < len(tmpl) or not final_empty:
            rows.append(f"{indent}{seg}{sep.rstrip()}")
        else:
            rows.append(f"{indent}{seg}")
    return rows


def domain_sample_bytes(rec: dict) -> bytes:
    """Return canonical 24-byte LE wire bytes for a domain record spec."""
    magic = int(rec["magic"])
    vals = [int(f["sample"]) for f in rec["fields"]]
    out = bytearray(24)
    for k in range(4):
        out[k] = (magic >> (8 * k)) & 0xFF
    for idx, v in enumerate(vals):
        u = v & 0xFFFFFFFF
        for k in range(4):
            out[4 + idx * 4 + k] = (u >> (8 * k)) & 0xFF
    return bytes(out)


def _rec_map(dctx: dict) -> dict[str, dict]:
    return {r["name"]: r for r in dctx["records"]}


def _sq_literal(s: str) -> str:
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'") + "'"


def _tcl_literal(s: str) -> str:
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("$", "\\$").replace("[", "\\[").replace("]", "\\]")
    return f'"{esc}"'


def _fnv1a64_signed(text: str) -> int:
    h = 0xCBF29CE484222325
    for b in text.encode("utf-8"):
        h = ((h ^ b) * 0x100000001B3) & 0xFFFFFFFFFFFFFFFF
    return h - (1 << 64) if h >= (1 << 63) else h


# ---------------------------------------------------------------------------
# C & C++
# ---------------------------------------------------------------------------

def emit_c_domain(ident: str, upper: str, contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        "",
        f"/* Vendor Domain SDK: {dctx['vendor_sdk']} ({dctx['dof']} DOF @ {dctx['hz']} Hz) */",
        f"#define UWROSV2_{upper}_DOMAIN_DOF {dctx['dof']}u",
        f"#define UWROSV2_{upper}_DOMAIN_CONTROL_HZ {dctx['hz']}u",
    ]
    for e in dctx["enums"]:
        lines.append(f"#define UWROSV2_{upper}_{e['name']} INT32_C({e['value']})")
    lines += [
        "",
        f"static inline void uwrosv2_{ident}_put_i32_le(uint8_t *p, int32_t v) {{",
        "    uint32_t u = (uint32_t)v;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(p, &u, 4u);",
        "#else",
        "    p[0] = (uint8_t)(u & 0xffu); p[1] = (uint8_t)((u >> 8) & 0xffu);",
        "    p[2] = (uint8_t)((u >> 16) & 0xffu); p[3] = (uint8_t)((u >> 24) & 0xffu);",
        "#endif",
        "}",
        f"static inline int32_t uwrosv2_{ident}_get_i32_le(const uint8_t *p) {{",
        "    uint32_t u = 0u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(&u, p, 4u);",
        "#else",
        "    u = ((uint32_t)p[0]) | (((uint32_t)p[1]) << 8) | (((uint32_t)p[2]) << 16) | (((uint32_t)p[3]) << 24);",
        "#endif",
        "    return (int32_t)u;",
        "}",
    ]
    for rec in dctx["records"]:
        rs = rec["snake"]
        lines += ["", f"/* {rec['name']}: {rec['summary']} */", "typedef struct {"]
        for f in rec["fields"]:
            lines.append(f"    int32_t {f['snake']}; /* {f['unit']} [{f['min']}..{f['max']}] */")
        lines += [
            f"}} uwrosv2_{ident}_{rs}_t;",
            f"static inline uwrosv2_{ident}_{rs}_t uwrosv2_{ident}_{rs}_sample(void) {{",
            f"    uwrosv2_{ident}_{rs}_t r = {{ " + ", ".join(f"INT32_C({f['sample']})" for f in rec["fields"]) + " };",
            "    return r;",
            "}",
            f"static inline int uwrosv2_{ident}_{rs}_validate(const uwrosv2_{ident}_{rs}_t *r) {{",
            "    if (!r) return 0;",
        ]
        for f in rec["fields"]:
            lines.append(f"    if (r->{f['snake']} < INT32_C({f['min']}) || r->{f['snake']} > INT32_C({f['max']})) return 0;")
        lines += [
            "    return 1;",
            "}",
            f"static inline size_t uwrosv2_{ident}_{rs}_encode(const uwrosv2_{ident}_{rs}_t *r, uint8_t *out, size_t cap) {{",
            f"    if (!out || cap < 24u || !uwrosv2_{ident}_{rs}_validate(r)) return 0u;",
            f"    uwrosv2_{ident}_put_i32_le(out, INT32_C({rec['magic']}));",
        ]
        for i, f in enumerate(rec["fields"]):
            lines.append(f"    uwrosv2_{ident}_put_i32_le(out + {4 + i * 4}u, r->{f['snake']});")
        lines += [
            "    return 24u;",
            "}",
            f"static inline int uwrosv2_{ident}_{rs}_decode(const uint8_t *data, size_t len, uwrosv2_{ident}_{rs}_t *out) {{",
            "    if (!data || !out || len != 24u) return 0;",
            f"    if (uwrosv2_{ident}_get_i32_le(data) != INT32_C({rec['magic']})) return 0;",
        ]
        for i, f in enumerate(rec["fields"]):
            lines.append(f"    out->{f['snake']} = uwrosv2_{ident}_get_i32_le(data + {4 + i * 4}u);")
        lines += [
            f"    return uwrosv2_{ident}_{rs}_validate(out);",
            "}",
        ]
    for sub in dctx["subsystems"]:
        ss = sub["snake"]
        rs = sub["record_snake"]
        ms = sub["method_snake"]
        send_fn = f"uwrosv2_{ident}_client_submit_{'feedback' if sub['route_kind'] == 'feedback' else 'command'}_seq"
        lines += [
            "",
            f"/* {sub['class_name']}: {sub['description']} ({sub['upstream_api']}) */",
            "typedef struct {",
            f"    uwrosv2_{ident}_client_t *client;",
            "    uint64_t next_seq;",
            f"}} uwrosv2_{ident}_{ss}_t;",
            f"static inline uwrosv2_{ident}_{ss}_t uwrosv2_{ident}_{ss}_init(uwrosv2_{ident}_client_t *client) {{",
            f"    uwrosv2_{ident}_{ss}_t s; s.client = client; s.next_seq = UINT64_C(1); return s;",
            "}",
            f"static inline uint32_t uwrosv2_{ident}_{ss}_{ms}(uwrosv2_{ident}_{ss}_t *s, const uwrosv2_{ident}_{rs}_t *cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {{",
            "    if (written_out) *written_out = UINT64_C(0);",
            "    if (!s || !s->client || !cmd) return 22u;",
            "    uint8_t wire24[24];",
            f"    if (uwrosv2_{ident}_{rs}_encode(cmd, wire24, sizeof wire24) != 24u) return 22u;",
            f"    uint64_t seq = s->next_seq++;",
            f"    return {send_fn}(s->client, seq, wire24, 24u, dst, dst_cap, written_out);",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    ng_c_lits = ",\n        ".join(c_string_literal(ch) for ch in ng_chunks)
    lines += [
        "",
        f"/* Official Upstream Native Methods ({mjm['nm_cnt']}) & MuJoCo 3.9.0 Simulation Protocol */",
        f"#define UWROSV2_{upper}_NATIVE_GROUP_COUNT {mjm['ng_cnt']}u",
        f"#define UWROSV2_{upper}_MUJOCO_SUBMIT_BYTES {mjm['submit_bytes']}u",
        f"#define UWROSV2_{upper}_MUJOCO_RESULT_BYTES {mjm['result_bytes']}u",
        f"#define UWROSV2_{upper}_MUJOCO_STATUS_OUT_OF_RANGE {mjm['reject_status']}u",
        f"#define UWROSV2_{upper}_MUJOCO_MODEL {c_string_literal(mjm['model'])}",
        f"#define UWROSV2_{upper}_MUJOCO_JOINT {c_string_literal(mjm['joint'])}",
        f"#define UWROSV2_{upper}_MUJOCO_ACTUATOR {c_string_literal(mjm['actuator'])}",
        f"#define UWROSV2_{upper}_MUJOCO_ACTUATION {c_string_literal(mjm['actuation'])}",
        f"#define UWROSV2_{upper}_MUJOCO_NQ {mjm['nq']}u",
        f"#define UWROSV2_{upper}_MUJOCO_NV {mjm['nv']}u",
        f"#define UWROSV2_{upper}_MUJOCO_NU {mjm['nu']}u",
        f"#define UWROSV2_{upper}_MUJOCO_DIRECT_STEPS {mjm['direct_steps']}u",
        f"#define UWROSV2_{upper}_MUJOCO_DIRECT_POS_URAD INT64_C({mjm['direct_pos_urad']})",
        "",
        *_native_c_index(ident, dctx["native_methods"]),
        f"static inline int uwrosv2_{ident}_has_native_group(const char *name) {{",
        f"    static const char *const chunks[{len(ng_chunks)}] = {{",
        f"        {ng_c_lits}",
        "    };",
        f"    return uwrosv2_{ident}_chunk_contains(chunks, {len(ng_chunks)}u, name);",
        "}",
        f"static inline void uwrosv2_{ident}_put_u64_le(uint8_t *p, uint64_t u) {{",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(p, &u, 8u);",
        "#else",
        "    for (size_t i = 0u; i < 8u; ++i) p[i] = (uint8_t)((u >> (8u * i)) & 0xffu);",
        "#endif",
        "}",
        f"static inline uint64_t uwrosv2_{ident}_get_u64_le(const uint8_t *p) {{",
        "    uint64_t u = 0u;",
        "#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)",
        "    memcpy(&u, p, 8u);",
        "#else",
        "    for (size_t i = 0u; i < 8u; ++i) u |= ((uint64_t)p[i]) << (8u * i);",
        "#endif",
        "    return u;",
        "}",
        f"static inline int uwrosv2_{ident}_mujoco_admit_target_mrad(int32_t angle_mrad) {{",
        "    return (angle_mrad >= INT32_C(-1000) && angle_mrad <= INT32_C(1000)) ? 1 : 0;",
        "}",
        f"static inline int32_t uwrosv2_{ident}_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {{",
        "    int64_t diff = (int64_t)target_mrad - (int64_t)qpos_mrad;",
        "    int64_t num = INT64_C(2000) * diff - INT64_C(100) * (int64_t)qvel_mrad_s;",
        "    int64_t q = num / INT64_C(1000);",
        "    if (q > INT64_C(1000)) q = INT64_C(1000);",
        "    if (q < INT64_C(-1000)) q = INT64_C(-1000);",
        "    return (int32_t)q;",
        "}",
        f"static inline size_t uwrosv2_{ident}_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {{",
        "    static const uint8_t tmpl[288] = {",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}u", per_line=16, indent="        "),
        "    };",
        f"    if (!out || cap < 288u || !uwrosv2_{ident}_mujoco_admit_target_mrad(angle_mrad)) return 0u;",
        "    memcpy(out, tmpl, 288u);",
        f"    uwrosv2_{ident}_put_u64_le(out, seq);",
        f"    uwrosv2_{ident}_put_u64_le(out + 8u, deadline_ns);",
        f"    uwrosv2_{ident}_put_u64_le(out + 32u, seq);",
        "    double angle = (double)angle_mrad / 1000.0;",
        "    uint64_t abits = 0u;",
        "    memcpy(&abits, &angle, 8u);",
        f"    uwrosv2_{ident}_put_u64_le(out + 256u, abits);",
        f"    uwrosv2_{ident}_put_u64_le(out + 280u, deadline_ns);",
        "    return 288u;",
        "}",
        f"static inline int uwrosv2_{ident}_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {{",
        "    if (!frame || len < 24u) return 0;",
        f"    if (status_out) *status_out = uwrosv2_{ident}_get_u64_le(frame);",
        f"    if (body_len_out) *body_len_out = uwrosv2_{ident}_get_u64_le(frame + 8u);",
        f"    if (seq_out) *seq_out = uwrosv2_{ident}_get_u64_le(frame + 16u);",
        "    return 1;",
        "}",
        "",
    ]
    return lines


def emit_cpp_domain(ident: str, upper: str, contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        "",
        f"static const size_t DOMAIN_DOF = UWROSV2_{upper}_DOMAIN_DOF;",
        f"static const uint32_t DOMAIN_CONTROL_HZ = UWROSV2_{upper}_DOMAIN_CONTROL_HZ;",
    ]
    for e in dctx["enums"]:
        lines.append(f"static const int32_t {e['name']} = UWROSV2_{upper}_{e['name']};")
    for rec in dctx["records"]:
        rp = rec["name"]
        rs = rec["snake"]
        lines += [
            "",
            f"struct {rp} {{",
            f"    static const int32_t MAGIC = INT32_C({rec['magic']});",
            "    static const size_t WIRE_BYTES = 24u;",
        ]
        for f in rec["fields"]:
            lines.append(f"    int32_t {f['snake']};")
        lines += [
            f"    static inline {rp} sample() {{",
            f"        {rp} v;",
            *[f"        v.{f['snake']} = INT32_C({f['sample']});" for f in rec["fields"]],
            "        return v;",
            "    }",
            "    inline bool validate() const {",
            f"        uwrosv2_{ident}_{rs}_t raw;",
            *[f"        raw.{f['snake']} = {f['snake']};" for f in rec["fields"]],
            f"        return uwrosv2_{ident}_{rs}_validate(&raw) != 0;",
            "    }",
            "    inline size_t encode(uint8_t *out, size_t capacity) const {",
            f"        uwrosv2_{ident}_{rs}_t raw;",
            *[f"        raw.{f['snake']} = {f['snake']};" for f in rec["fields"]],
            f"        return uwrosv2_{ident}_{rs}_encode(&raw, out, capacity);",
            "    }",
            f"    static inline bool decode(const uint8_t *data, size_t len, {rp} &out) {{",
            f"        uwrosv2_{ident}_{rs}_t raw;",
            f"        if (!uwrosv2_{ident}_{rs}_decode(data, len, &raw)) return false;",
            *[f"        out.{f['snake']} = raw.{f['snake']};" for f in rec["fields"]],
            "        return true;",
            "    }",
            "};",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            "",
            f"class {sp} {{",
            "    RobotClient *client_;",
            "    uint64_t next_seq_;",
            "public:",
            f"    inline explicit {sp}(RobotClient &client) : client_(&client), next_seq_(UINT64_C(1)) {{}}",
            "    inline uint64_t next_sequence() const { return next_seq_; }",
            f"    inline uint32_t {ms}(const {rp} &cmd, uint8_t *dst, size_t dst_cap, uint64_t *written_out) {{",
            "        if (written_out) *written_out = UINT64_C(0);",
            "        if (!client_) return 22u;",
            "        uint8_t wire24[24];",
            "        if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;",
            f"        return client_->{send_fn}(next_seq_++, wire24, 24u, dst, dst_cap, written_out);",
            "    }",
            "};",
        ]
    mjm = _mjc_meta(dctx)
    lines += [
        "",
        f"static const size_t MUJOCO_SUBMIT_BYTES = UWROSV2_{upper}_MUJOCO_SUBMIT_BYTES;",
        f"static const size_t MUJOCO_RESULT_BYTES = UWROSV2_{upper}_MUJOCO_RESULT_BYTES;",
        f"static const uint32_t MUJOCO_STATUS_OUT_OF_RANGE = UWROSV2_{upper}_MUJOCO_STATUS_OUT_OF_RANGE;",
        f"static const size_t MUJOCO_NQ = UWROSV2_{upper}_MUJOCO_NQ;",
        f"static const size_t MUJOCO_NV = UWROSV2_{upper}_MUJOCO_NV;",
        f"static const size_t MUJOCO_NU = UWROSV2_{upper}_MUJOCO_NU;",
        f"static const size_t MUJOCO_DIRECT_STEPS = UWROSV2_{upper}_MUJOCO_DIRECT_STEPS;",
        f"static inline bool has_native_method(const char *name) {{ return uwrosv2_{ident}_has_native_method(name) != 0; }}",
        f"static inline bool has_native_group(const char *name) {{ return uwrosv2_{ident}_has_native_group(name) != 0; }}",
        f"static inline bool mujoco_admit_target_mrad(int32_t angle_mrad) {{ return uwrosv2_{ident}_mujoco_admit_target_mrad(angle_mrad) != 0; }}",
        "static inline int32_t mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {",
        f"    return uwrosv2_{ident}_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);",
        "}",
        "static inline size_t mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {",
        f"    return uwrosv2_{ident}_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);",
        "}",
        "static inline bool mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t &status_out, uint64_t &body_len_out, uint64_t &seq_out) {",
        f"    return uwrosv2_{ident}_mujoco_decode_driver_result(frame, len, &status_out, &body_len_out, &seq_out) != 0;",
        "}",
        "",
    ]
    return lines


def emit_objc_domain(ident: str, upper: str, contract: dict) -> tuple[list[str], list[str], list[str], list[str]]:
    dctx = _domain_ctx(contract)
    oc_decl, oc_impl = [], []
    opp_decl, opp_impl = [], []
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        rs = sub["record_snake"]
        ms = sub["method_snake"]
        mc = sub["method_camel"]
        oc_decl += [
            "",
            f"@interface UWR{sp} : UWRObject",
            f"+ (uint32_t){mc}Default:(uint64_t)capability;",
            f"+ (uint32_t){mc}:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;",
            f"+ (int)validateSample;",
            "@end",
        ]
        oc_impl += [
            "",
            f"@implementation UWR{sp}",
            f"+ (uint32_t){mc}Default:(uint64_t)capability {{",
            f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, capability);",
            f"    uwrosv2_{ident}_{sub['snake']}_t sub = uwrosv2_{ident}_{sub['snake']}_init(&c);",
            f"    uwrosv2_{ident}_{rs}_t rec = uwrosv2_{ident}_{rs}_sample();",
            "    uint8_t rb[32] = {0}; uint64_t rw = 0u;",
            f"    return uwrosv2_{ident}_{sub['snake']}_{ms}(&sub, &rec, rb, sizeof rb, &rw);",
            "}",
            f"+ (uint32_t){mc}:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {{",
            "    if (writtenOut) *writtenOut = 0u;",
            "    if (!f5) return 22u;",
            f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, capability);",
            f"    uwrosv2_{ident}_{sub['snake']}_t sub = uwrosv2_{ident}_{sub['snake']}_init(&c);",
            "    sub.next_seq = seq;",
            f"    uwrosv2_{ident}_{rs}_t rec = {{ f5[0], f5[1], f5[2], f5[3], f5[4] }};",
            f"    return uwrosv2_{ident}_{sub['snake']}_{ms}(&sub, &rec, dst, cap, writtenOut);",
            "}",
            "+ (int)validateSample {",
            f"    uwrosv2_{ident}_{rs}_t s = uwrosv2_{ident}_{rs}_sample(); uwrosv2_{ident}_{rs}_t d;",
            "    uint8_t w[24];",
            f"    if (uwrosv2_{ident}_{rs}_encode(&s, w, sizeof w) != 24u) return 0;",
            f"    if (!uwrosv2_{ident}_{rs}_decode(w, sizeof w, &d)) return 0;",
            "    w[0] ^= 0xffu;",
            f"    if (uwrosv2_{ident}_{rs}_decode(w, sizeof w, &d)) return 0;",
            "    return 1;",
            "}",
            "@end",
        ]
        opp_decl += [
            "",
            f"@interface UWR{sp}Cpp : UWRObject",
            f"+ (uint32_t){mc}Default:(uint64_t)capability;",
            f"+ (uint32_t){mc}:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut;",
            "+ (int)validateRoundTrip;",
            "@end",
        ]
        opp_impl += [
            "",
            f"@implementation UWR{sp}Cpp",
            f"+ (uint32_t){mc}Default:(uint64_t)capability {{",
            f"    uwrosv2::{ident}::RobotClient c(0u, capability);",
            f"    uwrosv2::{ident}::{sp} sub(c);",
            f"    uwrosv2::{ident}::{rp} cmd = uwrosv2::{ident}::{rp}::sample();",
            "    uint8_t rb[32] = {0}; uint64_t rw = 0u;",
            f"    return sub.{ms}(cmd, rb, sizeof rb, &rw);",
            "}",
            f"+ (uint32_t){mc}:(uint64_t)capability seq:(uint64_t)seq fields:(const int32_t *)f5 dst:(uint8_t *)dst cap:(size_t)cap written:(uint64_t *)writtenOut {{",
            "    if (writtenOut) *writtenOut = 0u;",
            "    if (!f5) return 22u;",
            f"    uwrosv2::{ident}::RobotClient c(0u, capability);",
            f"    uwrosv2::{ident}::{rp} cmd = uwrosv2::{ident}::{rp}::sample();",
            *[f"    cmd.{f['snake']} = f5[{idx}];" for idx, f in enumerate(_rec_map(dctx)[rp]["fields"])],
            "    uint8_t wire24[24];",
            "    if (cmd.encode(wire24, sizeof wire24) != 24u) return 22u;",
            f"    return c.submit_{'feedback' if sub['route_kind'] == 'feedback' else 'command'}_seq(seq, wire24, 24u, dst, cap, writtenOut);",
            "}",
            "+ (int)validateRoundTrip {",
            f"    uwrosv2::{ident}::{rp} s = uwrosv2::{ident}::{rp}::sample();",
            f"    uwrosv2::{ident}::{rp} d;",
            "    uint8_t w[24];",
            "    if (s.encode(w, sizeof w) != 24u) return 0;",
            f"    if (!uwrosv2::{ident}::{rp}::decode(w, sizeof w, d)) return 0;",
            "    w[0] ^= 0xffu;",
            f"    if (uwrosv2::{ident}::{rp}::decode(w, sizeof w, d)) return 0;",
            "    return 1;",
            "}",
            "@end",
        ]
    p_ident = "".join(part.capitalize() for part in ident.split("_") if part)
    mj_c_cls = f"UWRMujoco{p_ident}"
    mj_pp_cls = f"UWRMujoco{p_ident}Cpp"
    mjm = _mjc_meta(dctx)
    oc_decl += [
        "",
        f"@interface {mj_c_cls} : UWRObject",
        "+ (int)hasNativeMethod:(const char *)name;",
        "+ (int)hasNativeGroup:(const char *)name;",
        "+ (size_t)submitBytes;",
        "+ (size_t)resultBytes;",
        "+ (int)admitTargetMrad:(int32_t)angleMrad;",
        "+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;",
        "+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap;",
        "+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut;",
        "+ (int)verifyProtocol;",
        "@end",
    ]
    oc_impl += [
        "",
        f"@implementation {mj_c_cls}",
        f"+ (int)hasNativeMethod:(const char *)name {{ return uwrosv2_{ident}_has_native_method(name); }}",
        f"+ (int)hasNativeGroup:(const char *)name {{ return uwrosv2_{ident}_has_native_group(name); }}",
        f"+ (size_t)submitBytes {{ return UWROSV2_{upper}_MUJOCO_SUBMIT_BYTES; }}",
        f"+ (size_t)resultBytes {{ return UWROSV2_{upper}_MUJOCO_RESULT_BYTES; }}",
        f"+ (int)admitTargetMrad:(int32_t)angleMrad {{ return uwrosv2_{ident}_mujoco_admit_target_mrad(angleMrad); }}",
        "+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {",
        f"    return uwrosv2_{ident}_mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);",
        "}",
        "+ (size_t)encodeDriverSubmit:(uint64_t)seq deadlineNs:(uint64_t)deadlineNs angleMrad:(int32_t)angleMrad out:(uint8_t *)out cap:(size_t)cap {",
        f"    return uwrosv2_{ident}_mujoco_encode_driver_submit(seq, deadlineNs, angleMrad, out, cap);",
        "}",
        "+ (int)decodeDriverResult:(const uint8_t *)frame len:(size_t)len statusOut:(uint64_t *)statusOut bodyLenOut:(uint64_t *)bodyLenOut seqOut:(uint64_t *)seqOut {",
        f"    return uwrosv2_{ident}_mujoco_decode_driver_result(frame, len, statusOut, bodyLenOut, seqOut);",
        "}",
        "+ (int)verifyProtocol {",
        f"    if (![self hasNativeMethod:{c_string_literal(mjm['nm0'])}] || [self hasNativeMethod:\"__wros_nonexistent__\"]) return 0;",
        f"    if (![self hasNativeGroup:{c_string_literal(mjm['ng0'])}]) return 0;",
        "    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000]) return 0;",
        "    if ([self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;",
        "    uint8_t buf[288];",
        "    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:2000 out:buf cap:288u] != 0u) return 0;",
        "    if ([self encodeDriverSubmit:UINT64_C(7) deadlineNs:UINT64_C(1000000) angleMrad:500 out:buf cap:288u] != 288u) return 0;",
        "    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;",
        "    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;",
        "    uint64_t st = 1u, bl = 0u, sq = 0u;",
        "    if (![self decodeDriverResult:r40 len:40u statusOut:&st bodyLenOut:&bl seqOut:&sq]) return 0;",
        "    if (st != 0u || bl != 16u || sq != 7u) return 0;",
        "    return 1;",
        "}",
        "@end",
    ]
    opp_decl += [
        "",
        f"@interface {mj_pp_cls} : UWRObject",
        "+ (int)hasNativeMethod:(const char *)name;",
        "+ (int)hasNativeGroup:(const char *)name;",
        "+ (size_t)submitBytes;",
        "+ (int)admitTargetMrad:(int32_t)angleMrad;",
        "+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS;",
        "+ (int)verifyProtocol;",
        "@end",
    ]
    opp_impl += [
        "",
        f"@implementation {mj_pp_cls}",
        f"+ (int)hasNativeMethod:(const char *)name {{ return uwrosv2::{ident}::has_native_method(name) ? 1 : 0; }}",
        f"+ (int)hasNativeGroup:(const char *)name {{ return uwrosv2::{ident}::has_native_group(name) ? 1 : 0; }}",
        f"+ (size_t)submitBytes {{ return uwrosv2::{ident}::MUJOCO_SUBMIT_BYTES; }}",
        f"+ (int)admitTargetMrad:(int32_t)angleMrad {{ return uwrosv2::{ident}::mujoco_admit_target_mrad(angleMrad) ? 1 : 0; }}",
        "+ (int32_t)computePdMilli:(int32_t)targetMrad qposMrad:(int32_t)qposMrad qvelMradS:(int32_t)qvelMradS {",
        f"    return uwrosv2::{ident}::mujoco_compute_pd_milli(targetMrad, qposMrad, qvelMradS);",
        "}",
        "+ (int)verifyProtocol {",
        f"    if (![self hasNativeMethod:{c_string_literal(mjm['nm0'])}] || [self hasNativeMethod:\"__wros_nonexistent__\"]) return 0;",
        "    if (![self admitTargetMrad:500] || [self admitTargetMrad:2000] || [self computePdMilli:500 qposMrad:100 qvelMradS:200] != 780) return 0;",
        "    uint8_t buf[288]; uint64_t st = 1u, bl = 0u, sq = 0u;",
        f"    if (uwrosv2::{ident}::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, buf, 288u) != 288u) return 0;",
        "    if (buf[262] != 0xe0u || buf[263] != 0x3fu) return 0;",
        "    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;",
        f"    if (!uwrosv2::{ident}::mujoco_decode_driver_result(r40, 40u, st, bl, sq)) return 0;",
        "    return (st == 0u && bl == 16u && sq == 7u) ? 1 : 0;",
        "}",
        "@end",
    ]
    return oc_decl, oc_impl, opp_decl, opp_impl


# ---------------------------------------------------------------------------
# Rust, Zig, Odin, D, Nim
# ---------------------------------------------------------------------------

def emit_rust_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"pub const DOMAIN_DOF: usize = {dctx['dof']};",
        f"pub const DOMAIN_CONTROL_HZ: u32 = {dctx['hz']}u32;",
        *[f"pub const {e['name']}: i32 = {e['value']};" for e in dctx["enums"]],
        "",
        "#[inline]",
        "fn wros_read_i32_le(b: &[u8], off: usize) -> i32 {",
        "    i32::from_le_bytes([b[off], b[off + 1], b[off + 2], b[off + 3]])",
        "}",
        "#[inline]",
        "fn wros_write_i32_le(b: &mut [u8], off: usize, v: i32) {",
        "    b[off..off + 4].copy_from_slice(&v.to_le_bytes());",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            "#[derive(Debug, Copy, Clone, PartialEq, Eq)]",
            f"pub struct {rp} {{",
            *[f"    pub {f['snake']}: i32," for f in rec["fields"]],
            "}",
            f"impl {rp} {{",
            f"    pub const MAGIC: i32 = {rec['magic']};",
            "    pub const WIRE_BYTES: usize = 24;",
            "    pub const fn sample() -> Self {",
            "        Self {",
            *[f"            {f['snake']}: {f['sample']}," for f in rec["fields"]],
            "        }",
            "    }",
            "    pub const fn invalid_sample() -> Self {",
            "        Self {",
            *[f"            {f['snake']}: {f['invalid'] if i == 0 else f['sample']}," for i, f in enumerate(rec["fields"])],
            "        }",
            "    }",
            "    pub fn validate(&self) -> bool {",
            *[
                f"        if self.{f['snake']} < {f['min']} || self.{f['snake']} > {f['max']} {{ return false; }}"
                for f in rec["fields"]
            ],
            "        true",
            "    }",
            "    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {",
            "        if out.len() < 24 || !self.validate() { return None; }",
            "        wros_write_i32_le(out, 0, Self::MAGIC);",
            *[f"        wros_write_i32_le(out, {4 + i * 4}, self.{f['snake']});" for i, f in enumerate(rec["fields"])],
            "        Some(24)",
            "    }",
            "    pub fn decode(data: &[u8]) -> Option<Self> {",
            "        if data.len() != 24 || wros_read_i32_le(data, 0) != Self::MAGIC { return None; }",
            "        let rec = Self {",
            *[f"            {f['snake']}: wros_read_i32_le(data, {4 + i * 4})," for i, f in enumerate(rec["fields"])],
            "        };",
            "        if rec.validate() { Some(rec) } else { None }",
            "    }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            "",
            "#[derive(Debug, Copy, Clone)]",
            f"pub struct {sp} {{",
            "    pub client: RobotClient,",
            "    pub next_seq: u64,",
            "}",
            f"impl {sp} {{",
            "    pub const fn new(client: RobotClient) -> Self {",
            "        Self { client, next_seq: 1 }",
            "    }",
            f"    pub fn {ms}_io(&mut self, cmd: &{rp}, dst: &mut [u8]) -> IoResult {{",
            "        let mut wire = [0u8; 24];",
            "        if cmd.encode(&mut wire) != Some(24) { return IoResult { status: 22, written: 0 }; }",
            "        let seq = self.next_seq;",
            "        self.next_seq += 1;",
            f"        self.client.{send_fn}_io(seq, &wire, dst)",
            "    }",
            f"    pub fn {ms}(&mut self, cmd: &{rp}, dst: &mut [u8]) -> Result<usize, u32> {{",
            f"        let r = self.{ms}_io(cmd, dst);",
            "        if r.status == 0 { Ok(r.written) } else { Err(r.status) }",
            "    }",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "const NATIVE_METHOD_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in nm_chunks],
        "];",
        "const NATIVE_GROUP_CHUNKS: &[&str] = &[",
        *[f"    {c_string_literal(ch)}," for ch in ng_chunks],
        "];",
        "pub fn has_native_method(name: &str) -> bool { chunk_contains(NATIVE_METHOD_CHUNKS, name) }",
        "pub fn has_native_group(name: &str) -> bool { chunk_contains(NATIVE_GROUP_CHUNKS, name) }",
        f"pub const NATIVE_GROUP_COUNT: usize = {mjm['ng_cnt']};",
        f"pub const MUJOCO_SUBMIT_BYTES: usize = {mjm['submit_bytes']};",
        f"pub const MUJOCO_RESULT_BYTES: usize = {mjm['result_bytes']};",
        f"pub const MUJOCO_STATUS_OUT_OF_RANGE: u64 = {mjm['reject_status']};",
        f"pub const MUJOCO_MODEL: &str = {c_string_literal(mjm['model'])};",
        f"pub const MUJOCO_JOINT: &str = {c_string_literal(mjm['joint'])};",
        f"pub const MUJOCO_ACTUATOR: &str = {c_string_literal(mjm['actuator'])};",
        f"pub const MUJOCO_ACTUATION: &str = {c_string_literal(mjm['actuation'])};",
        f"pub const MUJOCO_NQ: usize = {mjm['nq']};",
        f"pub const MUJOCO_NV: usize = {mjm['nv']};",
        f"pub const MUJOCO_NU: usize = {mjm['nu']};",
        f"pub const MUJOCO_DIRECT_STEPS: u32 = {mjm['direct_steps']};",
        f"pub const MUJOCO_DIRECT_POS_URAD: i64 = {mjm['direct_pos_urad']};",
        "",
        "static MUJOCO_SUBMIT_TEMPLATE_288: [u8; 288] = [",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    "),
        "];",
        "",
        "#[inline]",
        "pub const fn mujoco_admit_target_mrad(angle_mrad: i32) -> bool {",
        "    angle_mrad >= -1000 && angle_mrad <= 1000",
        "}",
        "",
        "#[inline]",
        "pub const fn mujoco_compute_pd_milli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) -> i32 {",
        "    let diff = (target_mrad as i64) - (qpos_mrad as i64);",
        "    let num = 2000i64 * diff - 100i64 * (qvel_mrad_s as i64);",
        "    let q = num / 1000i64;",
        "    if q > 1000i64 { 1000 } else if q < -1000i64 { -1000 } else { q as i32 }",
        "}",
        "",
        "pub fn mujoco_encode_driver_submit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: &mut [u8]) -> Option<usize> {",
        "    if out.len() < 288 || !mujoco_admit_target_mrad(angle_mrad) { return None; }",
        "    out[..288].copy_from_slice(&MUJOCO_SUBMIT_TEMPLATE_288);",
        "    out[0..8].copy_from_slice(&seq.to_le_bytes());",
        "    out[8..16].copy_from_slice(&deadline_ns.to_le_bytes());",
        "    out[32..40].copy_from_slice(&seq.to_le_bytes());",
        "    let abits: u64 = ((angle_mrad as f64) / 1000.0f64).to_bits();",
        "    out[256..264].copy_from_slice(&abits.to_le_bytes());",
        "    out[280..288].copy_from_slice(&deadline_ns.to_le_bytes());",
        "    Some(288)",
        "}",
        "",
        "#[derive(Debug, Copy, Clone, PartialEq, Eq)]",
        "pub struct MujocoDriverResult {",
        "    pub remote_status: u64,",
        "    pub body_len: u64,",
        "    pub echoed_seq: u64,",
        "}",
        "",
        "pub fn mujoco_decode_driver_result(frame: &[u8]) -> Option<MujocoDriverResult> {",
        "    if frame.len() < 24 { return None; }",
        "    let remote_status = u64::from_le_bytes([frame[0], frame[1], frame[2], frame[3], frame[4], frame[5], frame[6], frame[7]]);",
        "    let body_len = u64::from_le_bytes([frame[8], frame[9], frame[10], frame[11], frame[12], frame[13], frame[14], frame[15]]);",
        "    let echoed_seq = u64::from_le_bytes([frame[16], frame[17], frame[18], frame[19], frame[20], frame[21], frame[22], frame[23]]);",
        "    Some(MujocoDriverResult { remote_status, body_len, echoed_seq })",
        "}",
        "",
    ]
    return lines


def emit_zig_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"pub const domain_dof: usize = {dctx['dof']};",
        f"pub const domain_control_hz: u32 = {dctx['hz']};",
        "pub const domain_enums = struct {",
        *[f"    pub const {e['name']}: i32 = {e['value']};" for e in dctx["enums"]],
        "};",
        "",
        "fn readI32Le(b: []const u8, off: usize) i32 {",
        "    const u: u32 = @as(u32, b[off]) | (@as(u32, b[off + 1]) << 8) | (@as(u32, b[off + 2]) << 16) | (@as(u32, b[off + 3]) << 24);",
        "    return @bitCast(u);",
        "}",
        "fn writeI32Le(b: []u8, off: usize, v: i32) void {",
        "    const u: u32 = @bitCast(v);",
        "    b[off] = @truncate(u);",
        "    b[off + 1] = @truncate(u >> 8);",
        "    b[off + 2] = @truncate(u >> 16);",
        "    b[off + 3] = @truncate(u >> 24);",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"pub const {rp} = struct {{",
            f"    pub const magic: i32 = {rec['magic']};",
            "    pub const wire_bytes: usize = 24;",
            *[f"    {f['snake']}: i32," for f in rec["fields"]],
            "",
            f"    pub fn sample() {rp} {{",
            "        return .{",
            *[f"            .{f['snake']} = {f['sample']}," for f in rec["fields"]],
            "        };",
            "    }",
            f"    pub fn invalidSample() {rp} {{",
            "        return .{",
            *[f"            .{f['snake']} = {f['invalid'] if i == 0 else f['sample']}," for i, f in enumerate(rec["fields"])],
            "        };",
            "    }",
            f"    pub fn validate(self: {rp}) bool {{",
            *[
                f"        if (self.{f['snake']} < {f['min']} or self.{f['snake']} > {f['max']}) return false;"
                for f in rec["fields"]
            ],
            "        return true;",
            "    }",
            f"    pub fn encode(self: {rp}, out: []u8) ?usize {{",
            "        if (out.len < 24 or !self.validate()) return null;",
            "        writeI32Le(out, 0, magic);",
            *[f"        writeI32Le(out, {4 + i * 4}, self.{f['snake']});" for i, f in enumerate(rec["fields"])],
            "        return 24;",
            "    }",
            f"    pub fn decode(data: []const u8) ?{rp} {{",
            "        if (data.len != 24 or readI32Le(data, 0) != magic) return null;",
            f"        const rec = {rp}{{",
            *[f"            .{f['snake']} = readI32Le(data, {4 + i * 4})," for i, f in enumerate(rec["fields"])],
            "        };",
            "        if (!rec.validate()) return null;",
            "        return rec;",
            "    }",
            "};",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        lines += [
            "",
            f"pub const {sp} = struct {{",
            "    client: RobotClient,",
            "    next_seq: u64 = 1,",
            "",
            f"    pub fn init(client: RobotClient) {sp} {{",
            "        return .{ .client = client, .next_seq = 1 };",
            "    }",
            f"    pub fn {mc}Io(self: *{sp}, cmd: {rp}, dst: []u8) IoResult {{",
            "        var wire: [24]u8 = undefined;",
            "        _ = cmd.encode(&wire) orelse return .{ .status = 22, .written = 0 };",
            "        const seq = self.next_seq;",
            "        self.next_seq += 1;",
            f"        return self.client.{send_fn}Io(seq, &wire, dst);",
            "    }",
            f"    pub fn {mc}(self: *{sp}, cmd: {rp}, dst: []u8) !usize {{",
            "        var wire: [24]u8 = undefined;",
            "        _ = cmd.encode(&wire) orelse return error.InvalidInput;",
            "        const seq = self.next_seq;",
            "        self.next_seq += 1;",
            f"        return self.client.{send_fn}(seq, &wire, dst);",
            "    }",
            "};",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "const native_method_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in nm_chunks],
        "};",
        "const native_group_chunks = [_][]const u8{",
        *[f"    {c_string_literal(ch)}," for ch in ng_chunks],
        "};",
        "pub fn hasNativeMethod(name: []const u8) bool { return chunkContains(&native_method_chunks, name); }",
        "pub fn hasNativeGroup(name: []const u8) bool { return chunkContains(&native_group_chunks, name); }",
        f"pub const native_group_count: usize = {mjm['ng_cnt']};",
        f"pub const mujoco_submit_bytes: usize = {mjm['submit_bytes']};",
        f"pub const mujoco_result_bytes: usize = {mjm['result_bytes']};",
        f"pub const mujoco_status_out_of_range: u64 = {mjm['reject_status']};",
        f"pub const mujoco_model: []const u8 = {c_string_literal(mjm['model'])};",
        f"pub const mujoco_joint: []const u8 = {c_string_literal(mjm['joint'])};",
        f"pub const mujoco_actuator: []const u8 = {c_string_literal(mjm['actuator'])};",
        f"pub const mujoco_actuation: []const u8 = {c_string_literal(mjm['actuation'])};",
        f"pub const mujoco_nq: usize = {mjm['nq']};",
        f"pub const mujoco_nv: usize = {mjm['nv']};",
        f"pub const mujoco_nu: usize = {mjm['nu']};",
        f"pub const mujoco_direct_steps: u32 = {mjm['direct_steps']};",
        f"pub const mujoco_direct_pos_urad: i64 = {mjm['direct_pos_urad']};",
        "",
        "const mujoco_submit_template_288 = [288]u8{",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    "),
        "};",
        "",
        "pub fn mujocoAdmitTargetMrad(angle_mrad: i32) bool {",
        "    return angle_mrad >= -1000 and angle_mrad <= 1000;",
        "}",
        "",
        "pub fn mujocoComputePdMilli(target_mrad: i32, qpos_mrad: i32, qvel_mrad_s: i32) i32 {",
        "    const diff: i64 = @as(i64, target_mrad) - @as(i64, qpos_mrad);",
        "    const num: i64 = 2000 * diff - 100 * @as(i64, qvel_mrad_s);",
        "    const q: i64 = @divTrunc(num, 1000);",
        "    if (q > 1000) return 1000;",
        "    if (q < -1000) return -1000;",
        "    return @intCast(q);",
        "}",
        "",
        "pub fn mujocoEncodeDriverSubmit(seq: u64, deadline_ns: u64, angle_mrad: i32, out: []u8) ?usize {",
        "    if (out.len < 288 or !mujocoAdmitTargetMrad(angle_mrad)) return null;",
        "    @memcpy(out[0..288], &mujoco_submit_template_288);",
        "    std.mem.writeInt(u64, out[0..8], seq, .little);",
        "    std.mem.writeInt(u64, out[8..16], deadline_ns, .little);",
        "    std.mem.writeInt(u64, out[32..40], seq, .little);",
        "    const abits: u64 = @bitCast(@as(f64, @floatFromInt(angle_mrad)) / 1000.0);",
        "    std.mem.writeInt(u64, out[256..264], abits, .little);",
        "    std.mem.writeInt(u64, out[280..288], deadline_ns, .little);",
        "    return 288;",
        "}",
        "",
        "pub const MujocoDriverResult = struct {",
        "    remote_status: u64,",
        "    body_len: u64,",
        "    echoed_seq: u64,",
        "};",
        "",
        "pub fn mujocoDecodeDriverResult(frame: []const u8) ?MujocoDriverResult {",
        "    if (frame.len < 24) return null;",
        "    return .{",
        "        .remote_status = std.mem.readInt(u64, frame[0..8], .little),",
        "        .body_len = std.mem.readInt(u64, frame[8..16], .little),",
        "        .echoed_seq = std.mem.readInt(u64, frame[16..24], .little),",
        "    };",
        "}",
        "",
    ]
    return lines


def emit_odin_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"DOMAIN_DOF :: {dctx['dof']}",
        f"DOMAIN_CONTROL_HZ :: {dctx['hz']}",
        *[f"{e['name']} :: i32({e['value']})" for e in dctx["enums"]],
        "",
        "wros_read_i32_le :: proc(b: []u8, off: int) -> i32 {",
        "    u := u32(b[off]) | (u32(b[off + 1]) << 8) | (u32(b[off + 2]) << 16) | (u32(b[off + 3]) << 24)",
        "    return transmute(i32)u",
        "}",
        "wros_write_i32_le :: proc(b: []u8, off: int, v: i32) {",
        "    u := transmute(u32)v",
        "    b[off] = u8(u & 0xff); b[off + 1] = u8((u >> 8) & 0xff)",
        "    b[off + 2] = u8((u >> 16) & 0xff); b[off + 3] = u8((u >> 24) & 0xff)",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        rs = rec["snake"]
        lines += [
            "",
            f"{rp}_MAGIC :: i32({rec['magic']})",
            f"{rp} :: struct {{",
            *[f"    {f['snake']}: i32," for f in rec["fields"]],
            "}",
            f"{rs}_sample :: proc() -> {rp} {{",
            f"    return {rp}{{ " + ", ".join(f"{f['snake']} = {f['sample']}" for f in rec["fields"]) + " }",
            "}",
            f"{rs}_validate :: proc(r: {rp}) -> bool {{",
            *[f"    if r.{f['snake']} < {f['min']} || r.{f['snake']} > {f['max']} do return false" for f in rec["fields"]],
            "    return true",
            "}",
            f"{rs}_encode :: proc(r: {rp}, out: []u8) -> (int, bool) {{",
            f"    if len(out) < 24 || !{rs}_validate(r) do return 0, false",
            f"    wros_write_i32_le(out, 0, {rp}_MAGIC)",
            *[f"    wros_write_i32_le(out, {4 + i * 4}, r.{f['snake']})" for i, f in enumerate(rec["fields"])],
            "    return 24, true",
            "}",
            f"{rs}_decode :: proc(data: []u8) -> ({rp}, bool) {{",
            f"    var r: {rp}" if False else f"    r: {rp}",
            f"    if len(data) != 24 || wros_read_i32_le(data, 0) != {rp}_MAGIC do return r, false",
            *[f"    r.{f['snake']} = wros_read_i32_le(data, {4 + i * 4})" for i, f in enumerate(rec["fields"])],
            f"    return r, {rs}_validate(r)",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        ss = sub["snake"]
        rp = sub["record_name"]
        rs = rmap[rp]["snake"]
        ms = sub["method_snake"]
        send_fn = "client_submit_feedback_seq" if sub["route_kind"] == "feedback" else "client_submit_command_seq"
        lines += [
            "",
            f"{sp} :: struct {{",
            "    client: RobotClient,",
            "    next_seq: u64,",
            "}",
            f"{ss}_init :: proc(client: RobotClient) -> {sp} {{",
            f"    return {sp}{{ client = client, next_seq = 1 }}",
            "}",
            f"{ss}_{ms} :: proc(s: ^{sp}, cmd: {rp}, dst: []u8) -> (int, u32) {{",
            "    wire: [24]u8",
            f"    _, ok := {rs}_encode(cmd, wire[:])",
            "    if !ok do return 0, 22",
            "    seq := s.next_seq",
            "    s.next_seq += 1",
            f"    return {send_fn}(s.client, seq, wire[:], dst)",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "native_method_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(nm_chunks)],
        "    }",
        '    return ""',
        "}",
        "native_group_chunk :: proc(idx: int) -> string {",
        "    switch idx {",
        *[f"    case {idx}: return {c_string_literal(ch)}" for idx, ch in enumerate(ng_chunks)],
        "    }",
        '    return ""',
        "}",
        f"NATIVE_METHOD_CHUNK_COUNT :: {len(nm_chunks)}",
        f"NATIVE_GROUP_CHUNK_COUNT :: {len(ng_chunks)}",
        "has_native_method :: proc(name: string) -> bool { return chunk_contains(NATIVE_METHOD_CHUNK_COUNT, native_method_chunk, name) }",
        "has_native_group :: proc(name: string) -> bool { return chunk_contains(NATIVE_GROUP_CHUNK_COUNT, native_group_chunk, name) }",
        f"MUJOCO_SUBMIT_BYTES :: {mjm['submit_bytes']}",
        f"MUJOCO_RESULT_BYTES :: {mjm['result_bytes']}",
        f"MUJOCO_STATUS_OUT_OF_RANGE :: u64({mjm['reject_status']})",
        f"MUJOCO_MODEL :: {c_string_literal(mjm['model'])}",
        f"MUJOCO_JOINT :: {c_string_literal(mjm['joint'])}",
        f"MUJOCO_ACTUATOR :: {c_string_literal(mjm['actuator'])}",
        f"MUJOCO_ACTUATION :: {c_string_literal(mjm['actuation'])}",
        f"MUJOCO_NQ :: {mjm['nq']}",
        f"MUJOCO_NV :: {mjm['nv']}",
        f"MUJOCO_NU :: {mjm['nu']}",
        f"MUJOCO_DIRECT_STEPS :: {mjm['direct_steps']}",
        "",
        "wros_write_u64_le :: proc(b: []u8, off: int, v: u64) {",
        "    for i := 0; i < 8; i += 1 { b[off + i] = u8((v >> uint(8 * i)) & 0xff) }",
        "}",
        "wros_read_u64_le :: proc(b: []u8, off: int) -> u64 {",
        "    r: u64 = 0",
        "    for i := 0; i < 8; i += 1 { r |= (u64(b[off + i]) << uint(8 * i)) }",
        "    return r",
        "}",
        "mujoco_admit_target_mrad :: proc(angle_mrad: i32) -> bool {",
        "    return angle_mrad >= -1000 && angle_mrad <= 1000",
        "}",
        "mujoco_compute_pd_milli :: proc(target_mrad, qpos_mrad, qvel_mrad_s: i32) -> i32 {",
        "    diff := i64(target_mrad) - i64(qpos_mrad)",
        "    num := i64(2000) * diff - i64(100) * i64(qvel_mrad_s)",
        "    q := num / i64(1000)",
        "    if q > 1000 do return 1000",
        "    if q < -1000 do return -1000",
        "    return i32(q)",
        "}",
        "mujoco_encode_driver_submit :: proc(seq, deadline_ns: u64, angle_mrad: i32, out: []u8) -> (int, bool) {",
        "    if len(out) < 288 || !mujoco_admit_target_mrad(angle_mrad) do return 0, false",
        "    tmpl := [288]u8{",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="        ", final_empty=False),
        "    }",
        "    for i := 0; i < 288; i += 1 { out[i] = tmpl[i] }",
        "    wros_write_u64_le(out, 0, seq)",
        "    wros_write_u64_le(out, 8, deadline_ns)",
        "    wros_write_u64_le(out, 32, seq)",
        "    abits := transmute(u64)(f64(angle_mrad) / 1000.0)",
        "    wros_write_u64_le(out, 256, abits)",
        "    wros_write_u64_le(out, 280, deadline_ns)",
        "    return 288, true",
        "}",
        "MujocoDriverResult :: struct {",
        "    remote_status: u64,",
        "    body_len: u64,",
        "    echoed_seq: u64,",
        "}",
        "mujoco_decode_driver_result :: proc(frame: []u8) -> (MujocoDriverResult, bool) {",
        "    var_res: MujocoDriverResult",
        "    if len(frame) < 24 do return var_res, false",
        "    var_res.remote_status = wros_read_u64_le(frame, 0)",
        "    var_res.body_len = wros_read_u64_le(frame, 8)",
        "    var_res.echoed_seq = wros_read_u64_le(frame, 16)",
        "    return var_res, true",
        "}",
        "",
    ]
    return lines


def emit_d_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"enum size_t DOMAIN_DOF = {dctx['dof']};",
        f"enum uint DOMAIN_CONTROL_HZ = {dctx['hz']}u;",
        *[f"enum int {e['name']} = {e['value']};" for e in dctx["enums"]],
        "",
        "@nogc nothrow int wrosReadI32Le(scope const(ubyte)[] b, size_t off) {",
        "    uint u = cast(uint)b[off] | (cast(uint)b[off + 1] << 8) | (cast(uint)b[off + 2] << 16) | (cast(uint)b[off + 3] << 24);",
        "    return cast(int)u;",
        "}",
        "@nogc nothrow void wrosWriteI32Le(scope ubyte[] b, size_t off, int v) {",
        "    uint u = cast(uint)v;",
        "    b[off] = cast(ubyte)(u & 0xffu); b[off + 1] = cast(ubyte)((u >> 8) & 0xffu);",
        "    b[off + 2] = cast(ubyte)((u >> 16) & 0xffu); b[off + 3] = cast(ubyte)((u >> 24) & 0xffu);",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"struct {rp} {{",
            f"    enum int MAGIC = {rec['magic']};",
            *[f"    int {f['camel']};" for f in rec["fields"]],
            f"    @nogc nothrow static {rp} sample() {{",
            f"        {rp} r;",
            *[f"        r.{f['camel']} = {f['sample']};" for f in rec["fields"]],
            "        return r;",
            "    }",
            "    @nogc nothrow bool validate() const {",
            *[f"        if ({f['camel']} < {f['min']} || {f['camel']} > {f['max']}) return false;" for f in rec["fields"]],
            "        return true;",
            "    }",
            "    @nogc nothrow size_t encode(scope ubyte[] outBuf) const {",
            "        if (outBuf.length < 24 || !validate()) return 0;",
            "        wrosWriteI32Le(outBuf, 0, MAGIC);",
            *[f"        wrosWriteI32Le(outBuf, {4 + i * 4}, {f['camel']});" for i, f in enumerate(rec["fields"])],
            "        return 24;",
            "    }",
            f"    @nogc nothrow static bool decode(scope const(ubyte)[] data, out {rp} outRec) {{",
            "        if (data.length != 24 || wrosReadI32Le(data, 0) != MAGIC) return false;",
            *[f"        outRec.{f['camel']} = wrosReadI32Le(data, {4 + i * 4});" for i, f in enumerate(rec["fields"])],
            "        return outRec.validate();",
            "    }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        lines += [
            "",
            f"struct {sp} {{",
            "    RobotClient client;",
            "    ulong nextSeq = 1UL;",
            "    @nogc nothrow this(RobotClient c) { client = c; nextSeq = 1UL; }",
            f"    @nogc nothrow uint {mc}(ref const {rp} cmd, scope ubyte[] dst, out ulong written) {{",
            "        written = 0UL;",
            "        ubyte[24] wire;",
            "        if (cmd.encode(wire[]) != 24) return 22u;",
            "        ulong seq = nextSeq;",
            "        nextSeq += 1UL;",
            f"        return client.{send_fn}(seq, wire[], dst, written);",
            "    }",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    nm_lits = ",\n        ".join(c_string_literal(ch) for ch in nm_chunks)
    ng_lits = ",\n        ".join(c_string_literal(ch) for ch in ng_chunks)
    lines += [
        "",
        f"enum size_t MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']};",
        f"enum size_t MUJOCO_RESULT_BYTES = {mjm['result_bytes']};",
        f"enum ulong MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}UL;",
        f"enum string MUJOCO_MODEL = {c_string_literal(mjm['model'])};",
        f"enum string MUJOCO_JOINT = {c_string_literal(mjm['joint'])};",
        f"enum string MUJOCO_ACTUATOR = {c_string_literal(mjm['actuator'])};",
        f"enum string MUJOCO_ACTUATION = {c_string_literal(mjm['actuation'])};",
        f"enum size_t MUJOCO_NQ = {mjm['nq']};",
        f"enum size_t MUJOCO_NV = {mjm['nv']};",
        f"enum size_t MUJOCO_NU = {mjm['nu']};",
        f"enum uint MUJOCO_DIRECT_STEPS = {mjm['direct_steps']}u;",
        "",
        "@nogc nothrow bool hasNativeMethod(scope const(char)[] name) {",
        f"    static immutable string[{len(nm_chunks)}] chunks = [",
        f"        {nm_lits}",
        "    ];",
        "    return wrosChunkContains(chunks[], name);",
        "}",
        "@nogc nothrow bool hasNativeGroup(scope const(char)[] name) {",
        f"    static immutable string[{len(ng_chunks)}] chunks = [",
        f"        {ng_lits}",
        "    ];",
        "    return wrosChunkContains(chunks[], name);",
        "}",
        "@nogc nothrow void wrosWriteU64Le(scope ubyte[] b, size_t off, ulong v) {",
        "    foreach (i; 0 .. 8) b[off + i] = cast(ubyte)((v >> (8 * i)) & 0xffUL);",
        "}",
        "@nogc nothrow ulong wrosReadU64Le(scope const(ubyte)[] b, size_t off) {",
        "    ulong r = 0UL;",
        "    foreach (i; 0 .. 8) r |= (cast(ulong)b[off + i]) << (8 * i);",
        "    return r;",
        "}",
        "@nogc nothrow bool mujocoAdmitTargetMrad(int angleMrad) {",
        "    return angleMrad >= -1000 && angleMrad <= 1000;",
        "}",
        "@nogc nothrow int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {",
        "    long diff = cast(long)targetMrad - cast(long)qposMrad;",
        "    long num = 2000L * diff - 100L * cast(long)qvelMradS;",
        "    long q = num / 1000L;",
        "    if (q > 1000L) return 1000;",
        "    if (q < -1000L) return -1000;",
        "    return cast(int)q;",
        "}",
        "@nogc nothrow size_t mujocoEncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, scope ubyte[] outBuf) {",
        "    static immutable ubyte[288] tmpl = [",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="        "),
        "    ];",
        "    if (outBuf.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return 0;",
        "    foreach (i; 0 .. 288) outBuf[i] = tmpl[i];",
        "    wrosWriteU64Le(outBuf, 0, seq);",
        "    wrosWriteU64Le(outBuf, 8, deadlineNs);",
        "    wrosWriteU64Le(outBuf, 32, seq);",
        "    union Bits { double d; ulong u; }",
        "    Bits bs; bs.d = cast(double)angleMrad / 1000.0;",
        "    wrosWriteU64Le(outBuf, 256, bs.u);",
        "    wrosWriteU64Le(outBuf, 280, deadlineNs);",
        "    return 288;",
        "}",
        "struct MujocoDriverResult {",
        "    ulong remoteStatus;",
        "    ulong bodyLen;",
        "    ulong echoedSeq;",
        "}",
        "@nogc nothrow bool mujocoDecodeDriverResult(scope const(ubyte)[] data, out MujocoDriverResult outRes) {",
        "    if (data.length < 24) return false;",
        "    outRes.remoteStatus = wrosReadU64Le(data, 0);",
        "    outRes.bodyLen = wrosReadU64Le(data, 8);",
        "    outRes.echoedSeq = wrosReadU64Le(data, 16);",
        "    return true;",
        "}",
        "",
    ]
    return lines


def emit_nim_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"const DomainDof* = {dctx['dof']}",
        f"const DomainControlHz* = {dctx['hz']}'u32",
        *[f"const {e['name']}* = {e['value']}'i32" for e in dctx["enums"]],
        "",
        "proc wrosReadI32Le(b: openArray[byte], off: int): int32 =",
        "  let u = uint32(b[off]) or (uint32(b[off + 1]) shl 8) or (uint32(b[off + 2]) shl 16) or (uint32(b[off + 3]) shl 24)",
        "  cast[int32](u)",
        "",
        "proc wrosWriteI32Le(b: var openArray[byte], off: int, v: int32) =",
        "  let u = cast[uint32](v)",
        "  b[off] = uint8(u and 0xff'u32); b[off + 1] = uint8((u shr 8) and 0xff'u32)",
        "  b[off + 2] = uint8((u shr 16) and 0xff'u32); b[off + 3] = uint8((u shr 24) and 0xff'u32)",
        "",
        "type",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines.append(f"  {rp}* = object")
        for f in rec["fields"]:
            lines.append(f"    {f['camel']}*: int32")
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        lines += [
            f"  {sp}* = object",
            "    client*: RobotClient",
            "    nextSeq*: uint64",
        ]
    lines += [
        "  MujocoDriverResult* = object",
        "    remoteStatus*: uint64",
        "    bodyLen*: uint64",
        "    echoedSeq*: uint64",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"proc sample{rp}*(): {rp} =",
            *[f"  result.{f['camel']} = {f['sample']}'i32" for f in rec["fields"]],
            "",
            f"proc validate*(r: {rp}): bool =",
            *[f"  if r.{f['camel']} < {f['min']}'i32 or r.{f['camel']} > {f['max']}'i32: return false" for f in rec["fields"]],
            "  true",
            "",
            f"proc encode*(r: {rp}, outBuf: var openArray[byte]): int =",
            "  if outBuf.len < 24 or not r.validate(): return 0",
            f"  wrosWriteI32Le(outBuf, 0, {rec['magic']}'i32)",
            *[f"  wrosWriteI32Le(outBuf, {4 + i * 4}, r.{f['camel']})" for i, f in enumerate(rec["fields"])],
            "  24",
            "",
            f"proc decode{rp}*(data: openArray[byte], recOut: var {rp}): bool =",
            f"  if data.len != 24 or wrosReadI32Le(data, 0) != {rec['magic']}'i32: return false",
            *[f"  recOut.{f['camel']} = wrosReadI32Le(data, {4 + i * 4})" for i, f in enumerate(rec["fields"])],
            "  recOut.validate()",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        lines += [
            "",
            f"proc init{sp}*(client: RobotClient): {sp} =",
            f"  {sp}(client: client, nextSeq: 1'u64)",
            "",
            f"proc {mc}*(s: var {sp}, cmd: {rp}, dst: var openArray[byte], writtenOut: var uint64): uint32 =",
            "  writtenOut = 0'u64",
            "  var wire: array[24, byte]",
            "  if encode(cmd, wire) != 24: return 22'u32",
            "  let seq = s.nextSeq",
            "  s.nextSeq += 1'u64",
            f"  s.client.{send_fn}(seq, wire, dst, writtenOut)",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "const NativeMethodChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in nm_chunks],
        "]",
        "const NativeGroupChunks = [",
        *[f"  {c_string_literal(ch)}," for ch in ng_chunks],
        "]",
        "proc hasNativeMethod*(name: string): bool = wrosChunkContains(NativeMethodChunks, name)",
        "proc hasNativeGroup*(name: string): bool = wrosChunkContains(NativeGroupChunks, name)",
        f"const MujocoSubmitBytes* = {mjm['submit_bytes']}",
        f"const MujocoResultBytes* = {mjm['result_bytes']}",
        f"const MujocoStatusOutOfRange* = {mjm['reject_status']}'u64",
        f"const MujocoNq* = {mjm['nq']}",
        f"const MujocoNv* = {mjm['nv']}",
        f"const MujocoNu* = {mjm['nu']}",
        f"const MujocoDirectSteps* = {mjm['direct_steps']}",
        "const MujocoSubmitTemplate288: array[288, byte] = [",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}'u8", per_line=12, indent="  "),
        "]",
        "",
        "proc wrosWriteU64Le(b: var openArray[byte], off: int, v: uint64) =",
        "  for i in 0 ..< 8:",
        "    b[off + i] = uint8((v shr (8 * i)) and 0xff'u64)",
        "",
        "proc wrosReadU64Le(b: openArray[byte], off: int): uint64 =",
        "  result = 0'u64",
        "  for i in 0 ..< 8:",
        "    result = result or (uint64(b[off + i]) shl (8 * i))",
        "",
        "proc mujocoAdmitTargetMrad*(angleMrad: int32): bool =",
        "  angleMrad >= -1000'i32 and angleMrad <= 1000'i32",
        "",
        "proc mujocoComputePdMilli*(targetMrad, qposMrad, qvelMradS: int32): int32 =",
        "  let diff = int64(targetMrad) - int64(qposMrad)",
        "  let num = 2000'i64 * diff - 100'i64 * int64(qvelMradS)",
        "  var q = num div 1000'i64",
        "  if q > 1000'i64: q = 1000'i64",
        "  if q < -1000'i64: q = -1000'i64",
        "  int32(q)",
        "",
        "proc mujocoEncodeDriverSubmit*(seq, deadlineNs: uint64, angleMrad: int32, outBuf: var openArray[byte]): int =",
        "  if outBuf.len < 288 or not mujocoAdmitTargetMrad(angleMrad): return 0",
        "  for i in 0 ..< 288: outBuf[i] = MujocoSubmitTemplate288[i]",
        "  wrosWriteU64Le(outBuf, 0, seq)",
        "  wrosWriteU64Le(outBuf, 8, deadlineNs)",
        "  wrosWriteU64Le(outBuf, 32, seq)",
        "  let ang = float64(angleMrad) / 1000.0",
        "  let abits = cast[uint64](ang)",
        "  wrosWriteU64Le(outBuf, 256, abits)",
        "  wrosWriteU64Le(outBuf, 280, deadlineNs)",
        "  288",
        "",
        "proc mujocoDecodeDriverResult*(data: openArray[byte], resOut: var MujocoDriverResult): bool =",
        "  if data.len < 24: return false",
        "  resOut.remoteStatus = wrosReadU64Le(data, 0)",
        "  resOut.bodyLen = wrosReadU64Le(data, 8)",
        "  resOut.echoedSeq = wrosReadU64Le(data, 16)",
        "  true",
        "",
    ]
    return lines


# ---------------------------------------------------------------------------
# Shared C-Bridge, Fortran, Pascal, Ada, Swift, MoonBit
# ---------------------------------------------------------------------------

def emit_c_bridge_domain(ident: str, upper: str, contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"uint32_t wros_plat_dom_dof(void) {{ return (uint32_t)UWROSV2_{upper}_DOMAIN_DOF; }}",
        f"uint32_t wros_plat_dom_control_hz(void) {{ return (uint32_t)UWROSV2_{upper}_DOMAIN_CONTROL_HZ; }}",
    ]
    for sub in dctx["subsystems"]:
        ss = sub["snake"]
        rp = sub["record_name"]
        rs = rmap[rp]["snake"]
        ms = sub["method_snake"]
        lines += [
            f"uint32_t wros_plat_{ss}_{ms}(uint64_t cap, uint64_t seq, const int32_t *fields5, uint8_t *dst, size_t dcap, uint64_t *written) {{",
            "    if (!fields5) return 22u;",
            f"    uwrosv2_{ident}_{rs}_t rec;",
            *[f"    rec.{f['snake']} = fields5[{i}];" for i, f in enumerate(rmap[rp]["fields"])],
            f"    uwrosv2_{ident}_client_t c = uwrosv2_{ident}_client_init(0u, cap);",
            f"    uwrosv2_{ident}_{ss}_t sub = uwrosv2_{ident}_{ss}_init(&c);",
            "    sub.next_seq = seq;",
            f"    return uwrosv2_{ident}_{ss}_{ms}(&sub, &rec, dst, dcap, written);",
            "}",
        ]
    # Comprehensive 4-subsystem + multi-page AGP workflow self-test callable from Fortran/Pascal/Ada/Swift/MoonBit
    r0, r1, r2, r3 = dctx["records"]
    s0, s1, s2, s3 = dctx["subsystems"]
    lines += [
        "int32_t wros_plat_verify_domain_workflow(void) {",
        f"    uwrosv2_{ident}_client_t client = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        "    uint8_t batch48[48];",
        "    uint8_t rb[32] = {0}; uint64_t rw = 0u;",
    ]
    # Test all 4 records encode -> decode -> safety bound rejection -> truncation rejection
    for idx, rec in enumerate((r0, r1, r2, r3)):
        rs = rec["snake"]
        f0 = rec["fields"][0]
        lines += [
            "    {",
            f"        uwrosv2_{ident}_{rs}_t s = uwrosv2_{ident}_{rs}_sample();",
            f"        uwrosv2_{ident}_{rs}_t bad = s;",
            f"        bad.{f0['snake']} = INT32_C({f0['invalid']});",
            "        uint8_t w24[24];",
            f"        if (!uwrosv2_{ident}_{rs}_validate(&s) || uwrosv2_{ident}_{rs}_validate(&bad)) return 0;",
            f"        if (uwrosv2_{ident}_{rs}_encode(&bad, w24, sizeof w24) != 0u) return 0;",
            f"        if (uwrosv2_{ident}_{rs}_encode(&s, w24, sizeof w24) != 24u) return 0;",
            f"        uwrosv2_{ident}_{rs}_t d;",
            f"        if (!uwrosv2_{ident}_{rs}_decode(w24, 24u, &d)) return 0;",
            *[f"        if (d.{f['snake']} != s.{f['snake']}) return 0;" for f in rec["fields"]],
            f"        if (uwrosv2_{ident}_{rs}_decode(w24, 23u, &d)) return 0;",
            "        w24[0] ^= 0xffu;",
            f"        if (uwrosv2_{ident}_{rs}_decode(w24, 24u, &d)) return 0;",
            *([f"        if (uwrosv2_{ident}_{rs}_encode(&s, batch48, 24u) != 24u) return 0;"] if idx == 1 else []),
            *([f"        if (uwrosv2_{ident}_{rs}_encode(&s, batch48 + 24u, 24u) != 24u) return 0;"] if idx == 3 else []),
            "    }",
        ]
    # Instantiate all 4 subsystem clients, verify seq increments and invalid rejection (status 22)
    for s in (s0, s1, s2, s3):
        ss = s["snake"]
        rs = s["record_snake"]
        ms = s["method_snake"]
        lines += [
            "    {",
            f"        uwrosv2_{ident}_{ss}_t sub = uwrosv2_{ident}_{ss}_init(&client);",
            f"        uwrosv2_{ident}_{rs}_t cmd = uwrosv2_{ident}_{rs}_sample();",
            f"        cmd.{rmap[s['record_name']]['fields'][0]['snake']} = INT32_C({rmap[s['record_name']]['fields'][0]['invalid']});",
            f"        if (uwrosv2_{ident}_{ss}_{ms}(&sub, &cmd, rb, sizeof rb, &rw) != 22u) return 0;",
            f"        cmd = uwrosv2_{ident}_{rs}_sample();",
            f"        if (uwrosv2_{ident}_{ss}_{ms}(&sub, &cmd, rb, sizeof rb, &rw) == 0u) return 0;",
            "    }",
        ]
    # Multi-page 48-byte AGP\1 round-trip
    lines += [
        "    if (wros_plat_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) return 0;",
        "    uint8_t p0[48], p1[48], reasm[48];",
        "    if (wros_plat_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, p0, sizeof p0) != 48u) return 0;",
        "    if (wros_plat_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, p1, sizeof p1) != 48u) return 0;",
        f"    uwrosv2_{ident}_agp_page_t dp0, dp1;",
        f"    if (!uwrosv2_{ident}_agp_decode_page(p0, 48u, &dp0) || !uwrosv2_{ident}_agp_decode_page(p1, 48u, &dp1)) return 0;",
        "    memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);",
        f"    uwrosv2_{ident}_{r1['snake']}_t dec_m; uwrosv2_{ident}_{r3['snake']}_t dec_t;",
        f"    if (!uwrosv2_{ident}_{r1['snake']}_decode(reasm, 24u, &dec_m)) return 0;",
        f"    if (!uwrosv2_{ident}_{r3['snake']}_decode(reasm + 24u, 24u, &dec_t)) return 0;",
        "    if (!wros_plat_verify_mujoco_protocol()) return 0;",
        "    return 1;",
        "}",
        "",
    ]
    mjm = _mjc_meta(dctx)
    cb_mj = [
        f"int32_t wros_plat_has_native_method(const char *name) {{ return uwrosv2_{ident}_has_native_method(name); }}",
        "int32_t wros_plat_has_native_method_n(const char *name, size_t n) {",
        f"    return uwrosv2_{ident}_has_native_method_n(name, n);",
        "}",
        f"int32_t wros_plat_has_native_group(const char *name) {{ return uwrosv2_{ident}_has_native_group(name); }}",
        "int32_t wros_plat_has_native_group_n(const char *name, size_t n) {",
        "    if (!name || n == 0u || n >= 256u || memchr(name, 0, n)) return 0;",
        "    char buf[256]; memcpy(buf, name, n); buf[n] = '\\0';",
        f"    return uwrosv2_{ident}_has_native_group(buf);",
        "}",
        "int32_t wros_plat_has_first_native_method(void) {",
        f"    return (uwrosv2_{ident}_has_native_method({c_string_literal(mjm['nm0'])}) != 0 &&",
        f"            uwrosv2_{ident}_has_native_method(\"__wros_nonexistent__\") == 0 &&",
        f"            uwrosv2_{ident}_has_native_group({c_string_literal(mjm['ng0'])}) != 0) ? 1 : 0;",
        "}",
        "int32_t wros_plat_mujoco_admit_target_mrad(int32_t angle_mrad) {",
        f"    return uwrosv2_{ident}_mujoco_admit_target_mrad(angle_mrad);",
        "}",
        "int32_t wros_plat_mujoco_compute_pd_milli(int32_t target_mrad, int32_t qpos_mrad, int32_t qvel_mrad_s) {",
        f"    return uwrosv2_{ident}_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s);",
        "}",
        "size_t wros_plat_mujoco_encode_driver_submit(uint64_t seq, uint64_t deadline_ns, int32_t angle_mrad, uint8_t *out, size_t cap) {",
        f"    return uwrosv2_{ident}_mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out, cap);",
        "}",
        "int32_t wros_plat_mujoco_decode_driver_result(const uint8_t *frame, size_t len, uint64_t *status_out, uint64_t *body_len_out, uint64_t *seq_out) {",
        f"    return uwrosv2_{ident}_mujoco_decode_driver_result(frame, len, status_out, body_len_out, seq_out);",
        "}",
        "int32_t wros_plat_mujoco_encode_driver_submit_32(uint32_t seq_lo, uint32_t dl_lo, uint32_t dl_hi, int32_t angle_mrad, uint8_t *out, int32_t cap) {",
        "    if (cap < 288) return 0;",
        "    uint64_t dl = ((uint64_t)dl_hi << 32) | (uint64_t)dl_lo;",
        f"    return (int32_t)uwrosv2_{ident}_mujoco_encode_driver_submit((uint64_t)seq_lo, dl, angle_mrad, out, (size_t)cap);",
        "}",
        "int32_t wros_plat_mujoco_decode_driver_result_32(const uint8_t *frame, int32_t len, uint32_t *status_lo, uint32_t *body_len_lo, uint32_t *seq_lo) {",
        "    if (len < 24) return 0;",
        "    uint64_t st = 0u, bl = 0u, sq = 0u;",
        f"    if (!uwrosv2_{ident}_mujoco_decode_driver_result(frame, (size_t)len, &st, &bl, &sq)) return 0;",
        "    if (status_lo) *status_lo = (uint32_t)st;",
        "    if (body_len_lo) *body_len_lo = (uint32_t)bl;",
        "    if (seq_lo) *seq_lo = (uint32_t)sq;",
        "    return 1;",
        "}",
        "int32_t wros_plat_verify_mujoco_protocol(void) {",
        "    if (!wros_plat_has_first_native_method()) return 0;",
        "    if (!wros_plat_mujoco_admit_target_mrad(500) || !wros_plat_mujoco_admit_target_mrad(-1000)) return 0;",
        "    if (wros_plat_mujoco_admit_target_mrad(2000) || wros_plat_mujoco_admit_target_mrad(-1001)) return 0;",
        "    if (wros_plat_mujoco_compute_pd_milli(500, 100, 200) != 780) return 0;",
        "    if (wros_plat_mujoco_compute_pd_milli(-500, 100, 200) != -1000) return 0;",
        "    uint8_t f288[288];",
        "    if (wros_plat_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, f288, sizeof f288) != 0u) return 0;",
        "    if (wros_plat_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, f288, sizeof f288) != 288u) return 0;",
        "    if (f288[262] != 0xe0u || f288[263] != 0x3fu) return 0;",
        "    uint8_t r40[40] = {0}; r40[8] = 16u; r40[16] = 7u;",
        "    uint64_t st = 1u, bl = 0u, sq = 0u;",
        "    if (!wros_plat_mujoco_decode_driver_result(r40, sizeof r40, &st, &bl, &sq)) return 0;",
        "    if (st != 0u || bl != 16u || sq != 7u) return 0;",
        "    return 1;",
        "}",
        "",
    ]
    return cb_mj + lines


def emit_fortran_domain(contract: dict) -> tuple[list[str], list[str]]:
    dctx = _domain_ctx(contract)
    mjm = _mjc_meta(dctx)
    params = [
        f"  integer(c_int32_t), parameter :: WROS_DOMAIN_DOF = {dctx['dof']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_DOMAIN_HZ = {dctx['hz']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_RESULT_BYTES = {mjm['result_bytes']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_NQ = {mjm['nq']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_NV = {mjm['nv']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_NU = {mjm['nu']}_c_int32_t",
        f"  integer(c_int32_t), parameter :: WROS_MUJOCO_DIRECT_STEPS = {mjm['direct_steps']}_c_int32_t",
        *[f"  integer(c_int32_t), parameter :: {e['name']} = {e['value']}_c_int32_t" for e in dctx["enums"]],
    ]
    types = []
    for rec in dctx["records"]:
        types.append(f"  ! Record {rec['name']}: {rec['summary']}")
        types.append(f"  type, bind(c) :: wros_{rec['snake']}")
        for f in rec["fields"]:
            types.append(f"    integer(c_int32_t) :: {f['snake']}")
        types.append(f"  end type wros_{rec['snake']}")
    ifaces = [
        "    function wros_plat_dom_dof() result(v) bind(c, name=\"wros_plat_dom_dof\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_dom_control_hz() result(v) &",
        "      bind(c, name=\"wros_plat_dom_control_hz\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: v",
        "    end function",
        "    function wros_plat_verify_domain_workflow() result(ok) &",
        "      bind(c, name=\"wros_plat_verify_domain_workflow\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        *[
            line for key in ("method", "group") for line in (
                f'    function wros_plat_has_native_{key}_n(name, n) result(ok) &',
                f'      bind(c, name="wros_plat_has_native_{key}_n")',
                '      import c_char, c_size_t, c_int32_t',
                '      character(kind=c_char), intent(in) :: name(*)',
                '      integer(c_size_t), value :: n',
                '      integer(c_int32_t) :: ok',
                '    end function',
            )
        ],
        "    function wros_plat_has_first_native_method() result(ok) &",
        "      bind(c, name=\"wros_plat_has_first_native_method\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_verify_mujoco_protocol() result(ok) &",
        "      bind(c, name=\"wros_plat_verify_mujoco_protocol\")",
        "      import c_int32_t",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_mujoco_admit_target_mrad(angle_mrad) result(ok) &",
        "      bind(c, name=\"wros_plat_mujoco_admit_target_mrad\")",
        "      import c_int32_t",
        "      integer(c_int32_t), value :: angle_mrad",
        "      integer(c_int32_t) :: ok",
        "    end function",
        "    function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, &",
        "      qvel_mrad_s) result(tau) &",
        "      bind(c, name=\"wros_plat_mujoco_compute_pd_milli\")",
        "      import c_int32_t",
        "      integer(c_int32_t), value :: target_mrad, qpos_mrad, qvel_mrad_s",
        "      integer(c_int32_t) :: tau",
        "    end function",
        "    function wros_plat_mujoco_encode_driver_submit(seq, dl_ns, &",
        "      angle_mrad, out_buf, cap) result(n) &",
        "      bind(c, name=\"wros_plat_mujoco_encode_driver_submit\")",
        "      import c_int32_t, c_int64_t, c_int8_t, c_size_t",
        "      integer(c_int64_t), value :: seq, dl_ns",
        "      integer(c_int32_t), value :: angle_mrad",
        "      integer(c_int8_t), intent(out) :: out_buf(*)",
        "      integer(c_size_t), value :: cap",
        "      integer(c_size_t) :: n",
        "    end function",
        "    function wros_plat_mujoco_decode_driver_result(frame, flen, st_out, &",
        "      blen_out, seq_out) result(ok) &",
        "      bind(c, name=\"wros_plat_mujoco_decode_driver_result\")",
        "      import c_int32_t, c_int64_t, c_int8_t, c_size_t",
        "      integer(c_int8_t), intent(in) :: frame(*)",
        "      integer(c_size_t), value :: flen",
        "      integer(c_int64_t), intent(out) :: st_out, blen_out, seq_out",
        "      integer(c_int32_t) :: ok",
        "    end function",
    ]
    for sub in dctx["subsystems"]:
        ss = sub["snake"]
        ms = sub["method_snake"]
        cfn = f"wros_plat_{ss}_{ms}"
        # Fortran limits local identifiers to 63 characters. Keep the C
        # binding label unchanged and retain a stable suffix for collisions.
        local = cfn if len(cfn) <= 63 else cfn[:52] + "_" + sha256(cfn.encode()).hexdigest()[:10]
        ifaces += [
            f"    ! Subsystem {sub['class_name']}: {sub['upstream_api']}",
            f"    function {local}(cap, seq, f5, dst, dcap, wr) &",
            f"      result(st) bind(c, name=\"{cfn}\")",
            "      import c_int32_t, c_int8_t, c_int64_t, c_size_t",
            "      integer(c_int64_t), value :: cap, seq",
            "      integer(c_int32_t), intent(in) :: f5(*)",
            "      integer(c_int8_t), intent(out) :: dst(*)",
            "      integer(c_size_t), value :: dcap",
            "      integer(c_int64_t), intent(out) :: wr",
            "      integer(c_int32_t) :: st",
            "    end function",
        ]
    return params + types, ifaces


def emit_pascal_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    mjm = _mjc_meta(dctx)
    lines = [
        f"{{ Vendor Domain SDK: {dctx['vendor_sdk']} ({dctx['dof']} DOF @ {dctx['hz']} Hz) }}",
        f"{{ Official native_method[0]: {mjm['nm0']}; MuJoCo: {mjm['model']} }}",
        "const",
        f"  WrosDomainDof = {dctx['dof']};",
        f"  WrosDomainControlHz = {dctx['hz']};",
        f"  WrosMujocoSubmitBytes = {mjm['submit_bytes']};",
        f"  WrosMujocoResultBytes = {mjm['result_bytes']};",
        f"  WrosMujocoStatusOutOfRange = {mjm['reject_status']};",
        f"  WrosMujocoNq = {mjm['nq']};",
        f"  WrosMujocoNv = {mjm['nv']};",
        f"  WrosMujocoNu = {mjm['nu']};",
        f"  WrosMujocoDirectSteps = {mjm['direct_steps']};",
        *[f"  {e['ada'].replace('_', '')} = {e['value']};" for e in dctx["enums"]],
        "type",
        "  WrosMujocoBuf = array [0..511] of Char;",
    ]
    for rec in dctx["records"]:
        lines.append(f"  {rec['name']} = record")
        for f in rec["fields"]:
            lines.append(f"    {f['pascal']}: LongInt;")
        lines.append("  end;")
    lines += [
        "function wros_plat_dom_dof: LongWord; external;",
        "function wros_plat_dom_control_hz: LongWord; external;",
        "function wros_plat_verify_domain_workflow: Integer; external;",
        "function wros_plat_has_native_method_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;",
        "function wros_plat_has_native_group_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;",
        "function wros_plat_has_first_native_method: Integer; external;",
        "function wros_plat_mujoco_admit_target_mrad(angle_mrad: Integer): Integer; external;",
        "function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s: Integer): Integer; external;",
        "function wros_plat_mujoco_encode_driver_submit_32(seq_lo, dl_lo, dl_hi: Integer; angle_mrad: Integer; var out_b: WrosMujocoBuf; cap: Integer): Integer; external;",
        "function wros_plat_mujoco_decode_driver_result_32(var frame: WrosMujocoBuf; flen: Integer; var status_lo, blen_lo, seq_lo: Integer): Integer; external;",
        "function wros_plat_verify_mujoco_protocol: Integer; external;",
        *[
            f"{{ Subsystem {s['class_name']}.{s['method_pascal']} -> {s['record_name']} ({s['upstream_api']}) }}"
            f"\nfunction {s['class_name']}_{s['method_pascal']}(cap, seq: QWord; var fields: {s['record_name']}; "
            f"dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; "
            f"external name 'wros_plat_{s['snake']}_{s['method_snake']}';"
            for s in dctx["subsystems"]
        ],
    ]
    return lines


def emit_ada_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    mjm = _mjc_meta(dctx)
    lines = [
        f"   Domain_Dof              : constant Interfaces.Unsigned_32 := {dctx['dof']};",
        f"   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := {dctx['hz']};",
        f"   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := {mjm['submit_bytes']};",
        f"   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := {mjm['result_bytes']};",
        f"   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := {mjm['reject_status']};",
        f"   Mujoco_Nq               : constant Interfaces.Integer_32 := {mjm['nq']};",
        f"   Mujoco_Nv               : constant Interfaces.Integer_32 := {mjm['nv']};",
        f"   Mujoco_Nu               : constant Interfaces.Integer_32 := {mjm['nu']};",
        f"   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := {mjm['direct_steps']};",
        f"   First_Native_Method     : constant String := {c_string_literal(mjm['nm0'])};",
        f"   First_Native_Group      : constant String := {c_string_literal(mjm['ng0'])};",
        *[f"   {e['ada']} : constant Interfaces.Integer_32 := {e['value']};" for e in dctx["enums"]],
    ]
    for rec in dctx["records"]:
        lines += [
            f"   -- Record {rec['name']}: {rec['summary']}",
            f"   type {rec['ada']} is record",
            *[f"      {f['ada']} : Interfaces.Integer_32;" for f in rec["fields"]],
            "   end record;",
            f"   pragma Convention (C, {rec['ada']});",
        ]
    lines += [
        "   function Domain_Dof_Query return Interfaces.Unsigned_32",
        '     with Import, Convention => C, External_Name => "wros_plat_dom_dof";',
        "   function Domain_Hz_Query return Interfaces.Unsigned_32",
        '     with Import, Convention => C, External_Name => "wros_plat_dom_control_hz";',
        "   function Verify_Domain_Workflow return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_verify_domain_workflow";',
        "   function Has_First_Native_Method return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_has_first_native_method";',
        "   function Has_Native_Method_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_has_native_method_n";',
        "   function Has_Native_Group_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_has_native_group_n";',
        "   function Mujoco_Admit_Target_Mrad (Angle_Mrad : Interfaces.Integer_32) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_mujoco_admit_target_mrad";',
        "   function Mujoco_Compute_Pd_Milli (Target_Mrad, Qpos_Mrad, Qvel_Mrad_S : Interfaces.Integer_32) return Interfaces.Integer_32",
        '     with Import, Convention => C, External_Name => "wros_plat_mujoco_compute_pd_milli";',
        "   function Mujoco_Encode_Driver_Submit (Seq, Deadline_Ns : Interfaces.Unsigned_64; Angle_Mrad : Interfaces.Integer_32; Dst : System.Address; Cap : Interfaces.C.size_t) return Interfaces.C.size_t",
        '     with Import, Convention => C, External_Name => "wros_plat_mujoco_encode_driver_submit";',
        "   function Mujoco_Decode_Driver_Result (Frame : System.Address; Len : Interfaces.C.size_t; Status_Out, Body_Len_Out, Seq_Out : System.Address) return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_mujoco_decode_driver_result";',
        "   function Verify_Mujoco_Protocol return Interfaces.C.int",
        '     with Import, Convention => C, External_Name => "wros_plat_verify_mujoco_protocol";',
    ]
    for sub in dctx["subsystems"]:
        ss = sub["snake"]
        ms = sub["method_snake"]
        cfn = f"wros_plat_{ss}_{ms}"
        lines += [
            f"   -- Subsystem {sub['class_name']} ({sub['ada']}): {sub['upstream_api']}",
            f"   function {sub['ada']}_{sub['method_ada']} (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32",
            f'     with Import, Convention => C, External_Name => "{cfn}";',
        ]
    return lines


def emit_swift_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    mjm = _mjc_meta(dctx)
    lines = [
        "",
        '@_extern(c, "wros_plat_dom_dof")',
        "public func wrosDomainDofQuery() -> UInt32",
        '@_extern(c, "wros_plat_dom_control_hz")',
        "public func wrosDomainControlHzQuery() -> UInt32",
        '@_extern(c, "wros_plat_verify_domain_workflow")',
        "public func wrosVerifyDomainWorkflow() -> Int32",
        '@_extern(c, "wros_plat_has_first_native_method")',
        "public func wrosHasFirstNativeMethod() -> Int32",
        '@_extern(c, "wros_plat_has_native_method_n")',
        "private func raw_wros_has_native_method_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32",
        '@_extern(c, "wros_plat_has_native_group_n")',
        "private func raw_wros_has_native_group_n(_ name: UnsafePointer<UInt8>, _ n: Int) -> Int32",
        '@_extern(c, "wros_plat_mujoco_admit_target_mrad")',
        "public func wrosMujocoAdmitTargetMrad(_ angleMrad: Int32) -> Int32",
        '@_extern(c, "wros_plat_mujoco_compute_pd_milli")',
        "public func wrosMujocoComputePdMilli(_ targetMrad: Int32, _ qposMrad: Int32, _ qvelMradS: Int32) -> Int32",
        '@_extern(c, "wros_plat_mujoco_encode_driver_submit")',
        "public func wrosMujocoEncodeDriverSubmit(_ seq: UInt64, _ deadlineNs: UInt64, _ angleMrad: Int32, _ out: UnsafeMutablePointer<UInt8>, _ cap: Int) -> Int",
        '@_extern(c, "wros_plat_mujoco_decode_driver_result")',
        "public func wrosMujocoDecodeDriverResult(_ frame: UnsafePointer<UInt8>, _ len: Int, _ statusOut: UnsafeMutablePointer<UInt64>, _ bodyLenOut: UnsafeMutablePointer<UInt64>, _ seqOut: UnsafeMutablePointer<UInt64>) -> Int32",
        '@_extern(c, "wros_plat_verify_mujoco_protocol")',
        "public func wrosVerifyMujocoProtocol() -> Int32",
        "public func wrosHasNativeMethod(_ name: StaticString) -> Bool { raw_wros_has_native_method_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }",
        "public func wrosHasNativeGroup(_ name: StaticString) -> Bool { raw_wros_has_native_group_n(name.utf8Start, name.utf8CodeUnitCount) != 0 }",
        f"public let wrosDomainDof: UInt32 = {dctx['dof']}",
        f"public let wrosDomainControlHz: UInt32 = {dctx['hz']}",
        f"public let wrosMujocoSubmitBytes: Int = {mjm['submit_bytes']}",
        f"public let wrosMujocoResultBytes: Int = {mjm['result_bytes']}",
        f"public let wrosMujocoStatusOutOfRange: UInt64 = {mjm['reject_status']}",
        f"public let wrosMujocoNq: Int32 = {mjm['nq']}",
        f"public let wrosMujocoNv: Int32 = {mjm['nv']}",
        f"public let wrosMujocoNu: Int32 = {mjm['nu']}",
        f"public let wrosMujocoDirectSteps: Int32 = {mjm['direct_steps']}",
        f"public let wrosFirstNativeMethod: StaticString = {c_string_literal(mjm['nm0'])}",
        *[f"public let {e['name']}: Int32 = {e['value']}" for e in dctx["enums"]],
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"@frozen public struct {rp} {{",
            f"    public static let magic: Int32 = {rec['magic']}",
            *[f"    public var {f['camel']}: Int32" for f in rec["fields"]],
            "    public init(" + ", ".join(f"{f['camel']}: Int32" for f in rec["fields"]) + ") {",
            *[f"        self.{f['camel']} = {f['camel']}" for f in rec["fields"]],
            "    }",
            f"    public static func sample() -> {rp} {{",
            f"        return {rp}(" + ", ".join(f"{f['camel']}: {f['sample']}" for f in rec["fields"]) + ")",
            "    }",
            "    public func validate() -> Bool {",
            *[f"        if {f['camel']} < {f['min']} || {f['camel']} > {f['max']} {{ return false }}" for f in rec["fields"]],
            "        return true",
            "    }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        cfn = f"wros_plat_{sub['snake']}_{sub['method_snake']}"
        lines += [
            "",
            f'@_extern(c, "{cfn}")',
            f"private func raw_{cfn}(_ cap: UInt64, _ seq: UInt64, _ f5: UnsafePointer<Int32>, _ dst: UnsafeMutablePointer<UInt8>, _ dcap: Int, _ wr: UnsafeMutablePointer<UInt64>) -> UInt32",
            f"public struct {sp} {{",
            "    public var capability: UInt64",
            "    public var nextSeq: UInt64",
            "    public var lastWritten: UInt64 = 0",
            "    public init(capability: UInt64 = 0) { self.capability = capability; self.nextSeq = 1; self.lastWritten = 0 }",
            f"    public mutating func {mc}(_ cmd: {rp}, dst: UnsafeMutableBufferPointer<UInt8>, written: inout UInt64) -> UInt32 {{",
            "        written = 0; self.lastWritten = 0",
            "        if !cmd.validate() || dst.baseAddress == nil { return 22 }",
            "        let seq = nextSeq; nextSeq += 1",
            "        var wr: UInt64 = 0",
            f"        var arr = (" + ", ".join(f"cmd.{f['camel']}" for f in _rec_map(dctx)[rp]["fields"]) + ")",
            "        let st = withUnsafePointer(to: &arr) { p in",
            "            p.withMemoryRebound(to: Int32.self, capacity: 5) { ip in",
            f"                raw_{cfn}(capability, seq, ip, dst.baseAddress!, dst.count, &wr)",
            "            }",
            "        }",
            "        written = wr; self.lastWritten = wr",
            "        return st",
            "    }",
            f"    public mutating func {mc}(_ cmd: {rp}, dst: UnsafeMutableBufferPointer<UInt8>) -> UInt32 {{",
            "        var wr: UInt64 = 0",
            f"        return {mc}(cmd, dst: dst, written: &wr)",
            "    }",
            "}",
        ]
    lines.append("")
    return lines


def emit_moonbit_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"pub let domain_dof : Int = {dctx['dof']}",
        f"pub let domain_control_hz : Int = {dctx['hz']}",
        *[f"pub let {e['lower']} : Int = {e['value']}" for e in dctx["enums"]],
        'extern "c" fn wros_mbt_dom_dof() -> UInt = "wros_plat_dom_dof"',
        'extern "c" fn wros_mbt_dom_hz() -> UInt = "wros_plat_dom_control_hz"',
        'extern "c" fn wros_mbt_verify_domain_workflow() -> Int = "wros_plat_verify_domain_workflow"',
        "pub fn domain_dof_query() -> UInt { wros_mbt_dom_dof() }",
        "pub fn domain_hz_query() -> UInt { wros_mbt_dom_hz() }",
        "pub fn verify_domain_workflow() -> Bool { wros_mbt_verify_domain_workflow() == 1 }",
        "",
        "fn wros_is_byte(x : Int) -> Bool { x >= 0 && x <= 255 }",
        "fn wros_read_i32_le(b : Array[Int], off : Int) -> Int {",
        "  let u = (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24)",
        "  u",
        "}",
        "fn wros_push_i32_le(out : Array[Int], v : Int) -> Unit {",
        "  for i = 0; i < 4; i = i + 1 { out.push((v >> (8 * i)) & 0xff) }",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"pub struct {rp} {{",
            *[f"  {f['snake']} : Int" for f in rec["fields"]],
            "}",
            f"pub fn {rp}::sample() -> {rp} {{",
            "  { " + ", ".join(f"{f['snake']}: {f['sample']}" for f in rec["fields"]) + " }",
            "}",
            f"pub fn {rp}::validate(self : {rp}) -> Bool {{",
            *[f"  if self.{f['snake']} < {f['min']} || self.{f['snake']} > {f['max']} {{ return false }}" for f in rec["fields"]],
            "  true",
            "}",
            f"pub fn {rp}::encode(self : {rp}) -> Array[Int]? {{",
            "  if !self.validate() { return None }",
            "  let out : Array[Int] = []",
            f"  wros_push_i32_le(out, {rec['magic']})",
            *[f"  wros_push_i32_le(out, self.{f['snake']})" for f in rec["fields"]],
            "  Some(out)",
            "}",
            f"pub fn {rp}::decode(data : Array[Int]) -> {rp}? {{",
            "  if data.length() != 24 { return None }",
            "  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(data[i]) { return None } }",
            f"  if wros_read_i32_le(data, 0) != {rec['magic']} {{ return None }}",
            "  let rec : " + rp + " = { " + ", ".join(f"{f['snake']}: wros_read_i32_le(data, {4 + i * 4})" for i, f in enumerate(rec["fields"])) + " }",
            "  if rec.validate() { Some(rec) } else { None }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        ms = sub["method_snake"]
        lines += [
            "",
            f"pub struct {sp} {{",
            "  mut next_seq : UInt64",
            "}",
            f"pub fn {sp}::new() -> {sp} {{ {{ next_seq: 1UL }} }}",
            f"pub fn {sp}::{ms}(self : {sp}, cmd : {rp}) -> Array[Int]? {{",
            "  match cmd.encode() {",
            "    None => None",
            "    Some(wire) => {",
            "      let seq = self.next_seq",
            "      self.next_seq = seq + 1UL",
            "      Some(driver_encode_command(seq, wire))",
            "    }",
            "  }",
            "}",
            f"pub fn {sp}::{ms}_submit(self : {sp}, cmd : {rp}, capability : UInt64, memory_index : UInt,",
            "  transport : (String, UInt64, UInt, Array[Int]) -> (Int, Array[Int])) -> (Int, Array[Int]) {",
            f"  match self.{ms}(cmd) {{",
            "    None => (22, [])",
            f'    Some(req) => transport("{contract["ident"]}.{sub["route_kind"]}.submit", capability, memory_index, req)',
            "  }",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    lines += [
        "",
        f"pub let mujoco_submit_bytes : Int = {mjm['submit_bytes']}",
        f"pub let mujoco_result_bytes : Int = {mjm['result_bytes']}",
        f"pub let mujoco_status_out_of_range : UInt64 = {mjm['reject_status']}UL",
        f"pub let mujoco_nq : Int = {mjm['nq']}",
        f"pub let mujoco_nv : Int = {mjm['nv']}",
        f"pub let mujoco_nu : Int = {mjm['nu']}",
        f"pub let mujoco_direct_steps : Int = {mjm['direct_steps']}",
        f"pub let native_method_list : Array[String] = [",
        *wrap_code_items([c_string_literal(m) for m in dctx["native_methods"]], per_line=3, indent="  "),
        "]",
        f"pub let native_group_list : Array[String] = [",
        *wrap_code_items([c_string_literal(g) for g in dctx["native_groups"]], per_line=3, indent="  "),
        "]",
        'extern "c" fn wros_mbt_has_first_native_method() -> Int = "wros_plat_has_first_native_method"',
        'extern "c" fn wros_mbt_verify_mujoco_protocol() -> Int = "wros_plat_verify_mujoco_protocol"',
        "pub fn has_first_native_method() -> Bool { wros_mbt_has_first_native_method() == 1 }",
        "pub fn verify_mujoco_protocol() -> Bool { wros_mbt_verify_mujoco_protocol() == 1 }",
        "pub fn has_native_method(name : String) -> Bool {",
        "  for i = 0; i < native_method_list.length(); i = i + 1 {",
        "    if native_method_list[i] == name { return true }",
        "  }",
        "  false",
        "}",
        "pub fn has_native_group(name : String) -> Bool {",
        "  for i = 0; i < native_group_list.length(); i = i + 1 {",
        "    if native_group_list[i] == name { return true }",
        "  }",
        "  false",
        "}",
        "pub fn mujoco_admit_target_mrad(angle_mrad : Int) -> Bool {",
        "  angle_mrad >= -1000 && angle_mrad <= 1000",
        "}",
        "pub fn mujoco_compute_pd_milli(target_mrad : Int, qpos_mrad : Int, qvel_mrad_s : Int) -> Int {",
        "  let diff = target_mrad.to_int64() - qpos_mrad.to_int64()",
        "  let num = 2000L * diff - 100L * qvel_mrad_s.to_int64()",
        "  let q = num / 1000L",
        "  if q > 1000L { return 1000 }",
        "  if q < -1000L { return -1000 }",
        "  q.to_int()",
        "}",
        "let mujoco_submit_template_288 : Array[Int] = [",
        *_tmpl_rows(mjm["tmpl"], str, per_line=16, indent="  "),
        "]",
        "fn wros_write_u64_le_arr(out : Array[Int], off : Int, v : UInt64) -> Unit {",
        "  for i = 0; i < 8; i = i + 1 {",
        "    out[off + i] = ((v >> (8 * i)) & 0xffUL).to_int()",
        "  }",
        "}",
        "fn wros_mrad_f64_le_bytes(angle_mrad : Int) -> Array[Int] {",
        "  if angle_mrad == 0 { return [0, 0, 0, 0, 0, 0, 0, 0] }",
        "  let sign = if angle_mrad < 0 { 1 } else { 0 }",
        "  let mut n = if angle_mrad < 0 { -angle_mrad } else { angle_mrad }",
        "  let mut d = 1000",
        "  let mut e = 0",
        "  while n >= d * 2 { d = d * 2; e = e + 1 }",
        "  while n < d { n = n * 2; e = e - 1 }",
        "  n = n - d",
        "  let mut hi20 = 0",
        "  for _i = 0; _i < 20; _i = _i + 1 { n = n * 2; hi20 = hi20 * 2; if n >= d { hi20 = hi20 + 1; n = n - d } }",
        "  let mut mid16 = 0",
        "  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; mid16 = mid16 * 2; if n >= d { mid16 = mid16 + 1; n = n - d } }",
        "  let mut lo16 = 0",
        "  for _i = 0; _i < 16; _i = _i + 1 { n = n * 2; lo16 = lo16 * 2; if n >= d { lo16 = lo16 + 1; n = n - d } }",
        "  if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1) {",
        "    lo16 = lo16 + 1",
        "    if lo16 == 65536 {",
        "      lo16 = 0; mid16 = mid16 + 1",
        "      if mid16 == 65536 { mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 { hi20 = 0; e = e + 1 } }",
        "    }",
        "  }",
        "  let b45 = hi20 & 65535",
        "  let b67 = (sign * 2048 + (e + 1023)) * 16 + ((hi20 >> 16) & 15)",
        "  [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]",
        "}",
        "pub fn mujoco_encode_driver_submit(seq : UInt64, deadline_ns : UInt64, angle_mrad : Int) -> Array[Int]? {",
        "  if !mujoco_admit_target_mrad(angle_mrad) { return None }",
        "  let out : Array[Int] = []",
        "  for i = 0; i < 288; i = i + 1 { out.push(mujoco_submit_template_288[i]) }",
        "  wros_write_u64_le_arr(out, 0, seq)",
        "  wros_write_u64_le_arr(out, 8, deadline_ns)",
        "  wros_write_u64_le_arr(out, 32, seq)",
        "  let fb = wros_mrad_f64_le_bytes(angle_mrad)",
        "  for i = 0; i < 8; i = i + 1 { out[256 + i] = fb[i] }",
        "  wros_write_u64_le_arr(out, 280, deadline_ns)",
        "  Some(out)",
        "}",
        "pub fn mujoco_decode_driver_result(frame : Array[Int]) -> (UInt64, UInt64, UInt64)? {",
        "  if frame.length() < 24 { return None }",
        "  for i = 0; i < 24; i = i + 1 { if !wros_is_byte(frame[i]) { return None } }",
        "  let mut st = 0UL; let mut bl = 0UL; let mut sq = 0UL",
        "  for i = 0; i < 8; i = i + 1 {",
        "    st = st | ((frame[i] & 0xff).to_uint64() << (8 * i))",
        "    bl = bl | ((frame[8 + i] & 0xff).to_uint64() << (8 * i))",
        "    sq = sq | ((frame[16 + i] & 0xff).to_uint64() << (8 * i))",
        "  }",
        "  Some((st, bl, sq))",
        "}",
        "",
    ]
    return lines


# ---------------------------------------------------------------------------
# Managed / Wasm Languages: Go, Java, Kotlin, C#, F#, VB, AS, JS, TS, Py, WAT
# ---------------------------------------------------------------------------

def emit_go_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"const DomainDOF = {dctx['dof']}",
        f"const DomainControlHz = {dctx['hz']}",
        "const (",
        *[f"    {e['name']} int32 = {e['value']}" for e in dctx["enums"]],
        ")",
        "",
        "func wrosReadI32Le(b []byte, off int) int32 {",
        "    u := uint32(b[off]) | (uint32(b[off+1]) << 8) | (uint32(b[off+2]) << 16) | (uint32(b[off+3]) << 24)",
        "    return int32(u)",
        "}",
        "func wrosWriteI32Le(b []byte, off int, v int32) {",
        "    u := uint32(v)",
        "    b[off] = byte(u); b[off+1] = byte(u >> 8); b[off+2] = byte(u >> 16); b[off+3] = byte(u >> 24)",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"const {rp}Magic int32 = {rec['magic']}",
            f"type {rp} struct {{",
            *[f"    {f['pascal']} int32" for f in rec["fields"]],
            "}",
            f"func Sample{rp}() {rp} {{",
            f"    return {rp}{{ " + ", ".join(f"{f['pascal']}: {f['sample']}" for f in rec["fields"]) + " }",
            "}",
            f"func (r {rp}) Validate() bool {{",
            *[f"    if r.{f['pascal']} < {f['min']} || r.{f['pascal']} > {f['max']} {{ return false }}" for f in rec["fields"]],
            "    return true",
            "}",
            f"func (r {rp}) Encode(out []byte) int {{",
            "    if len(out) < 24 || !r.Validate() { return 0 }",
            f"    wrosWriteI32Le(out, 0, {rp}Magic)",
            *[f"    wrosWriteI32Le(out, {4 + i * 4}, r.{f['pascal']})" for i, f in enumerate(rec["fields"])],
            "    return 24",
            "}",
            f"func Decode{rp}(data []byte) ({rp}, bool) {{",
            f"    var r {rp}",
            f"    if len(data) != 24 || wrosReadI32Le(data, 0) != {rp}Magic {{ return r, false }}",
            *[f"    r.{f['pascal']} = wrosReadI32Le(data, {4 + i * 4})" for i, f in enumerate(rec["fields"])],
            "    return r, r.Validate()",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mp = sub["method_pascal"]
        send_fn = "SubmitFeedbackSeq" if sub["route_kind"] == "feedback" else "SubmitCommandSeq"
        lines += [
            "",
            f"type {sp} struct {{",
            "    Client  RobotClient",
            "    NextSeq uint64",
            "}",
            f"func New{sp}(c RobotClient) *{sp} {{",
            f"    return &{sp}{{Client: c, NextSeq: 1}}",
            "}",
            f"func (s *{sp}) {mp}(cmd {rp}, dst []byte) (int, uint32) {{",
            "    if s == nil { return 0, 22 }",
            "    var wire [24]byte",
            "    if cmd.Encode(wire[:]) != 24 { return 0, 22 }",
            "    seq := s.NextSeq",
            "    s.NextSeq++",
            f"    return s.Client.{send_fn}(seq, wire[:], dst)",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "var nativeMethodChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in nm_chunks],
        "}",
        "var nativeGroupChunks = []string{",
        *[f"    {c_string_literal(ch)}," for ch in ng_chunks],
        "}",
        "func chunkContains(chunks []string, name string) bool {",
        "    if len(name) == 0 || strings.IndexByte(name, ',') >= 0 { return false }",
        '    needle := "," + name + ","',
        "    for _, ch := range chunks { if strings.Contains(ch, needle) { return true } }",
        "    return false",
        "}",
        "func HasNativeMethod(name string) bool { return chunkContains(nativeMethodChunks, name) }",
        "func HasNativeGroup(name string) bool { return chunkContains(nativeGroupChunks, name) }",
        "",
        "const (",
        f"    MujocoSubmitBytes       = {mjm['submit_bytes']}",
        f"    MujocoResultBytes       = {mjm['result_bytes']}",
        f"    MujocoStatusOutOfRange  = uint64({mjm['reject_status']})",
        f"    MujocoModel             = {c_string_literal(mjm['model'])}",
        f"    MujocoJoint             = {c_string_literal(mjm['joint'])}",
        f"    MujocoActuator          = {c_string_literal(mjm['actuator'])}",
        f"    MujocoActuation         = {c_string_literal(mjm['actuation'])}",
        f"    MujocoNq                = {mjm['nq']}",
        f"    MujocoNv                = {mjm['nv']}",
        f"    MujocoNu                = {mjm['nu']}",
        f"    MujocoDirectSteps       = {mjm['direct_steps']}",
        ")",
        "",
        "var mujocoSubmitTemplate288 = [288]byte{",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    ", final_empty=False),
        "}",
        "",
        "func wrosWriteU64Le(b []byte, off int, v uint64) {",
        "    for i := 0; i < 8; i++ { b[off+i] = byte(v >> uint(i*8)) }",
        "}",
        "func wrosReadU64Le(b []byte, off int) uint64 {",
        "    var v uint64",
        "    for i := 0; i < 8; i++ { v |= uint64(b[off+i]) << uint(i*8) }",
        "    return v",
        "}",
        "func MujocoAdmitTargetMrad(angleMrad int32) bool {",
        "    return angleMrad >= -1000 && angleMrad <= 1000",
        "}",
        "func MujocoComputePdMilli(targetMrad, qposMrad, qvelMradS int32) int32 {",
        "    diff := int64(targetMrad) - int64(qposMrad)",
        "    num := int64(2000)*diff - int64(100)*int64(qvelMradS)",
        "    q := num / 1000",
        "    if q > 1000 { return 1000 }",
        "    if q < -1000 { return -1000 }",
        "    return int32(q)",
        "}",
        "func MujocoEncodeDriverSubmit(seq, deadlineNs uint64, angleMrad int32, out []byte) (int, bool) {",
        "    if len(out) < 288 || !MujocoAdmitTargetMrad(angleMrad) { return 0, false }",
        "    copy(out[:288], mujocoSubmitTemplate288[:])",
        "    wrosWriteU64Le(out, 0, seq)",
        "    wrosWriteU64Le(out, 8, deadlineNs)",
        "    wrosWriteU64Le(out, 32, seq)",
        "    abits := math.Float64bits(float64(angleMrad) / 1000.0)",
        "    wrosWriteU64Le(out, 256, abits)",
        "    wrosWriteU64Le(out, 280, deadlineNs)",
        "    return 288, true",
        "}",
        "type MujocoDriverResult struct {",
        "    RemoteStatus uint64",
        "    BodyLen      uint64",
        "    EchoedSeq    uint64",
        "}",
        "func MujocoDecodeDriverResult(frame []byte) (MujocoDriverResult, bool) {",
        "    var res MujocoDriverResult",
        "    if len(frame) < 24 { return res, false }",
        "    res.RemoteStatus = wrosReadU64Le(frame, 0)",
        "    res.BodyLen = wrosReadU64Le(frame, 8)",
        "    res.EchoedSeq = wrosReadU64Le(frame, 16)",
        "    return res, true",
        "}",
        "",
    ]
    return lines


def emit_java_and_kotlin_domain(contract: dict) -> tuple[list[str], list[str]]:
    dctx = _domain_ctx(contract)
    j = [
        f"    public static final int DOMAIN_DOF = {dctx['dof']};",
        f"    public static final int DOMAIN_CONTROL_HZ = {dctx['hz']};",
        *[f"    public static final int {e['name']} = {e['value']};" for e in dctx["enums"]],
        "    private static int readI32Le(byte[] b, int off) {",
        "        return (b[off] & 0xff) | ((b[off + 1] & 0xff) << 8) | ((b[off + 2] & 0xff) << 16) | ((b[off + 3] & 0xff) << 24);",
        "    }",
        "    private static void writeI32Le(byte[] b, int off, int v) {",
        "        b[off] = (byte)(v & 0xff); b[off + 1] = (byte)((v >>> 8) & 0xff);",
        "        b[off + 2] = (byte)((v >>> 16) & 0xff); b[off + 3] = (byte)((v >>> 24) & 0xff);",
        "    }",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        j += [
            "",
            f"    public static final class {rp} {{",
            f"        public static final int MAGIC = {rec['magic']};",
            *[f"        public int {f['camel']};" for f in rec["fields"]],
            f"        public {rp}() {{",
            *[f"            this.{f['camel']} = {f['sample']};" for f in rec["fields"]],
            "        }",
            f"        public static {rp} sample() {{ return new {rp}(); }}",
            "        public boolean validate() {",
            *[f"            if (this.{f['camel']} < {f['min']} || this.{f['camel']} > {f['max']}) return false;" for f in rec["fields"]],
            "            return true;",
            "        }",
            "        public int encode(byte[] out) {",
            "            if (out == null || out.length < 24 || !validate()) return -1;",
            "            writeI32Le(out, 0, MAGIC);",
            *[f"            writeI32Le(out, {4 + i * 4}, this.{f['camel']});" for i, f in enumerate(rec["fields"])],
            "            return 24;",
            "        }",
            f"        public static {rp} decode(byte[] data) {{",
            "            if (data == null || data.length != 24 || readI32Le(data, 0) != MAGIC) return null;",
            f"            {rp} r = new {rp}();",
            *[f"            r.{f['camel']} = readI32Le(data, {4 + i * 4});" for i, f in enumerate(rec["fields"])],
            "            return r.validate() ? r : null;",
            "        }",
            "    }",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        j += [
            "",
            f"    public static final class {sp} {{",
            "        public final RobotClient client;",
            "        public long nextSeq = 1L;",
            f"        public {sp}(RobotClient client) {{ this.client = client; }}",
            f"        public IoResult {mc}Io({rp} cmd, byte[] dst) {{",
            "            if (this.client == null || cmd == null) return new IoResult(22, 0);",
            "            byte[] wire = new byte[24];",
            "            if (cmd.encode(wire) != 24) return new IoResult(22, 0);",
            "            long seq = this.nextSeq++;",
            f"            return this.client.{send_fn}Io(seq, wire, dst);",
            "        }",
            f"        public int {mc}({rp} cmd, byte[] dst) {{",
            f"            IoResult r = {mc}Io(cmd, dst);",
            "            return r.status == 0 ? r.written : -r.status;",
            "        }",
            "    }",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    j += [
        "",
        f"    public static final int MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']};",
        f"    public static final int MUJOCO_RESULT_BYTES = {mjm['result_bytes']};",
        f"    public static final long MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}L;",
        f"    public static final int MUJOCO_NQ = {mjm['nq']};",
        f"    public static final int MUJOCO_NV = {mjm['nv']};",
        f"    public static final int MUJOCO_NU = {mjm['nu']};",
        f"    public static final int MUJOCO_DIRECT_STEPS = {mjm['direct_steps']};",
        "    private static String nativeMethodChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(nm_chunks)],
        '            default: return "";',
        "        }",
        "    }",
        "    private static String nativeGroupChunk(int idx) {",
        "        switch (idx) {",
        *[f"            case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(ng_chunks)],
        '            default: return "";',
        "        }",
        "    }",
        "    public static boolean hasNativeMethod(String name) {",
        '        if (name == null || name.isEmpty() || name.indexOf(\',\') >= 0) return false;',
        '        String needle = "," + name + ",";',
        f"        for (int i = 0; i < {len(nm_chunks)}; ++i) if (nativeMethodChunk(i).contains(needle)) return true;",
        "        return false;",
        "    }",
        "    public static boolean hasNativeGroup(String name) {",
        '        if (name == null || name.isEmpty() || name.indexOf(\',\') >= 0) return false;',
        '        String needle = "," + name + ",";',
        f"        for (int i = 0; i < {len(ng_chunks)}; ++i) if (nativeGroupChunk(i).contains(needle)) return true;",
        "        return false;",
        "    }",
        "    private static final byte[] MUJOCO_SUBMIT_TEMPLATE_288 = new byte[]{",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"(byte)0x{b:02x}", per_line=12, indent="        "),
        "    };",
        "    private static void writeU64Le(byte[] b, int off, long v) {",
        "        for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >>> (i * 8)) & 0xffL);",
        "    }",
        "    private static long readU64Le(byte[] b, int off) {",
        "        long r = 0L;",
        "        for (int i = 0; i < 8; ++i) r |= ((b[off + i] & 0xffL) << (i * 8));",
        "        return r;",
        "    }",
        "    public static boolean mujocoAdmitTargetMrad(int angleMrad) {",
        "        return angleMrad >= -1000 && angleMrad <= 1000;",
        "    }",
        "    public static int mujocoComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {",
        "        long diff = (long)targetMrad - (long)qposMrad;",
        "        long num = 2000L * diff - 100L * (long)qvelMradS;",
        "        long q = num / 1000L;",
        "        if (q > 1000L) return 1000;",
        "        if (q < -1000L) return -1000;",
        "        return (int)q;",
        "    }",
        "    public static int mujocoEncodeDriverSubmit(long seq, long deadlineNs, int angleMrad, byte[] out) {",
        "        if (out == null || out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;",
        "        System.arraycopy(MUJOCO_SUBMIT_TEMPLATE_288, 0, out, 0, 288);",
        "        writeU64Le(out, 0, seq);",
        "        writeU64Le(out, 8, deadlineNs);",
        "        writeU64Le(out, 32, seq);",
        "        long abits = Double.doubleToRawLongBits(((double)angleMrad) / 1000.0);",
        "        writeU64Le(out, 256, abits);",
        "        writeU64Le(out, 280, deadlineNs);",
        "        return 288;",
        "    }",
        "    public static final class MujocoDriverResult {",
        "        public final long remoteStatus;",
        "        public final long bodyLen;",
        "        public final long echoedSeq;",
        "        public MujocoDriverResult(long remoteStatus, long bodyLen, long echoedSeq) {",
        "            this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;",
        "        }",
        "    }",
        "    public static MujocoDriverResult mujocoDecodeDriverResult(byte[] frame) {",
        "        if (frame == null || frame.length < 24) return null;",
        "        return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));",
        "    }",
    ]
    kt = [
        f"object KotlinDomainSpec {{",
        "    val dof: Int get() = Robot.DOMAIN_DOF",
        "    val controlHz: Int get() = Robot.DOMAIN_CONTROL_HZ",
        "    val mujocoSubmitBytes: Int get() = Robot.MUJOCO_SUBMIT_BYTES",
        "    fun hasNativeMethod(name: String): Boolean = Robot.hasNativeMethod(name)",
        "    fun hasNativeGroup(name: String): Boolean = Robot.hasNativeGroup(name)",
        "    fun mujocoAdmitTargetMrad(angleMrad: Int): Boolean = Robot.mujocoAdmitTargetMrad(angleMrad)",
        "    fun mujocoComputePdMilli(targetMrad: Int, qposMrad: Int, qvelMradS: Int): Int = Robot.mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS)",
        "    fun mujocoEncodeDriverSubmit(seq: Long, deadlineNs: Long, angleMrad: Int, out: ByteArray): Int = Robot.mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out)",
        "    fun mujocoDecodeDriverResult(frame: ByteArray): Robot.MujocoDriverResult? = Robot.mujocoDecodeDriverResult(frame)",
        "}",
    ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        kt += [
            f"class Kotlin{sp}(client: Robot.RobotClient) {{",
            "    constructor(kclient: KotlinRobotClient) : this(Robot.RobotClient(kclient.memoryIndex, kclient.capability))",
            f"    private val inner = Robot.{sp}(client)",
            "    val nextSeq: Long get() = inner.nextSeq",
            f"    fun {mc}Io(cmd: Robot.{rp}, dst: ByteArray): Robot.IoResult = inner.{mc}Io(cmd, dst)",
            f"    fun {mc}(cmd: Robot.{rp}, dst: ByteArray): Int = inner.{mc}(cmd, dst)",
            "}",
        ]
    kt.append("")
    return j, kt


def emit_csharp_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        "    public static class DomainSpec {",
        f"        public const int DomainDof = {dctx['dof']};",
        f"        public const int DomainControlHz = {dctx['hz']};",
        *[f"        public const int {e['name']} = {e['value']};" for e in dctx["enums"]],
        "        internal static int ReadI32Le(byte[] b, int off) =>",
        "            unchecked((int)((uint)b[off] | ((uint)b[off + 1] << 8) | ((uint)b[off + 2] << 16) | ((uint)b[off + 3] << 24)));",
        "        internal static void WriteI32Le(byte[] b, int off, int v) {",
        "            uint u = unchecked((uint)v);",
        "            b[off] = (byte)(u & 0xffu); b[off + 1] = (byte)((u >> 8) & 0xffu);",
        "            b[off + 2] = (byte)((u >> 16) & 0xffu); b[off + 3] = (byte)((u >> 24) & 0xffu);",
        "        }",
        "    }",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"    public sealed class {rp} {{",
            f"        public const int Magic = {rec['magic']};",
            *[f"        public int {f['pascal']};" for f in rec["fields"]],
            f"        public static {rp} Sample() {{",
            f"            {rp} r = new {rp}();",
            *[f"            r.{f['pascal']} = {f['sample']};" for f in rec["fields"]],
            "            return r;",
            "        }",
            "        public bool Validate() {",
            *[f"            if ({f['pascal']} < {f['min']} || {f['pascal']} > {f['max']}) return false;" for f in rec["fields"]],
            "            return true;",
            "        }",
            "        public int Encode(byte[] outBuf) {",
            "            if (outBuf == null || outBuf.Length < 24 || !Validate()) return -1;",
            "            DomainSpec.WriteI32Le(outBuf, 0, Magic);",
            *[f"            DomainSpec.WriteI32Le(outBuf, {4 + i * 4}, {f['pascal']});" for i, f in enumerate(rec["fields"])],
            "            return 24;",
            "        }",
            f"        public static {rp} Decode(byte[] data) {{",
            "            if (data == null || data.Length != 24 || DomainSpec.ReadI32Le(data, 0) != Magic) return null;",
            f"            {rp} r = new {rp}();",
            *[f"            r.{f['pascal']} = DomainSpec.ReadI32Le(data, {4 + i * 4});" for i, f in enumerate(rec["fields"])],
            "            return r.Validate() ? r : null;",
            "        }",
            "    }",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mp = sub["method_pascal"]
        send_fn = "SubmitFeedbackSeq" if sub["route_kind"] == "feedback" else "SubmitCommandSeq"
        lines += [
            "",
            f"    public sealed class {sp} {{",
            "        public readonly RobotClient Client;",
            "        public ulong NextSeq = 1UL;",
            f"        public {sp}(RobotClient client) {{ Client = client; }}",
            f"        public uint {mp}({rp} cmd, byte[] dst, out int written) {{",
            "            written = 0;",
            "            if (Client == null || cmd == null) return 22u;",
            "            byte[] wire = new byte[24];",
            "            if (cmd.Encode(wire) != 24) return 22u;",
            "            ulong seq = NextSeq++;",
            f"            return Client.{send_fn}(seq, wire, dst, out written);",
            "        }",
            "    }",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        "    public sealed class MujocoDriverResult {",
        "        public ulong RemoteStatus;",
        "        public ulong BodyLen;",
        "        public ulong EchoedSeq;",
        "    }",
        "    public static class MujocoProtocol {",
        f"        public const int SubmitBytes = {mjm['submit_bytes']};",
        f"        public const int ResultBytes = {mjm['result_bytes']};",
        f"        public const ulong StatusOutOfRange = {mjm['reject_status']}UL;",
        f"        public const int Nq = {mjm['nq']};",
        f"        public const int Nv = {mjm['nv']};",
        f"        public const int Nu = {mjm['nu']};",
        f"        public const int DirectSteps = {mjm['direct_steps']};",
        "        private static string NativeMethodChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(nm_chunks)],
        '                default: return "";',
        "            }",
        "        }",
        "        private static string NativeGroupChunk(int idx) {",
        "            switch (idx) {",
        *[f"                case {idx}: return {c_string_literal(ch)};" for idx, ch in enumerate(ng_chunks)],
        '                default: return "";',
        "            }",
        "        }",
        "        public static bool HasNativeMethod(string name) {",
        '            if (string.IsNullOrEmpty(name) || name.IndexOf(\',\') >= 0) return false;',
        '            string needle = "," + name + ",";',
        f"            for (int i = 0; i < {len(nm_chunks)}; ++i) if (NativeMethodChunk(i).Contains(needle)) return true;",
        "            return false;",
        "        }",
        "        public static bool HasNativeGroup(string name) {",
        '            if (string.IsNullOrEmpty(name) || name.IndexOf(\',\') >= 0) return false;',
        '            string needle = "," + name + ",";',
        f"            for (int i = 0; i < {len(ng_chunks)}; ++i) if (NativeGroupChunk(i).Contains(needle)) return true;",
        "            return false;",
        "        }",
        "        private static readonly byte[] SubmitTemplate288 = new byte[]{",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="            "),
        "        };",
        "        private static void WriteU64Le(byte[] b, int off, ulong v) {",
        "            for (int i = 0; i < 8; ++i) b[off + i] = (byte)((v >> (i * 8)) & 0xffUL);",
        "        }",
        "        private static ulong ReadU64Le(byte[] b, int off) {",
        "            ulong r = 0UL;",
        "            for (int i = 0; i < 8; ++i) r |= ((ulong)b[off + i]) << (i * 8);",
        "            return r;",
        "        }",
        "        public static bool AdmitTargetMrad(int angleMrad) {",
        "            return angleMrad >= -1000 && angleMrad <= 1000;",
        "        }",
        "        public static int ComputePdMilli(int targetMrad, int qposMrad, int qvelMradS) {",
        "            long diff = (long)targetMrad - (long)qposMrad;",
        "            long num = 2000L * diff - 100L * (long)qvelMradS;",
        "            long q = num / 1000L;",
        "            if (q > 1000L) return 1000;",
        "            if (q < -1000L) return -1000;",
        "            return (int)q;",
        "        }",
        "        public static int EncodeDriverSubmit(ulong seq, ulong deadlineNs, int angleMrad, byte[] outBuf) {",
        "            if (outBuf == null || outBuf.Length < 288 || !AdmitTargetMrad(angleMrad)) return -1;",
        "            Array.Copy(SubmitTemplate288, 0, outBuf, 0, 288);",
        "            WriteU64Le(outBuf, 0, seq);",
        "            WriteU64Le(outBuf, 8, deadlineNs);",
        "            WriteU64Le(outBuf, 32, seq);",
        "            byte[] fb = BitConverter.GetBytes(((double)angleMrad) / 1000.0);",
        "            if (!BitConverter.IsLittleEndian) Array.Reverse(fb);",
        "            Array.Copy(fb, 0, outBuf, 256, 8);",
        "            WriteU64Le(outBuf, 280, deadlineNs);",
        "            return 288;",
        "        }",
        "        public static MujocoDriverResult DecodeDriverResult(byte[] frame) {",
        "            if (frame == null || frame.Length < 24) return null;",
        "            return new MujocoDriverResult {",
        "                RemoteStatus = ReadU64Le(frame, 0),",
        "                BodyLen = ReadU64Le(frame, 8),",
        "                EchoedSeq = ReadU64Le(frame, 16),",
        "            };",
        "        }",
        "    }",
    ]
    return lines


def emit_fsharp_domain(contract: dict) -> tuple[list[str], list[str]]:
    """Return (types_and_records_before_client, subsystem_classes_after_client)."""
    dctx = _domain_ctx(contract)
    pre = [
        f"let domainDof = {dctx['dof']}",
        f"let domainControlHz = {dctx['hz']}",
        *[f"let {e['name']} = {e['value']}" for e in dctx["enums"]],
        "",
        "let private readI32Le (b: byte array) (off: int) : int =",
        "    int ((uint32 b.[off]) ||| ((uint32 b.[off + 1]) <<< 8) ||| ((uint32 b.[off + 2]) <<< 16) ||| ((uint32 b.[off + 3]) <<< 24))",
        "let private writeI32Le (b: byte array) (off: int) (v: int) : unit =",
        "    let u = uint32 v",
        "    b.[off] <- byte (u &&& 0xffu); b.[off + 1] <- byte ((u >>> 8) &&& 0xffu)",
        "    b.[off + 2] <- byte ((u >>> 16) &&& 0xffu); b.[off + 3] <- byte ((u >>> 24) &&& 0xffu)",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        pre += [
            "",
            f"type {rp} = {{",
            *[f"    {f['pascal']}: int" for f in rec["fields"]],
            "} with",
            "    member this.Validate() : bool =",
            "        " + " && ".join(f"this.{f['pascal']} >= {f['min']} && this.{f['pascal']} <= {f['max']}" for f in rec["fields"]),
            "    member this.Encode(outBuf: byte array) : int =",
            "        if isNull outBuf || outBuf.Length < 24 || not (this.Validate()) then -1 else",
            f"        writeI32Le outBuf 0 {rec['magic']}",
            *[f"        writeI32Le outBuf {4 + i * 4} this.{f['pascal']}" for i, f in enumerate(rec["fields"])],
            "        24",
            f"    static member Sample() : {rp} = {{",
            *[f"        {f['pascal']} = {f['sample']}" for f in rec["fields"]],
            "    }",
            f"    static member Decode(data: byte array) : {rp} option =",
            f"        if isNull data || data.Length <> 24 || readI32Le data 0 <> {rec['magic']} then None else",
            "        let r = {",
            *[f"            {f['pascal']} = readI32Le data {4 + i * 4}" for i, f in enumerate(rec["fields"])],
            "        }",
            "        if r.Validate() then Some r else None",
        ]
    post = []
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mp = sub["method_pascal"]
        send_fn = "SubmitFeedbackSeq" if sub["route_kind"] == "feedback" else "SubmitCommandSeq"
        post += [
            "",
            f"type {sp}(client: RobotClient) =",
            "    let mutable nextSeq = 1UL",
            "    member _.NextSeq = nextSeq",
            f"    member _.{mp}(cmd: {rp}, dst: byte array) : (uint32 * int) =",
            "        let wire = Array.zeroCreate<byte> 24",
            "        if cmd.Encode(wire) <> 24 then (22u, 0) else",
            "        let seq = nextSeq",
            "        nextSeq <- seq + 1UL",
            f"        client.{send_fn}(seq, wire, dst)",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    post += [
        "",
        f"let mujocoSubmitBytes = {mjm['submit_bytes']}",
        f"let mujocoResultBytes = {mjm['result_bytes']}",
        f"let mujocoStatusOutOfRange = {mjm['reject_status']}UL",
        f"let mujocoNq = {mjm['nq']}",
        f"let mujocoNv = {mjm['nv']}",
        f"let mujocoNu = {mjm['nu']}",
        f"let mujocoDirectSteps = {mjm['direct_steps']}",
        "let private nativeMethodChunks : string array = [|",
        *[f"    {c_string_literal(ch)}" for ch in nm_chunks],
        "|]",
        "let private nativeGroupChunks : string array = [|",
        *[f"    {c_string_literal(ch)}" for ch in ng_chunks],
        "|]",
        "let hasNativeMethod (name: string) : bool =",
        "    if System.String.IsNullOrEmpty(name) || name.Contains(\",\") then false else",
        "    let needle = \",\" + name + \",\"",
        "    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeMethodChunks",
        "let hasNativeGroup (name: string) : bool =",
        "    if System.String.IsNullOrEmpty(name) || name.Contains(\",\") then false else",
        "    let needle = \",\" + name + \",\"",
        "    Array.exists (fun (ch: string) -> ch.Contains(needle)) nativeGroupChunks",
        "let private mujocoSubmitTemplate288 : byte array = [|",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}uy", per_line=16, indent="    ", sep="; ", final_empty=True),
        "|]",
        "let private writeU64Le (b: byte array) (off: int) (v: uint64) : unit =",
        "    for i = 0 to 7 do b.[off + i] <- byte ((v >>> (i * 8)) &&& 0xffUL)",
        "let private readU64Le (b: byte array) (off: int) : uint64 =",
        "    let mutable r = 0UL",
        "    for i = 0 to 7 do r <- r ||| ((uint64 b.[off + i]) <<< (i * 8))",
        "    r",
        "type MujocoDriverResult = { RemoteStatus: uint64; BodyLen: uint64; EchoedSeq: uint64 }",
        "let mujocoAdmitTargetMrad (angleMrad: int) : bool =",
        "    angleMrad >= -1000 && angleMrad <= 1000",
        "let mujocoComputePdMilli (targetMrad: int) (qposMrad: int) (qvelMradS: int) : int =",
        "    let diff = int64 targetMrad - int64 qposMrad",
        "    let num = 2000L * diff - 100L * int64 qvelMradS",
        "    let q = num / 1000L",
        "    if q > 1000L then 1000 elif q < -1000L then -1000 else int q",
        "let mujocoEncodeDriverSubmit (seq: uint64) (deadlineNs: uint64) (angleMrad: int) (outBuf: byte array) : int =",
        "    if isNull outBuf || outBuf.Length < 288 || not (mujocoAdmitTargetMrad angleMrad) then -1 else",
        "    System.Array.Copy(mujocoSubmitTemplate288, 0, outBuf, 0, 288)",
        "    writeU64Le outBuf 0 seq",
        "    writeU64Le outBuf 8 deadlineNs",
        "    writeU64Le outBuf 32 seq",
        "    let fb = System.BitConverter.GetBytes((float angleMrad) / 1000.0)",
        "    if not System.BitConverter.IsLittleEndian then System.Array.Reverse(fb)",
        "    System.Array.Copy(fb, 0, outBuf, 256, 8)",
        "    writeU64Le outBuf 280 deadlineNs",
        "    288",
        "let mujocoDecodeDriverResult (frame: byte array) : MujocoDriverResult option =",
        "    if isNull frame || frame.Length < 24 then None else",
        "    Some { RemoteStatus = readU64Le frame 0; BodyLen = readU64Le frame 8; EchoedSeq = readU64Le frame 16 }",
    ]
    return pre, post


def emit_vb_domain(contract: dict) -> tuple[list[str], list[str]]:
    """Return (module_constants_and_helpers, classes_outside_module)."""
    dctx = _domain_ctx(contract)
    mod = [
        f"    Public Const DomainDof As Integer = {dctx['dof']}",
        f"    Public Const DomainControlHz As Integer = {dctx['hz']}",
        *[f"    Public Const {e['name']} As Integer = {e['value']}" for e in dctx["enums"]],
        "    Public Function ReadI32Le(ByVal b As Byte(), ByVal off As Integer) As Integer",
        "        Dim u As UInteger = CUInt(b(off)) Or (CUInt(b(off + 1)) << 8) Or (CUInt(b(off + 2)) << 16) Or (CUInt(b(off + 3)) << 24)",
        "        Return BitConverter.ToInt32(BitConverter.GetBytes(u), 0)",
        "    End Function",
        "    Public Sub WriteI32Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As Integer)",
        "        Dim raw As Byte() = BitConverter.GetBytes(v)",
        "        If Not BitConverter.IsLittleEndian Then Array.Reverse(raw)",
        "        Array.Copy(raw, 0, b, off, 4)",
        "    End Sub",
    ]
    cls = []
    for rec in dctx["records"]:
        rp = rec["name"]
        cls += [
            "",
            f"Public Class {rp}",
            f"    Public Const Magic As Integer = {rec['magic']}",
            *[f"    Public {f['pascal']} As Integer" for f in rec["fields"]],
            f"    Public Shared Function Sample() As {rp}",
            f"        Dim r As New {rp}()",
            *[f"        r.{f['pascal']} = {f['sample']}" for f in rec["fields"]],
            "        Return r",
            "    End Function",
            "    Public Function Validate() As Boolean",
            *[f"        If {f['pascal']} < {f['min']} OrElse {f['pascal']} > {f['max']} Then Return False" for f in rec["fields"]],
            "        Return True",
            "    End Function",
            "    Public Function Encode(ByVal outBuf As Byte()) As Integer",
            "        If outBuf Is Nothing OrElse outBuf.Length < 24 OrElse Not Validate() Then Return -1",
            "        UwRosV2VbRobot.WriteI32Le(outBuf, 0, Magic)",
            *[f"        UwRosV2VbRobot.WriteI32Le(outBuf, {4 + i * 4}, {f['pascal']})" for i, f in enumerate(rec["fields"])],
            "        Return 24",
            "    End Function",
            f"    Public Shared Function Decode(ByVal data As Byte()) As {rp}",
            "        If data Is Nothing OrElse data.Length <> 24 OrElse UwRosV2VbRobot.ReadI32Le(data, 0) <> Magic Then Return Nothing",
            f"        Dim r As New {rp}()",
            *[f"        r.{f['pascal']} = UwRosV2VbRobot.ReadI32Le(data, {4 + i * 4})" for i, f in enumerate(rec["fields"])],
            "        Return If(r.Validate(), r, Nothing)",
            "    End Function",
            "End Class",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mp = sub["method_pascal"]
        send_fn = "SubmitFeedbackSeq" if sub["route_kind"] == "feedback" else "SubmitCommandSeq"
        cls += [
            "",
            f"Public Class {sp}",
            "    Public ReadOnly Client As VbRobotClient",
            "    Public NextSeq As ULong = 1UL",
            "    Public Sub New(ByVal client As VbRobotClient)",
            "        Me.Client = client",
            "    End Sub",
            f"    Public Function {mp}(ByVal cmd As {rp}, ByVal dst As Byte(), ByRef written As Integer) As UInteger",
            "        written = 0",
            "        If Client Is Nothing OrElse cmd Is Nothing Then Return 22UI",
            "        Dim wire(23) As Byte",
            "        If cmd.Encode(wire) <> 24 Then Return 22UI",
            "        Dim seq As ULong = NextSeq",
            "        NextSeq += 1UL",
            f"        Return Client.{send_fn}(seq, wire, dst, written)",
            "    End Function",
            "End Class",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    mod += [
        f"    Public Const MujocoSubmitBytes As Integer = {mjm['submit_bytes']}",
        f"    Public Const MujocoResultBytes As Integer = {mjm['result_bytes']}",
        f"    Public Const MujocoStatusOutOfRange As ULong = {mjm['reject_status']}UL",
        f"    Public Const MujocoNq As Integer = {mjm['nq']}",
        f"    Public Const MujocoNv As Integer = {mjm['nv']}",
        f"    Public Const MujocoNu As Integer = {mjm['nu']}",
        f"    Public Const MujocoDirectSteps As Integer = {mjm['direct_steps']}",
        "    Private Function NativeMethodChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(nm_chunks)],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "    Private Function NativeGroupChunk(ByVal idx As Integer) As String",
        "        Select Case idx",
        *[f'            Case {idx}: Return "{ch.replace(chr(34), chr(34)*2)}"' for idx, ch in enumerate(ng_chunks)],
        '            Case Else: Return ""',
        "        End Select",
        "    End Function",
        "    Public Function HasNativeMethod(ByVal name As String) As Boolean",
        '        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False',
        '        Dim needle As String = "," & name & ","',
        f"        For i As Integer = 0 To {len(nm_chunks) - 1}",
        "            If NativeMethodChunk(i).Contains(needle) Then Return True",
        "        Next",
        "        Return False",
        "    End Function",
        "    Public Function HasNativeGroup(ByVal name As String) As Boolean",
        '        If String.IsNullOrEmpty(name) OrElse name.IndexOf(","c) >= 0 Then Return False',
        '        Dim needle As String = "," & name & ","',
        f"        For i As Integer = 0 To {len(ng_chunks) - 1}",
        "            If NativeGroupChunk(i).Contains(needle) Then Return True",
        "        Next",
        "        Return False",
        "    End Function",
        "    Private ReadOnly MujocoTemplate288 As Byte() = New Byte() {",
        *_tmpl_rows(mjm["tmpl"], str, per_line=16, indent="        ", final_empty=True),
        "    }",
        "    Public Sub WriteU64Le(ByVal b As Byte(), ByVal off As Integer, ByVal v As ULong)",
        "        For i As Integer = 0 To 7",
        "            b(off + i) = CByte((v >> (i * 8)) And &HFFUL)",
        "        Next",
        "    End Sub",
        "    Public Function ReadU64Le(ByVal b As Byte(), ByVal off As Integer) As ULong",
        "        Dim r As ULong = 0UL",
        "        For i As Integer = 0 To 7",
        "            r = r Or (CULng(b(off + i)) << (i * 8))",
        "        Next",
        "        Return r",
        "    End Function",
        "    Public Function MujocoAdmitTargetMrad(ByVal angleMrad As Integer) As Boolean",
        "        Return angleMrad >= -1000 AndAlso angleMrad <= 1000",
        "    End Function",
        "    Public Function MujocoComputePdMilli(ByVal targetMrad As Integer, ByVal qposMrad As Integer, ByVal qvelMradS As Integer) As Integer",
        "        Dim diff As Long = CLng(targetMrad) - CLng(qposMrad)",
        "        Dim num As Long = 2000L * diff - 100L * CLng(qvelMradS)",
        "        Dim q As Long = num \\ 1000L",
        "        If q > 1000L Then Return 1000",
        "        If q < -1000L Then Return -1000",
        "        Return CInt(q)",
        "    End Function",
        "    Public Function MujocoEncodeDriverSubmit(ByVal seq As ULong, ByVal deadlineNs As ULong, ByVal angleMrad As Integer, ByVal outBuf As Byte()) As Integer",
        "        If outBuf Is Nothing OrElse outBuf.Length < 288 OrElse Not MujocoAdmitTargetMrad(angleMrad) Then Return -1",
        "        Array.Copy(MujocoTemplate288, 0, outBuf, 0, 288)",
        "        WriteU64Le(outBuf, 0, seq)",
        "        WriteU64Le(outBuf, 8, deadlineNs)",
        "        WriteU64Le(outBuf, 32, seq)",
        "        Dim fb As Byte() = BitConverter.GetBytes(CDbl(angleMrad) / 1000.0)",
        "        If Not BitConverter.IsLittleEndian Then Array.Reverse(fb)",
        "        Array.Copy(fb, 0, outBuf, 256, 8)",
        "        WriteU64Le(outBuf, 280, deadlineNs)",
        "        Return 288",
        "    End Function",
        "    Public Function MujocoDecodeDriverResult(ByVal frame As Byte(), ByRef remoteStatus As ULong, ByRef bodyLen As ULong, ByRef echoedSeq As ULong) As Boolean",
        "        remoteStatus = 0UL : bodyLen = 0UL : echoedSeq = 0UL",
        "        If frame Is Nothing OrElse frame.Length < 24 Then Return False",
        "        remoteStatus = ReadU64Le(frame, 0)",
        "        bodyLen = ReadU64Le(frame, 8)",
        "        echoedSeq = ReadU64Le(frame, 16)",
        "        Return True",
        "    End Function",
    ]
    cls += [
        "",
        "Public Class MujocoDriverResult",
        "    Public RemoteStatus As ULong",
        "    Public BodyLen As ULong",
        "    Public EchoedSeq As ULong",
        "End Class",
    ]
    return mod, cls


def emit_as_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"export const DOMAIN_DOF: i32 = {dctx['dof']};",
        f"export const DOMAIN_CONTROL_HZ: i32 = {dctx['hz']};",
        *[f"export const {e['name']}: i32 = {e['value']};" for e in dctx["enums"]],
        "",
        "function readI32Le(b: Uint8Array, off: i32): i32 {",
        "    const u: u32 = (<u32>b[off]) | ((<u32>b[off + 1]) << 8) | ((<u32>b[off + 2]) << 16) | ((<u32>b[off + 3]) << 24);",
        "    return <i32>u;",
        "}",
        "function writeI32Le(b: Uint8Array, off: i32, v: i32): void {",
        "    const u: u32 = <u32>v;",
        "    b[off] = <u8>(u & 0xff); b[off + 1] = <u8>((u >> 8) & 0xff);",
        "    b[off + 2] = <u8>((u >> 16) & 0xff); b[off + 3] = <u8>((u >> 24) & 0xff);",
        "}",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        lines += [
            "",
            f"export class {rp} {{",
            f"    static readonly MAGIC: i32 = {rec['magic']};",
            *[f"    {f['camel']}: i32 = {f['sample']};" for f in rec["fields"]],
            f"    static sample(): {rp} {{ return new {rp}(); }}",
            "    validate(): bool {",
            *[f"        if (this.{f['camel']} < {f['min']} || this.{f['camel']} > {f['max']}) return false;" for f in rec["fields"]],
            "        return true;",
            "    }",
            "    encode(out: Uint8Array): i32 {",
            "        if (out.length < 24 || !this.validate()) return -1;",
            f"        writeI32Le(out, 0, {rp}.MAGIC);",
            *[f"        writeI32Le(out, {4 + i * 4}, this.{f['camel']});" for i, f in enumerate(rec["fields"])],
            "        return 24;",
            "    }",
            f"    static decode(data: Uint8Array): {rp} | null {{",
            f"        if (data.length != 24 || readI32Le(data, 0) != {rp}.MAGIC) return null;",
            f"        const r = new {rp}();",
            *[f"        r.{f['camel']} = readI32Le(data, {4 + i * 4});" for i, f in enumerate(rec["fields"])],
            "        return r.validate() ? r : null;",
            "    }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        lines += [
            "",
            f"export class {sp} {{",
            "    client: RobotClient;",
            "    nextSeq: u64 = 1;",
            "    constructor(client: RobotClient) { this.client = client; }",
            f"    {mc}Io(cmd: {rp}, dst: Uint8Array): IoResult {{",
            "        const wire = new Uint8Array(24);",
            "        if (cmd.encode(wire) != 24) return new IoResult(22, 0);",
            "        const seq = this.nextSeq; this.nextSeq += 1;",
            f"        return this.client.{send_fn}Io(seq, wire, dst);",
            "    }",
            f"    {mc}(cmd: {rp}, dst: Uint8Array): i32 {{",
            f"        const r = this.{mc}Io(cmd, dst);",
            "        return r.status == 0 ? r.written : -(<i32>r.status);",
            "    }",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        f"export const MUJOCO_SUBMIT_BYTES: i32 = {mjm['submit_bytes']};",
        f"export const MUJOCO_RESULT_BYTES: i32 = {mjm['result_bytes']};",
        f"export const MUJOCO_STATUS_OUT_OF_RANGE: u64 = {mjm['reject_status']};",
        f"export const MUJOCO_NQ: i32 = {mjm['nq']};",
        f"export const MUJOCO_NV: i32 = {mjm['nv']};",
        f"export const MUJOCO_NU: i32 = {mjm['nu']};",
        f"export const MUJOCO_DIRECT_STEPS: i32 = {mjm['direct_steps']};",
        "function nativeMethodChunk(idx: i32): string {",
        *[f"    if (idx == {idx}) return {c_string_literal(ch)};" for idx, ch in enumerate(nm_chunks)],
        '    return "";',
        "}",
        "function nativeGroupChunk(idx: i32): string {",
        *[f"    if (idx == {idx}) return {c_string_literal(ch)};" for idx, ch in enumerate(ng_chunks)],
        '    return "";',
        "}",
        "export function hasNativeMethod(name: string): bool {",
        '    if (name.length == 0 || name.indexOf(",") >= 0) return false;',
        '    const needle = "," + name + ",";',
        f"    for (let i: i32 = 0; i < {len(nm_chunks)}; i++) {{ if (nativeMethodChunk(i).indexOf(needle) >= 0) return true; }}",
        "    return false;",
        "}",
        "export function hasNativeGroup(name: string): bool {",
        '    if (name.length == 0 || name.indexOf(",") >= 0) return false;',
        '    const needle = "," + name + ",";',
        f"    for (let i: i32 = 0; i < {len(ng_chunks)}; i++) {{ if (nativeGroupChunk(i).indexOf(needle) >= 0) return true; }}",
        "    return false;",
        "}",
        "const MUJOCO_SUBMIT_TEMPLATE_288: StaticArray<u8> = [",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    ", final_empty=True),
        "];",
        "function writeU64Le(b: Uint8Array, off: i32, v: u64): void {",
        "    for (let i: i32 = 0; i < 8; i++) b[off + i] = <u8>((v >> (<u64>(i * 8))) & 0xff);",
        "}",
        "function readU64Le(b: Uint8Array, off: i32): u64 {",
        "    let r: u64 = 0;",
        "    for (let i: i32 = 0; i < 8; i++) r |= (<u64>b[off + i]) << (<u64>(i * 8));",
        "    return r;",
        "}",
        "export class MujocoDriverResult {",
        "    remoteStatus: u64;",
        "    bodyLen: u64;",
        "    echoedSeq: u64;",
        "    constructor(remoteStatus: u64, bodyLen: u64, echoedSeq: u64) {",
        "        this.remoteStatus = remoteStatus; this.bodyLen = bodyLen; this.echoedSeq = echoedSeq;",
        "    }",
        "}",
        "export function mujocoAdmitTargetMrad(angleMrad: i32): bool {",
        "    return angleMrad >= -1000 && angleMrad <= 1000;",
        "}",
        "export function mujocoComputePdMilli(targetMrad: i32, qposMrad: i32, qvelMradS: i32): i32 {",
        "    const diff: i64 = <i64>targetMrad - <i64>qposMrad;",
        "    const num: i64 = (<i64>2000) * diff - (<i64>100) * <i64>qvelMradS;",
        "    const q: i64 = num / (<i64>1000);",
        "    if (q > 1000) return 1000;",
        "    if (q < -1000) return -1000;",
        "    return <i32>q;",
        "}",
        "export function mujocoEncodeDriverSubmit(seq: u64, deadlineNs: u64, angleMrad: i32, out: Uint8Array): i32 {",
        "    if (out.length < 288 || !mujocoAdmitTargetMrad(angleMrad)) return -1;",
        "    for (let i: i32 = 0; i < 288; i++) out[i] = unchecked(MUJOCO_SUBMIT_TEMPLATE_288[i]);",
        "    writeU64Le(out, 0, seq);",
        "    writeU64Le(out, 8, deadlineNs);",
        "    writeU64Le(out, 32, seq);",
        "    const bits: u64 = reinterpret<u64>((<f64>angleMrad) / 1000.0);",
        "    writeU64Le(out, 256, bits);",
        "    writeU64Le(out, 280, deadlineNs);",
        "    return 288;",
        "}",
        "export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null {",
        "    if (frame.length < 24) return null;",
        "    return new MujocoDriverResult(readU64Le(frame, 0), readU64Le(frame, 8), readU64Le(frame, 16));",
        "}",
    ]
    lines.append("")
    return lines


def emit_js_and_ts_domain(contract: dict) -> tuple[list[str], list[str]]:
    dctx = _domain_ctx(contract)
    mjs = [
        f"export const DOMAIN_DOF = {dctx['dof']};",
        f"export const DOMAIN_CONTROL_HZ = {dctx['hz']};",
        "export const DomainEnums = Object.freeze({",
        *[f"    {e['name']}: {e['value']}," for e in dctx["enums"]],
        "});",
    ]
    dts = [
        "export const DOMAIN_DOF: number;",
        "export const DOMAIN_CONTROL_HZ: number;",
        "export const DomainEnums: Readonly<{",
        *[f"    {e['name']}: number;" for e in dctx["enums"]],
        "}>;",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        m = rec["magic"]
        m0, m1, m2, m3 = m & 0xff, (m >> 8) & 0xff, (m >> 16) & 0xff, (m >> 24) & 0xff
        mjs += [
            "",
            f"export class {rp} {{",
            "    constructor(init = {}) {",
            *[f"        this.{f['camel']} = init.{f['camel']} !== undefined ? init.{f['camel']} : {f['sample']};" for f in rec["fields"]],
            "    }",
            f"    static sample() {{ return new {rp}(); }}",
            "    validate() {",
            *[f"        if (!Number.isInteger(this.{f['camel']}) || this.{f['camel']} < {f['min']} || this.{f['camel']} > {f['max']}) return false;" for f in rec["fields"]],
            "        return true;",
            "    }",
            "    encode(out) {",
            "        if (!(out instanceof Uint8Array) || out.length < 24 || !this.validate()) return -1;",
            f"        out[0] = {m0}; out[1] = {m1}; out[2] = {m2}; out[3] = {m3};",
            *[
                f"        const v{i} = this.{f['camel']} | 0; "
                f"out[{4 + i * 4}] = v{i} & 0xff; out[{5 + i * 4}] = (v{i} >>> 8) & 0xff; "
                f"out[{6 + i * 4}] = (v{i} >>> 16) & 0xff; out[{7 + i * 4}] = (v{i} >>> 24) & 0xff;"
                for i, f in enumerate(rec["fields"])
            ],
            "        return 24;",
            "    }",
            "    static decode(data) {",
            "        if (!(data instanceof Uint8Array) || data.length !== 24) return null;",
            f"        if ((data[0] | (data[1] << 8) | (data[2] << 16) | (data[3] << 24)) !== {m}) return null;",
            *[
                f"        const v{i} = data[{4 + i * 4}] | (data[{5 + i * 4}] << 8) | (data[{6 + i * 4}] << 16) | (data[{7 + i * 4}] << 24);"
                f" if (v{i} < {f['min']} || v{i} > {f['max']}) return null;"
                for i, f in enumerate(rec["fields"])
            ],
            f"        const r = Object.create({rp}.prototype);",
            *[f"        r.{f['camel']} = v{i};" for i, f in enumerate(rec["fields"])],
            "        return r;",
            "    }",
            "}",
        ]
        init_sig = "; ".join(f"{f['camel']}?: number" for f in rec["fields"])
        dts += [
            f"export class {rp} {{",
            *[f"    {f['camel']}: number;" for f in rec["fields"]],
            f"    constructor(init?: {{ {init_sig} }});",
            f"    static sample(): {rp};",
            "    validate(): boolean;",
            "    encode(out: Uint8Array): number;",
            f"    static decode(data: Uint8Array): {rp} | null;",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        mjs += [
            "",
            f"export class {sp} {{",
            "    constructor(client) { this.client = client; this.nextSeq = 1n; }",
            "    getNextSeq() { return this.nextSeq; }",
            f"    {mc}(cmd, dst) {{",
            "        const wire = new Uint8Array(24);",
            "        if (!cmd || cmd.encode(wire) !== 24) return { status: 22, written: 0 };",
            "        const seq = this.nextSeq; this.nextSeq += 1n;",
            f"        return this.client.{send_fn}(seq, wire, dst);",
            "    }",
            "}",
        ]
        dts += [
            f"export class {sp} {{",
            "    client: RobotClient;",
            "    nextSeq: bigint;",
            "    constructor(client: RobotClient);",
            "    getNextSeq(): bigint;",
            f"    {mc}(cmd: {rp}, dst: Uint8Array): IoResult;",
            "}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    mjs += [
        "",
        f"export const MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']};",
        f"export const MUJOCO_RESULT_BYTES = {mjm['result_bytes']};",
        f"export const MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}n;",
        f"export const MUJOCO_NQ = {mjm['nq']};",
        f"export const MUJOCO_NV = {mjm['nv']};",
        f"export const MUJOCO_NU = {mjm['nu']};",
        f"export const MUJOCO_DIRECT_STEPS = {mjm['direct_steps']};",
        "const NATIVE_METHOD_CHUNKS = [",
        *[f"    {c_string_literal(ch)}," for ch in nm_chunks],
        "];",
        "const NATIVE_GROUP_CHUNKS = [",
        *[f"    {c_string_literal(ch)}," for ch in ng_chunks],
        "];",
        "const NATIVE_METHOD_SET = new Set();",
        "for (const chunk of NATIVE_METHOD_CHUNKS) for (const key of chunk.split(',')) if (key) NATIVE_METHOD_SET.add(key);",
        "export function hasNativeMethod(name) { return typeof name === 'string' && NATIVE_METHOD_SET.has(name); }",
        "export function hasNativeGroup(name) {",
        '    if (typeof name !== "string" || name.length === 0 || name.indexOf(",") >= 0) return false;',
        '    const needle = "," + name + ",";',
        "    for (let i = 0; i < NATIVE_GROUP_CHUNKS.length; i++) if (NATIVE_GROUP_CHUNKS[i].indexOf(needle) >= 0) return true;",
        "    return false;",
        "}",
        "const MUJOCO_SUBMIT_TEMPLATE_288 = new Uint8Array([",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    ", final_empty=True),
        "]);",
        "function writeU64Le(b, off, v) {",
        "    const big = BigInt(v);",
        "    for (let i = 0; i < 8; i++) b[off + i] = Number((big >> BigInt(i * 8)) & 0xffn);",
        "}",
        "function readU64Le(b, off) {",
        "    let r = 0n;",
        "    for (let i = 0; i < 8; i++) r |= BigInt(b[off + i] & 0xff) << BigInt(i * 8);",
        "    return r;",
        "}",
        "function _isU64(v) {",
        '    return (typeof v === "bigint" && v >= 0n && v <= 0xffffffffffffffffn) || (typeof v === "number" && Number.isSafeInteger(v) && v >= 0);',
        "}",
        "export function mujocoAdmitTargetMrad(angleMrad) {",
        "    return Number.isSafeInteger(angleMrad) && angleMrad >= -1000 && angleMrad <= 1000;",
        "}",
        "export function mujocoComputePdMilli(targetMrad, qposMrad, qvelMradS) {",
        "    if (!Number.isSafeInteger(targetMrad) || !Number.isSafeInteger(qposMrad) || !Number.isSafeInteger(qvelMradS)) return null;",
        "    const diff = BigInt(targetMrad) - BigInt(qposMrad);",
        "    const num = 2000n * diff - 100n * BigInt(qvelMradS);",
        "    const q = num / 1000n;",
        "    if (q > 1000n) return 1000;",
        "    if (q < -1000n) return -1000;",
        "    return Number(q);",
        "}",
        "export function mujocoEncodeDriverSubmit(seq, deadlineNs, angleMrad, out) {",
        "    if (!(out instanceof Uint8Array) || out.length < 288 || !_isU64(seq) || !_isU64(deadlineNs) || !mujocoAdmitTargetMrad(angleMrad)) return -1;",
        "    out.set(MUJOCO_SUBMIT_TEMPLATE_288, 0);",
        "    writeU64Le(out, 0, seq);",
        "    writeU64Le(out, 8, deadlineNs);",
        "    writeU64Le(out, 32, seq);",
        "    const dv = new DataView(out.buffer, out.byteOffset, out.byteLength);",
        "    dv.setFloat64(256, angleMrad / 1000.0, true);",
        "    writeU64Le(out, 280, deadlineNs);",
        "    return 288;",
        "}",
        "export function mujocoDecodeDriverResult(frame) {",
        "    if (!(frame instanceof Uint8Array) || frame.length < 24) return null;",
        "    return {",
        "        remoteStatus: readU64Le(frame, 0),",
        "        bodyLen: readU64Le(frame, 8),",
        "        echoedSeq: readU64Le(frame, 16),",
        "    };",
        "}",
    ]
    dts += [
        "export const MUJOCO_SUBMIT_BYTES: number;",
        "export const MUJOCO_RESULT_BYTES: number;",
        "export const MUJOCO_STATUS_OUT_OF_RANGE: bigint;",
        "export const MUJOCO_NQ: number;",
        "export const MUJOCO_NV: number;",
        "export const MUJOCO_NU: number;",
        "export const MUJOCO_DIRECT_STEPS: number;",
        "export function hasNativeMethod(name: string): boolean;",
        "export function hasNativeGroup(name: string): boolean;",
        "export function mujocoAdmitTargetMrad(angleMrad: number): boolean;",
        "export function mujocoComputePdMilli(targetMrad: number, qposMrad: number, qvelMradS: number): number | null;",
        "export function mujocoEncodeDriverSubmit(seq: bigint | number, deadlineNs: bigint | number, angleMrad: number, out: Uint8Array): number;",
        "export interface MujocoDriverResult { remoteStatus: bigint; bodyLen: bigint; echoedSeq: bigint; }",
        "export function mujocoDecodeDriverResult(frame: Uint8Array): MujocoDriverResult | null;",
    ]
    mjs.append("")
    dts.append("")
    return mjs, dts


def emit_python_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"DOMAIN_DOF = {dctx['dof']}",
        f"DOMAIN_CONTROL_HZ = {dctx['hz']}",
        "class DomainEnums:",
        *[f"    {e['name']} = {e['value']}" for e in dctx["enums"]],
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        args = ", ".join(f"{f['snake']}={f['sample']}" for f in rec["fields"])
        kw_init = ", ".join(f"{f['snake']}=v{i}" for i, f in enumerate(rec["fields"]))
        lines += [
            "",
            f"class {rp}:",
            f"    MAGIC = {rec['magic']}",
            "    WIRE_BYTES = 24",
            f"    def __init__(self, {args}):",
            *[f"        self.{f['snake']} = {f['snake']}" for f in rec["fields"]],
            "    @classmethod",
            "    def sample(cls): return cls()",
            "    def validate(self):",
            "        return (" + " and ".join(
                f"isinstance(self.{f['snake']}, int) and not isinstance(self.{f['snake']}, bool) and {f['min']} <= self.{f['snake']} <= {f['max']}"
                for f in rec["fields"]
            ) + ")",
            "    def encode(self, out=None):",
            "        if not self.validate(): return -1 if out is not None else None",
            "        raw = struct.pack('<6i', self.MAGIC, " + ", ".join(f"self.{f['snake']}" for f in rec["fields"]) + ")",
            "        if out is not None:",
            "            if len(out) < 24: return -1",
            "            out[:24] = raw; return 24",
            "        return raw",
            "    @classmethod",
            "    def decode(cls, data):",
            "        if isinstance(data, (bytes, bytearray, memoryview)): b = bytes(data)",
            "        elif isinstance(data, (list, tuple)) and len(data) == 24 and all(isinstance(x, int) and not isinstance(x, bool) and 0 <= x <= 255 for x in data): b = bytes(data)",
            "        else: return None",
            "        if len(b) != 24: return None",
            "        mg, " + ", ".join(f"v{i}" for i in range(5)) + " = struct.unpack('<6i', b)",
            "        if mg != cls.MAGIC: return None",
            f"        r = cls({kw_init})",
            "        return r if r.validate() else None",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            "",
            f"class {sp}:",
            "    def __init__(self, client): self.client = client; self.next_seq = 1",
            f"    def {ms}(self, cmd, *, capacity=256):",
            f"        if not isinstance(cmd, {rp}) or not 1 <= self.next_seq < (1 << 64): return (22, b'', 0)",
            "        wire = cmd.encode()",
            "        if wire is None: return (22, b'', 0)",
            "        seq = self.next_seq; self.next_seq += 1",
            f"        return self.client.{send_fn}(seq, wire, capacity=capacity)",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        "",
        f"MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']}",
        f"MUJOCO_RESULT_BYTES = {mjm['result_bytes']}",
        f"MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}",
        f"MUJOCO_NQ = {mjm['nq']}",
        f"MUJOCO_NV = {mjm['nv']}",
        f"MUJOCO_NU = {mjm['nu']}",
        f"MUJOCO_DIRECT_STEPS = {mjm['direct_steps']}",
        "_NATIVE_METHOD_CHUNKS = [",
        *[f"    {c_string_literal(ch)}," for ch in nm_chunks],
        "]",
        "_NATIVE_GROUP_CHUNKS = [",
        *[f"    {c_string_literal(ch)}," for ch in ng_chunks],
        "]",
        "_NATIVE_METHOD_SET = frozenset(k for ch in _NATIVE_METHOD_CHUNKS for k in ch.split(',') if k)",
        "def has_native_method(name):",
        "    return isinstance(name, str) and name in _NATIVE_METHOD_SET",
        "def has_native_group(name):",
        "    if not isinstance(name, str) or not name or ',' in name: return False",
        "    needle = ',' + name + ','",
        "    return any(needle in ch for ch in _NATIVE_GROUP_CHUNKS)",
        "_MUJOCO_SUBMIT_TEMPLATE_288 = bytes([",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    ", final_empty=True),
        "])",
        "def _wros_is_int(v): return isinstance(v, int) and not isinstance(v, bool)",
        "def _wros_is_u64(v): return isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xffffffffffffffff",
        "def mujoco_admit_target_mrad(angle_mrad):",
        "    return _wros_is_int(angle_mrad) and -1000 <= angle_mrad <= 1000",
        "def mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s):",
        "    if not (_wros_is_int(target_mrad) and _wros_is_int(qpos_mrad) and _wros_is_int(qvel_mrad_s)): return None",
        "    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s",
        "    q = (num // 1000) if num >= 0 else -((-num) // 1000)",
        "    if q > 1000: return 1000",
        "    if q < -1000: return -1000",
        "    return q",
        "def mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad, out=None):",
        "    if not (_wros_is_u64(seq) and _wros_is_u64(deadline_ns) and mujoco_admit_target_mrad(angle_mrad)):",
        "        return -1 if out is not None else None",
        "    buf = bytearray(_MUJOCO_SUBMIT_TEMPLATE_288)",
        "    struct.pack_into('<Q', buf, 0, seq)",
        "    struct.pack_into('<Q', buf, 8, deadline_ns)",
        "    struct.pack_into('<Q', buf, 32, seq)",
        "    struct.pack_into('<d', buf, 256, angle_mrad / 1000.0)",
        "    struct.pack_into('<Q', buf, 280, deadline_ns)",
        "    if out is not None:",
        "        if not isinstance(out, (bytearray, memoryview)) or len(out) < 288: return -1",
        "        try: out[:288] = buf",
        "        except TypeError: return -1",
        "        return 288",
        "    return bytes(buf)",
        "def mujoco_decode_driver_result(frame):",
        "    if isinstance(frame, (bytes, bytearray, memoryview)): b = frame",
        "    elif isinstance(frame, (list, tuple)) and len(frame) >= 24 and all(_wros_is_int(x) and 0 <= x <= 255 for x in frame[:24]): b = bytes(frame[:24])",
        "    else: return None",
        "    if len(b) < 24: return None",
        "    st, bl, sq = struct.unpack_from('<3Q', b, 0)",
        "    return {'remote_status': st, 'body_len': bl, 'echoed_seq': sq}",
    ]
    lines.append("")
    return lines


def _wat_keys(kind: str, entries: dict[str, int], *, mask: bool = False) -> list[str]:
    """Hash into small code buckets, then compare the original bytes.

    No data segment or additional memory is reserved in the calling module.
    All wide loads are unaligned and dominated by span and length checks.
    """
    names = list(entries)
    result = "i64" if mask else "i32"
    buckets = min(128, 1 << max(0, (len(names) // 12).bit_length()))
    parts = [[] for _ in range(buckets)]
    for name in names:
        value = _fnv1a64_signed(name)
        parts[value & (buckets-1)].append((value, name.encode("utf-8"), entries[name]))
    symbol = "has_native_" + kind
    export = "" if mask else f' (export "{symbol}")'
    prefix = "$lookup_" + kind + "_"
    lines = []
    for i, part in enumerate(parts):
        lines += [f'  (func {prefix}{i} (param $p i64) (param $len i64) (param $h i64) (result {result})']
        for value, key, payload in part:
            lines += [f"    (if (i32.and (i64.eq (local.get $h) (i64.const {value}))",
                      f"         (i64.eq (local.get $len) (i64.const {len(key)}))) (then"]
            tests = []
            pos = 0
            while pos < len(key):
                width = next(n for n in (8, 4, 2, 1) if n <= len(key) - pos)
                op = "load" if width == 8 else f"load{8*width}_u"
                word = int.from_bytes(key[pos:pos+width], "little")
                tests.append(f"(i64.eq (i64.{op} offset={pos} align=1 (local.get $p)) (i64.const {word}))")
                pos += width
            expr = tests[0]
            for test in tests[1:]:
                expr = f"(i32.and {expr} {test})"
            lines.append(f"      (if {expr} (then (return ({result}.const {payload}))))))")
        lines.append(f"    ({result}.const 0))")
    lines.extend([
        f'  (func ${symbol}{export} (param $p i64) (param $len i64) (result {result})',
        "    (local $h i64)",
        f"    (if (i64.gt_u (local.get $len) (i64.const {max(len(n.encode()) for n in names)})) (then (return ({result}.const 0))))",
        f"    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return ({result}.const 0))))",
        "    (local.set $h (call $wros_fnv1a64 (local.get $p) (local.get $len)))",
    ])
    lines.extend(f"    (block $b{i}" for i in reversed(range(buckets)))
    cases = " ".join(f"$b{i}" for i in range(buckets))
    lines.append(f"    (br_table {cases} (i32.and (i32.wrap_i64 (local.get $h)) (i32.const {buckets-1})))")
    for i in range(buckets):
        lines.append(f"    ) (return (call {prefix}{i} (local.get $p) (local.get $len) (local.get $h)))")
    lines.append("  )")
    return lines


def _wat_registry(kind: str, names: list[str]) -> list[str]:
    """Share repeated class and member names when the class set fits in an i64."""
    if kind == "method" and names and all(n.count("/") == 1 for n in names):
        pairs = [n.split("/") for n in names]
        classes = sorted({cls for cls, _ in pairs})
        if len(classes) <= 64:
            owners = {k: 1 << i for i, k in enumerate(classes)}
            members: dict[str, int] = {}
            for cls, member in pairs:
                members[member] = members.get(member, 0) | owners[cls]
            if 2 * (len(owners) + len(members)) < len(names):
                return [
                    *_wat_keys("owner", owners, mask=True),
                    *_wat_keys("member", members, mask=True),
                    '  (func $has_native_method (export "has_native_method") (param $p i64) (param $len i64) (result i32)',
                    "    (local $n i64) (local $mask i64)",
                    f"    (if (i64.gt_u (local.get $len) (i64.const {max(map(len,names))})) (then (return (i32.const 0))))",
                    "    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))",
                    "    (block $done (loop $scan",
                    "      (if (i64.ge_u (local.get $n) (local.get $len)) (then (return (i32.const 0))))",
                    "      (br_if $done (i32.eq (i32.load8_u (i64.add (local.get $p) (local.get $n))) (i32.const 47)))",
                    "      (local.set $n (i64.add (local.get $n) (i64.const 1))) (br $scan)))",
                    "    (local.set $mask (call $has_native_owner (local.get $p) (local.get $n)))",
                    "    (if (i64.eqz (local.get $mask)) (then (return (i32.const 0))))",
                    "    (local.set $n (i64.add (local.get $n) (i64.const 1)))",
                    "    (i64.ne (i64.const 0) (i64.and (local.get $mask) (call $has_native_member",
                    "      (i64.add (local.get $p) (local.get $n)) (i64.sub (local.get $len) (local.get $n))))))",
                ]
    return _wat_keys(kind, dict.fromkeys(names, 1))


def emit_wat_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    r0 = dctx["records"][0]
    lines = [
        f"  ;; Vendor Domain SDK: {dctx['vendor_sdk']} ({dctx['dof']} DOF @ {dctx['hz']} Hz)",
        "  ;; Domain Records: " + ", ".join(r["name"] for r in dctx["records"]),
        "  ;; Domain Subsystems: " + ", ".join(s["class_name"] for s in dctx["subsystems"]),
        f'  (func (export "robot_domain_dof") (result i32) (i32.const {dctx["dof"]}))',
        f'  (func (export "robot_domain_control_hz") (result i32) (i32.const {dctx["hz"]}))',
        f'  (func (export "domain_primary_magic") (result i32) (i32.const {r0["magic"]}))',
        # This self-contained module owns a single memory64. Validate each span
        # before touching the request scratch space, including at 64-bit wrap.
        '  (func $domain_span (param $ptr i64) (param $n i64) (result i32)',
        '    (local $end i64)',
        '    (local.set $end (i64.shl (memory.size) (i64.const 16)))',
        '    (i32.and (i64.le_u (local.get $ptr) (local.get $end))',
        '      (i64.le_u (local.get $n) (i64.sub (local.get $end) (local.get $ptr)))))',
        '  (func (export "domain_validate_frame24") (param $p i64) (param $len i64) (param $magic i32) (result i32)',
        "    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))",
        "    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))",
        "    (if (i32.ne (i32.load (local.get $p)) (local.get $magic)) (then (return (i32.const 0))))",
        "    (i32.const 1))",
    ]
    for rec in dctx["records"]:
        rs = rec["snake"]
        lines += [
            f'  (func $domain_{rs}_validate (export "domain_{rs}_validate") (param $p i64) (param $len i64) (result i32)',
            "    (local $v i32)",
            "    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))",
            "    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))",
            f"    (if (i32.ne (i32.load (local.get $p)) (i32.const {rec['magic']})) (then (return (i32.const 0))))",
        ]
        for i, f in enumerate(rec["fields"]):
            lines += [
                f"    (local.set $v (i32.load offset={4 + i * 4} (local.get $p)))",
                f"    (if (i32.lt_s (local.get $v) (i32.const {f['min']})) (then (return (i32.const 0))))",
                f"    (if (i32.gt_s (local.get $v) (i32.const {f['max']})) (then (return (i32.const 0))))",
            ]
        lines.append("    (i32.const 1))")
    for sub in dctx["subsystems"]:
        method = f"domain_{sub['snake']}_{sub['method_snake']}"
        route = "feedback" if sub["route_kind"] == "feedback" else "command"
        lines += [
            f'  (func ${method} (export "{method}") (param $c i64) (param $mem i32) (param $seq i64)',
            '    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)',
            '    (if (local.get $mem) (then (return (i32.const 22))))',
            f"    (if (i32.eqz (call $domain_{sub['record_snake']}_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))",
            '    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))',
            '    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))',
            '    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))',
            '    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))',
            '    (i64.store (local.get $req) (local.get $seq))',
            f'    (call $ext_{route}_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)',
            '      (local.get $dst) (local.get $cap) (local.get $wr)))',
        ]
    mjm = _mjc_meta(dctx)
    tmpl_bytes = bytes(mjm["tmpl"])
    words36 = [int.from_bytes(tmpl_bytes[i * 8 : (i + 1) * 8], "little", signed=True) for i in range(36)]
    lines += [
        f'  (func $mujoco_submit_bytes (export "mujoco_submit_bytes") (result i32) (i32.const {mjm["submit_bytes"]}))',
        f'  (func $mujoco_result_bytes (export "mujoco_result_bytes") (result i32) (i32.const {mjm["result_bytes"]}))',
        f'  (func $mujoco_status_out_of_range (export "mujoco_status_out_of_range") (result i64) (i64.const {mjm["reject_status"]}))',
        f'  (func $mujoco_nq (export "mujoco_nq") (result i32) (i32.const {mjm["nq"]}))',
        f'  (func $mujoco_nv (export "mujoco_nv") (result i32) (i32.const {mjm["nv"]}))',
        f'  (func $mujoco_nu (export "mujoco_nu") (result i32) (i32.const {mjm["nu"]}))',
        f'  (func $mujoco_direct_steps (export "mujoco_direct_steps") (result i32) (i32.const {mjm["direct_steps"]}))',
        f'  (func $mujoco_native_method_count (export "mujoco_native_method_count") (result i32) (i32.const {mjm["nm_cnt"]}))',
        f'  (func $mujoco_native_group_count (export "mujoco_native_group_count") (result i32) (i32.const {mjm["ng_cnt"]}))',
        '  (func $has_first_native_method (export "has_first_native_method") (result i32) (i32.const 1))',
        '  (func $wros_fnv1a64 (param $p i64) (param $len i64) (result i64)',
        "    (local $h i64) (local $i i64)",
        "    (local.set $h (i64.const -3750763034362895579))",
        "    (local.set $i (i64.const 0))",
        "    (block $brk",
        "      (loop $lp",
        "        (br_if $brk (i64.ge_u (local.get $i) (local.get $len)))",
        "        (local.set $h (i64.mul (i64.xor (local.get $h) (i64.load8_u (i64.add (local.get $p) (local.get $i)))) (i64.const 1099511628211)))",
        "        (local.set $i (i64.add (local.get $i) (i64.const 1)))",
        "        (br $lp)",
        "      )",
        "    )",
        "    (local.get $h))",
        *_wat_registry("method", dctx["native_methods"]),
        *_wat_registry("group", dctx["native_groups"]),
        '  (func $mujoco_admit_target_mrad (export "mujoco_admit_target_mrad") (param $angle_mrad i32) (result i32)',
        "    (if (i32.lt_s (local.get $angle_mrad) (i32.const -1000)) (then (return (i32.const 0))))",
        "    (if (i32.gt_s (local.get $angle_mrad) (i32.const 1000)) (then (return (i32.const 0))))",
        "    (i32.const 1))",
        '  (func $mujoco_compute_pd_milli (export "mujoco_compute_pd_milli") (param $target_mrad i32) (param $qpos_mrad i32) (param $qvel_mrad_s i32) (result i32)',
        "    (local $diff i64) (local $num i64) (local $q i64)",
        "    (local.set $diff (i64.sub (i64.extend_i32_s (local.get $target_mrad)) (i64.extend_i32_s (local.get $qpos_mrad))))",
        "    (local.set $num (i64.sub (i64.mul (i64.const 2000) (local.get $diff)) (i64.mul (i64.const 100) (i64.extend_i32_s (local.get $qvel_mrad_s)))))",
        "    (local.set $q (i64.div_s (local.get $num) (i64.const 1000)))",
        "    (if (i64.gt_s (local.get $q) (i64.const 1000)) (then (return (i32.const 1000))))",
        "    (if (i64.lt_s (local.get $q) (i64.const -1000)) (then (return (i32.const -1000))))",
        "    (i32.wrap_i64 (local.get $q)))",
        '  (func $mujoco_encode_driver_submit (export "mujoco_encode_driver_submit") (param $seq i64) (param $deadline_ns i64) (param $angle_mrad i32) (param $out i64) (param $cap i64) (result i64)',
        "    (if (i64.lt_u (local.get $cap) (i64.const 288)) (then (return (i64.const 0))))",
        "    (if (i32.eqz (call $mujoco_admit_target_mrad (local.get $angle_mrad))) (then (return (i64.const 0))))",
        *[f"    (i64.store offset={i * 8} (local.get $out) (i64.const {w}))" for i, w in enumerate(words36)],
        "    (i64.store offset=0 (local.get $out) (local.get $seq))",
        "    (i64.store offset=8 (local.get $out) (local.get $deadline_ns))",
        "    (i64.store offset=32 (local.get $out) (local.get $seq))",
        "    (f64.store offset=256 (local.get $out) (f64.div (f64.convert_i32_s (local.get $angle_mrad)) (f64.const 1000.0)))",
        "    (i64.store offset=280 (local.get $out) (local.get $deadline_ns))",
        "    (i64.const 288))",
        '  (func $mujoco_decode_driver_result (export "mujoco_decode_driver_result") (param $frame i64) (param $len i64) (param $status_out i64) (param $body_len_out i64) (param $seq_out i64) (result i32)',
        "    (if (i64.lt_u (local.get $len) (i64.const 24)) (then (return (i32.const 0))))",
        "    (i64.store (local.get $status_out) (i64.load offset=0 (local.get $frame)))",
        "    (i64.store (local.get $body_len_out) (i64.load offset=8 (local.get $frame)))",
        "    (i64.store (local.get $seq_out) (i64.load offset=16 (local.get $frame)))",
        "    (i32.const 1))",
    ]
    return lines


# ---------------------------------------------------------------------------
# 7 Scripting Languages: Lua, Common Lisp, Perl, PHP, GNU R, mruby, Tcl
# ---------------------------------------------------------------------------

def emit_lua_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"M.DOMAIN_DOF = {dctx['dof']}",
        f"M.DOMAIN_CONTROL_HZ = {dctx['hz']}",
        "M.DOMAIN_ENUMS = {",
        *[f"    {e['name']} = {e['value']}," for e in dctx["enums"]],
        "}",
        "local function read_i32_le(b, off)",
        "    local u = (b[off] or 0) + ((b[off + 1] or 0) * 256) + ((b[off + 2] or 0) * 65536) + ((b[off + 3] or 0) * 16777216)",
        "    if u >= 2147483648 then return u - 4294967296 end",
        "    return u",
        "end",
        "local function push_i32_le(out, v)",
        "    local u = v < 0 and (v + 4294967296) or v",
        "    for i = 0, 3 do out[#out + 1] = math.floor(u / (256 ^ i)) % 256 end",
        "end",
        "local function is_finite_int(v)",
        "    return type(v) == 'number' and v == v and v ~= math.huge and v ~= -math.huge and math.floor(v) == v",
        "end",
        "local function is_int_in(v, lo, hi)",
        "    return is_finite_int(v) and v >= lo and v <= hi",
        "end",
        "local function is_u64_num(v)",
        "    return is_finite_int(v) and v >= 0 and ((math.type and math.type(v) == 'integer') or v <= 9007199254740991)",
        "end",
        "local function is_bytes_min(b, n)",
        "    if type(b) ~= 'table' or #b < n then return false end",
        "    for i = 1, n do if not is_int_in(b[i], 0, 255) then return false end end",
        "    return true",
        "end",
        "local function is_bytes24(b)",
        "    return type(b) == 'table' and #b == 24 and is_bytes_min(b, 24)",
        "end",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        rs = rec["snake"]
        lines += [
            f"function M.{rs}_sample()",
            "    return { " + ", ".join(f"{f['snake']} = {f['sample']}" for f in rec["fields"]) + " }",
            "end",
            f"function M.{rs}_validate(r)",
            "    if type(r) ~= 'table' then return false end",
            *[f"    if not is_int_in(r.{f['snake']}, {f['min']}, {f['max']}) then return false end" for f in rec["fields"]],
            "    return true",
            "end",
            f"function M.{rs}_encode(r)",
            f"    if not M.{rs}_validate(r) then return nil end",
            "    local out = {}",
            f"    push_i32_le(out, {rec['magic']})",
            *[f"    push_i32_le(out, r.{f['snake']})" for f in rec["fields"]],
            "    return out",
            "end",
            f"function M.{rs}_decode(b)",
            f"    if not is_bytes24(b) or read_i32_le(b, 1) ~= {rec['magic']} then return nil end",
            "    local r = { " + ", ".join(f"{f['snake']} = read_i32_le(b, {5 + i * 4})" for i, f in enumerate(rec["fields"])) + " }",
            f"    if M.{rs}_validate(r) then return r end",
            "    return nil",
            "end",
            f"M.{rp} = {{ sample = M.{rs}_sample, validate = M.{rs}_validate, encode = M.{rs}_encode, decode = M.{rs}_decode }}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rs = sub["record_snake"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            f"function M.new_{sub['snake']}(client)",
            "    local s = { client = client, next_seq = 1 }",
            f"    function s:{ms}(cmd)",
            f"        local wire = M.{rs}_encode(cmd)",
            "        if not wire then return 22, {} end",
            "        local seq = self.next_seq; self.next_seq = seq + 1",
            f"        return self.client:{send_fn}(seq, wire)",
            "    end",
            "    return s",
            "end",
            f"M.{sp} = M.new_{sub['snake']}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        f"M.MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']}",
        f"M.MUJOCO_RESULT_BYTES = {mjm['result_bytes']}",
        f"M.MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}",
        f"M.MUJOCO_NQ = {mjm['nq']}",
        f"M.MUJOCO_NV = {mjm['nv']}",
        f"M.MUJOCO_NU = {mjm['nu']}",
        f"M.MUJOCO_DIRECT_STEPS = {mjm['direct_steps']}",
        "local _NATIVE_METHOD_CHUNKS = {",
        *[f"    {_sq_literal(ch)}," for ch in nm_chunks],
        "}",
        "local _NATIVE_GROUP_CHUNKS = {",
        *[f"    {_sq_literal(ch)}," for ch in ng_chunks],
        "}",
        "local _NATIVE_METHOD_SET = {}",
        "for _, chunk in ipairs(_NATIVE_METHOD_CHUNKS) do",
        "    for k in string.gmatch(chunk, '[^,]+') do _NATIVE_METHOD_SET[k] = true end",
        "end",
        "function M.has_native_method(name)",
        "    return type(name) == 'string' and _NATIVE_METHOD_SET[name] == true",
        "end",
        "function M.has_native_group(name)",
        "    if type(name) ~= 'string' or #name == 0 or string.find(name, ',', 1, true) ~= nil then return false end",
        "    local needle = ',' .. name .. ','",
        "    for i = 1, #_NATIVE_GROUP_CHUNKS do",
        "        if string.find(_NATIVE_GROUP_CHUNKS[i], needle, 1, true) ~= nil then return true end",
        "    end",
        "    return false",
        "end",
        "local _MUJOCO_SUBMIT_TEMPLATE_288 = {",
        *_tmpl_rows(mjm["tmpl"], str, per_line=16, indent="    ", final_empty=True),
        "}",
        "local function wros_write_u64_le_1(out, off1, v)",
        "    local cur = v",
        "    for i = 0, 7 do",
        "        local b = cur % 256",
        "        out[off1 + i] = b",
        "        cur = math.floor((cur - b) / 256)",
        "    end",
        "end",
        "local function wros_read_u64_le_1(b, off1)",
        "    local r = 0",
        "    local p = 1",
        "    for i = 0, 7 do",
        "        r = r + (b[off1 + i] or 0) * p",
        "        p = p * 256",
        "    end",
        "    return r",
        "end",
        "local function wros_mrad_f64_le_bytes(angle_mrad)",
        "    if angle_mrad == 0 then return {0, 0, 0, 0, 0, 0, 0, 0} end",
        "    local sign = angle_mrad < 0 and 1 or 0",
        "    local n = angle_mrad < 0 and -angle_mrad or angle_mrad",
        "    local d = 1000",
        "    local e = 0",
        "    while n >= d * 2 do d = d * 2; e = e + 1 end",
        "    while n < d do n = n * 2; e = e - 1 end",
        "    n = n - d",
        "    local hi20 = 0",
        "    for _i = 1, 20 do n = n * 2; hi20 = hi20 * 2; if n >= d then hi20 = hi20 + 1; n = n - d end end",
        "    local mid16 = 0",
        "    for _i = 1, 16 do n = n * 2; mid16 = mid16 * 2; if n >= d then mid16 = mid16 + 1; n = n - d end end",
        "    local lo16 = 0",
        "    for _i = 1, 16 do n = n * 2; lo16 = lo16 * 2; if n >= d then lo16 = lo16 + 1; n = n - d end end",
        "    if n * 2 > d or (n * 2 == d and (lo16 % 2) == 1) then",
        "        lo16 = lo16 + 1",
        "        if lo16 == 65536 then",
        "            lo16 = 0; mid16 = mid16 + 1",
        "            if mid16 == 65536 then mid16 = 0; hi20 = hi20 + 1; if hi20 == 1048576 then hi20 = 0; e = e + 1 end end",
        "        end",
        "    end",
        "    local hi20_hi4 = math.floor(hi20 / 65536)",
        "    local b45 = hi20 % 65536",
        "    local b67 = (sign * 2048 + (e + 1023)) * 16 + hi20_hi4",
        "    return { lo16 % 256, math.floor(lo16 / 256) % 256, mid16 % 256, math.floor(mid16 / 256) % 256, b45 % 256, math.floor(b45 / 256) % 256, b67 % 256, math.floor(b67 / 256) % 256 }",
        "end",
        "function M.mujoco_admit_target_mrad(angle_mrad)",
        "    return is_int_in(angle_mrad, -1000, 1000)",
        "end",
        "function M.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)",
        "    if not (is_finite_int(target_mrad) and is_finite_int(qpos_mrad) and is_finite_int(qvel_mrad_s)) then return nil end",
        "    local num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s",
        "    local mag = math.floor((num < 0 and -num or num) / 1000)",
        "    local q = num < 0 and (mag == 0 and 0 or -mag) or mag",
        "    if q > 1000 then return 1000 end",
        "    if q < -1000 then return -1000 end",
        "    return q",
        "end",
        "function M.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)",
        "    if not (is_u64_num(seq) and is_u64_num(deadline_ns) and M.mujoco_admit_target_mrad(angle_mrad)) then return nil end",
        "    local out = {}",
        "    for i = 1, 288 do out[i] = _MUJOCO_SUBMIT_TEMPLATE_288[i] end",
        "    wros_write_u64_le_1(out, 1, seq)",
        "    wros_write_u64_le_1(out, 9, deadline_ns)",
        "    wros_write_u64_le_1(out, 33, seq)",
        "    local fb = wros_mrad_f64_le_bytes(angle_mrad)",
        "    for i = 1, 8 do out[256 + i] = fb[i] end",
        "    wros_write_u64_le_1(out, 281, deadline_ns)",
        "    return out",
        "end",
        "function M.mujoco_decode_driver_result(frame)",
        "    if not is_bytes_min(frame, 24) then return nil end",
        "    return { remote_status = wros_read_u64_le_1(frame, 1), body_len = wros_read_u64_le_1(frame, 9), echoed_seq = wros_read_u64_le_1(frame, 17) }",
        "end",
    ]
    return lines


def emit_cl_domain(contract: dict) -> tuple[list[str], list[str]]:
    dctx = _domain_ctx(contract)
    exports = [
        "           :*domain-dof* :*domain-control-hz*",
        *[f"           :*{e['lisp']}*" for e in dctx["enums"]],
    ]
    for rec in dctx["records"]:
        rl = rec["lisp"]
        exports.append(f"           :{rl} :make-{rl} :{rl}-validate :{rl}-encode :{rl}-decode")
    for sub in dctx["subsystems"]:
        sl = sub["lisp"]
        ml = sub["method_lisp"]
        exports.append(f"           :make-{sl} :{sl}-{ml}")
    exports += [
        "           :*mujoco-submit-bytes* :*mujoco-result-bytes* :*mujoco-status-out-of-range*",
        "           :*mujoco-nq* :*mujoco-nv* :*mujoco-nu* :*mujoco-direct-steps*",
        "           :has-native-method :has-native-group",
        "           :mujoco-admit-target-mrad :mujoco-compute-pd-milli",
        "           :mujoco-encode-driver-submit :mujoco-decode-driver-result",
    ]
    body = [
        f"(defparameter *domain-dof* {dctx['dof']})",
        f"(defparameter *domain-control-hz* {dctx['hz']})",
        *[f"(defparameter *{e['lisp']}* {e['value']})" for e in dctx["enums"]],
        "(defun wros-read-i32-le (b off)",
        "  (let ((u (logior (elt b off) (ash (elt b (+ off 1)) 8) (ash (elt b (+ off 2)) 16) (ash (elt b (+ off 3)) 24))))",
        "    (if (>= u #x80000000) (- u #x100000000) u)))",
        "(defun wros-write-i32-le (b off v)",
        "  (let ((u (logand v #xffffffff)))",
        "    (dotimes (i 4) (setf (aref b (+ off i)) (logand (ash u (* -8 i)) #xff)))))",
        "(defun wros-bytes-p (b minlen)",
        "  (and (or (vectorp b) (listp b))",
        "       (>= (length b) minlen)",
        "       (loop for i from 0 below minlen always (let ((x (elt b i))) (and (integerp x) (<= 0 x 255))))))",
    ]
    for rec in dctx["records"]:
        rl = rec["lisp"]
        fdefs = " ".join(f"({f['lisp']} {f['sample']})" for f in rec["fields"])
        body += [
            f";; Record {rec['name']}: {rec['summary']}",
            f"(defstruct {rl} {fdefs})",
            f"(defun {rl}-validate (r)",
            f"  (and ({rl}-p r) " + " ".join(
                f"(let ((v ({rl}-{f['lisp']} r))) (and (integerp v) (<= {f['min']} v {f['max']})))"
                for f in rec["fields"]
            ) + "))",
            f"(defun {rl}-encode (r)",
            f"  (when ({rl}-validate r)",
            "    (let ((out (make-array 24 :initial-element 0)))",
            f"      (wros-write-i32-le out 0 {rec['magic']})",
            *[f"      (wros-write-i32-le out {4 + i * 4} ({rl}-{f['lisp']} r))" for i, f in enumerate(rec["fields"])],
            "      out)))",
            f"(defun {rl}-decode (b)",
            f"  (when (and (wros-bytes-p b 24) (= (length b) 24) (= (wros-read-i32-le b 0) {rec['magic']}))",
            f"    (let ((r (make-{rl} " + " ".join(f":{f['lisp']} (wros-read-i32-le b {4 + i * 4})" for i, f in enumerate(rec["fields"])) + ")))",
            f"      (when ({rl}-validate r) r))))",
        ]
    for sub in dctx["subsystems"]:
        sl = sub["lisp"]
        ml = sub["method_lisp"]
        rl = sub["record_name"]
        r_lisp = _rec_map(dctx)[rl]["lisp"]
        send_fn = "robot-submit-feedback-seq" if sub["route_kind"] == "feedback" else "robot-submit-command-seq"
        body += [
            f";; Subsystem {sub['class_name']}: {sub['upstream_api']}",
            f"(defstruct {sl} client (next-seq 1))",
            f"(defun {sl}-{ml} (s cmd)",
            f"  (let ((wire ({r_lisp}-encode cmd)))",
            "    (if (null wire) (values 22 #())",
            f"        (let ((seq ({sl}-next-seq s))) (incf ({sl}-next-seq s)) ({send_fn} ({sl}-client s) seq wire)))))",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    tmpl_elems = " ".join(str(b) for b in mjm["tmpl"])
    body += [
        f"(defparameter *mujoco-submit-bytes* {mjm['submit_bytes']})",
        f"(defparameter *mujoco-result-bytes* {mjm['result_bytes']})",
        f"(defparameter *mujoco-status-out-of-range* {mjm['reject_status']})",
        f"(defparameter *mujoco-nq* {mjm['nq']})",
        f"(defparameter *mujoco-nv* {mjm['nv']})",
        f"(defparameter *mujoco-nu* {mjm['nu']})",
        f"(defparameter *mujoco-direct-steps* {mjm['direct_steps']})",
        "(defparameter *native-method-chunks*",
        "  (list",
        *[f"    {c_string_literal(ch)}" for ch in nm_chunks],
        "  ))",
        "(defparameter *native-group-chunks*",
        "  (list",
        *[f"    {c_string_literal(ch)}" for ch in ng_chunks],
        "  ))",
        "(defun has-native-method (name)",
        "  (and (stringp name) (> (length name) 0) (not (find #\\, name))",
        '       (let ((needle (concatenate \'string "," name ",")))',
        "         (not (null (some (lambda (ch) (search needle ch)) *native-method-chunks*))))))",
        "(defun has-native-group (name)",
        "  (and (stringp name) (> (length name) 0) (not (find #\\, name))",
        '       (let ((needle (concatenate \'string "," name ",")))',
        "         (not (null (some (lambda (ch) (search needle ch)) *native-group-chunks*))))))",
        f"(defparameter *mujoco-submit-template-288* #({tmpl_elems}))",
        "(defun wros-write-u64-le (b off v)",
        "  (let ((cur v))",
        "    (dotimes (i 8) (setf (aref b (+ off i)) (logand cur #xff)) (setf cur (ash cur -8)))))",
        "(defun wros-read-u64-le (b off)",
        "  (let ((r 0))",
        "    (dotimes (i 8 r) (setf r (logior r (ash (elt b (+ off i)) (* 8 i)))))))",
        "(defun wros-mrad-f64-le-bytes (angle-mrad)",
        "  (if (= angle-mrad 0) #(0 0 0 0 0 0 0 0)",
        "      (let* ((sign (if (< angle-mrad 0) 1 0))",
        "             (n (abs angle-mrad))",
        "             (d 1000) (e 0))",
        "        (loop while (>= n (* d 2)) do (setf d (* d 2) e (1+ e)))",
        "        (loop while (< n d) do (setf n (* n 2) e (1- e)))",
        "        (setf n (- n d))",
        "        (let ((hi20 0) (mid16 0) (lo16 0))",
        "          (dotimes (_i 20) (setf n (* n 2) hi20 (* hi20 2)) (when (>= n d) (setf hi20 (1+ hi20) n (- n d))))",
        "          (dotimes (_i 16) (setf n (* n 2) mid16 (* mid16 2)) (when (>= n d) (setf mid16 (1+ mid16) n (- n d))))",
        "          (dotimes (_i 16) (setf n (* n 2) lo16 (* lo16 2)) (when (>= n d) (setf lo16 (1+ lo16) n (- n d))))",
        "          (when (or (> (* n 2) d) (and (= (* n 2) d) (oddp lo16)))",
        "            (incf lo16)",
        "            (when (= lo16 65536)",
        "              (setf lo16 0) (incf mid16)",
        "              (when (= mid16 65536) (setf mid16 0) (incf hi20) (when (= hi20 1048576) (setf hi20 0) (incf e)))))",
        "          (let ((b45 (logand hi20 65535))",
        "                (b67 (+ (* (+ (* sign 2048) (+ e 1023)) 16) (ash hi20 -16))))",
        "            (vector (logand lo16 255) (logand (ash lo16 -8) 255)",
        "                    (logand mid16 255) (logand (ash mid16 -8) 255)",
        "                    (logand b45 255) (logand (ash b45 -8) 255)",
        "                    (logand b67 255) (logand (ash b67 -8) 255)))))))",
        "(defun mujoco-admit-target-mrad (angle-mrad) (and (integerp angle-mrad) (>= angle-mrad -1000) (<= angle-mrad 1000)))",
        "(defun mujoco-compute-pd-milli (target-mrad qpos-mrad qvel-mrad-s)",
        "  (when (and (integerp target-mrad) (integerp qpos-mrad) (integerp qvel-mrad-s))",
        "    (let* ((diff (- target-mrad qpos-mrad))",
        "           (num (- (* 2000 diff) (* 100 qvel-mrad-s)))",
        "           (q (truncate num 1000)))",
        "      (max -1000 (min 1000 q)))))",
        "(defun mujoco-encode-driver-submit (seq deadline-ns angle-mrad)",
        "  (when (and (integerp seq) (<= 0 seq #xffffffffffffffff) (integerp deadline-ns) (<= 0 deadline-ns #xffffffffffffffff) (mujoco-admit-target-mrad angle-mrad))",
        "    (let ((out (make-array 288 :initial-element 0))",
        "          (fb (wros-mrad-f64-le-bytes angle-mrad)))",
        "      (dotimes (i 288) (setf (aref out i) (aref *mujoco-submit-template-288* i)))",
        "      (wros-write-u64-le out 0 seq)",
        "      (wros-write-u64-le out 8 deadline-ns)",
        "      (wros-write-u64-le out 32 seq)",
        "      (dotimes (i 8) (setf (aref out (+ 256 i)) (aref fb i)))",
        "      (wros-write-u64-le out 280 deadline-ns)",
        "      out)))",
        "(defun mujoco-decode-driver-result (frame)",
        "  (when (wros-bytes-p frame 24)",
        "    (list :remote-status (wros-read-u64-le frame 0)",
        "          :body-len (wros-read-u64-le frame 8)",
        "          :echoed-seq (wros-read-u64-le frame 16))))",
    ]
    return exports, body


def emit_perl_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"our $DOMAIN_DOF = {dctx['dof']};",
        f"our $DOMAIN_CONTROL_HZ = {dctx['hz']};",
        *[f"our ${e['name']} = {e['value']};" for e in dctx["enums"]],
        "sub _wros_i32_le_bytes { my ($v) = @_; my $u = ($v < 0) ? ($v + 4294967296) : $v; return ($u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff); }",
        "sub _wros_read_i32_le { my ($b, $o) = @_; my $u = $b->[$o] + $b->[$o+1]*256 + $b->[$o+2]*65536 + $b->[$o+3]*16777216; return ($u >= 2147483648) ? ($u - 4294967296) : $u; }",
        "sub _wros_is_int_in { my ($v, $lo, $hi) = @_; return defined($v) && !ref($v) && $v =~ /\\A-?(?:0|[1-9][0-9]*)\\z/ && $v >= $lo && $v <= $hi; }",
        "sub _wros_is_bytes24 { my ($b) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) == 24; for my $x (@$b) { return 0 unless defined($x) && !ref($x) && $x =~ /\\A(?:0|[1-9][0-9]*)\\z/ && $x <= 255; } return 1; }",
    ]
    for rec in dctx["records"]:
        rs = rec["snake"]
        rp = rec["name"]
        lines += [
            f"sub {rs}_sample {{ return {{ " + ", ".join(f"{f['snake']} => {f['sample']}" for f in rec["fields"]) + " }; }",
            f"sub {rs}_validate {{ my ($r) = @_; return 0 unless ref($r) eq 'HASH'; " + " ".join(f"return 0 unless _wros_is_int_in($r->{{{f['snake']}}}, {f['min']}, {f['max']});" for f in rec["fields"]) + " return 1; }",
            f"sub {rs}_encode {{ my ($r) = @_; return undef unless {rs}_validate($r); return [_wros_i32_le_bytes({rec['magic']}), " + ", ".join(f"_wros_i32_le_bytes($r->{{{f['snake']}}})" for f in rec["fields"]) + "]; }",
            f"sub {rs}_decode {{ my ($b) = @_; return undef unless _wros_is_bytes24($b) && _wros_read_i32_le($b, 0) == {rec['magic']}; my $r = {{ " + ", ".join(f"{f['snake']} => _wros_read_i32_le($b, {4 + i * 4})" for i, f in enumerate(rec["fields"])) + f" }}; return {rs}_validate($r) ? $r : undef; }}",
            f"sub {rp} {{ return {rs}_sample(); }}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        ss = sub["snake"]
        rs = rmap[sub["record_name"]]["snake"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            f"sub new_{ss} {{ my ($cls, $client) = @_; return bless {{ client => $client, next_seq => 1 }}, 'UwRosV2::PlatformRobot::{sp}'; }}",
            f"package UwRosV2::PlatformRobot::{sp};",
            f"sub {ms} {{ my ($self, $cmd) = @_; my $w = UwRosV2::PlatformRobot::{rs}_encode($cmd); return [22, []] unless defined($w); my $seq = $self->{{next_seq}}++; return $self->{{client}}->{send_fn}($seq, $w); }}",
            "package UwRosV2::PlatformRobot;",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        f"our $MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']};",
        f"our $MUJOCO_RESULT_BYTES = {mjm['result_bytes']};",
        f"our $MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']};",
        f"our $MUJOCO_NQ = {mjm['nq']};",
        f"our $MUJOCO_NV = {mjm['nv']};",
        f"our $MUJOCO_NU = {mjm['nu']};",
        f"our $MUJOCO_DIRECT_STEPS = {mjm['direct_steps']};",
        "my @_NATIVE_METHOD_CHUNKS = (",
        *[f"    {_sq_literal(ch)}," for ch in nm_chunks],
        ");",
        "my @_NATIVE_GROUP_CHUNKS = (",
        *[f"    {_sq_literal(ch)}," for ch in ng_chunks],
        ");",
        "my %_NATIVE_METHOD_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_METHOD_CHUNKS;",
        "my %_NATIVE_GROUP_SET = map { $_ => 1 } grep { $_ ne '' } map { split /,/, $_ } @_NATIVE_GROUP_CHUNKS;",
        "sub has_native_method { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_METHOD_SET{$name}) ? 1 : 0; }",
        "sub has_native_group { my ($name) = @_; return defined($name) && !ref($name) && exists($_NATIVE_GROUP_SET{$name}) ? 1 : 0; }",
        "my @_MUJOCO_SUBMIT_TEMPLATE_288 = (",
        *_tmpl_rows(mjm["tmpl"], str, per_line=16, indent="    ", final_empty=True),
        ");",
        "sub _wros_write_u64_le { my ($out, $off, $v) = @_; my @l = _wros_plat_u64_to_limbs($v); for my $i (0..3) { $out->[$off + $i * 2] = $l[$i] & 0xff; $out->[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; } }",
        "sub _wros_read_u64_le { my ($b, $off) = @_; my @l = map { ($b->[$off + $_ * 2] // 0) + ($b->[$off + $_ * 2 + 1] // 0) * 256 } (0..3); return _wros_plat_limbs_to_u64(@l); }",
        "sub _wros_mrad_f64_le_bytes {",
        "    my ($angle_mrad) = @_;",
        "    return (0, 0, 0, 0, 0, 0, 0, 0) if $angle_mrad == 0;",
        "    my $sign = ($angle_mrad < 0) ? 1 : 0;",
        "    my $n = ($angle_mrad < 0) ? -$angle_mrad : $angle_mrad;",
        "    my ($d, $e) = (1000, 0);",
        "    while ($n >= $d * 2) { $d *= 2; $e++; }",
        "    while ($n < $d) { $n *= 2; $e--; }",
        "    $n -= $d;",
        "    my ($hi20, $mid16, $lo16) = (0, 0, 0);",
        "    for (1..20) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }",
        "    for (1..16) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }",
        "    for (1..16) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }",
        "    if ($n * 2 > $d || ($n * 2 == $d && ($lo16 % 2) == 1)) {",
        "        $lo16++;",
        "        if ($lo16 == 65536) { $lo16 = 0; $mid16++; if ($mid16 == 65536) { $mid16 = 0; $hi20++; if ($hi20 == 1048576) { $hi20 = 0; $e++; } } }",
        "    }",
        "    my $hi20_hi4 = int($hi20 / 65536);",
        "    my $b45 = $hi20 - $hi20_hi4 * 65536;",
        "    my $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20_hi4;",
        "    return ($lo16 % 256, int($lo16 / 256) % 256, $mid16 % 256, int($mid16 / 256) % 256, $b45 % 256, int($b45 / 256) % 256, $b67 % 256, int($b67 / 256) % 256);",
        "}",
        "sub _wros_is_int { my ($v) = @_; return defined($v) && !ref($v) && $v =~ /\\A-?(?:0|[1-9][0-9]*)\\z/ ? 1 : 0; }",
        "sub _wros_is_u64 { my ($v) = @_; return 0 unless defined($v) && !ref($v) && $v =~ /\\A(?:0|[1-9][0-9]*)\\z/; my $s = \"$v\"; my $l = length($s); return ($l < 20 || ($l == 20 && $s le '18446744073709551615')) ? 1 : 0; }",
        "sub _wros_is_bytes_min { my ($b, $n) = @_; return 0 unless ref($b) eq 'ARRAY' && scalar(@$b) >= $n; for my $i (0..($n - 1)) { return 0 unless _wros_is_int_in($b->[$i], 0, 255); } return 1; }",
        "sub mujoco_admit_target_mrad { my ($a) = @_; return _wros_is_int_in($a, -1000, 1000); }",
        "sub mujoco_compute_pd_milli { my ($t, $qp, $qv) = @_; return undef unless _wros_is_int($t) && _wros_is_int($qp) && _wros_is_int($qv); my $num = 2000 * ($t - $qp) - 100 * $qv; my $mag = int((($num < 0) ? -$num : $num) / 1000); my $q = ($num < 0) ? -$mag : $mag; return ($q > 1000) ? 1000 : (($q < -1000) ? -1000 : $q); }",
        "sub mujoco_encode_driver_submit {",
        "    my ($seq, $deadline_ns, $angle_mrad) = @_;",
        "    return undef unless _wros_is_u64($seq) && _wros_is_u64($deadline_ns) && mujoco_admit_target_mrad($angle_mrad);",
        "    my @out = @_MUJOCO_SUBMIT_TEMPLATE_288;",
        "    _wros_write_u64_le(\\@out, 0, $seq);",
        "    _wros_write_u64_le(\\@out, 8, $deadline_ns);",
        "    _wros_write_u64_le(\\@out, 32, $seq);",
        "    my @fb = _wros_mrad_f64_le_bytes($angle_mrad);",
        "    for my $i (0..7) { $out[256 + $i] = $fb[$i]; }",
        "    _wros_write_u64_le(\\@out, 280, $deadline_ns);",
        "    return \\@out;",
        "}",
        "sub mujoco_decode_driver_result { my ($b) = @_; return undef unless _wros_is_bytes_min($b, 24); return { remote_status => _wros_read_u64_le($b, 0), body_len => _wros_read_u64_le($b, 8), echoed_seq => _wros_read_u64_le($b, 16) }; }",
    ]
    return lines


def emit_php_domain(contract: dict) -> tuple[list[str], list[str]]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    const_and_helpers = [
        f"    public const DOMAIN_DOF = {dctx['dof']};",
        f"    public const DOMAIN_CONTROL_HZ = {dctx['hz']};",
        *[f"    public const {e['name']} = {e['value']};" for e in dctx["enums"]],
        f"    public const MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']};",
        f"    public const MUJOCO_RESULT_BYTES = {mjm['result_bytes']};",
        f"    public const MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']};",
        f"    public const MUJOCO_NQ = {mjm['nq']};",
        f"    public const MUJOCO_NV = {mjm['nv']};",
        f"    public const MUJOCO_NU = {mjm['nu']};",
        f"    public const MUJOCO_DIRECT_STEPS = {mjm['direct_steps']};",
        "    public static function writeI32Le(int $v): array { $u = $v & 0xffffffff; return [$u & 0xff, ($u >> 8) & 0xff, ($u >> 16) & 0xff, ($u >> 24) & 0xff]; }",
        "    public static function readI32Le(array $b, int $o): int { $u = ($b[$o] & 0xff) | (($b[$o+1] & 0xff) << 8) | (($b[$o+2] & 0xff) << 16) | (($b[$o+3] & 0xff) << 24); return ($u >= 2147483648) ? ($u - 4294967296) : $u; }",
        "    private const NATIVE_METHOD_SET = [",
        *[f"        {c_string_literal(m)} => true," for m in dctx["native_methods"]],
        "    ];",
        "    private const NATIVE_GROUP_SET = [",
        *[f"        {c_string_literal(g)} => true," for g in dctx["native_groups"]],
        "    ];",
        "    public static function hasNativeMethod(string $name): bool {",
        "        return isset(self::NATIVE_METHOD_SET[$name]);",
        "    }",
        "    public static function hasNativeGroup(string $name): bool {",
        "        return isset(self::NATIVE_GROUP_SET[$name]);",
        "    }",
        "    private static function mujocoSubmitTemplate288(): array {",
        "        return [",
        *_tmpl_rows(mjm["tmpl"], str, per_line=16, indent="            ", final_empty=True),
        "        ];",
        "    }",
        "    private static function writeU64Le(array &$out, int $off, $v): void {",
        "        if (PHP_INT_SIZE >= 8 && is_int($v) && $v >= 0) {",
        "            $cur = $v;",
        "            for ($i = 0; $i < 8; $i++) { $out[$off + $i] = $cur & 0xff; $cur >>= 8; }",
        "            return;",
        "        }",
        "        $s = (string)$v; $l = [0, 0, 0, 0]; $pos = 0; $len = strlen($s);",
        "        while ($pos < $len) {",
        "            $chunk = ($pos === 0 && ($len % 9) !== 0) ? ($len % 9) : 9;",
        "            $mul = 10 ** $chunk; $carry = (int)substr($s, $pos, $chunk); $pos += $chunk;",
        "            for ($i = 0; $i < 4; $i++) { $acc = (float)$l[$i] * (float)$mul + (float)$carry; $q = floor($acc / 65536.0); $l[$i] = (int)($acc - $q * 65536.0); $carry = (int)$q; }",
        "        }",
        "        for ($i = 0; $i < 4; $i++) { $out[$off + $i * 2] = $l[$i] & 0xff; $out[$off + $i * 2 + 1] = ($l[$i] >> 8) & 0xff; }",
        "    }",
        "    private static function readU64Le(array $b, int $off) {",
        "        $r = 0; $p = 1;",
        "        for ($i = 0; $i < 8; $i++) { $r += ($b[$off + $i] & 0xff) * $p; $p *= 256; }",
        "        return $r;",
        "    }",
        "    private static function mradF64LeBytes(int $angleMrad): array {",
        "        if ($angleMrad === 0) return [0, 0, 0, 0, 0, 0, 0, 0];",
        "        $sign = ($angleMrad < 0) ? 1 : 0;",
        "        $n = ($angleMrad < 0) ? -$angleMrad : $angleMrad;",
        "        $d = 1000; $e = 0;",
        "        while ($n >= $d * 2) { $d *= 2; $e++; }",
        "        while ($n < $d) { $n *= 2; $e--; }",
        "        $n -= $d;",
        "        $hi20 = 0; $mid16 = 0; $lo16 = 0;",
        "        for ($i = 0; $i < 20; $i++) { $n *= 2; $hi20 *= 2; if ($n >= $d) { $hi20++; $n -= $d; } }",
        "        for ($i = 0; $i < 16; $i++) { $n *= 2; $mid16 *= 2; if ($n >= $d) { $mid16++; $n -= $d; } }",
        "        for ($i = 0; $i < 16; $i++) { $n *= 2; $lo16 *= 2; if ($n >= $d) { $lo16++; $n -= $d; } }",
        "        if ($n * 2 > $d || ($n * 2 === $d && ($lo16 % 2) === 1)) {",
        "            $lo16++;",
        "            if ($lo16 === 65536) { $lo16 = 0; $mid16++; if ($mid16 === 65536) { $mid16 = 0; $hi20++; if ($hi20 === 1048576) { $hi20 = 0; $e++; } } }",
        "        }",
        "        $hi20Hi4 = intdiv($hi20, 65536);",
        "        $b45 = $hi20 % 65536;",
        "        $b67 = ($sign * 2048 + ($e + 1023)) * 16 + $hi20Hi4;",
        "        return [$lo16 % 256, intdiv($lo16, 256) % 256, $mid16 % 256, intdiv($mid16, 256) % 256, $b45 % 256, intdiv($b45, 256) % 256, $b67 % 256, intdiv($b67, 256) % 256];",
        "    }",
        "    public static function isByteSlice(array $b, int $need): bool {",
        "        if (count($b) < $need) return false;",
        "        for ($i = 0; $i < $need; $i++) { if (!array_key_exists($i, $b) || !is_int($b[$i]) || $b[$i] < 0 || $b[$i] > 255) return false; }",
        "        return true;",
        "    }",
        "    private static function isU64Arg($v): bool {",
        "        if (is_int($v)) return $v >= 0;",
        "        if (is_string($v) && preg_match('/^(?:0|[1-9][0-9]*)$/', $v) === 1) {",
        "            $l = strlen($v); return $l < 20 || ($l === 20 && strcmp($v, '18446744073709551615') <= 0);",
        "        }",
        "        return false;",
        "    }",
        "    public static function mujocoAdmitTargetMrad($angleMrad): bool { return is_int($angleMrad) && $angleMrad >= -1000 && $angleMrad <= 1000; }",
        "    public static function mujocoComputePdMilli($targetMrad, $qposMrad, $qvelMradS): ?int {",
        "        if (!is_int($targetMrad) || !is_int($qposMrad) || !is_int($qvelMradS)) return null;",
        "        $num = 2000.0 * ((float)$targetMrad - (float)$qposMrad) - 100.0 * (float)$qvelMradS;",
        "        $mag = (int)floor(($num < 0.0 ? -$num : $num) / 1000.0);",
        "        $q = ($num < 0.0) ? -$mag : $mag;",
        "        if ($q > 1000) return 1000;",
        "        if ($q < -1000) return -1000;",
        "        return $q;",
        "    }",
        "    public static function mujocoEncodeDriverSubmit($seq, $deadlineNs, $angleMrad): ?array {",
        "        if (!self::isU64Arg($seq) || !self::isU64Arg($deadlineNs) || !self::mujocoAdmitTargetMrad($angleMrad)) return null;",
        "        $out = self::mujocoSubmitTemplate288();",
        "        self::writeU64Le($out, 0, $seq);",
        "        self::writeU64Le($out, 8, $deadlineNs);",
        "        self::writeU64Le($out, 32, $seq);",
        "        $fb = self::mradF64LeBytes($angleMrad);",
        "        for ($i = 0; $i < 8; $i++) $out[256 + $i] = $fb[$i];",
        "        self::writeU64Le($out, 280, $deadlineNs);",
        "        return $out;",
        "    }",
        "    public static function mujocoDecodeDriverResult(array $frame): ?array {",
        "        if (!self::isByteSlice($frame, 24)) return null;",
        "        return ['remote_status' => self::readU64Le($frame, 0), 'body_len' => self::readU64Le($frame, 8), 'echoed_seq' => self::readU64Le($frame, 16)];",
        "    }",
    ]
    classes = []
    for rec in dctx["records"]:
        rp = rec["name"]
        classes += [
            "",
            f"final class {rp} {{",
            f"    public const MAGIC = {rec['magic']};",
            *[f"    public int ${f['camel']};" for f in rec["fields"]],
            "    public function __construct(" + ", ".join(f"int ${f['camel']} = {f['sample']}" for f in rec["fields"]) + ") {",
            "        " + " ".join(f"$this->{f['camel']} = ${f['camel']};" for f in rec["fields"]),
            "    }",
            f"    public static function sample(): self {{ return new self(); }}",
            "    public function validate(): bool {",
            "        return " + " && ".join(f"$this->{f['camel']} >= {f['min']} && $this->{f['camel']} <= {f['max']}" for f in rec["fields"]) + ";",
            "    }",
            "    public function encode(): ?array {",
            "        if (!$this->validate()) return null;",
            "        return array_merge(Robot::writeI32Le(self::MAGIC), " + ", ".join(f"Robot::writeI32Le($this->{f['camel']})" for f in rec["fields"]) + ");",
            "    }",
            "    public static function decode(array $b): ?self {",
            "        if (count($b) !== 24 || !Robot::isByteSlice($b, 24) || Robot::readI32Le($b, 0) !== self::MAGIC) return null;",
            "        $r = new self(" + ", ".join(f"Robot::readI32Le($b, {4 + i * 4})" for i in range(5)) + ");",
            "        return $r->validate() ? $r : null;",
            "    }",
            "}",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        rp = sub["record_name"]
        mc = sub["method_camel"]
        send_fn = "submitFeedbackSeq" if sub["route_kind"] == "feedback" else "submitCommandSeq"
        classes += [
            "",
            f"final class {sp} {{",
            "    public Robot $client;",
            "    public int $nextSeq = 1;",
            "    public function __construct(Robot $client) { $this->client = $client; }",
            f"    public function {mc}({rp} $cmd): array {{",
            "        $wire = $cmd->encode();",
            "        if ($wire === null) return [22, []];",
            "        $seq = $this->nextSeq++;",
            f"        return $this->client->{send_fn}($seq, $wire);",
            "    }",
            "}",
        ]
    return const_and_helpers, classes


def emit_r_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"wros_domain_dof <- {dctx['dof']}L",
        f"wros_domain_control_hz <- {dctx['hz']}L",
        "wros_domain_enums <- list(",
        "  " + ", ".join(f"{e['name']} = {e['value']}L" for e in dctx["enums"]),
        ")",
        "wros_write_i32_le <- function(v) {",
        "  u <- as.numeric(v); if (u < 0) u <- u + 4294967296",
        "  c(as.integer(u %% 256), as.integer(floor(u / 256) %% 256), as.integer(floor(u / 65536) %% 256), as.integer(floor(u / 16777216) %% 256))",
        "}",
        "wros_read_i32_le <- function(b, off) {",
        "  u <- as.numeric(b[off]) + as.numeric(b[off + 1L]) * 256 + as.numeric(b[off + 2L]) * 65536 + as.numeric(b[off + 3L]) * 16777216",
        "  if (u >= 2147483648) u <- u - 4294967296",
        "  as.integer(u)",
        "}",
        "wros_is_int_in <- function(v, lo, hi) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v) && v >= lo && v <= hi",
        "wros_is_bytes24 <- function(b) (is.raw(b) || (is.numeric(b) && all(!is.na(b) & is.finite(b) & b == trunc(b) & b >= 0 & b <= 255))) && length(b) == 24L",
    ]
    for rec in dctx["records"]:
        rs = rec["snake"]
        rp = rec["name"]
        lines += [
            f"wros_{rs}_sample <- function() list(" + ", ".join(f"{f['snake']} = {f['sample']}L" for f in rec["fields"]) + ")",
            f"wros_{rs}_validate <- function(r) {{",
            "  if (!is.list(r)) return(FALSE)",
            *[f"  if (!wros_is_int_in(r${f['snake']}, {f['min']}L, {f['max']}L)) return(FALSE)" for f in rec["fields"]],
            "  TRUE",
            "}",
            f"wros_{rs}_encode <- function(r) {{",
            f"  if (!wros_{rs}_validate(r)) return(NULL)",
            f"  c(wros_write_i32_le({rec['magic']}), " + ", ".join(f"wros_write_i32_le(r${f['snake']})" for f in rec["fields"]) + ")",
            "}",
            f"wros_{rs}_decode <- function(b) {{",
            f"  if (!wros_is_bytes24(b) || wros_read_i32_le(b, 1L) != {rec['magic']}L) return(NULL)",
            "  r <- list(" + ", ".join(f"{f['snake']} = wros_read_i32_le(b, {5 + i * 4}L)" for i, f in enumerate(rec["fields"])) + ")",
            f"  if (wros_{rs}_validate(r)) r else NULL",
            "}",
            f"{rp} <- list(sample = wros_{rs}_sample, validate = wros_{rs}_validate, encode = wros_{rs}_encode, decode = wros_{rs}_decode)",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        ss = sub["snake"]
        rs = rmap[sub["record_name"]]["snake"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            f"wros_new_{ss} <- function(client) {{",
            "  env <- new.env(parent = emptyenv())",
            "  env$seq <- 1",
            "  out <- list()",
            f"  out${ms} <- function(cmd) {{",
            f"    w <- wros_{rs}_encode(cmd)",
            "    if (is.null(w)) return(list(status = 22L, bytes = integer(0)))",
            "    cur <- env$seq; env$seq <- cur + 1",
            f"    client${send_fn}(cur, w)",
            "  }",
            "  out",
            "}",
            f"{sp} <- wros_new_{ss}",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        f"wros_mujoco_submit_bytes <- {mjm['submit_bytes']}L",
        f"wros_mujoco_result_bytes <- {mjm['result_bytes']}L",
        f"wros_mujoco_status_out_of_range <- {mjm['reject_status']}L",
        f"wros_mujoco_nq <- {mjm['nq']}L",
        f"wros_mujoco_nv <- {mjm['nv']}L",
        f"wros_mujoco_nu <- {mjm['nu']}L",
        f"wros_mujoco_direct_steps <- {mjm['direct_steps']}L",
        "wros_native_method_chunks <- c(",
        *[f"  {_sq_literal(ch)}," if i + 1 < len(nm_chunks) else f"  {_sq_literal(ch)}" for i, ch in enumerate(nm_chunks)],
        ")",
        "wros_native_group_chunks <- c(",
        *[f"  {_sq_literal(ch)}," if i + 1 < len(ng_chunks) else f"  {_sq_literal(ch)}" for i, ch in enumerate(ng_chunks)],
        ")",
        ".wros_native_method_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_method_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })",
        ".wros_native_group_env <- local({ e <- new.env(hash = TRUE, parent = emptyenv()); for (ch in wros_native_group_chunks) { for (k in strsplit(ch, ',', fixed = TRUE)[[1]]) if (nzchar(k)) assign(k, TRUE, envir = e) }; e })",
        "wros_has_native_method <- function(name) {",
        "  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)",
        "  exists(name, envir = .wros_native_method_env, inherits = FALSE)",
        "}",
        "wros_has_native_group <- function(name) {",
        "  if (!is.character(name) || length(name) != 1L || is.na(name) || !nzchar(name)) return(FALSE)",
        "  exists(name, envir = .wros_native_group_env, inherits = FALSE)",
        "}",
        "wros_mujoco_submit_template_288 <- c(",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"{b}L", per_line=16, indent="  ", final_empty=True),
        ")",
        "wros_write_u64_le_into <- function(out, off1, v) {",
        "  cur <- as.numeric(v)",
        "  for (i in 0:7) {",
        "    b <- cur %% 256",
        "    out[off1 + i] <- as.integer(b)",
        "    cur <- floor((cur - b) / 256)",
        "  }",
        "  out",
        "}",
        "wros_read_u64_le <- function(b, off1) {",
        "  r <- 0; p <- 1",
        "  for (i in 0:7) { r <- r + as.numeric(b[off1 + i]) * p; p <- p * 256 }",
        "  r",
        "}",
        "wros_mrad_f64_le_bytes <- function(angle_mrad) {",
        "  a <- as.numeric(angle_mrad)",
        "  if (a == 0) return(rep(0L, 8L))",
        "  sign <- if (a < 0) 1 else 0",
        "  n <- abs(a); d <- 1000; e <- 0",
        "  while (n >= d * 2) { d <- d * 2; e <- e + 1 }",
        "  while (n < d) { n <- n * 2; e <- e - 1 }",
        "  n <- n - d",
        "  hi20 <- 0; mid16 <- 0; lo16 <- 0",
        "  for (b in 1:20) { n <- n * 2; hi20 <- hi20 * 2; if (n >= d) { hi20 <- hi20 + 1; n <- n - d } }",
        "  for (b in 1:16) { n <- n * 2; mid16 <- mid16 * 2; if (n >= d) { mid16 <- mid16 + 1; n <- n - d } }",
        "  for (b in 1:16) { n <- n * 2; lo16 <- lo16 * 2; if (n >= d) { lo16 <- lo16 + 1; n <- n - d } }",
        "  if (n * 2 > d || (n * 2 == d && (lo16 %% 2) == 1)) {",
        "    lo16 <- lo16 + 1",
        "    if (lo16 == 65536) { lo16 <- 0; mid16 <- mid16 + 1; if (mid16 == 65536) { mid16 <- 0; hi20 <- hi20 + 1; if (hi20 == 1048576) { hi20 <- 0; e <- e + 1 } } }",
        "  }",
        "  hi20_hi4 <- floor(hi20 / 65536)",
        "  b45 <- hi20 %% 65536",
        "  b67 <- (sign * 2048 + (e + 1023)) * 16 + hi20_hi4",
        "  as.integer(c(lo16 %% 256, floor(lo16 / 256) %% 256, mid16 %% 256, floor(mid16 / 256) %% 256, b45 %% 256, floor(b45 / 256) %% 256, b67 %% 256, floor(b67 / 256) %% 256))",
        "}",
        "wros_is_int <- function(v) is.numeric(v) && length(v) == 1L && !is.na(v) && is.finite(v) && v == trunc(v)",
        "wros_is_u64 <- function(v) wros_is_int(v) && v >= 0 && v <= 9007199254740991",
        "wros_is_bytes_min <- function(b, min_len) {",
        "  if (length(b) < min_len) return(FALSE)",
        "  if (is.raw(b)) return(TRUE)",
        "  if (!is.numeric(b) || is.logical(b)) return(FALSE)",
        "  xs <- b[seq_len(min_len)]",
        "  all(!is.na(xs) & is.finite(xs) & xs == trunc(xs) & xs >= 0 & xs <= 255)",
        "}",
        "wros_mujoco_admit_target_mrad <- function(angle_mrad) wros_is_int_in(angle_mrad, -1000, 1000)",
        "wros_mujoco_compute_pd_milli <- function(target_mrad, qpos_mrad, qvel_mrad_s) {",
        "  if (!wros_is_int(target_mrad) || !wros_is_int(qpos_mrad) || !wros_is_int(qvel_mrad_s)) return(NULL)",
        "  num <- 2000 * (as.numeric(target_mrad) - as.numeric(qpos_mrad)) - 100 * as.numeric(qvel_mrad_s)",
        "  q <- trunc(num / 1000)",
        "  if (q > 1000) return(1000L)",
        "  if (q < -1000) return(-1000L)",
        "  as.integer(q)",
        "}",
        "wros_mujoco_encode_driver_submit <- function(seq, deadline_ns, angle_mrad) {",
        "  if (!wros_is_u64(seq) || !wros_is_u64(deadline_ns) || !wros_mujoco_admit_target_mrad(angle_mrad)) return(NULL)",
        "  out <- wros_mujoco_submit_template_288",
        "  out <- wros_write_u64_le_into(out, 1L, seq)",
        "  out <- wros_write_u64_le_into(out, 9L, deadline_ns)",
        "  out <- wros_write_u64_le_into(out, 33L, seq)",
        "  fb <- wros_mrad_f64_le_bytes(angle_mrad)",
        "  out[257L:264L] <- fb",
        "  out <- wros_write_u64_le_into(out, 281L, deadline_ns)",
        "  out",
        "}",
        "wros_mujoco_decode_driver_result <- function(frame) {",
        "  if (!wros_is_bytes_min(frame, 24L)) return(NULL)",
        "  list(remote_status = wros_read_u64_le(frame, 1L), body_len = wros_read_u64_le(frame, 9L), echoed_seq = wros_read_u64_le(frame, 17L))",
        "}",
    ]
    return lines


def emit_ruby_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    lines = [
        f"  DOMAIN_DOF = {dctx['dof']}",
        f"  DOMAIN_CONTROL_HZ = {dctx['hz']}",
        *[f"  {e['name']} = {e['value']}" for e in dctx["enums"]],
        "  def self.write_i32_le(out, v)",
        "    u = v < 0 ? (v + 4294967296) : v",
        "    4.times { |i| out << ((u >> (8 * i)) & 0xff) }",
        "  end",
        "  def self.read_i32_le(b, o)",
        "    u = (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24)",
        "    u >= 2147483648 ? (u - 4294967296) : u",
        "  end",
    ]
    for rec in dctx["records"]:
        rp = rec["name"]
        m = rec["magic"]
        m0, m1, m2, m3 = m & 0xff, (m >> 8) & 0xff, (m >> 16) & 0xff, (m >> 24) & 0xff
        f_syms = ", ".join(f":{f['snake']}" for f in rec["fields"])
        args = ", ".join(f"{f['snake']} = {f['sample']}" for f in rec["fields"])
        enc_bytes = ", ".join(
            f"(@{f['snake']} & 0xff), ((@{f['snake']} >> 8) & 0xff), ((@{f['snake']} >> 16) & 0xff), ((@{f['snake']} >> 24) & 0xff)"
            for f in rec["fields"]
        )
        lines += [
            f"  class {rp}",
            f"    MAGIC = {rec['magic']}",
            f"    attr_accessor {f_syms}",
            f"    def initialize({args})",
            "      " + "; ".join(f"@{f['snake']} = {f['snake']}" for f in rec["fields"]),
            "    end",
            "    def self.sample; new; end",
            "    def validate?",
            "      " + " && ".join(f"@{f['snake']}.is_a?(Integer) && @{f['snake']} >= {f['min']} && @{f['snake']} <= {f['max']}" for f in rec["fields"]),
            "    end",
            "    def encode",
            "      return nil unless validate?",
            f"      [{m0}, {m1}, {m2}, {m3}, {enc_bytes}]",
            "    end",
            "    def self.decode(b)",
            "      return nil unless b.is_a?(Array) && b.length == 24",
            "      b.each { |x| return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }",
            "      return nil unless UwRosV2PlatformRobot.read_i32_le(b, 0) == MAGIC",
            "      r = new(" + ", ".join(f"UwRosV2PlatformRobot.read_i32_le(b, {4 + i * 4})" for i in range(len(rec["fields"]))) + ")",
            "      r.validate? ? r : nil",
            "    end",
            "  end",
        ]
    for sub in dctx["subsystems"]:
        sp = sub["class_name"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            f"  class {sp}",
            "    def initialize(client); @client = client; @next_seq = 1; end",
            f"    def {ms}(cmd)",
            "      wire = cmd.encode",
            "      return [22, []] if wire.nil?",
            "      seq = @next_seq; @next_seq += 1",
            f"      @client.{send_fn}(seq, wire)",
            "    end",
            "  end",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        f"  MUJOCO_SUBMIT_BYTES = {mjm['submit_bytes']}",
        f"  MUJOCO_RESULT_BYTES = {mjm['result_bytes']}",
        f"  MUJOCO_STATUS_OUT_OF_RANGE = {mjm['reject_status']}",
        f"  MUJOCO_NQ = {mjm['nq']}",
        f"  MUJOCO_NV = {mjm['nv']}",
        f"  MUJOCO_NU = {mjm['nu']}",
        f"  MUJOCO_DIRECT_STEPS = {mjm['direct_steps']}",
        "  NATIVE_METHOD_SET = {",
        *[f"    {c_string_literal(m)} => true," for m in dctx["native_methods"]],
        "  }.freeze",
        "  NATIVE_GROUP_SET = {",
        *[f"    {c_string_literal(g)} => true," for g in dctx["native_groups"]],
        "  }.freeze",
        "  def self.has_native_method(name)",
        "    name.is_a?(String) && NATIVE_METHOD_SET.key?(name)",
        "  end",
        "  def self.has_native_group(name)",
        "    name.is_a?(String) && NATIVE_GROUP_SET.key?(name)",
        "  end",
        "  MUJOCO_SUBMIT_TEMPLATE_288 = [",
        *_tmpl_rows(mjm["tmpl"], lambda b: f"0x{b:02x}", per_line=16, indent="    ", final_empty=True),
        "  ]",
        "  def self.write_u64_le(out, off, v)",
        "    cur = v.to_i",
        "    8.times { |i| out[off + i] = cur & 0xff; cur >>= 8 }",
        "  end",
        "  def self.read_u64_le(b, off)",
        "    r = 0",
        "    8.times { |i| r |= (b[off + i].to_i & 0xff) << (8 * i) }",
        "    r",
        "  end",
        "  def self.mrad_f64_le_bytes(angle_mrad)",
        "    a = angle_mrad.to_i",
        "    return [0, 0, 0, 0, 0, 0, 0, 0] if a == 0",
        "    sign = a < 0 ? 1 : 0",
        "    n = a < 0 ? -a : a",
        "    d = 1000; e = 0",
        "    while n >= d * 2; d *= 2; e += 1; end",
        "    while n < d; n *= 2; e -= 1; end",
        "    n -= d",
        "    hi20 = 0; mid16 = 0; lo16 = 0",
        "    20.times { n *= 2; hi20 *= 2; if n >= d; hi20 += 1; n -= d; end }",
        "    16.times { n *= 2; mid16 *= 2; if n >= d; mid16 += 1; n -= d; end }",
        "    16.times { n *= 2; lo16 *= 2; if n >= d; lo16 += 1; n -= d; end }",
        "    if n * 2 > d || (n * 2 == d && (lo16 & 1) == 1)",
        "      lo16 += 1",
        "      if lo16 == 65536; lo16 = 0; mid16 += 1; if mid16 == 65536; mid16 = 0; hi20 += 1; if hi20 == 1048576; hi20 = 0; e += 1; end; end; end",
        "    end",
        "    b45 = hi20 & 65535",
        "    b67 = (sign * 2048 + (e + 1023)) * 16 + (hi20 >> 16)",
        "    [lo16 & 255, (lo16 >> 8) & 255, mid16 & 255, (mid16 >> 8) & 255, b45 & 255, (b45 >> 8) & 255, b67 & 255, (b67 >> 8) & 255]",
        "  end",
        "  def self.mujoco_admit_target_mrad(angle_mrad)",
        "    angle_mrad.is_a?(Integer) && angle_mrad >= -1000 && angle_mrad <= 1000",
        "  end",
        "  def self.mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s)",
        "    return nil unless target_mrad.is_a?(Integer) && qpos_mrad.is_a?(Integer) && qvel_mrad_s.is_a?(Integer)",
        "    num = 2000 * (target_mrad - qpos_mrad) - 100 * qvel_mrad_s",
        "    mag = (num < 0 ? -num : num) / 1000",
        "    q = num < 0 ? -mag : mag",
        "    return 1000 if q > 1000",
        "    return -1000 if q < -1000",
        "    q",
        "  end",
        "  def self.mujoco_encode_driver_submit(seq, deadline_ns, angle_mrad)",
        "    return nil unless seq.is_a?(Integer) && seq >= 0 && seq <= 0xffffffffffffffff && deadline_ns.is_a?(Integer) && deadline_ns >= 0 && deadline_ns <= 0xffffffffffffffff && mujoco_admit_target_mrad(angle_mrad)",
        "    out = MUJOCO_SUBMIT_TEMPLATE_288.dup",
        "    write_u64_le(out, 0, seq)",
        "    write_u64_le(out, 8, deadline_ns)",
        "    write_u64_le(out, 32, seq)",
        "    fb = mrad_f64_le_bytes(angle_mrad)",
        "    8.times { |i| out[256 + i] = fb[i] }",
        "    write_u64_le(out, 280, deadline_ns)",
        "    out",
        "  end",
        "  def self.mujoco_decode_driver_result(frame)",
        "    return nil unless frame.is_a?(Array) && frame.length >= 24",
        "    24.times { |i| x = frame[i]; return nil unless x.is_a?(Integer) && x >= 0 && x <= 255 }",
        "    { remote_status: read_u64_le(frame, 0), body_len: read_u64_le(frame, 8), echoed_seq: read_u64_le(frame, 16) }",
        "  end",
    ]
    return lines


def emit_tcl_domain(contract: dict) -> list[str]:
    dctx = _domain_ctx(contract)
    rmap = _rec_map(dctx)
    lines = [
        f"    variable domain_dof {dctx['dof']}",
        f"    variable domain_control_hz {dctx['hz']}",
        "    variable domain_records [list " + " ".join(r["name"] for r in dctx["records"]) + "]",
        "    variable domain_subsystems [list " + " ".join(s["class_name"] for s in dctx["subsystems"]) + "]",
        "    array set domain_enums {",
        *[f"        {e['name']} {e['value']}" for e in dctx["enums"]],
        "    }",
        "    proc write_i32_le {v} {",
        "        set u [expr {wide($v) & 0xffffffff}]",
        "        return [list [expr {$u & 0xff}] [expr {($u >> 8) & 0xff}] [expr {($u >> 16) & 0xff}] [expr {($u >> 24) & 0xff}]]",
        "    }",
        "    proc read_i32_le {b o} {",
        "        set u [expr {([lindex $b $o] & 0xff) | (([lindex $b [expr {$o+1}]] & 0xff) << 8) | (([lindex $b [expr {$o+2}]] & 0xff) << 16) | (([lindex $b [expr {$o+3}]] & 0xff) << 24)}]",
        "        if {$u >= 2147483648} { return [expr {$u - 4294967296}] }",
        "        return $u",
        "    }",
        "    proc is_int_in {v lo hi} {",
        "        return [expr {[regexp {^-?(?:0|[1-9][0-9]*)$} $v] && wide($v) >= $lo && wide($v) <= $hi}]",
        "    }",
        "    proc is_bytes24 {b} {",
        "        if {[catch {llength $b} n] || $n != 24} { return 0 }",
        "        foreach x $b {",
        "            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }",
        "        }",
        "        return 1",
        "    }",
    ]
    for rec in dctx["records"]:
        rs = rec["snake"]
        lines += [
            f"    proc {rs}_sample {{}} {{ return [dict create " + " ".join(f"{f['snake']} {f['sample']}" for f in rec["fields"]) + "] }",
            f"    proc {rs}_validate {{r}} {{",
            "        if {[catch {dict size $r}]} { return 0 }",
            *[f"        if {{![dict exists $r {f['snake']}] || ![is_int_in [dict get $r {f['snake']}] {f['min']} {f['max']}]}} {{ return 0 }}" for f in rec["fields"]],
            "        return 1",
            "    }",
            f"    proc {rs}_encode {{r}} {{",
            f"        if {{![{rs}_validate $r]}} {{ return {{}} }}",
            f"        set out [write_i32_le {rec['magic']}]",
            *[f"        foreach _wb [write_i32_le [dict get $r {f['snake']}]] {{ lappend out $_wb }}" for f in rec["fields"]],
            "        return $out",
            "    }",
            f"    proc {rs}_decode {{b}} {{",
            f"        if {{![is_bytes24 $b] || [read_i32_le $b 0] != {rec['magic']}}} {{ return {{}} }}",
            "        set r [dict create " + " ".join(f"{f['snake']} [read_i32_le $b {4 + i * 4}]" for i, f in enumerate(rec["fields"])) + "]",
            f"        if {{[{rs}_validate $r]}} {{ return $r }}; return {{}}",
            "    }",
        ]
    for sub in dctx["subsystems"]:
        ss = sub["snake"]
        rs = rmap[sub["record_name"]]["snake"]
        ms = sub["method_snake"]
        send_fn = "submit_feedback_seq" if sub["route_kind"] == "feedback" else "submit_command_seq"
        lines += [
            f"    variable _{ss}_seq 1",
            f"    proc {ss}_{ms} {{cmd {{cap 0}} {{mem 0}} {{transport {{}}}}}} {{",
            f"        variable _{ss}_seq",
            f"        set wire [{rs}_encode $cmd]",
            "        if {[llength $wire] == 0} { return [list 22 {}] }",
            f"        set seq $_{ss}_seq; incr _{ss}_seq",
            f"        return [{send_fn} $seq $wire $cap $mem $transport]",
            "    }",
        ]
    mjm = _mjc_meta(dctx)
    nm_chunks = dctx["native_method_chunks"]
    ng_chunks = dctx["native_group_chunks"]
    lines += [
        f"    variable mujoco_submit_bytes {mjm['submit_bytes']}",
        f"    variable mujoco_result_bytes {mjm['result_bytes']}",
        f"    variable mujoco_status_out_of_range {mjm['reject_status']}",
        f"    variable mujoco_nq {mjm['nq']}",
        f"    variable mujoco_nv {mjm['nv']}",
        f"    variable mujoco_nu {mjm['nu']}",
        f"    variable mujoco_direct_steps {mjm['direct_steps']}",
        "    variable native_method_chunks [list \\",
        *[f"        {_tcl_literal(ch)} \\" for ch in nm_chunks],
        "    ]",
        "    variable native_group_chunks [list \\",
        *[f"        {_tcl_literal(ch)} \\" for ch in ng_chunks],
        "    ]",
        "    array set native_method_set {}",
        "    foreach _ch $native_method_chunks { foreach _k [split [string trim $_ch \",\"] \",\"] { if {$_k ne \"\"} { set native_method_set($_k) 1 } } }",
        "    array set native_group_set {}",
        "    foreach _ch $native_group_chunks { foreach _k [split [string trim $_ch \",\"] \",\"] { if {$_k ne \"\"} { set native_group_set($_k) 1 } } }",
        "    proc has_native_method {name} {",
        "        variable native_method_set",
        "        return [info exists native_method_set($name)]",
        "    }",
        "    proc has_native_group {name} {",
        "        variable native_group_set",
        "        return [info exists native_group_set($name)]",
        "    }",
        "    variable mujoco_submit_template_288 [list \\",
        *[f"        {' '.join(str(b) for b in mjm['tmpl'][i : i + 16])} \\" for i in range(0, len(mjm["tmpl"]), 16)],
        "    ]",
        "    proc write_u64_le_list {outVar off v} {",
        "        upvar 1 $outVar out",
        "        set wv [expr {$v}]",
        "        for {set i 0} {$i < 8} {incr i} {",
        "            lset out [expr {$off + $i}] [expr {($wv >> (8 * $i)) & 0xff}]",
        "        }",
        "    }",
        "    proc read_u64_le {b o} {",
        "        set r 0",
        "        for {set i 0} {$i < 8} {incr i} {",
        "            set r [expr {$r | (([lindex $b [expr {$o + $i}]] & 0xff) << (8 * $i))}]",
        "        }",
        "        return $r",
        "    }",
        "    proc is_int_any {v} { return [regexp {^-?(?:0|[1-9][0-9]*)$} $v] }",
        "    proc is_u64 {v} {",
        "        if {![regexp {^(?:0|[1-9][0-9]*)$} $v]} { return 0 }",
        "        return [expr {$v <= 18446744073709551615}]",
        "    }",
        "    proc is_bytes_min {b n} {",
        "        if {[catch {llength $b} len] || $len < $n} { return 0 }",
        "        foreach x [lrange $b 0 [expr {$n - 1}]] {",
        "            if {![regexp {^(?:0|[1-9][0-9]*)$} $x] || $x > 255} { return 0 }",
        "        }",
        "        return 1",
        "    }",
        "    proc mrad_f64_le_bytes {angle_mrad} {",
        "        set a [expr {wide($angle_mrad)}]",
        "        if {$a == 0} { return {0 0 0 0 0 0 0 0} }",
        "        set sign [expr {$a < 0 ? 1 : 0}]",
        "        set n [expr {$a < 0 ? -$a : $a}]",
        "        set d 1000; set e 0",
        "        while {$n >= ($d * 2)} { set d [expr {$d * 2}]; incr e }",
        "        while {$n < $d} { set n [expr {$n * 2}]; incr e -1 }",
        "        set n [expr {$n - $d}]",
        "        set hi20 0; set mid16 0; set lo16 0",
        "        for {set i 0} {$i < 20} {incr i} { set n [expr {$n * 2}]; set hi20 [expr {$hi20 * 2}]; if {$n >= $d} { incr hi20; set n [expr {$n - $d}] } }",
        "        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set mid16 [expr {$mid16 * 2}]; if {$n >= $d} { incr mid16; set n [expr {$n - $d}] } }",
        "        for {set i 0} {$i < 16} {incr i} { set n [expr {$n * 2}]; set lo16 [expr {$lo16 * 2}]; if {$n >= $d} { incr lo16; set n [expr {$n - $d}] } }",
        "        if {($n * 2) > $d || (($n * 2) == $d && ($lo16 & 1) == 1)} {",
        "            incr lo16",
        "            if {$lo16 == 65536} { set lo16 0; incr mid16; if {$mid16 == 65536} { set mid16 0; incr hi20; if {$hi20 == 1048576} { set hi20 0; incr e } } }",
        "        }",
        "        set b45 [expr {$hi20 & 65535}]",
        "        set b67 [expr {(($sign * 2048 + ($e + 1023)) * 16) + ($hi20 >> 16)}]",
        "        return [list [expr {$lo16 & 255}] [expr {($lo16 >> 8) & 255}] [expr {$mid16 & 255}] [expr {($mid16 >> 8) & 255}] [expr {$b45 & 255}] [expr {($b45 >> 8) & 255}] [expr {$b67 & 255}] [expr {($b67 >> 8) & 255}]]",
        "    }",
        "    proc mujoco_admit_target_mrad {angle_mrad} {",
        "        return [is_int_in $angle_mrad -1000 1000]",
        "    }",
        "    proc mujoco_compute_pd_milli {target_mrad qpos_mrad qvel_mrad_s} {",
        "        if {![is_int_any $target_mrad] || ![is_int_any $qpos_mrad] || ![is_int_any $qvel_mrad_s]} { return {} }",
        "        set num [expr {2000 * ($target_mrad - $qpos_mrad) - 100 * $qvel_mrad_s}]",
        "        set pos [expr {$num < 0 ? -$num : $num}]",
        "        set mag [expr {$pos / 1000}]",
        "        set q [expr {$num < 0 ? -$mag : $mag}]",
        "        if {$q > 1000} { return 1000 }",
        "        if {$q < -1000} { return -1000 }",
        "        return $q",
        "    }",
        "    proc mujoco_encode_driver_submit {seq deadline_ns angle_mrad} {",
        "        variable mujoco_submit_template_288",
        "        if {![is_u64 $seq] || ![is_u64 $deadline_ns] || ![mujoco_admit_target_mrad $angle_mrad]} { return {} }",
        "        set out $mujoco_submit_template_288",
        "        write_u64_le_list out 0 $seq",
        "        write_u64_le_list out 8 $deadline_ns",
        "        write_u64_le_list out 32 $seq",
        "        set fb [mrad_f64_le_bytes $angle_mrad]",
        "        for {set i 0} {$i < 8} {incr i} { lset out [expr {256 + $i}] [lindex $fb $i] }",
        "        write_u64_le_list out 280 $deadline_ns",
        "        return $out",
        "    }",
        "    proc mujoco_decode_driver_result {frame} {",
        "        if {![is_bytes_min $frame 24]} { return {} }",
        "        return [dict create remote_status [read_u64_le $frame 0] body_len [read_u64_le $frame 8] echoed_seq [read_u64_le $frame 16]]",
        "    }",
    ]
    return lines
