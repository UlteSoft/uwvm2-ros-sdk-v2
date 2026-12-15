"""Emit universal ROS 1 / ROS 2 / SE(3) TF2 / 38-domain high-level SDKs for systems languages."""
from __future__ import annotations

from pathlib import Path
from universal_hl_common import (
    build_c_string_match_switch,
    op_c_ident,
    render_c_declarations,
    render_c_definitions,
)

BASE = Path("include/u2rosv2/universal")
_GO_INITIALISMS = {"abi": "ABI", "io": "IO", "qos": "QoS", "ros": "ROS", "vm": "VM"}


def _zig_string_match_body(items: list[tuple[str, str]], var: str, default_expr: str) -> str:
    by_len: dict[int, list[tuple[str, str]]] = {}
    for k, val in items:
        by_len.setdefault(len(k), []).append((k, val))
    cases = []
    for slen in sorted(by_len):
        checks = " ".join(f'if (eqlBytes({var}, "{k}")) return {val};' for k, val in by_len[slen])
        cases.append(f"        {slen} => {{ {checks} }},")
    return "    switch (" + var + ".len) {\n" + "\n".join(cases) + f"\n        else => {{}},\n    }}\n    return {default_expr};"


_CPP_VALID_UTF8 = """inline bool eq_bytes(const char *a, const char *b, size_t n) noexcept {
    for (size_t i = 0; i < n; ++i) { if (a[i] != b[i]) return false; }
    return true;
}
inline bool valid_utf8(const uint8_t *s, size_t n, bool forbid_nul) noexcept {
    if (n && !s) return false;
    size_t i = 0;
    while (i + 8 <= n) {
        uint64_t w = 0;
        std::memcpy(&w, s + i, 8);
        if (w & 0x8080808080808080ULL) break;
        if (forbid_nul && (~(w + 0x7f7f7f7f7f7f7f7fULL) & 0x8080808080808080ULL)) return false;
        i += 8;
    }
    while (i < n) {
        uint8_t b0 = s[i];
        if (b0 < 0x80u) {
            if (forbid_nul && b0 == 0u) return false;
            i += 1; continue;
        }
        if (b0 >= 0xc2u && b0 <= 0xdfu) {
            if (i + 2 > n || (s[i + 1] & 0xc0u) != 0x80u) return false;
            i += 2; continue;
        }
        if (b0 >= 0xe0u && b0 <= 0xefu) {
            if (i + 3 > n) return false;
            uint8_t b1 = s[i + 1], b2 = s[i + 2];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xe0u && b1 < 0xa0u) || (b0 == 0xedu && b1 > 0x9fu)) return false;
            i += 3; continue;
        }
        if (b0 >= 0xf0u && b0 <= 0xf4u) {
            if (i + 4 > n) return false;
            uint8_t b1 = s[i + 1], b2 = s[i + 2], b3 = s[i + 3];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u || (b3 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xf0u && b1 < 0x90u) || (b0 == 0xf4u && b1 > 0x8fu)) return false;
            i += 4; continue;
        }
        return false;
    }
    return true;
}"""


def _op_domain_map(summary: dict) -> dict[str, str]:
    return {
        row["name"]: dom
        for dom, rows in summary["ops_by_domain"].items()
        for row in rows
    }


def _op_member_map(summary: dict) -> dict[str, str]:
    return {
        row["name"]: row["member"]
        for rows in summary["ops_by_domain"].values()
        for row in rows
    }


def _go_ident(name: str) -> str:
    return "".join(_GO_INITIALISMS.get(p, p.capitalize()) for p in name.replace(".", "_").split("_"))


def _camel_u(snake: str) -> str:
    parts = [p for p in snake.split("_") if p]
    return "".join(p.capitalize() for p in parts)


def _camel_l(snake: str) -> str:
    parts = [p for p in snake.split("_") if p]
    return (parts[0] + "".join(p.capitalize() for p in parts[1:])) if parts else snake


def _emit_c(summary: dict) -> str:
    decls = render_c_declarations(summary, prefix="uwrosv2_hl_", inline=True)
    defs = render_c_definitions(summary, prefix="uwrosv2_hl_", inline=True)
    facades = [
        "/** Scoped capability handle owner for C guests. */\n"
        "typedef struct { uint64_t cap; } uwrosv2_hl_owner_t;\n"
        "static inline uwrosv2_hl_owner_t uwrosv2_hl_owner_init(uint64_t cap) { uwrosv2_hl_owner_t o; o.cap = cap; return o; }\n"
        "static inline uint32_t uwrosv2_hl_owner_close(uwrosv2_hl_owner_t *owner) {\n"
        "    if (!owner || !owner->cap) return 0u;\n"
        "    uint32_t st = uwrosv2_raw_capability_close(owner->cap);\n"
        "    owner->cap = 0u;\n"
        "    return st;\n"
        "}"
    ]
    for cls, dom, doc in summary["facades"]:
        fn = cls.lower()
        block = [
            f"/** {doc}. */",
            f"static inline uwrosv2_hl_{fn}_t uwrosv2_hl_{fn}_init(uint64_t cap, uint64_t handle) {{",
            f"    uwrosv2_hl_{fn}_t out; out.cap = cap; out.handle = handle; out.generation = 0u; out.seq = 0u; return out;",
            "}",
            f"static inline uint64_t uwrosv2_hl_{fn}_next_seq(uwrosv2_hl_{fn}_t *self) {{",
            "    return self ? (++self->seq) : 0u;",
            "}",
        ]
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            c_id = op_c_ident(op_name)
            block.append(
                f"static inline uwrosv2_transfer uwrosv2_hl_{fn}_{m_name}(const uwrosv2_hl_{fn}_t *self, uwrosv2_input req, uwrosv2_output out) {{\n"
                "    uint8_t length[8] = {0};\n"
                "    if (!self || (req.size && !req.data) || (out.size && !out.data)) return uwrosv2_transfer_result(22u, 0u, out.size);\n"
                f"    uint32_t code = uwrosv2_raw_{c_id}(self->cap, 0u, uwrosv2_address(req.data), req.size, uwrosv2_address(out.data), out.size, uwrosv2_address(length));\n"
                "    return uwrosv2_transfer_result(code, uwrosv2_read_le64(length), out.size);\n"
                "}"
            )
        facades.append("\n".join(block))
    return (
        "/* Generated by src/abi/generate_language_bindings.py. */\n"
        "#pragma once\n"
        "#include <stdint.h>\n"
        "#include <stddef.h>\n"
        "#include <string.h>\n"
        '#include "scene.h"\n\n'
        "#ifdef __cplusplus\nextern \"C\" {\n#endif\n\n"
        + decls + "\n" + defs + "\n" + "\n".join(facades) + "\n\n"
        "#ifdef __cplusplus\n}\n#endif\n"
    )


def _emit_cpp(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    op_doms = _op_domain_map(summary)
    op_mems = _op_member_map(summary)
    dom_list = dom_arr
    op_list = op_arr
    sch_list = sch_arr
    status_cases = "\n".join(f'        case {v}u: return "{k}";' for k, v in summary["statuses"])
    facade_classes = []
    for cls, dom, doc in summary["facades"]:
        methods = []
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            od = op_doms[op_name]
            om = op_mems[op_name]
            if od in ("permission", "modules", "vm"):
                body = f"return ::uwrosv2::{od}::{om}_record(req, reply);"
            elif od == "module_call":
                raw_sym = "uwrosv2_raw_" + op_c_ident(op_name)
                body = (
                    "uint8_t length[8] = {0}; "
                    "if ((req.size && !req.data) || (reply.size && !reply.data)) return ::uwrosv2::detail::finish(22, 0, 0); "
                    f"const uint32_t code = ::uwrosv2::module_call::raw::{raw_sym}(::uwrosv2::capability_handle{{cap}}.id, 0, "
                    "::uwrosv2::detail::address(req.data), req.size, ::uwrosv2::detail::address(reply.data), reply.size, ::uwrosv2::detail::address(length)); "
                    "return ::uwrosv2::detail::finish(code, ::uwrosv2::detail::read_word(length), reply.size);"
                )
            else:
                body = f"return ::uwrosv2::{od}::{om}_record(::uwrosv2::capability_handle{{cap}}, req, reply);"
            methods.append(
                f"    ::uwrosv2::transfer {m_name}(::uwrosv2::input req, ::uwrosv2::output reply = {{}}) const noexcept {{\n"
                f"        {body}\n"
                f"    }}"
            )
        facade_classes.append(
            f"/** {doc}. */\n"
            f"struct {cls} {{\n"
            f"    uint64_t cap = 0;\n"
            f"    uint64_t handle = 0;\n"
            f"    uint64_t generation = 0;\n"
            f"    uint64_t seq = 0;\n"
            f"    static constexpr const char *domain() noexcept {{ return \"{dom}\"; }}\n"
            f"    uint64_t next_seq() noexcept {{ return ++seq; }}\n"
            + "\n".join(methods) + "\n"
            f"}};"
        )
    return f"""// Generated by src/abi/generate_language_bindings.py.
#pragma once
#include <cstdint>
#include <cstddef>
#include <cstring>
#if __has_include(<string>)
#include <string>
#endif
#include "scene.hpp"

namespace uwrosv2 {{ namespace universal {{

using CapabilityOwner = ::uwrosv2::capability_owner;
using ResourceOwner = ::uwrosv2::resource_owner;

inline constexpr uint32_t kDomainCount = {summary['domain_count']}u;
inline constexpr uint32_t kOperationCount = {summary['operation_count']}u;
inline constexpr uint32_t kStatusCount = {summary['status_count']}u;
inline constexpr uint32_t kSchemaCount = {summary['schema_count']}u;

inline constexpr const char *kDomains[] = {{ {dom_list} }};
inline constexpr const char *kOperations[] = {{ {op_list} }};
inline constexpr const char *kSchemas[] = {{ {sch_list} }};

namespace detail {{
inline bool eq_bytes(const char *a, const char *b, size_t n) noexcept {{
    for (size_t i = 0; i < n; ++i) {{ if (a[i] != b[i]) return false; }}
    return true;
}}
inline bool valid_utf8(const uint8_t *s, size_t n, bool forbid_nul) noexcept {{
    if (n && !s) return false;
    size_t i = 0;
    while (i + 8 <= n) {{
        uint64_t w = 0;
        std::memcpy(&w, s + i, 8);
        if (w & 0x8080808080808080ULL) break;
        if (forbid_nul && (~(w + 0x7f7f7f7f7f7f7f7fULL) & 0x8080808080808080ULL)) return false;
        i += 8;
    }}
    while (i < n) {{
        uint8_t b0 = s[i];
        if (b0 < 0x80u) {{
            if (forbid_nul && b0 == 0u) return false;
            i += 1; continue;
        }}
        if (b0 >= 0xc2u && b0 <= 0xdfu) {{
            if (i + 2 > n || (s[i + 1] & 0xc0u) != 0x80u) return false;
            i += 2; continue;
        }}
        if (b0 >= 0xe0u && b0 <= 0xefu) {{
            if (i + 3 > n) return false;
            uint8_t b1 = s[i + 1], b2 = s[i + 2];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xe0u && b1 < 0xa0u) || (b0 == 0xedu && b1 > 0x9fu)) return false;
            i += 3; continue;
        }}
        if (b0 >= 0xf0u && b0 <= 0xf4u) {{
            if (i + 4 > n) return false;
            uint8_t b1 = s[i + 1], b2 = s[i + 2], b3 = s[i + 3];
            if ((b1 & 0xc0u) != 0x80u || (b2 & 0xc0u) != 0x80u || (b3 & 0xc0u) != 0x80u) return false;
            if ((b0 == 0xf0u && b1 < 0x90u) || (b0 == 0xf4u && b1 > 0x8fu)) return false;
            i += 4; continue;
        }}
        return false;
    }}
    return true;
}}
inline void put_u32_e(uint8_t *p, uint32_t v, bool be) noexcept {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    if (be) v = __builtin_bswap32(v);
    std::memcpy(p, &v, 4);
#else
    if (be) {{ p[0]=uint8_t(v>>24); p[1]=uint8_t(v>>16); p[2]=uint8_t(v>>8); p[3]=uint8_t(v); }}
    else {{ p[0]=uint8_t(v); p[1]=uint8_t(v>>8); p[2]=uint8_t(v>>16); p[3]=uint8_t(v>>24); }}
#endif
}}
inline uint32_t get_u32_e(const uint8_t *p, bool be) noexcept {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    uint32_t v = 0;
    std::memcpy(&v, p, 4);
    return be ? __builtin_bswap32(v) : v;
#else
    if (be) return (uint32_t(p[0])<<24)|(uint32_t(p[1])<<16)|(uint32_t(p[2])<<8)|uint32_t(p[3]);
    return uint32_t(p[0])|(uint32_t(p[1])<<8)|(uint32_t(p[2])<<16)|(uint32_t(p[3])<<24);
#endif
}}
inline void put_u64_e(uint8_t *p, uint64_t v, bool be) noexcept {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    if (be) v = __builtin_bswap64(v);
    std::memcpy(p, &v, 8);
#else
    for (size_t i = 0; i < 8; ++i) p[be ? (7u - i) : i] = uint8_t((v >> (8u * i)) & 0xffu);
#endif
}}
inline uint64_t get_u64_e(const uint8_t *p, bool be) noexcept {{
#if (defined(__clang__) || defined(__GNUC__)) && defined(__BYTE_ORDER__) && defined(__ORDER_LITTLE_ENDIAN__) && (__BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    uint64_t v = 0;
    std::memcpy(&v, p, 8);
    return be ? __builtin_bswap64(v) : v;
#else
    uint64_t v = 0;
    for (size_t i = 0; i < 8; ++i) v |= uint64_t(p[be ? (7u - i) : i]) << (8u * i);
    return v;
#endif
}}
inline void put_f64_e(uint8_t *p, double v, bool be) noexcept {{
    uint64_t b = 0; std::memcpy(&b, &v, 8); put_u64_e(p, b, be);
}}
inline double get_f64_e(const uint8_t *p, bool be) noexcept {{
    uint64_t b = get_u64_e(p, be); double v = 0.0; std::memcpy(&v, &b, 8); return v;
}}
}} // namespace detail

inline bool has_domain(const char *name) noexcept {{
{build_c_string_match_switch([(d, "true") for d in summary["domains"]], eq_fn="detail::eq_bytes", default_expr="false", suffix="u")}
}}
inline bool has_operation(const char *name) noexcept {{
{build_c_string_match_switch([(o, "true") for o in summary["operations"]], eq_fn="detail::eq_bytes", default_expr="false", suffix="u")}
}}
inline bool has_schema(const char *name) noexcept {{
{build_c_string_match_switch([(s, "true") for s in summary["schemas"]], eq_fn="detail::eq_bytes", default_expr="false", suffix="u")}
}}
inline const char *status_name(uint32_t s) noexcept {{
    switch (s) {{
{status_cases}
        default: return "unknown";
    }}
}}

struct WireWriter {{
    uint8_t *buf = nullptr; size_t cap = 0; size_t pos = 0;
    WireWriter(uint8_t *b, size_t c) noexcept : buf(b), cap(c), pos(0) {{}}
    bool write_u32(uint32_t v) noexcept {{ if (!buf || pos > cap || cap - pos < 4) return false; detail::put_u32_e(buf+pos, v, false); pos += 4; return true; }}
    bool write_u64(uint64_t v) noexcept {{ if (!buf || pos > cap || cap - pos < 8) return false; detail::put_u64_e(buf+pos, v, false); pos += 8; return true; }}
    bool write_i64(int64_t v) noexcept {{ return write_u64(uint64_t(v)); }}
    bool write_f64(double v) noexcept {{ uint64_t b = 0; std::memcpy(&b, &v, 8); return write_u64(b); }}
    bool write_blob(const uint8_t *p, size_t n) noexcept {{
        if (!buf || (n && !p) || pos > cap || cap - pos < 8 || n > cap - pos - 8) return false;
        detail::put_u64_e(buf+pos, uint64_t(n), false); pos += 8;
        if (n) std::memcpy(buf+pos, p, n); pos += n; return true;
    }}
    bool write_text(const char *s, size_t n) noexcept {{
        if ((n && !s) || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(s), n, false)) return false;
        return write_blob(reinterpret_cast<const uint8_t *>(s), n);
    }}
}};

struct WireReader {{
    const uint8_t *buf = nullptr; size_t len = 0; size_t pos = 0;
    WireReader(const uint8_t *b, size_t l) noexcept : buf(b), len(l), pos(0) {{}}
    bool read_u32(uint32_t &out) noexcept {{ if (!buf || pos > len || len - pos < 4) return false; out = detail::get_u32_e(buf+pos, false); pos += 4; return true; }}
    bool read_u64(uint64_t &out) noexcept {{ if (!buf || pos > len || len - pos < 8) return false; out = detail::get_u64_e(buf+pos, false); pos += 8; return true; }}
    bool read_i64(int64_t &out) noexcept {{ uint64_t u = 0; if (!read_u64(u)) return false; out = int64_t(u); return true; }}
    bool read_f64(double &out) noexcept {{ uint64_t u = 0; if (!read_u64(u)) return false; std::memcpy(&out, &u, 8); return true; }}
    bool read_blob(const uint8_t *&ptr, size_t &n) noexcept {{
        size_t saved = pos;
        uint64_t u = 0;
        if (!read_u64(u) || u > uint64_t(len - pos)) {{ pos = saved; return false; }}
        ptr = buf + pos; n = size_t(u); pos += n; return true;
    }}
    bool read_text(const char *&ptr, size_t &n) noexcept {{
        size_t saved = pos;
        const uint8_t *raw = nullptr; size_t rl = 0;
        if (!read_blob(raw, rl) || !detail::valid_utf8(raw, rl, false)) {{ pos = saved; return false; }}
        ptr = reinterpret_cast<const char *>(raw); n = rl; return true;
    }}
#if __has_include(<string>)
    bool read_text(std::string &out) {{
        size_t saved = pos;
        const uint8_t *raw = nullptr; size_t n = 0;
        if (!read_blob(raw, n) || !detail::valid_utf8(raw, n, false)) {{ pos = saved; return false; }}
        out.assign(reinterpret_cast<const char *>(raw), n);
        return true;
    }}
#endif
    bool complete() const noexcept {{ return pos == len; }}
}};

struct Vec3 {{ double x = 0.0, y = 0.0, z = 0.0; }};
struct Quaternion {{ double x = 0.0, y = 0.0, z = 0.0, w = 1.0; }};
struct Pose {{ Vec3 position; Quaternion orientation; }};
struct Twist {{ Vec3 linear; Vec3 angular; }};

inline Pose tf2_compose(const Pose &a, const Pose &b) noexcept {{
    double px = b.position.x, py = b.position.y, pz = b.position.z;
    double ax = a.orientation.x, ay = a.orientation.y, az = a.orientation.z, aw = a.orientation.w;
    double cx = ay * pz - az * py + aw * px;
    double cy = az * px - ax * pz + aw * py;
    double cz = ax * py - ay * px + aw * pz;
    Pose out;
    out.position = {{a.position.x + px + 2.0 * (ay * cz - az * cy),
                     a.position.y + py + 2.0 * (az * cx - ax * cz),
                     a.position.z + pz + 2.0 * (ax * cy - ay * cx)}};
    double bx = b.orientation.x, by = b.orientation.y, bz = b.orientation.z, bw = b.orientation.w;
    out.orientation = {{
        aw * bx + ax * bw + ay * bz - az * by,
        aw * by - ax * bz + ay * bw + az * bx,
        aw * bz + ax * by - ay * bx + az * bw,
        aw * bw - ax * bx - ay * by - az * bz
    }};
    return out;
}}

struct Ros1 {{
    static size_t encode_string(const char *s, size_t n, uint8_t *out, size_t cap) noexcept {{
        if (!out || (n && !s) || n > size_t(0xffffffffu) || cap < 4 || n > cap - 4 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(s), n, false)) return 0;
        detail::put_u32_e(out, uint32_t(n), false); if (n) std::memcpy(out+4, s, n); return 4 + n;
    }}
    static bool decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t &n) noexcept {{
        if (!buf || len < 4) return false; uint32_t l = detail::get_u32_e(buf, false);
        if (size_t(l) != len - 4 || size_t(l) > cap || (l && !out) || !detail::valid_utf8(buf + 4, l, false)) return false;
        if (l) std::memcpy(out, buf+4, l); n = l; return true;
    }}
    static size_t encode_time(int32_t sec, uint32_t nsec, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 8) return 0;
        detail::put_u32_e(out, uint32_t(sec), false); detail::put_u32_e(out+4, nsec, false); return 8;
    }}
    static bool decode_time(const uint8_t *buf, size_t len, int32_t &sec, uint32_t &nsec) noexcept {{
        if (!buf || len != 8) return false;
        sec = int32_t(detail::get_u32_e(buf, false)); nsec = detail::get_u32_e(buf+4, false); return true;
    }}
    static size_t encode_header(uint32_t seq, int32_t sec, uint32_t nsec, const char *fid, size_t fl, uint8_t *out, size_t cap) noexcept {{
        if (!out || (fl && !fid) || fl > size_t(0xffffffffu) || cap < 16 || fl > cap - 16 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(fid), fl, false)) return 0;
        detail::put_u32_e(out, seq, false); detail::put_u32_e(out+4, uint32_t(sec), false);
        detail::put_u32_e(out+8, nsec, false); detail::put_u32_e(out+12, uint32_t(fl), false);
        if (fl) std::memcpy(out+16, fid, fl); return 16 + fl;
    }}
    static bool decode_header(const uint8_t *buf, size_t len, uint32_t &seq, int32_t &sec, uint32_t &nsec, char *fid, size_t fcap, size_t &fl) noexcept {{
        if (!buf || len < 16) return false; uint32_t l = detail::get_u32_e(buf+12, false);
        if (size_t(l) != len - 16 || size_t(l) > fcap || (l && !fid) || !detail::valid_utf8(buf + 16, l, false)) return false;
        seq = detail::get_u32_e(buf, false); sec = int32_t(detail::get_u32_e(buf+4, false)); nsec = detail::get_u32_e(buf+8, false);
        if (l) std::memcpy(fid, buf+16, l); fl = l; return true;
    }}
    static size_t encode_pose(const Pose &p, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 56) return 0;
        detail::put_f64_e(out, p.position.x, false); detail::put_f64_e(out+8, p.position.y, false); detail::put_f64_e(out+16, p.position.z, false);
        detail::put_f64_e(out+24, p.orientation.x, false); detail::put_f64_e(out+32, p.orientation.y, false);
        detail::put_f64_e(out+40, p.orientation.z, false); detail::put_f64_e(out+48, p.orientation.w, false);
        return 56;
    }}
    static bool decode_pose(const uint8_t *buf, size_t len, Pose &p) noexcept {{
        if (!buf || len != 56) return false;
        p.position = {{detail::get_f64_e(buf,false), detail::get_f64_e(buf+8,false), detail::get_f64_e(buf+16,false)}};
        p.orientation = {{detail::get_f64_e(buf+24,false), detail::get_f64_e(buf+32,false), detail::get_f64_e(buf+40,false), detail::get_f64_e(buf+48,false)}};
        return true;
    }}
    static size_t encode_twist(const Twist &t, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 48) return 0;
        detail::put_f64_e(out, t.linear.x, false); detail::put_f64_e(out+8, t.linear.y, false); detail::put_f64_e(out+16, t.linear.z, false);
        detail::put_f64_e(out+24, t.angular.x, false); detail::put_f64_e(out+32, t.angular.y, false); detail::put_f64_e(out+40, t.angular.z, false);
        return 48;
    }}
    static bool decode_twist(const uint8_t *buf, size_t len, Twist &t) noexcept {{
        if (!buf || len != 48) return false;
        t.linear = {{detail::get_f64_e(buf,false), detail::get_f64_e(buf+8,false), detail::get_f64_e(buf+16,false)}};
        t.angular = {{detail::get_f64_e(buf+24,false), detail::get_f64_e(buf+32,false), detail::get_f64_e(buf+40,false)}};
        return true;
    }}
    static size_t encode_set_bool_req(bool v, uint8_t *out, size_t cap) noexcept {{ if (!out || cap < 1) return 0; out[0] = v ? 1 : 0; return 1; }}
    static bool decode_set_bool_req(const uint8_t *buf, size_t len, bool &v) noexcept {{ if (!buf || len != 1 || buf[0] > 1) return false; v = buf[0] != 0; return true; }}
    static size_t encode_set_bool_resp(bool ok, const char *m, size_t n, uint8_t *out, size_t cap) noexcept {{
        if (!out || (n && !m) || n > size_t(0xffffffffu) || cap < 5 || n > cap - 5 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(m), n, false)) return 0;
        out[0] = ok ? 1 : 0; detail::put_u32_e(out+1, uint32_t(n), false); if (n) std::memcpy(out+5, m, n); return 5 + n;
    }}
    static bool decode_set_bool_resp(const uint8_t *buf, size_t len, bool &ok, char *m, size_t cap, size_t &n) noexcept {{
        if (!buf || len < 5 || buf[0] > 1) return false; uint32_t l = detail::get_u32_e(buf+1, false);
        if (size_t(l) != len - 5 || size_t(l) > cap || (l && !m) || !detail::valid_utf8(buf + 5, l, false)) return false;
        ok = buf[0] != 0; if (l) std::memcpy(m, buf+5, l); n = l; return true;
    }}
    static size_t encode_add_two_ints_req(int64_t a, int64_t b, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 16) return 0; detail::put_u64_e(out, uint64_t(a), false); detail::put_u64_e(out+8, uint64_t(b), false); return 16;
    }}
    static bool decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t &a, int64_t &b) noexcept {{
        if (!buf || len != 16) return false; a = int64_t(detail::get_u64_e(buf,false)); b = int64_t(detail::get_u64_e(buf+8,false)); return true;
    }}
    static size_t encode_add_two_ints_resp(int64_t sum, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 8) return 0; detail::put_u64_e(out, uint64_t(sum), false); return 8;
    }}
    static bool decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t &sum) noexcept {{
        if (!buf || len != 8) return false; sum = int64_t(detail::get_u64_e(buf,false)); return true;
    }}
}};

struct Cdr1 {{
    static bool hdr(const uint8_t *buf, size_t len, bool &be) noexcept {{
        if (!buf || len < 4 || buf[0] != 0 || buf[1] > 1 || buf[2] != 0 || buf[3] > 3) return false;
        be = (buf[1] == 0); return true;
    }}
    static bool hdr_fixed(const uint8_t *buf, size_t len, bool &be) noexcept {{
        if (!buf || len < 4 || buf[0] != 0 || buf[1] > 1 || buf[2] != 0 || buf[3] != 0) return false;
        be = (buf[1] == 0); return true;
    }}
    static bool check_tail(uint8_t tail, size_t end, size_t len) noexcept {{
        if (end > len) return false;
        size_t left = len - end;
        size_t exp_tail = (4u - ((end - 4u) & 3u)) & 3u;
        return left <= 3u && size_t(tail) == left && (tail == 0u || size_t(tail) == exp_tail);
    }}
    static size_t encode_string(bool be, const char *s, size_t n, uint8_t *out, size_t cap) noexcept {{
        if (!out || (n && !s) || n > size_t(0xffffffffu) - 1 || cap < 9 || n > cap - 9 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(s), n, true)) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0; detail::put_u32_e(out+4, uint32_t(n+1), be);
        if (n) std::memcpy(out+8, s, n); out[8+n]=0; return 9 + n;
    }}
    static bool decode_string(const uint8_t *buf, size_t len, char *out, size_t cap, size_t &n) noexcept {{
        bool be = false; if (!hdr(buf, len, be) || len < 9) return false;
        uint32_t l = detail::get_u32_e(buf+4, be); if (!l || size_t(l) > len - 8) return false;
        size_t end = 8 + size_t(l);
        if (buf[end - 1] != 0 || !check_tail(buf[3], end, len)) return false;
        size_t sl = size_t(l - 1);
        if (sl > cap || (sl && !out) || !detail::valid_utf8(buf + 8, sl, true)) return false;
        if (sl) std::memcpy(out, buf+8, sl); n = sl; return true;
    }}
    static size_t encode_time(bool be, int32_t sec, uint32_t nsec, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 12) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_u32_e(out+4, uint32_t(sec), be); detail::put_u32_e(out+8, nsec, be); return 12;
    }}
    static bool decode_time(const uint8_t *buf, size_t len, int32_t &sec, uint32_t &nsec) noexcept {{
        bool be = false; if (!hdr_fixed(buf, len, be) || len != 12) return false;
        sec = int32_t(detail::get_u32_e(buf+4, be)); nsec = detail::get_u32_e(buf+8, be); return true;
    }}
    static size_t encode_header(bool be, int32_t sec, uint32_t nsec, const char *fid, size_t fl, uint8_t *out, size_t cap) noexcept {{
        if (!out || (fl && !fid) || fl > size_t(0xffffffffu) - 1 || cap < 17 || fl > cap - 17 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(fid), fl, true)) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_u32_e(out+4, uint32_t(sec), be); detail::put_u32_e(out+8, nsec, be); detail::put_u32_e(out+12, uint32_t(fl+1), be);
        if (fl) std::memcpy(out+16, fid, fl); out[16+fl]=0; return 17 + fl;
    }}
    static bool decode_header(const uint8_t *buf, size_t len, int32_t &sec, uint32_t &nsec, char *fid, size_t fcap, size_t &fl) noexcept {{
        bool be = false; if (!hdr(buf, len, be) || len < 17) return false;
        uint32_t l = detail::get_u32_e(buf+12, be); if (!l || size_t(l) > len - 16) return false;
        size_t end = 16 + size_t(l);
        if (buf[end - 1] != 0 || !check_tail(buf[3], end, len)) return false;
        size_t sl = size_t(l - 1);
        if (sl > fcap || (sl && !fid) || !detail::valid_utf8(buf + 16, sl, true)) return false;
        sec = int32_t(detail::get_u32_e(buf+4, be)); nsec = detail::get_u32_e(buf+8, be);
        if (sl) std::memcpy(fid, buf+16, sl); fl = sl; return true;
    }}
    static size_t encode_pose(bool be, const Pose &p, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 60) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_f64_e(out+4, p.position.x, be); detail::put_f64_e(out+12, p.position.y, be); detail::put_f64_e(out+20, p.position.z, be);
        detail::put_f64_e(out+28, p.orientation.x, be); detail::put_f64_e(out+36, p.orientation.y, be);
        detail::put_f64_e(out+44, p.orientation.z, be); detail::put_f64_e(out+52, p.orientation.w, be); return 60;
    }}
    static bool decode_pose(const uint8_t *buf, size_t len, Pose &p) noexcept {{
        bool be = false; if (!hdr_fixed(buf, len, be) || len != 60) return false;
        p.position = {{detail::get_f64_e(buf+4,be), detail::get_f64_e(buf+12,be), detail::get_f64_e(buf+20,be)}};
        p.orientation = {{detail::get_f64_e(buf+28,be), detail::get_f64_e(buf+36,be), detail::get_f64_e(buf+44,be), detail::get_f64_e(buf+52,be)}};
        return true;
    }}
    static size_t encode_twist(bool be, const Twist &t, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 52) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_f64_e(out+4, t.linear.x, be); detail::put_f64_e(out+12, t.linear.y, be); detail::put_f64_e(out+20, t.linear.z, be);
        detail::put_f64_e(out+28, t.angular.x, be); detail::put_f64_e(out+36, t.angular.y, be); detail::put_f64_e(out+44, t.angular.z, be); return 52;
    }}
    static bool decode_twist(const uint8_t *buf, size_t len, Twist &t) noexcept {{
        bool be = false; if (!hdr_fixed(buf, len, be) || len != 52) return false;
        t.linear = {{detail::get_f64_e(buf+4,be), detail::get_f64_e(buf+12,be), detail::get_f64_e(buf+20,be)}};
        t.angular = {{detail::get_f64_e(buf+28,be), detail::get_f64_e(buf+36,be), detail::get_f64_e(buf+44,be)}};
        return true;
    }}
    static size_t encode_set_bool_req(bool be, bool v, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 8) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0; out[4]=v?1:0; out[5]=0; out[6]=0; out[7]=0; return 8;
    }}
    static bool decode_set_bool_req(const uint8_t *buf, size_t len, bool &v) noexcept {{
        bool be = false; if (!hdr(buf, len, be)) return false;
        if (!((len == 5 && buf[3] == 0) ||
              (len == 8 && (buf[3] == 0 || buf[3] == 3) && buf[5] == 0 && buf[6] == 0 && buf[7] == 0))) return false;
        if (buf[4] > 1) return false;
        v = buf[4] != 0; return true;
    }}
    static size_t encode_set_bool_resp(bool be, bool ok, const char *m, size_t n, uint8_t *out, size_t cap) noexcept {{
        if (!out || (n && !m) || n > size_t(0xffffffffu) - 1 || cap < 13 || n > cap - 13 || !detail::valid_utf8(reinterpret_cast<const uint8_t *>(m), n, true)) return 0;
        out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0; out[4]=ok?1:0; out[5]=0; out[6]=0; out[7]=0;
        detail::put_u32_e(out+8, uint32_t(n+1), be); if (n) std::memcpy(out+12, m, n); out[12+n]=0; return 13 + n;
    }}
    static bool decode_set_bool_resp(const uint8_t *buf, size_t len, bool &ok, char *m, size_t cap, size_t &n) noexcept {{
        bool be = false; if (!hdr(buf, len, be) || len < 13 || buf[4] > 1 || buf[5] != 0 || buf[6] != 0 || buf[7] != 0) return false;
        uint32_t l = detail::get_u32_e(buf+8, be); if (!l || size_t(l) > len - 12) return false;
        size_t end = 12 + size_t(l);
        if (buf[end - 1] != 0 || !check_tail(buf[3], end, len)) return false;
        size_t ml = size_t(l - 1);
        if (ml > cap || (ml && !m) || !detail::valid_utf8(buf + 12, ml, true)) return false;
        ok = buf[4] != 0; if (ml) std::memcpy(m, buf+12, ml); n = ml; return true;
    }}
    static size_t encode_add_two_ints_req(bool be, int64_t a, int64_t b, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 20) return 0; out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_u64_e(out+4, uint64_t(a), be); detail::put_u64_e(out+12, uint64_t(b), be); return 20;
    }}
    static bool decode_add_two_ints_req(const uint8_t *buf, size_t len, int64_t &a, int64_t &b) noexcept {{
        bool be = false; if (!hdr_fixed(buf, len, be) || len != 20) return false;
        a = int64_t(detail::get_u64_e(buf+4, be)); b = int64_t(detail::get_u64_e(buf+12, be)); return true;
    }}
    static size_t encode_add_two_ints_resp(bool be, int64_t sum, uint8_t *out, size_t cap) noexcept {{
        if (!out || cap < 12) return 0; out[0]=0; out[1]=be?0:1; out[2]=0; out[3]=0;
        detail::put_u64_e(out+4, uint64_t(sum), be); return 12;
    }}
    static bool decode_add_two_ints_resp(const uint8_t *buf, size_t len, int64_t &sum) noexcept {{
        bool be = false; if (!hdr_fixed(buf, len, be) || len != 12) return false;
        sum = int64_t(detail::get_u64_e(buf+4, be)); return true;
    }}
}};

""" + _emit_cpp_schemas_and_counts(summary) + "\n\n" + "\n\n".join(facade_classes) + "\n\n} } // namespace uwrosv2::universal\n"


def _emit_cpp_schemas_and_counts(summary: dict) -> str:
    dom_body = build_c_string_match_switch(
        [(d, f'{len(summary["domain_ops"][d])}u') for d in summary["domains"]],
        eq_fn="detail::eq_bytes",
        var="domain_name",
        default_expr="0u",
        suffix="u",
    )
    sch_body = build_c_string_match_switch(
        [(s["name"], f'{s["field_count"]}u') for s in summary["schema_details"]],
        eq_fn="detail::eq_bytes",
        var="schema_name",
        default_expr="0u",
        suffix="u",
    )
    return f"""
inline uint32_t domain_op_count(const char *domain_name) noexcept {{
{dom_body}
}}
inline uint32_t schema_field_count(const char *schema_name) noexcept {{
{sch_body}
}}
struct RequestKey {{ uint64_t session = 0; uint64_t sequence = 0; }};
struct Stamp {{ uint64_t clock = 0; uint64_t epoch = 0; int64_t nanoseconds = 0; }};
struct CreationReceipt {{ uint64_t key = 0; uint64_t request = 0; uint64_t state = 0; uint64_t status = 0; uint64_t effect = 0; bool cleanup_debt = false; }};
struct ReservationRef {{ uint64_t endpoint = 0; uint64_t provider_generation = 0; uint64_t sequence = 0; uint64_t nonce = 0; }};
struct ReadyRecord {{ uint64_t source = 0; uint64_t token = 0; uint64_t events = 0; uint64_t sequence = 0; }};
struct ClockSample {{ int64_t now = 0; uint64_t epoch = 0; bool started = false; uint64_t kind = 0; }};
struct TimerSample {{ int64_t expected = 0; int64_t actual = 0; uint64_t occurrences = 0; uint64_t clock_epoch = 0; }};
struct ArtifactCacheReceipt {{ uint64_t words[9] = {{0}}; }};

inline size_t encode_creation_receipt(const CreationReceipt &v, uint8_t *out, size_t cap) noexcept {{
    if (!out || cap < 48u) return 0u;
    WireWriter w(out, cap);
    w.write_u64(v.key); w.write_u64(v.request); w.write_u64(v.state);
    w.write_u64(v.status); w.write_u64(v.effect); w.write_u64(v.cleanup_debt ? 1u : 0u);
    return w.pos;
}}
inline bool decode_creation_receipt(const uint8_t *buf, size_t len, CreationReceipt &out) noexcept {{
    if (!buf || len != 48u) return false;
    uint64_t cd = 0u; WireReader r(buf, len);
    if (!r.read_u64(out.key) || !r.read_u64(out.request) || !r.read_u64(out.state) || !r.read_u64(out.status) || !r.read_u64(out.effect) || !r.read_u64(cd)) return false;
    out.cleanup_debt = (cd != 0u); return true;
}}
inline size_t encode_reservation_ref(const ReservationRef &v, uint8_t *out, size_t cap) noexcept {{
    if (!out || cap < 32u) return 0u;
    WireWriter w(out, cap); w.write_u64(v.endpoint); w.write_u64(v.provider_generation); w.write_u64(v.sequence); w.write_u64(v.nonce);
    return w.pos;
}}
inline bool decode_reservation_ref(const uint8_t *buf, size_t len, ReservationRef &out) noexcept {{
    if (!buf || len != 32u) return false;
    WireReader r(buf, len);
    return r.read_u64(out.endpoint) && r.read_u64(out.provider_generation) && r.read_u64(out.sequence) && r.read_u64(out.nonce);
}}
inline size_t encode_ready_record(const ReadyRecord &v, uint8_t *out, size_t cap) noexcept {{
    if (!out || cap < 32u) return 0u;
    WireWriter w(out, cap); w.write_u64(v.source); w.write_u64(v.token); w.write_u64(v.events); w.write_u64(v.sequence);
    return w.pos;
}}
inline bool decode_ready_record(const uint8_t *buf, size_t len, ReadyRecord &out) noexcept {{
    if (!buf || len != 32u) return false;
    WireReader r(buf, len);
    return r.read_u64(out.source) && r.read_u64(out.token) && r.read_u64(out.events) && r.read_u64(out.sequence);
}}
"""


def _emit_objc(summary: dict) -> str:
    fac_wrappers = []
    for cls, _dom, _doc in summary["facades"]:
        fn = cls.lower()
        for m_name, _op_name in summary["facade_methods"].get(cls, ()):
            fac_wrappers.append(
                f"static inline uwrosv2_transfer uwr_{fn}_{m_name}(const uwrosv2_hl_{fn}_t *self, uwrosv2_input req, uwrosv2_output out) {{\n"
                f"    return uwrosv2_hl_{fn}_{m_name}(self, req, out);\n"
                "}"
            )
    return (
        "// Generated by src/abi/generate_language_bindings.py.\n"
        "#pragma once\n"
        '#include "Scene.h"\n'
        "#include <uwrosv2/universal.h>\n"
        f"#define UWR_DOMAIN_COUNT {summary['domain_count']}u\n"
        f"#define UWR_OPERATION_COUNT {summary['operation_count']}u\n"
        f"#define UWR_STATUS_COUNT {summary['status_count']}u\n"
        f"#define UWR_SCHEMA_COUNT {summary['schema_count']}u\n"
        f"#define UWR_FACADE_COUNT {len(summary['facades'])}u\n"
        "static inline uint32_t uwr_domain_op_count(const char *domain_name) { return uwrosv2_hl_domain_op_count(domain_name); }\n"
        "static inline uint32_t uwr_schema_field_count(const char *schema_name) { return uwrosv2_hl_schema_field_count(schema_name); }\n"
        + "\n".join(fac_wrappers) + "\n"
    )


def _emit_objcpp(summary: dict) -> tuple[str, str]:
    dom_includes = "\n".join(f'#include "{_camel_u(d)}.hh"' for d in summary["domains"])
    dom_using = "\n".join(f"namespace {d} {{ using namespace ::uwrosv2::{d}; }}" for d in summary["domains"])
    scene_hh = (
        "// Generated by src/abi/generate_language_bindings.py.\n"
        "#pragma once\n"
        "#include <uwrosv2/scene.h>\n"
        "#include <uwrosv2/scene.hpp>\n"
        '#include "Wire.hh"\n'
        '#include "Owner.hh"\n'
        + dom_includes + "\n"
        '#include "Universal.hh"\n'
        "#ifdef __OBJC__\n"
        "#include <uwrosv2/objc/Scene.h>\n"
        "#include <uwrosv2/objc/Universal.h>\n"
        "#endif\n"
        "namespace uwrosv2_objcpp {\n"
        "inline uint32_t abi() noexcept { return uwrosv2_abi(); }\n"
        "} // namespace uwrosv2_objcpp\n"
    )
    univ_hh = (
        "// Generated by src/abi/generate_language_bindings.py.\n"
        "#pragma once\n"
        "#include <uwrosv2/universal.hpp>\n"
        "namespace uwrosv2_objcpp {\n"
        "namespace domains {\n"
        + dom_using + "\n"
        "}\n"
        "namespace universal {\n"
        "using namespace ::uwrosv2::universal;\n"
        "}\n"
        "} // namespace uwrosv2_objcpp\n"
    )
    return scene_hh, univ_hh


def _emit_rust(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    dom_match = " | ".join(f'"{d}"' for d in summary["domains"])
    op_match = " | ".join(f'"{o}"' for o in summary["operations"])
    sch_match = " | ".join(f'"{s}"' for s in summary["schemas"])
    op_doms = _op_domain_map(summary)
    op_mems = _op_member_map(summary)
    status_arms = "\n".join(f'        {v} => "{k}",' for k, v in summary["statuses"])
    dom_mods = "\n".join(f"    pub use crate::{d};" for d in summary["domains"])
    dom_cnt_arms = "\n".join(f'        "{d}" => {len(summary["domain_ops"][d])},' for d in summary["domains"])
    dom_ops_arms = "\n".join(
        f'        "{d}" => &[{", ".join(repr(op).replace(chr(39), chr(34)) for op in summary["domain_ops"][d])}],'
        for d in summary["domains"]
    )
    sch_cnt_arms = "\n".join(f'        "{s["name"]}" => {s["field_count"]},' for s in summary["schema_details"])
    facade_blocks = []
    for cls, dom, doc in summary["facades"]:
        methods = []
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            od = op_doms[op_name]
            om = op_mems[op_name]
            methods.append(
                f"    pub fn {m_name}(&self, request: &[u8], output: &mut [u8]) -> crate::Result<usize> {{\n"
                "        let mut length = [0u8; 8];\n"
                "        let code = unsafe {\n"
                f"            crate::{od}::ffi::{om}(self.cap, 0, crate::base::address(request.as_ptr()), request.len() as u64, crate::base::address(output.as_mut_ptr()), output.len() as u64, crate::base::address(length.as_mut_ptr()))\n"
                "        };\n"
                "        crate::base::finish(code, length, output.len())\n"
                "    }"
            )
        facade_blocks.append(
            f"/// {doc}.\n#[derive(Clone, Copy, Debug, PartialEq, Eq)]\npub struct {cls} {{\n"
            f"    pub cap: u64,\n    pub handle: u64,\n    pub generation: u64,\n    pub seq: u64,\n}}\n"
            f"impl {cls} {{\n"
            f"    pub const DOMAIN: &'static str = \"{dom}\";\n"
            f"    pub const fn new(cap: u64, handle: u64) -> Self {{ Self {{ cap, handle, generation: 0, seq: 0 }} }}\n"
            f"    pub fn next_seq(&mut self) -> u64 {{ self.seq += 1; self.seq }}\n"
            + "\n".join(methods) + "\n}"
        )
    facades = "\n\n".join(facade_blocks) + f"""

pub mod domains {{
{dom_mods}
}}

pub fn domain_op_count(domain: &str) -> usize {{
    match domain {{
{dom_cnt_arms}
        _ => 0,
    }}
}}
pub fn domain_operations(domain: &str) -> &'static [&'static str] {{
    match domain {{
{dom_ops_arms}
        _ => &[],
    }}
}}
pub fn schema_field_count(schema: &str) -> usize {{
    match schema {{
{sch_cnt_arms}
        _ => 0,
    }}
}}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct RequestKey {{ pub session: u64, pub sequence: u64 }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Stamp {{ pub clock: u64, pub epoch: u64, pub nanoseconds: i64 }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CreationReceipt {{ pub key: u64, pub request: u64, pub state: u64, pub status: u64, pub effect: u64, pub cleanup_debt: bool }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ReservationRef {{ pub endpoint: u64, pub provider_generation: u64, pub sequence: u64, pub nonce: u64 }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ReadyRecord {{ pub source: u64, pub token: u64, pub events: u64, pub sequence: u64 }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct ClockSample {{ pub now: i64, pub epoch: u64, pub started: bool, pub kind: u64 }}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct TimerSample {{ pub expected: i64, pub actual: i64, pub occurrences: u64, pub clock_epoch: u64 }}

impl CreationReceipt {{
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 48 {{ return None; }}
        put_u64_e(&mut out[0..], self.key, false); put_u64_e(&mut out[8..], self.request, false);
        put_u64_e(&mut out[16..], self.state, false); put_u64_e(&mut out[24..], self.status, false);
        put_u64_e(&mut out[32..], self.effect, false); put_u64_e(&mut out[40..], u64::from(self.cleanup_debt), false);
        Some(48)
    }}
    pub fn decode(buf: &[u8]) -> Option<Self> {{
        if buf.len() != 48 {{ return None; }}
        Some(Self {{
            key: get_u64_e(&buf[0..], false), request: get_u64_e(&buf[8..], false),
            state: get_u64_e(&buf[16..], false), status: get_u64_e(&buf[24..], false),
            effect: get_u64_e(&buf[32..], false), cleanup_debt: get_u64_e(&buf[40..], false) != 0,
        }})
    }}
}}
impl ReservationRef {{
    pub fn encode(&self, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 32 {{ return None; }}
        put_u64_e(&mut out[0..], self.endpoint, false); put_u64_e(&mut out[8..], self.provider_generation, false);
        put_u64_e(&mut out[16..], self.sequence, false); put_u64_e(&mut out[24..], self.nonce, false);
        Some(32)
    }}
    pub fn decode(buf: &[u8]) -> Option<Self> {{
        if buf.len() != 32 {{ return None; }}
        Some(Self {{ endpoint: get_u64_e(&buf[0..], false), provider_generation: get_u64_e(&buf[8..], false), sequence: get_u64_e(&buf[16..], false), nonce: get_u64_e(&buf[24..], false) }})
    }}
}}"""
    return f"""// Generated by src/abi/generate_language_bindings.py.
//! Universal #![no_std] ROS 1 / ROS 2 / SE(3) TF2 / 38-domain high-level u2rosv2 API.

pub const DOMAIN_COUNT: usize = {summary['domain_count']};
pub const OPERATION_COUNT: usize = {summary['operation_count']};
pub const STATUS_COUNT: usize = {summary['status_count']};
pub const SCHEMA_COUNT: usize = {summary['schema_count']};

pub const DOMAINS: [&str; {summary['domain_count']}] = [{dom_arr}];
pub const OPERATIONS: [&str; {summary['operation_count']}] = [{op_arr}];
pub const SCHEMAS: [&str; {summary['schema_count']}] = [{sch_arr}];

pub fn has_domain(name: &str) -> bool {{ matches!(name, {dom_match}) }}
pub fn has_operation(name: &str) -> bool {{ matches!(name, {op_match}) }}
pub fn has_schema(name: &str) -> bool {{ matches!(name, {sch_match}) }}
pub const fn status_name(code: u32) -> &'static str {{
    match code {{
{status_arms}
        _ => "unknown",
    }}
}}

#[inline] fn put_u32_e(dst: &mut [u8], v: u32, be: bool) {{
    let b = if be {{ v.to_be_bytes() }} else {{ v.to_le_bytes() }}; dst[..4].copy_from_slice(&b);
}}
#[inline] fn get_u32_e(src: &[u8], be: bool) -> u32 {{
    let b = [src[0], src[1], src[2], src[3]]; if be {{ u32::from_be_bytes(b) }} else {{ u32::from_le_bytes(b) }}
}}
#[inline] fn put_u64_e(dst: &mut [u8], v: u64, be: bool) {{
    let b = if be {{ v.to_be_bytes() }} else {{ v.to_le_bytes() }}; dst[..8].copy_from_slice(&b);
}}
#[inline] fn get_u64_e(src: &[u8], be: bool) -> u64 {{
    let b = [src[0], src[1], src[2], src[3], src[4], src[5], src[6], src[7]];
    if be {{ u64::from_be_bytes(b) }} else {{ u64::from_le_bytes(b) }}
}}
#[inline] fn put_f64_e(dst: &mut [u8], v: f64, be: bool) {{ put_u64_e(dst, v.to_bits(), be); }}
#[inline] fn get_f64_e(src: &[u8], be: bool) -> f64 {{ f64::from_bits(get_u64_e(src, be)) }}
#[inline] fn valid_utf8(s: &[u8], forbid_nul: bool) -> bool {{
    (!forbid_nul || !s.contains(&0)) && core::str::from_utf8(s).is_ok()
}}

#[derive(Clone, Copy, Debug, PartialEq)] pub struct Vec3 {{ pub x: f64, pub y: f64, pub z: f64 }}
#[derive(Clone, Copy, Debug, PartialEq)] pub struct Quaternion {{ pub x: f64, pub y: f64, pub z: f64, pub w: f64 }}
#[derive(Clone, Copy, Debug, PartialEq)] pub struct Pose {{ pub position: Vec3, pub orientation: Quaternion }}
#[derive(Clone, Copy, Debug, PartialEq)] pub struct Twist {{ pub linear: Vec3, pub angular: Vec3 }}

pub fn tf2_compose(a: &Pose, b: &Pose) -> Pose {{
    let (px, py, pz) = (b.position.x, b.position.y, b.position.z);
    let (ax, ay, az, aw) = (a.orientation.x, a.orientation.y, a.orientation.z, a.orientation.w);
    let cx = ay * pz - az * py + aw * px;
    let cy = az * px - ax * pz + aw * py;
    let cz = ax * py - ay * px + aw * pz;
    let (bx, by, bz, bw) = (b.orientation.x, b.orientation.y, b.orientation.z, b.orientation.w);
    Pose {{
        position: Vec3 {{
            x: a.position.x + px + 2.0 * (ay * cz - az * cy),
            y: a.position.y + py + 2.0 * (az * cx - ax * cz),
            z: a.position.z + pz + 2.0 * (ax * cy - ay * cx),
        }},
        orientation: Quaternion {{
            x: aw * bx + ax * bw + ay * bz - az * by,
            y: aw * by - ax * bz + ay * bw + az * bx,
            z: aw * bz + ax * by - ay * bx + az * bw,
            w: aw * bw - ax * bx - ay * by - az * bz,
        }},
    }}
}}

pub mod ros1 {{
    use super::*;
    pub fn encode_string(s: &[u8], out: &mut [u8]) -> Option<usize> {{
        if s.len() > u32::MAX as usize || !valid_utf8(s, false) {{ return None; }}
        let n = 4usize.checked_add(s.len())?; if out.len() < n {{ return None; }}
        put_u32_e(out, s.len() as u32, false); out[4..n].copy_from_slice(s); Some(n)
    }}
    pub fn decode_string(buf: &[u8]) -> Option<&[u8]> {{
        if buf.len() < 4 {{ return None; }}
        let n = get_u32_e(buf, false) as usize;
        if n != buf.len() - 4 || !valid_utf8(&buf[4..], false) {{ return None; }} Some(&buf[4..])
    }}
    pub fn encode_time(sec: i32, nsec: u32, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 8 {{ return None; }} put_u32_e(out, sec as u32, false); put_u32_e(&mut out[4..], nsec, false); Some(8)
    }}
    pub fn decode_time(buf: &[u8]) -> Option<(i32, u32)> {{
        if buf.len() != 8 {{ return None; }} Some((get_u32_e(buf, false) as i32, get_u32_e(&buf[4..], false)))
    }}
    pub fn encode_header(seq: u32, sec: i32, nsec: u32, fid: &[u8], out: &mut [u8]) -> Option<usize> {{
        if fid.len() > u32::MAX as usize || !valid_utf8(fid, false) {{ return None; }}
        let n = 16usize.checked_add(fid.len())?; if out.len() < n {{ return None; }}
        put_u32_e(out, seq, false); put_u32_e(&mut out[4..], sec as u32, false);
        put_u32_e(&mut out[8..], nsec, false); put_u32_e(&mut out[12..], fid.len() as u32, false);
        out[16..n].copy_from_slice(fid); Some(n)
    }}
    pub fn decode_header(buf: &[u8]) -> Option<(u32, i32, u32, &[u8])> {{
        if buf.len() < 16 {{ return None; }} let n = get_u32_e(&buf[12..], false) as usize;
        if n != buf.len() - 16 || !valid_utf8(&buf[16..], false) {{ return None; }}
        Some((get_u32_e(buf, false), get_u32_e(&buf[4..], false) as i32, get_u32_e(&buf[8..], false), &buf[16..]))
    }}
    pub fn encode_pose(p: &Pose, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 56 {{ return None; }}
        put_f64_e(out, p.position.x, false); put_f64_e(&mut out[8..], p.position.y, false); put_f64_e(&mut out[16..], p.position.z, false);
        put_f64_e(&mut out[24..], p.orientation.x, false); put_f64_e(&mut out[32..], p.orientation.y, false);
        put_f64_e(&mut out[40..], p.orientation.z, false); put_f64_e(&mut out[48..], p.orientation.w, false); Some(56)
    }}
    pub fn decode_pose(buf: &[u8]) -> Option<Pose> {{
        if buf.len() != 56 {{ return None; }}
        Some(Pose {{
            position: Vec3 {{ x: get_f64_e(buf, false), y: get_f64_e(&buf[8..], false), z: get_f64_e(&buf[16..], false) }},
            orientation: Quaternion {{ x: get_f64_e(&buf[24..], false), y: get_f64_e(&buf[32..], false), z: get_f64_e(&buf[40..], false), w: get_f64_e(&buf[48..], false) }},
        }})
    }}
    pub fn encode_twist(t: &Twist, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 48 {{ return None; }}
        put_f64_e(out, t.linear.x, false); put_f64_e(&mut out[8..], t.linear.y, false); put_f64_e(&mut out[16..], t.linear.z, false);
        put_f64_e(&mut out[24..], t.angular.x, false); put_f64_e(&mut out[32..], t.angular.y, false); put_f64_e(&mut out[40..], t.angular.z, false); Some(48)
    }}
    pub fn decode_twist(buf: &[u8]) -> Option<Twist> {{
        if buf.len() != 48 {{ return None; }}
        Some(Twist {{
            linear: Vec3 {{ x: get_f64_e(buf, false), y: get_f64_e(&buf[8..], false), z: get_f64_e(&buf[16..], false) }},
            angular: Vec3 {{ x: get_f64_e(&buf[24..], false), y: get_f64_e(&buf[32..], false), z: get_f64_e(&buf[40..], false) }},
        }})
    }}
    pub fn encode_set_bool_req(v: bool, out: &mut [u8]) -> Option<usize> {{
        if out.is_empty() {{ return None; }} out[0] = u8::from(v); Some(1)
    }}
    pub fn decode_set_bool_req(buf: &[u8]) -> Option<bool> {{ if buf.len() == 1 && buf[0] <= 1 {{ Some(buf[0] != 0) }} else {{ None }} }}
    pub fn encode_set_bool_resp(ok: bool, m: &[u8], out: &mut [u8]) -> Option<usize> {{
        if m.len() > u32::MAX as usize || !valid_utf8(m, false) {{ return None; }}
        let n = 5usize.checked_add(m.len())?; if out.len() < n {{ return None; }}
        out[0] = u8::from(ok); put_u32_e(&mut out[1..], m.len() as u32, false); out[5..n].copy_from_slice(m); Some(n)
    }}
    pub fn decode_set_bool_resp(buf: &[u8]) -> Option<(bool, &[u8])> {{
        if buf.len() < 5 || buf[0] > 1 {{ return None; }} let n = get_u32_e(&buf[1..], false) as usize;
        if n != buf.len() - 5 || !valid_utf8(&buf[5..], false) {{ return None; }} Some((buf[0] != 0, &buf[5..]))
    }}
    pub fn encode_add_two_ints_req(a: i64, b: i64, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 16 {{ return None; }} put_u64_e(out, a as u64, false); put_u64_e(&mut out[8..], b as u64, false); Some(16)
    }}
    pub fn decode_add_two_ints_req(buf: &[u8]) -> Option<(i64, i64)> {{
        if buf.len() != 16 {{ return None; }} Some((get_u64_e(buf, false) as i64, get_u64_e(&buf[8..], false) as i64))
    }}
    pub fn encode_add_two_ints_resp(s: i64, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 8 {{ return None; }} put_u64_e(out, s as u64, false); Some(8)
    }}
    pub fn decode_add_two_ints_resp(buf: &[u8]) -> Option<i64> {{
        if buf.len() != 8 {{ return None; }} Some(get_u64_e(buf, false) as i64)
    }}
}}

pub mod cdr1 {{
    use super::*;
    fn hdr(buf: &[u8]) -> Option<bool> {{
        if buf.len() < 4 || buf[0] != 0 || buf[1] > 1 || buf[2] != 0 || buf[3] > 3 {{ return None; }} Some(buf[1] == 0)
    }}
    fn hdr_fixed(buf: &[u8]) -> Option<bool> {{
        if buf.len() < 4 || buf[0] != 0 || buf[1] > 1 || buf[2] != 0 || buf[3] != 0 {{ return None; }} Some(buf[1] == 0)
    }}
    fn check_tail(tail: u8, end: usize, len: usize) -> bool {{
        let left = len - end;
        let exp_tail = (4 - ((end - 4) & 3)) & 3;
        left <= 3 && usize::from(tail) == left && (tail == 0 || usize::from(tail) == exp_tail)
    }}
    pub fn encode_string(be: bool, s: &[u8], out: &mut [u8]) -> Option<usize> {{
        if s.len() >= u32::MAX as usize || !valid_utf8(s, true) {{ return None; }}
        let n = 9usize.checked_add(s.len())?; if out.len() < n {{ return None; }}
        out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0; put_u32_e(&mut out[4..], (s.len() + 1) as u32, be);
        out[8..8+s.len()].copy_from_slice(s); out[8+s.len()]=0; Some(n)
    }}
    pub fn decode_string(buf: &[u8]) -> Option<&[u8]> {{
        let be = hdr(buf)?; if buf.len() < 9 {{ return None; }}
        let l = get_u32_e(&buf[4..], be) as usize;
        if l == 0 || l > buf.len() - 8 {{ return None; }}
        let end = 8 + l;
        if buf[end - 1] != 0 || !check_tail(buf[3], end, buf.len()) || !valid_utf8(&buf[8..end - 1], true) {{ return None; }}
        Some(&buf[8..end - 1])
    }}
    pub fn encode_time(be: bool, sec: i32, nsec: u32, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 12 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_u32_e(&mut out[4..], sec as u32, be); put_u32_e(&mut out[8..], nsec, be); Some(12)
    }}
    pub fn decode_time(buf: &[u8]) -> Option<(i32, u32)> {{
        let be = hdr_fixed(buf)?; if buf.len() != 12 {{ return None; }}
        Some((get_u32_e(&buf[4..], be) as i32, get_u32_e(&buf[8..], be)))
    }}
    pub fn encode_header(be: bool, sec: i32, nsec: u32, fid: &[u8], out: &mut [u8]) -> Option<usize> {{
        if fid.len() >= u32::MAX as usize || !valid_utf8(fid, true) {{ return None; }}
        let n = 17usize.checked_add(fid.len())?; if out.len() < n {{ return None; }}
        out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_u32_e(&mut out[4..], sec as u32, be); put_u32_e(&mut out[8..], nsec, be);
        put_u32_e(&mut out[12..], (fid.len()+1) as u32, be); out[16..16+fid.len()].copy_from_slice(fid); out[16+fid.len()]=0; Some(n)
    }}
    pub fn decode_header(buf: &[u8]) -> Option<(i32, u32, &[u8])> {{
        let be = hdr(buf)?; if buf.len() < 17 {{ return None; }} let l = get_u32_e(&buf[12..], be) as usize;
        if l == 0 || l > buf.len() - 16 {{ return None; }}
        let end = 16 + l;
        if buf[end - 1] != 0 || !check_tail(buf[3], end, buf.len()) || !valid_utf8(&buf[16..end - 1], true) {{ return None; }}
        Some((get_u32_e(&buf[4..], be) as i32, get_u32_e(&buf[8..], be), &buf[16..end - 1]))
    }}
    pub fn encode_pose(be: bool, p: &Pose, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 60 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_f64_e(&mut out[4..], p.position.x, be); put_f64_e(&mut out[12..], p.position.y, be); put_f64_e(&mut out[20..], p.position.z, be);
        put_f64_e(&mut out[28..], p.orientation.x, be); put_f64_e(&mut out[36..], p.orientation.y, be);
        put_f64_e(&mut out[44..], p.orientation.z, be); put_f64_e(&mut out[52..], p.orientation.w, be); Some(60)
    }}
    pub fn decode_pose(buf: &[u8]) -> Option<Pose> {{
        let be = hdr_fixed(buf)?; if buf.len() != 60 {{ return None; }}
        Some(Pose {{
            position: Vec3 {{ x: get_f64_e(&buf[4..], be), y: get_f64_e(&buf[12..], be), z: get_f64_e(&buf[20..], be) }},
            orientation: Quaternion {{ x: get_f64_e(&buf[28..], be), y: get_f64_e(&buf[36..], be), z: get_f64_e(&buf[44..], be), w: get_f64_e(&buf[52..], be) }},
        }})
    }}
    pub fn encode_twist(be: bool, t: &Twist, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 52 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_f64_e(&mut out[4..], t.linear.x, be); put_f64_e(&mut out[12..], t.linear.y, be); put_f64_e(&mut out[20..], t.linear.z, be);
        put_f64_e(&mut out[28..], t.angular.x, be); put_f64_e(&mut out[36..], t.angular.y, be); put_f64_e(&mut out[44..], t.angular.z, be); Some(52)
    }}
    pub fn decode_twist(buf: &[u8]) -> Option<Twist> {{
        let be = hdr_fixed(buf)?; if buf.len() != 52 {{ return None; }}
        Some(Twist {{
            linear: Vec3 {{ x: get_f64_e(&buf[4..], be), y: get_f64_e(&buf[12..], be), z: get_f64_e(&buf[20..], be) }},
            angular: Vec3 {{ x: get_f64_e(&buf[28..], be), y: get_f64_e(&buf[36..], be), z: get_f64_e(&buf[44..], be) }},
        }})
    }}
    pub fn encode_set_bool_req(be: bool, v: bool, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 8 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        out[4]=u8::from(v); out[5]=0; out[6]=0; out[7]=0; Some(8)
    }}
    pub fn decode_set_bool_req(buf: &[u8]) -> Option<bool> {{
        let _be = hdr(buf)?;
        let ok = (buf.len() == 5 && buf[3] == 0)
            || (buf.len() == 8 && (buf[3] == 0 || buf[3] == 3) && buf[5] == 0 && buf[6] == 0 && buf[7] == 0);
        if !ok || buf[4] > 1 {{ return None; }}
        Some(buf[4] != 0)
    }}
    pub fn encode_set_bool_resp(be: bool, ok: bool, m: &[u8], out: &mut [u8]) -> Option<usize> {{
        if m.len() >= u32::MAX as usize || !valid_utf8(m, true) {{ return None; }}
        let n = 13usize.checked_add(m.len())?; if out.len() < n {{ return None; }}
        out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0; out[4]=u8::from(ok); out[5]=0; out[6]=0; out[7]=0;
        put_u32_e(&mut out[8..], (m.len()+1) as u32, be); out[12..12+m.len()].copy_from_slice(m); out[12+m.len()]=0; Some(n)
    }}
    pub fn decode_set_bool_resp(buf: &[u8]) -> Option<(bool, &[u8])> {{
        let be = hdr(buf)?; if buf.len() < 13 || buf[4] > 1 || buf[5] != 0 || buf[6] != 0 || buf[7] != 0 {{ return None; }}
        let l = get_u32_e(&buf[8..], be) as usize;
        if l == 0 || l > buf.len() - 12 {{ return None; }}
        let end = 12 + l;
        if buf[end - 1] != 0 || !check_tail(buf[3], end, buf.len()) || !valid_utf8(&buf[12..end - 1], true) {{ return None; }}
        Some((buf[4] != 0, &buf[12..end - 1]))
    }}
    pub fn encode_add_two_ints_req(be: bool, a: i64, b: i64, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 20 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_u64_e(&mut out[4..], a as u64, be); put_u64_e(&mut out[12..], b as u64, be); Some(20)
    }}
    pub fn decode_add_two_ints_req(buf: &[u8]) -> Option<(i64, i64)> {{
        let be = hdr_fixed(buf)?; if buf.len() != 20 {{ return None; }}
        Some((get_u64_e(&buf[4..], be) as i64, get_u64_e(&buf[12..], be) as i64))
    }}
    pub fn encode_add_two_ints_resp(be: bool, s: i64, out: &mut [u8]) -> Option<usize> {{
        if out.len() < 12 {{ return None; }} out[0]=0; out[1]=u8::from(!be); out[2]=0; out[3]=0;
        put_u64_e(&mut out[4..], s as u64, be); Some(12)
    }}
    pub fn decode_add_two_ints_resp(buf: &[u8]) -> Option<i64> {{
        let be = hdr_fixed(buf)?; if buf.len() != 12 {{ return None; }} Some(get_u64_e(&buf[4..], be) as i64)
    }}
}}

{facades}
"""


def _emit_go(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    status_cases = "\n".join(f'\tcase {v}: return "{k}"' for k, v in summary["statuses"])
    dom_cnt_cases = "\n".join(f'\tcase "{d}": return {len(summary["domain_ops"][d])}' for d in summary["domains"])
    dom_ops_cases = "\n".join(
        f'\tcase "{d}": return []string{{{", ".join(chr(34)+op+chr(34) for op in summary["domain_ops"][d])}}}'
        for d in summary["domains"]
    )
    sch_cnt_cases = "\n".join(f'\tcase "{s["name"]}": return {s["field_count"]}' for s in summary["schema_details"])
    facades = "\n".join(
        f"// {cls}: {doc}.\n"
        f"type {cls} struct {{ Cap, Handle, Generation, Seq uint64 }}\n"
        f"func ({cls}) Domain() string {{ return \"{dom}\" }}\n"
        f"func (s *{cls}) NextSeq() uint64 {{ s.Seq++; return s.Seq }}"
        for cls, dom, doc in summary["facades"]
    ) + f"""

func DomainOpCount(domain string) int {{
\tswitch domain {{
{dom_cnt_cases}
\tdefault: return 0
\t}}
}}
func DomainOperations(domain string) []string {{
\tswitch domain {{
{dom_ops_cases}
\tdefault: return nil
\t}}
}}
func SchemaFieldCount(schema string) int {{
\tswitch schema {{
{sch_cnt_cases}
\tdefault: return 0
\t}}
}}

type RequestKey struct {{ Session, Sequence uint64 }}
type Stamp struct {{ Clock, Epoch uint64; Nanoseconds int64 }}
type CreationReceipt struct {{ Key, Request, State, Status, Effect uint64; CleanupDebt bool }}
type ReservationRef struct {{ Endpoint, ProviderGeneration, Sequence, Nonce uint64 }}
type ReadyRecord struct {{ Source, Token, Events, Sequence uint64 }}
type ClockSample struct {{ Now int64; Epoch uint64; Started bool; Kind uint64 }}
type TimerSample struct {{ Expected, Actual int64; Occurrences, ClockEpoch uint64 }}

func (r CreationReceipt) Encode() []byte {{
\tout := make([]byte, 48)
\tputU64(out[0:], r.Key, false); putU64(out[8:], r.Request, false); putU64(out[16:], r.State, false)
\tputU64(out[24:], r.Status, false); putU64(out[32:], r.Effect, false)
\tvar cd uint64; if r.CleanupDebt {{ cd = 1 }}; putU64(out[40:], cd, false); return out
}}
func DecodeCreationReceipt(b []byte) (CreationReceipt, bool) {{
\tvar r CreationReceipt; if len(b) != 48 {{ return r, false }}
\tr.Key, r.Request, r.State = getU64(b[0:], false), getU64(b[8:], false), getU64(b[16:], false)
\tr.Status, r.Effect = getU64(b[24:], false), getU64(b[32:], false)
\tr.CleanupDebt = getU64(b[40:], false) != 0; return r, true
}}
func (r ReservationRef) Encode() []byte {{
\tout := make([]byte, 32)
\tputU64(out[0:], r.Endpoint, false); putU64(out[8:], r.ProviderGeneration, false)
\tputU64(out[16:], r.Sequence, false); putU64(out[24:], r.Nonce, false); return out
}}
func DecodeReservationRef(b []byte) (ReservationRef, bool) {{
\tvar r ReservationRef; if len(b) != 32 {{ return r, false }}
\tr.Endpoint, r.ProviderGeneration = getU64(b[0:], false), getU64(b[8:], false)
\tr.Sequence, r.Nonce = getU64(b[16:], false), getU64(b[24:], false); return r, true
}}"""
    return f"""// Generated by src/abi/generate_language_bindings.py.
package u2rosv2

import (
\t"math"
\t"unicode/utf8"
)

const (
\tDomainCount    = {summary['domain_count']}
\tOperationCount = {summary['operation_count']}
\tStatusCount    = {summary['status_count']}
\tSchemaCount    = {summary['schema_count']}
)

var Domains = [{summary['domain_count']}]string{{{dom_arr}}}
var Operations = [{summary['operation_count']}]string{{{op_arr}}}
var Schemas = [{summary['schema_count']}]string{{{sch_arr}}}

func HasDomain(name string) bool {{
\tswitch name {{
\tcase {dom_arr}: return true
\tdefault: return false
\t}}
}}
func HasOperation(name string) bool {{
\tswitch name {{
\tcase {op_arr}: return true
\tdefault: return false
\t}}
}}
func HasSchema(name string) bool {{
\tswitch name {{
\tcase {sch_arr}: return true
\tdefault: return false
\t}}
}}
func StatusName(code uint32) string {{
\tswitch code {{
{status_cases}
\tdefault: return "unknown"
\t}}
}}

func putU32(b []byte, v uint32, be bool) {{
\tif be {{ b[0], b[1], b[2], b[3] = byte(v>>24), byte(v>>16), byte(v>>8), byte(v) }} else {{ b[0], b[1], b[2], b[3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24) }}
}}
func getU32(b []byte, be bool) uint32 {{
\t_ = b[3]
\tif be {{ return uint32(b[0])<<24 | uint32(b[1])<<16 | uint32(b[2])<<8 | uint32(b[3]) }}
\treturn uint32(b[0]) | uint32(b[1])<<8 | uint32(b[2])<<16 | uint32(b[3])<<24
}}
func putU64(b []byte, v uint64, be bool) {{
\t_ = b[7]
\tif be {{
\t\tb[0], b[1], b[2], b[3] = byte(v>>56), byte(v>>48), byte(v>>40), byte(v>>32)
\t\tb[4], b[5], b[6], b[7] = byte(v>>24), byte(v>>16), byte(v>>8), byte(v)
\t}} else {{
\t\tb[0], b[1], b[2], b[3] = byte(v), byte(v>>8), byte(v>>16), byte(v>>24)
\t\tb[4], b[5], b[6], b[7] = byte(v>>32), byte(v>>40), byte(v>>48), byte(v>>56)
\t}}
}}
func getU64(b []byte, be bool) uint64 {{
\t_ = b[7]
\tif be {{
\t\treturn uint64(b[0])<<56 | uint64(b[1])<<48 | uint64(b[2])<<40 | uint64(b[3])<<32 |
\t\t\tuint64(b[4])<<24 | uint64(b[5])<<16 | uint64(b[6])<<8 | uint64(b[7])
\t}}
\treturn uint64(b[0]) | uint64(b[1])<<8 | uint64(b[2])<<16 | uint64(b[3])<<24 |
\t\tuint64(b[4])<<32 | uint64(b[5])<<40 | uint64(b[6])<<48 | uint64(b[7])<<56
}}
func putF64(b []byte, v float64, be bool) {{ putU64(b, math.Float64bits(v), be) }}
func getF64(b []byte, be bool) float64 {{ return math.Float64frombits(getU64(b, be)) }}

type WireWriter struct {{ buf []byte }}
func NewWireWriter(capHint int) *WireWriter {{ if capHint < 0 {{ capHint = 0 }}; return &WireWriter{{buf: make([]byte, 0, capHint)}} }}
func (w *WireWriter) Bytes() []byte {{ return w.buf }}
func (w *WireWriter) WriteU32(v uint32) {{ var t [4]byte; putU32(t[:], v, false); w.buf = append(w.buf, t[:]...) }}
func (w *WireWriter) WriteU64(v uint64) {{ var t [8]byte; putU64(t[:], v, false); w.buf = append(w.buf, t[:]...) }}
func (w *WireWriter) WriteI64(v int64) {{ w.WriteU64(uint64(v)) }}
func (w *WireWriter) WriteF64(v float64) {{ w.WriteU64(math.Float64bits(v)) }}
func (w *WireWriter) WriteBlob(b []byte) {{ w.WriteU64(uint64(len(b))); w.buf = append(w.buf, b...) }}
func (w *WireWriter) WriteText(s string) bool {{ if !utf8.ValidString(s) {{ return false }}; w.WriteBlob([]byte(s)); return true }}

type WireReader struct {{ buf []byte; pos int }}
func NewWireReader(b []byte) *WireReader {{ return &WireReader{{buf: b}} }}
func (r *WireReader) ReadU32() (uint32, bool) {{ if r.pos < 0 || r.pos > len(r.buf) || len(r.buf)-r.pos < 4 {{ return 0, false }}; v := getU32(r.buf[r.pos:], false); r.pos += 4; return v, true }}
func (r *WireReader) ReadU64() (uint64, bool) {{ if r.pos < 0 || r.pos > len(r.buf) || len(r.buf)-r.pos < 8 {{ return 0, false }}; v := getU64(r.buf[r.pos:], false); r.pos += 8; return v, true }}
func (r *WireReader) ReadI64() (int64, bool) {{ u, ok := r.ReadU64(); return int64(u), ok }}
func (r *WireReader) ReadF64() (float64, bool) {{ u, ok := r.ReadU64(); return math.Float64frombits(u), ok }}
func (r *WireReader) ReadBlob() ([]byte, bool) {{
\tsaved := r.pos
\tn, ok := r.ReadU64(); if !ok || n > uint64(len(r.buf)-r.pos) {{ r.pos = saved; return nil, false }}
\ts := r.buf[r.pos : r.pos+int(n)]; r.pos += int(n); return s, true
}}
func (r *WireReader) ReadText() (string, bool) {{
\tsaved := r.pos
\tb, ok := r.ReadBlob(); if !ok || !utf8.Valid(b) {{ r.pos = saved; return "", false }}
\treturn string(b), true
}}
func (r *WireReader) Complete() bool {{ return r.pos == len(r.buf) }}

type Vec3 struct {{ X, Y, Z float64 }}
type Quaternion struct {{ X, Y, Z, W float64 }}
type Pose struct {{ Position Vec3; Orientation Quaternion }}
type Twist struct {{ Linear, Angular Vec3 }}

func Tf2Compose(a, b Pose) Pose {{
\tpx, py, pz := b.Position.X, b.Position.Y, b.Position.Z
\tax, ay, az, aw := a.Orientation.X, a.Orientation.Y, a.Orientation.Z, a.Orientation.W
\tcx := ay*pz - az*py + aw*px
\tcy := az*px - ax*pz + aw*py
\tcz := ax*py - ay*px + aw*pz
\tbx, by, bz, bw := b.Orientation.X, b.Orientation.Y, b.Orientation.Z, b.Orientation.W
\treturn Pose{{
\t\tPosition: Vec3{{a.Position.X + px + 2*(ay*cz-az*cy), a.Position.Y + py + 2*(az*cx-ax*cz), a.Position.Z + pz + 2*(ax*cy-ay*cx)}},
\t\tOrientation: Quaternion{{aw*bx + ax*bw + ay*bz - az*by, aw*by - ax*bz + ay*bw + az*bx, aw*bz + ax*by - ay*bx + az*bw, aw*bw - ax*bx - ay*by - az*bz}},
\t}}
}}

func hasZeroBytes(b []byte) bool {{ for _, c := range b {{ if c == 0 {{ return true }} }}; return false }}
func hasZeroStr(s string) bool {{ for i := 0; i < len(s); i++ {{ if s[i] == 0 {{ return true }} }}; return false }}

func Ros1EncodeString(s string) []byte {{ if uint64(len(s)) > 0xffffffff || !utf8.ValidString(s) {{ return nil }}; out := make([]byte, 4+len(s)); putU32(out, uint32(len(s)), false); copy(out[4:], s); return out }}
func Ros1DecodeString(b []byte) (string, bool) {{
\tif len(b) < 4 {{ return "", false }}; n := uint64(getU32(b, false))
\tif n != uint64(len(b)-4) || !utf8.Valid(b[4:]) {{ return "", false }}; return string(b[4:]), true
}}
func Ros1EncodeTime(sec int32, nsec uint32) []byte {{ out := make([]byte, 8); putU32(out, uint32(sec), false); putU32(out[4:], nsec, false); return out }}
func Ros1DecodeTime(b []byte) (int32, uint32, bool) {{
\tif len(b) != 8 {{ return 0, 0, false }}; return int32(getU32(b, false)), getU32(b[4:], false), true
}}
func Ros1EncodeHeader(seq uint32, sec int32, nsec uint32, fid string) []byte {{
\tif uint64(len(fid)) > 0xffffffff || !utf8.ValidString(fid) {{ return nil }}
\tout := make([]byte, 16+len(fid)); putU32(out, seq, false); putU32(out[4:], uint32(sec), false); putU32(out[8:], nsec, false); putU32(out[12:], uint32(len(fid)), false); copy(out[16:], fid); return out
}}
func Ros1DecodeHeader(b []byte) (uint32, int32, uint32, string, bool) {{
\tif len(b) < 16 {{ return 0, 0, 0, "", false }}; n := uint64(getU32(b[12:], false))
\tif n != uint64(len(b)-16) || !utf8.Valid(b[16:]) {{ return 0, 0, 0, "", false }}; return getU32(b, false), int32(getU32(b[4:], false)), getU32(b[8:], false), string(b[16:]), true
}}
func Ros1EncodePose(p Pose) []byte {{
\tout := make([]byte, 56); putF64(out, p.Position.X, false); putF64(out[8:], p.Position.Y, false); putF64(out[16:], p.Position.Z, false)
\tputF64(out[24:], p.Orientation.X, false); putF64(out[32:], p.Orientation.Y, false); putF64(out[40:], p.Orientation.Z, false); putF64(out[48:], p.Orientation.W, false); return out
}}
func Ros1DecodePose(b []byte) (Pose, bool) {{
\tif len(b) != 56 {{ return Pose{{}}, false }}
\treturn Pose{{Vec3{{getF64(b, false), getF64(b[8:], false), getF64(b[16:], false)}}, Quaternion{{getF64(b[24:], false), getF64(b[32:], false), getF64(b[40:], false), getF64(b[48:], false)}}}}, true
}}
func Ros1EncodeTwist(t Twist) []byte {{
\tout := make([]byte, 48); putF64(out, t.Linear.X, false); putF64(out[8:], t.Linear.Y, false); putF64(out[16:], t.Linear.Z, false)
\tputF64(out[24:], t.Angular.X, false); putF64(out[32:], t.Angular.Y, false); putF64(out[40:], t.Angular.Z, false); return out
}}
func Ros1DecodeTwist(b []byte) (Twist, bool) {{
\tif len(b) != 48 {{ return Twist{{}}, false }}
\treturn Twist{{Vec3{{getF64(b, false), getF64(b[8:], false), getF64(b[16:], false)}}, Vec3{{getF64(b[24:], false), getF64(b[32:], false), getF64(b[40:], false)}}}}, true
}}
func Ros1EncodeSetBoolReq(v bool) []byte {{ if v {{ return []byte{{1}} }}; return []byte{{0}} }}
func Ros1DecodeSetBoolReq(b []byte) (bool, bool) {{ if len(b) != 1 || b[0] > 1 {{ return false, false }}; return b[0] != 0, true }}
func Ros1EncodeSetBoolResp(ok bool, msg string) []byte {{
\tif uint64(len(msg)) > 0xffffffff || !utf8.ValidString(msg) {{ return nil }}
\tout := make([]byte, 5+len(msg)); if ok {{ out[0] = 1 }}; putU32(out[1:], uint32(len(msg)), false); copy(out[5:], msg); return out
}}
func Ros1DecodeSetBoolResp(b []byte) (bool, string, bool) {{
\tif len(b) < 5 || b[0] > 1 {{ return false, "", false }}; n := uint64(getU32(b[1:], false))
\tif n != uint64(len(b)-5) || !utf8.Valid(b[5:]) {{ return false, "", false }}; return b[0] != 0, string(b[5:]), true
}}
func Ros1EncodeAddTwoIntsReq(a, b int64) []byte {{ out := make([]byte, 16); putU64(out, uint64(a), false); putU64(out[8:], uint64(b), false); return out }}
func Ros1DecodeAddTwoIntsReq(b []byte) (int64, int64, bool) {{
\tif len(b) != 16 {{ return 0, 0, false }}; return int64(getU64(b, false)), int64(getU64(b[8:], false)), true
}}
func Ros1EncodeAddTwoIntsResp(s int64) []byte {{ out := make([]byte, 8); putU64(out, uint64(s), false); return out }}
func Ros1DecodeAddTwoIntsResp(b []byte) (int64, bool) {{ if len(b) != 8 {{ return 0, false }}; return int64(getU64(b, false)), true }}

func cdrHdr(b []byte) (bool, bool) {{
\tif len(b) < 4 || b[0] != 0 || b[1] > 1 || b[2] != 0 || b[3] > 3 {{ return false, false }}; return b[1] == 0, true
}}
func cdrHdrFixed(b []byte) (bool, bool) {{
\tif len(b) < 4 || b[0] != 0 || b[1] > 1 || b[2] != 0 || b[3] != 0 {{ return false, false }}; return b[1] == 0, true
}}
func cdrCheckTail(tail byte, end, total int) bool {{
\tleft := total - end
\texpTail := (4 - ((end - 4) & 3)) & 3
\treturn left <= 3 && int(tail) == left && (tail == 0 || int(tail) == expTail)
}}
func cdrEnc(b []byte, be bool) {{ b[0] = 0; if be {{ b[1] = 0 }} else {{ b[1] = 1 }}; b[2] = 0; b[3] = 0 }}
func Cdr1EncodeString(be bool, s string) []byte {{
\tif uint64(len(s)) >= 0xffffffff || !utf8.ValidString(s) || hasZeroStr(s) {{ return nil }}
\tout := make([]byte, 9+len(s)); cdrEnc(out, be); putU32(out[4:], uint32(len(s)+1), be); copy(out[8:], s); return out
}}
func Cdr1DecodeString(b []byte) (string, bool) {{
\tbe, ok := cdrHdr(b); if !ok || len(b) < 9 {{ return "", false }}
\tu := getU32(b[4:], be); if u == 0 || uint64(u) > uint64(len(b)-8) {{ return "", false }}
\tend := 8 + int(u); if b[end-1] != 0 || !cdrCheckTail(b[3], end, len(b)) || !utf8.Valid(b[8:end-1]) || hasZeroBytes(b[8:end-1]) {{ return "", false }}
\treturn string(b[8 : end-1]), true
}}
func Cdr1EncodeTime(be bool, sec int32, nsec uint32) []byte {{
\tout := make([]byte, 12); cdrEnc(out, be); putU32(out[4:], uint32(sec), be); putU32(out[8:], nsec, be); return out
}}
func Cdr1DecodeTime(b []byte) (int32, uint32, bool) {{
\tbe, ok := cdrHdrFixed(b); if !ok || len(b) != 12 {{ return 0, 0, false }}
\treturn int32(getU32(b[4:], be)), getU32(b[8:], be), true
}}
func Cdr1EncodeHeader(be bool, sec int32, nsec uint32, fid string) []byte {{
\tif uint64(len(fid)) >= 0xffffffff || !utf8.ValidString(fid) || hasZeroStr(fid) {{ return nil }}
\tout := make([]byte, 17+len(fid)); cdrEnc(out, be); putU32(out[4:], uint32(sec), be); putU32(out[8:], nsec, be)
\tputU32(out[12:], uint32(len(fid)+1), be); copy(out[16:], fid); return out
}}
func Cdr1DecodeHeader(b []byte) (int32, uint32, string, bool) {{
\tbe, ok := cdrHdr(b); if !ok || len(b) < 17 {{ return 0, 0, "", false }}
\tu := getU32(b[12:], be); if u == 0 || uint64(u) > uint64(len(b)-16) {{ return 0, 0, "", false }}
\tend := 16 + int(u); if b[end-1] != 0 || !cdrCheckTail(b[3], end, len(b)) || !utf8.Valid(b[16:end-1]) || hasZeroBytes(b[16:end-1]) {{ return 0, 0, "", false }}
\treturn int32(getU32(b[4:], be)), getU32(b[8:], be), string(b[16 : end-1]), true
}}
func Cdr1EncodePose(be bool, p Pose) []byte {{
\tout := make([]byte, 60); cdrEnc(out, be); putF64(out[4:], p.Position.X, be); putF64(out[12:], p.Position.Y, be); putF64(out[20:], p.Position.Z, be)
\tputF64(out[28:], p.Orientation.X, be); putF64(out[36:], p.Orientation.Y, be); putF64(out[44:], p.Orientation.Z, be); putF64(out[52:], p.Orientation.W, be); return out
}}
func Cdr1DecodePose(b []byte) (Pose, bool) {{
\tbe, ok := cdrHdrFixed(b); if !ok || len(b) != 60 {{ return Pose{{}}, false }}
\treturn Pose{{Vec3{{getF64(b[4:], be), getF64(b[12:], be), getF64(b[20:], be)}}, Quaternion{{getF64(b[28:], be), getF64(b[36:], be), getF64(b[44:], be), getF64(b[52:], be)}}}}, true
}}
func Cdr1EncodeTwist(be bool, t Twist) []byte {{
\tout := make([]byte, 52); cdrEnc(out, be); putF64(out[4:], t.Linear.X, be); putF64(out[12:], t.Linear.Y, be); putF64(out[20:], t.Linear.Z, be)
\tputF64(out[28:], t.Angular.X, be); putF64(out[36:], t.Angular.Y, be); putF64(out[44:], t.Angular.Z, be); return out
}}
func Cdr1DecodeTwist(b []byte) (Twist, bool) {{
\tbe, ok := cdrHdrFixed(b); if !ok || len(b) != 52 {{ return Twist{{}}, false }}
\treturn Twist{{Vec3{{getF64(b[4:], be), getF64(b[12:], be), getF64(b[20:], be)}}, Vec3{{getF64(b[28:], be), getF64(b[36:], be), getF64(b[44:], be)}}}}, true
}}
func Cdr1EncodeSetBoolReq(be bool, v bool) []byte {{ out := make([]byte, 8); cdrEnc(out, be); if v {{ out[4] = 1 }}; return out }}
func Cdr1DecodeSetBoolReq(b []byte) (bool, bool) {{
\t_, ok := cdrHdr(b)
\tif !ok || !((len(b) == 5 && b[3] == 0) || (len(b) == 8 && (b[3] == 0 || b[3] == 3) && b[5] == 0 && b[6] == 0 && b[7] == 0)) || b[4] > 1 {{ return false, false }}
\treturn b[4] != 0, true
}}
func Cdr1EncodeSetBoolResp(be bool, okv bool, msg string) []byte {{
\tif uint64(len(msg)) >= 0xffffffff || !utf8.ValidString(msg) || hasZeroStr(msg) {{ return nil }}
\tout := make([]byte, 13+len(msg)); cdrEnc(out, be); if okv {{ out[4] = 1 }}; putU32(out[8:], uint32(len(msg)+1), be); copy(out[12:], msg); return out
}}
func Cdr1DecodeSetBoolResp(b []byte) (bool, string, bool) {{
\tbe, ok := cdrHdr(b); if !ok || len(b) < 13 || b[4] > 1 || b[5] != 0 || b[6] != 0 || b[7] != 0 {{ return false, "", false }}
\tu := getU32(b[8:], be); if u == 0 || uint64(u) > uint64(len(b)-12) {{ return false, "", false }}
\tend := 12 + int(u); if b[end-1] != 0 || !cdrCheckTail(b[3], end, len(b)) || !utf8.Valid(b[12:end-1]) || hasZeroBytes(b[12:end-1]) {{ return false, "", false }}
\treturn b[4] != 0, string(b[12 : end-1]), true
}}
func Cdr1EncodeAddTwoIntsReq(be bool, a, b int64) []byte {{ out := make([]byte, 20); cdrEnc(out, be); putU64(out[4:], uint64(a), be); putU64(out[12:], uint64(b), be); return out }}
func Cdr1DecodeAddTwoIntsReq(b []byte) (int64, int64, bool) {{
\tbe, ok := cdrHdrFixed(b); if !ok || len(b) != 20 {{ return 0, 0, false }}; return int64(getU64(b[4:], be)), int64(getU64(b[12:], be)), true
}}
func Cdr1EncodeAddTwoIntsResp(be bool, s int64) []byte {{ out := make([]byte, 12); cdrEnc(out, be); putU64(out[4:], uint64(s), be); return out }}
func Cdr1DecodeAddTwoIntsResp(b []byte) (int64, bool) {{
\tbe, ok := cdrHdrFixed(b); if !ok || len(b) != 12 {{ return 0, false }}; return int64(getU64(b[4:], be)), true
}}

{facades}
"""


def _emit_go_domains(summary: dict) -> str:
    op_doms = _op_domain_map(summary)
    structs = []
    field_decls = []
    for dom in summary["domains"]:
        s_name = _camel_u(dom) + "Domain"
        f_name = _camel_u(dom)
        field_decls.append(f"\t{f_name} {s_name}")
        methods = []
        for row in summary["ops_by_domain"][dom]:
            gfn = _go_ident(row["name"])
            mem = _camel_u(row["member"])
            if row["kind"] == "abi":
                methods.append(f"func ({s_name}) {mem}() uint32 {{ return {gfn}() }}")
            elif row["kind"] == "cap_close":
                methods.append(f"func ({s_name}) {mem}(id uint64) uint32 {{ return {gfn}(id) }}")
            elif row["kind"] == "cap_open":
                methods.append(
                    f"func ({s_name}) {mem}(memory uint32, alias []byte) (uint64, uint32) {{\n"
                    "\tvar d1 [1]byte; var out uint64\n"
                    "\tap, al := domSliceAddr(alias, &d1)\n"
                    "\tif memory != 0 { return 0, 22 }\n"
                    f"\tst := {gfn}(memory, ap, al, uint64(uintptr(unsafe.Pointer(&out))))\n"
                    "\tdomKeepAlive(alias); domKeepAlive(&d1); domKeepAlive(&out)\n"
                    "\treturn out, st\n}"
                )
            else:
                methods.append(
                    f"func ({s_name}) {mem}(cap uint64, memory uint32, req, dst []byte) (int, uint32) {{\n"
                    "\tvar d1, d2 [1]byte; var written uint64\n"
                    "\tsp, sl := domSliceAddr(req, &d1); dp, dl := domSliceAddr(dst, &d2)\n"
                    "\tif memory != 0 { return 0, 22 }\n"
                    f"\tst := {gfn}(cap, memory, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))\n"
                    "\tdomKeepAlive(req); domKeepAlive(dst); domKeepAlive(&d1); domKeepAlive(&d2); domKeepAlive(&written)\n"
                    "\treturn int(written), st\n}"
                )
        structs.append(f"type {s_name} struct{{}}\n" + "\n".join(methods))

    fac_methods = [
        "type CapabilityOwner struct { Cap uint64 }\n"
        "func NewCapabilityOwner(cap uint64) CapabilityOwner { return CapabilityOwner{Cap: cap} }\n"
        "func (o *CapabilityOwner) Close() uint32 { if o.Cap == 0 { return 0 }; st := CapabilityClose(o.Cap); o.Cap = 0; return st }"
    ]
    for cls, _dom, _doc in summary["facades"]:
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            gfn = _go_ident(op_name)
            m_go = _camel_u(m_name)
            fac_methods.append(
                f"func (s *{cls}) {m_go}(req, dst []byte) (int, uint32) {{\n"
                "\tvar d1, d2 [1]byte; var written uint64\n"
                "\tsp, sl := domSliceAddr(req, &d1); dp, dl := domSliceAddr(dst, &d2)\n"
                f"\tst := {gfn}(s.Cap, 0, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))\n"
                "\tdomKeepAlive(req); domKeepAlive(dst); domKeepAlive(&d1); domKeepAlive(&d2); domKeepAlive(&written)\n"
                "\treturn int(written), st\n}"
            )

    return (
        "// Generated by src/abi/generate_language_bindings.py.\n"
        "//go:build wasm || (tinygo && tinygo.wasm)\n\n"
        "package u2rosv2\n\n"
        'import "unsafe"\n\n'
        "var domKeepAliveSink any\n\n"
        "//go:noinline\n"
        "func domKeepAlive(v any) { domKeepAliveSink = v; domKeepAliveSink = nil }\n\n"
        "func domSliceAddr(b []byte, dummy *[1]byte) (uint64, uint64) {\n"
        "\tif len(b) == 0 { return uint64(uintptr(unsafe.Pointer(&dummy[0]))), 0 }\n"
        "\treturn uint64(uintptr(unsafe.Pointer(&b[0]))), uint64(len(b))\n"
        "}\n\n"
        "func callRecord(fn func(uint64, uint32, uint64, uint64, uint64, uint64, uint64) uint32, cap uint64, memory uint32, req, dst []byte) (int, uint32) {\n"
        "\tvar d1, d2 [1]byte\n"
        "\tvar written uint64\n"
        "\tsp, sl := domSliceAddr(req, &d1)\n"
        "\tdp, dl := domSliceAddr(dst, &d2)\n"
        "\tif memory != 0 { return 0, 22 }\n"
        "\tst := fn(cap, memory, sp, sl, dp, dl, uint64(uintptr(unsafe.Pointer(&written))))\n"
        "\tdomKeepAlive(req); domKeepAlive(dst); domKeepAlive(&d1); domKeepAlive(&d2); domKeepAlive(&written)\n"
        "\treturn int(written), st\n"
        "}\n\n"
        "type DomainSet struct {\n"
        + "\n".join(field_decls) + "\n}\n\n"
        "var DomainsAPI = DomainSet{}\n\n"
        + "\n\n".join(structs) + "\n\n"
        + "\n".join(fac_methods) + "\n"
    )


def _emit_zig(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    op_doms = _op_domain_map(summary)
    op_mems = _op_member_map(summary)
    status_arms = "\n".join(f'        {v} => "{k}",' for k, v in summary["statuses"])
    dom_imports = "\n".join(f'    pub const {d} = @import("domains/{d}.zig");' for d in summary["domains"])
    dom_has_body = _zig_string_match_body([(d, "true") for d in summary["domains"]], "name", "false")
    op_has_body = _zig_string_match_body([(o, "true") for o in summary["operations"]], "name", "false")
    sch_has_body = _zig_string_match_body([(s, "true") for s in summary["schemas"]], "name", "false")
    dom_cnt_body = _zig_string_match_body([(d, str(len(summary["domain_ops"][d]))) for d in summary["domains"]], "domain", "0")
    sch_cnt_body = _zig_string_match_body([(s["name"], str(s["field_count"])) for s in summary["schema_details"]], "schema", "0")
    fac_blocks = []
    for cls, dom, _doc in summary["facades"]:
        methods = []
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            od = op_doms[op_name]
            om = _camel_l(op_mems[op_name])
            m_zig = _camel_l(m_name)
            methods.append(
                f"    pub fn {m_zig}(self: {cls}, req: []const u8, dst: []u8) domains.{od}.RecordResult {{\n"
                f"        return domains.{od}.{om}Record(self.cap, 0, req, dst);\n"
                f"    }}"
            )
        fac_blocks.append(
            f"pub const {cls} = struct {{\n"
            f"    cap: u64 = 0, handle: u64 = 0, generation: u64 = 0, seq: u64 = 0,\n"
            f"    pub const domain = \"{dom}\";\n"
            f"    pub fn nextSeq(self: *{cls}) u64 {{ self.seq += 1; return self.seq; }}\n"
            + "\n".join(methods) + "\n};"
        )
    facades = "\n".join(fac_blocks) + f"""

pub const domains = struct {{
{dom_imports}
}};

pub const CapabilityOwner = struct {{
    cap: u64 = 0,
    pub fn init(cap: u64) CapabilityOwner {{ return .{{ .cap = cap }}; }}
    pub fn deinit(self: *CapabilityOwner) void {{
        if (self.cap != 0) {{ _ = domains.capability.close(self.cap); self.cap = 0; }}
    }}
}};

pub fn domainOpCount(domain: []const u8) usize {{
{dom_cnt_body}
}}
pub fn schemaFieldCount(schema: []const u8) usize {{
{sch_cnt_body}
}}

pub const RequestKey = struct {{ session: u64 = 0, sequence: u64 = 0 }};
pub const Stamp = struct {{ clock: u64 = 0, epoch: u64 = 0, nanoseconds: i64 = 0 }};
pub const CreationReceipt = struct {{
    key: u64 = 0, request: u64 = 0, state: u64 = 0, status: u64 = 0, effect: u64 = 0, cleanup_debt: bool = false,
    pub fn encode(self: CreationReceipt, out: []u8) ?usize {{
        if (out.len < 48) return null;
        putU64(out[0..], self.key, false); putU64(out[8..], self.request, false);
        putU64(out[16..], self.state, false); putU64(out[24..], self.status, false);
        putU64(out[32..], self.effect, false); putU64(out[40..], if (self.cleanup_debt) 1 else 0, false);
        return 48;
    }}
    pub fn decode(buf: []const u8) ?CreationReceipt {{
        if (buf.len != 48) return null;
        return .{{
            .key = getU64(buf[0..], false), .request = getU64(buf[8..], false),
            .state = getU64(buf[16..], false), .status = getU64(buf[24..], false),
            .effect = getU64(buf[32..], false), .cleanup_debt = getU64(buf[40..], false) != 0,
        }};
    }}
}};
pub const ReservationRef = struct {{
    endpoint: u64 = 0, provider_generation: u64 = 0, sequence: u64 = 0, nonce: u64 = 0,
    pub fn encode(self: ReservationRef, out: []u8) ?usize {{
        if (out.len < 32) return null;
        putU64(out[0..], self.endpoint, false); putU64(out[8..], self.provider_generation, false);
        putU64(out[16..], self.sequence, false); putU64(out[24..], self.nonce, false);
        return 32;
    }}
    pub fn decode(buf: []const u8) ?ReservationRef {{
        if (buf.len != 32) return null;
        return .{{ .endpoint = getU64(buf[0..], false), .provider_generation = getU64(buf[8..], false), .sequence = getU64(buf[16..], false), .nonce = getU64(buf[24..], false) }};
    }}
}};"""
    return f"""//! Generated by src/abi/generate_language_bindings.py.
pub const DOMAIN_COUNT: usize = {summary['domain_count']};
pub const OPERATION_COUNT: usize = {summary['operation_count']};
pub const STATUS_COUNT: usize = {summary['status_count']};
pub const SCHEMA_COUNT: usize = {summary['schema_count']};

pub const DOMAINS = [_][]const u8{{ {dom_arr} }};
pub const OPERATIONS = [_][]const u8{{ {op_arr} }};
pub const SCHEMAS = [_][]const u8{{ {sch_arr} }};

fn eqlBytes(a: []const u8, b: []const u8) bool {{
    if (a.len != b.len) return false;
    for (a, b) |x, y| {{ if (x != y) return false; }}
    return true;
}}
pub fn hasDomain(name: []const u8) bool {{
{dom_has_body}
}}
pub fn hasOperation(name: []const u8) bool {{
{op_has_body}
}}
pub fn hasSchema(name: []const u8) bool {{
{sch_has_body}
}}
pub fn statusName(code: u32) []const u8 {{
    return switch (code) {{
{status_arms}
        else => "unknown",
    }};
}}

fn putU32(dst: []u8, v: u32, be: bool) void {{
    if (be) {{ dst[0]=@truncate(v>>24); dst[1]=@truncate(v>>16); dst[2]=@truncate(v>>8); dst[3]=@truncate(v); }}
    else {{ dst[0]=@truncate(v); dst[1]=@truncate(v>>8); dst[2]=@truncate(v>>16); dst[3]=@truncate(v>>24); }}
}}
fn getU32(src: []const u8, be: bool) u32 {{
    if (be) return (@as(u32,src[0])<<24)|(@as(u32,src[1])<<16)|(@as(u32,src[2])<<8)|@as(u32,src[3]);
    return @as(u32,src[0])|(@as(u32,src[1])<<8)|(@as(u32,src[2])<<16)|(@as(u32,src[3])<<24);
}}
fn putU64(dst: []u8, v: u64, be: bool) void {{
    if (be) {{
        dst[0]=@truncate(v>>56); dst[1]=@truncate(v>>48); dst[2]=@truncate(v>>40); dst[3]=@truncate(v>>32);
        dst[4]=@truncate(v>>24); dst[5]=@truncate(v>>16); dst[6]=@truncate(v>>8); dst[7]=@truncate(v);
    }} else {{
        dst[0]=@truncate(v); dst[1]=@truncate(v>>8); dst[2]=@truncate(v>>16); dst[3]=@truncate(v>>24);
        dst[4]=@truncate(v>>32); dst[5]=@truncate(v>>40); dst[6]=@truncate(v>>48); dst[7]=@truncate(v>>56);
    }}
}}
fn getU64(src: []const u8, be: bool) u64 {{
    if (be) return (@as(u64, src[0]) << 56) | (@as(u64, src[1]) << 48) | (@as(u64, src[2]) << 40) | (@as(u64, src[3]) << 32) |
        (@as(u64, src[4]) << 24) | (@as(u64, src[5]) << 16) | (@as(u64, src[6]) << 8) | @as(u64, src[7]);
    return @as(u64, src[0]) | (@as(u64, src[1]) << 8) | (@as(u64, src[2]) << 16) | (@as(u64, src[3]) << 24) |
        (@as(u64, src[4]) << 32) | (@as(u64, src[5]) << 40) | (@as(u64, src[6]) << 48) | (@as(u64, src[7]) << 56);
}}
fn putF64(dst: []u8, v: f64, be: bool) void {{ putU64(dst, @bitCast(v), be); }}
fn getF64(src: []const u8, be: bool) f64 {{ return @bitCast(getU64(src, be)); }}
fn validUtf8(s: []const u8, forbid_nul: bool) bool {{
    var i: usize = 0;
    while (i + 8 <= s.len) {{
        const w = @as(*align(1) const u64, @ptrCast(s[i..][0..8])).*;
        if ((w & 0x8080808080808080) != 0) break;
        if (forbid_nul and ((~(w +% 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0)) return false;
        i += 8;
    }}
    while (i < s.len) {{
        const b0 = s[i];
        if (b0 < 0x80) {{
            if (forbid_nul and b0 == 0) return false;
            i += 1; continue;
        }}
        if (b0 >= 0xc2 and b0 <= 0xdf) {{
            if (i + 2 > s.len or (s[i + 1] & 0xc0) != 0x80) return false;
            i += 2; continue;
        }}
        if (b0 >= 0xe0 and b0 <= 0xef) {{
            if (i + 3 > s.len) return false;
            const b1 = s[i + 1]; const b2 = s[i + 2];
            if ((b1 & 0xc0) != 0x80 or (b2 & 0xc0) != 0x80) return false;
            if ((b0 == 0xe0 and b1 < 0xa0) or (b0 == 0xed and b1 > 0x9f)) return false;
            i += 3; continue;
        }}
        if (b0 >= 0xf0 and b0 <= 0xf4) {{
            if (i + 4 > s.len) return false;
            const b1 = s[i + 1]; const b2 = s[i + 2]; const b3 = s[i + 3];
            if ((b1 & 0xc0) != 0x80 or (b2 & 0xc0) != 0x80 or (b3 & 0xc0) != 0x80) return false;
            if ((b0 == 0xf0 and b1 < 0x90) or (b0 == 0xf4 and b1 > 0x8f)) return false;
            i += 4; continue;
        }}
        return false;
    }}
    return true;
}}

pub const Vec3 = struct {{ x: f64 = 0.0, y: f64 = 0.0, z: f64 = 0.0 }};
pub const Quaternion = struct {{ x: f64 = 0.0, y: f64 = 0.0, z: f64 = 0.0, w: f64 = 1.0 }};
pub const Pose = struct {{ position: Vec3 = .{{}}, orientation: Quaternion = .{{}} }};
pub const Twist = struct {{ linear: Vec3 = .{{}}, angular: Vec3 = .{{}} }};

pub fn tf2Compose(a: Pose, b: Pose) Pose {{
    const px = b.position.x; const py = b.position.y; const pz = b.position.z;
    const ax = a.orientation.x; const ay = a.orientation.y; const az = a.orientation.z; const aw = a.orientation.w;
    const cx = ay * pz - az * py + aw * px;
    const cy = az * px - ax * pz + aw * py;
    const cz = ax * py - ay * px + aw * pz;
    const bx = b.orientation.x; const by = b.orientation.y; const bz = b.orientation.z; const bw = b.orientation.w;
    return .{{
        .position = .{{
            .x = a.position.x + px + 2.0 * (ay * cz - az * cy),
            .y = a.position.y + py + 2.0 * (az * cx - ax * cz),
            .z = a.position.z + pz + 2.0 * (ax * cy - ay * cx),
        }},
        .orientation = .{{
            .x = aw * bx + ax * bw + ay * bz - az * by,
            .y = aw * by - ax * bz + ay * bw + az * bx,
            .z = aw * bz + ax * by - ay * bx + az * bw,
            .w = aw * bw - ax * bx - ay * by - az * bz,
        }},
    }};
}}

pub const WireWriter = struct {{
    buf: []u8, pos: usize = 0,
    pub fn init(buf: []u8) WireWriter {{ return .{{ .buf = buf, .pos = 0 }}; }}
    pub fn writeU32(self: *WireWriter, v: u32) ?void {{
        if (self.pos > self.buf.len or self.buf.len - self.pos < 4) return null; putU32(self.buf[self.pos..], v, false); self.pos += 4;
    }}
    pub fn writeU64(self: *WireWriter, v: u64) ?void {{
        if (self.pos > self.buf.len or self.buf.len - self.pos < 8) return null; putU64(self.buf[self.pos..], v, false); self.pos += 8;
    }}
    pub fn writeF64(self: *WireWriter, v: f64) ?void {{ return self.writeU64(@bitCast(v)); }}
    pub fn writeBlob(self: *WireWriter, b: []const u8) ?void {{
        if (self.pos > self.buf.len or self.buf.len - self.pos < 8 or b.len > self.buf.len - self.pos - 8) return null;
        putU64(self.buf[self.pos..], b.len, false); self.pos += 8;
        @memcpy(self.buf[self.pos .. self.pos + b.len], b); self.pos += b.len;
    }}
    pub fn writeText(self: *WireWriter, s: []const u8) ?void {{
        if (!validUtf8(s, false)) return null;
        return self.writeBlob(s);
    }}
    pub fn written(self: WireWriter) []const u8 {{ return self.buf[0..self.pos]; }}
}};

pub const WireReader = struct {{
    buf: []const u8, pos: usize = 0,
    pub fn init(buf: []const u8) WireReader {{ return .{{ .buf = buf, .pos = 0 }}; }}
    pub fn readU32(self: *WireReader) ?u32 {{
        if (self.pos > self.buf.len or self.buf.len - self.pos < 4) return null; const v = getU32(self.buf[self.pos..], false); self.pos += 4; return v;
    }}
    pub fn readU64(self: *WireReader) ?u64 {{
        if (self.pos > self.buf.len or self.buf.len - self.pos < 8) return null; const v = getU64(self.buf[self.pos..], false); self.pos += 8; return v;
    }}
    pub fn readF64(self: *WireReader) ?f64 {{ const u = self.readU64() orelse return null; return @bitCast(u); }}
    pub fn readBlob(self: *WireReader) ?[]const u8 {{
        const saved = self.pos;
        const n64 = self.readU64() orelse return null;
        if (n64 > self.buf.len - self.pos) {{ self.pos = saved; return null; }}
        const n: usize = @intCast(n64); const s = self.buf[self.pos .. self.pos + n]; self.pos += n; return s;
    }}
    pub fn readText(self: *WireReader) ?[]const u8 {{
        const saved = self.pos;
        const s = self.readBlob() orelse {{ self.pos = saved; return null; }};
        if (!validUtf8(s, false)) {{ self.pos = saved; return null; }}
        return s;
    }}
    pub fn complete(self: WireReader) bool {{ return self.pos == self.buf.len; }}
}};

pub const Ros1 = struct {{
    pub fn encodeString(s: []const u8, out: []u8) ?usize {{
        if (@as(u64, s.len) > 0xffffffff or out.len < 4 or s.len > out.len - 4 or !validUtf8(s, false)) return null;
        putU32(out, @intCast(s.len), false); @memcpy(out[4 .. 4 + s.len], s); return 4 + s.len;
    }}
    pub fn decodeString(b: []const u8) ?[]const u8 {{
        if (b.len < 4) return null; const n: usize = @intCast(getU32(b, false));
        if (n != b.len - 4 or !validUtf8(b[4..], false)) return null; return b[4..];
    }}
    pub fn encodeTime(sec: i32, nsec: u32, out: []u8) ?usize {{
        if (out.len < 8) return null; putU32(out, @bitCast(sec), false); putU32(out[4..], nsec, false); return 8;
    }}
    pub fn encodePose(p: Pose, out: []u8) ?usize {{
        if (out.len < 56) return null;
        putF64(out, p.position.x, false); putF64(out[8..], p.position.y, false); putF64(out[16..], p.position.z, false);
        putF64(out[24..], p.orientation.x, false); putF64(out[32..], p.orientation.y, false);
        putF64(out[40..], p.orientation.z, false); putF64(out[48..], p.orientation.w, false); return 56;
    }}
    pub fn decodePose(b: []const u8) ?Pose {{
        if (b.len != 56) return null;
        return .{{
            .position = .{{ .x = getF64(b, false), .y = getF64(b[8..], false), .z = getF64(b[16..], false) }},
            .orientation = .{{ .x = getF64(b[24..], false), .y = getF64(b[32..], false), .z = getF64(b[40..], false), .w = getF64(b[48..], false) }},
        }};
    }}
    pub fn encodeTwist(t: Twist, out: []u8) ?usize {{
        if (out.len < 48) return null;
        putF64(out, t.linear.x, false); putF64(out[8..], t.linear.y, false); putF64(out[16..], t.linear.z, false);
        putF64(out[24..], t.angular.x, false); putF64(out[32..], t.angular.y, false); putF64(out[40..], t.angular.z, false); return 48;
    }}
    pub fn decodeTwist(b: []const u8) ?Twist {{
        if (b.len != 48) return null;
        return .{{
            .linear = .{{ .x = getF64(b, false), .y = getF64(b[8..], false), .z = getF64(b[16..], false) }},
            .angular = .{{ .x = getF64(b[24..], false), .y = getF64(b[32..], false), .z = getF64(b[40..], false) }},
        }};
    }}
    pub const SetBoolResp = struct {{ success: bool, message: []const u8 }};
    pub fn encodeSetBoolReq(v: bool, out: []u8) ?usize {{
        if (out.len < 1) return null; out[0] = if (v) 1 else 0; return 1;
    }}
    pub fn decodeSetBoolReq(b: []const u8) ?bool {{
        if (b.len != 1 or b[0] > 1) return null; return b[0] != 0;
    }}
    pub fn encodeSetBoolResp(ok: bool, msg: []const u8, out: []u8) ?usize {{
        if (@as(u64, msg.len) > 0xffffffff or out.len < 5 or msg.len > out.len - 5 or !validUtf8(msg, false)) return null;
        out[0] = if (ok) 1 else 0; putU32(out[1..], @intCast(msg.len), false); @memcpy(out[5 .. 5 + msg.len], msg); return 5 + msg.len;
    }}
    pub fn decodeSetBoolResp(b: []const u8) ?SetBoolResp {{
        if (b.len < 5 or b[0] > 1) return null;
        const n: usize = @intCast(getU32(b[1..], false));
        if (n != b.len - 5 or !validUtf8(b[5..], false)) return null;
        return .{{ .success = b[0] != 0, .message = b[5..] }};
    }}
    pub fn encodeAddTwoIntsReq(a: i64, b: i64, out: []u8) ?usize {{
        if (out.len < 16) return null; putU64(out, @bitCast(a), false); putU64(out[8..], @bitCast(b), false); return 16;
    }}
    pub fn decodeAddTwoIntsReq(b: []const u8) ?struct {{ a: i64, b: i64 }} {{
        if (b.len != 16) return null; return .{{ .a = @bitCast(getU64(b, false)), .b = @bitCast(getU64(b[8..], false)) }};
    }}
}};

pub const Cdr1 = struct {{
    fn hdr(b: []const u8) ?bool {{
        if (b.len < 4 or b[0] != 0 or b[1] > 1 or b[2] != 0 or b[3] > 3) return null; return b[1] == 0;
    }}
    fn hdrFixed(b: []const u8) ?bool {{
        if (b.len < 4 or b[0] != 0 or b[1] > 1 or b[2] != 0 or b[3] != 0) return null; return b[1] == 0;
    }}
    fn checkTail(tail: u8, end: usize, len: usize) bool {{
        const left = len - end;
        const exp_tail = (4 - ((end - 4) & 3)) & 3;
        return left <= 3 and @as(usize, tail) == left and (tail == 0 or @as(usize, tail) == exp_tail);
    }}
    pub fn encodeString(be: bool, s: []const u8, out: []u8) ?usize {{
        if (@as(u64, s.len) >= 0xffffffff or out.len < 9 or s.len > out.len - 9 or !validUtf8(s, true)) return null;
        out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0;
        putU32(out[4..], @intCast(s.len + 1), be); @memcpy(out[8 .. 8 + s.len], s); out[8 + s.len]=0; return 9 + s.len;
    }}
    pub fn decodeString(b: []const u8) ?[]const u8 {{
        const be = hdr(b) orelse return null; if (b.len < 9) return null;
        const l: usize = @intCast(getU32(b[4..], be));
        if (l == 0 or l > b.len - 8) return null;
        const end = 8 + l;
        if (b[end - 1] != 0 or !checkTail(b[3], end, b.len) or !validUtf8(b[8 .. end - 1], true)) return null;
        return b[8 .. end - 1];
    }}
    pub fn encodePose(be: bool, p: Pose, out: []u8) ?usize {{
        if (out.len < 60) return null; out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0;
        putF64(out[4..], p.position.x, be); putF64(out[12..], p.position.y, be); putF64(out[20..], p.position.z, be);
        putF64(out[28..], p.orientation.x, be); putF64(out[36..], p.orientation.y, be);
        putF64(out[44..], p.orientation.z, be); putF64(out[52..], p.orientation.w, be); return 60;
    }}
    pub fn decodePose(b: []const u8) ?Pose {{
        const be = hdrFixed(b) orelse return null; if (b.len != 60) return null;
        return .{{
            .position = .{{ .x = getF64(b[4..], be), .y = getF64(b[12..], be), .z = getF64(b[20..], be) }},
            .orientation = .{{ .x = getF64(b[28..], be), .y = getF64(b[36..], be), .z = getF64(b[44..], be), .w = getF64(b[52..], be) }},
        }};
    }}
    pub fn encodeTwist(be: bool, t: Twist, out: []u8) ?usize {{
        if (out.len < 52) return null; out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0;
        putF64(out[4..], t.linear.x, be); putF64(out[12..], t.linear.y, be); putF64(out[20..], t.linear.z, be);
        putF64(out[28..], t.angular.x, be); putF64(out[36..], t.angular.y, be); putF64(out[44..], t.angular.z, be); return 52;
    }}
    pub fn decodeTwist(b: []const u8) ?Twist {{
        const be = hdrFixed(b) orelse return null; if (b.len != 52) return null;
        return .{{
            .linear = .{{ .x = getF64(b[4..], be), .y = getF64(b[12..], be), .z = getF64(b[20..], be) }},
            .angular = .{{ .x = getF64(b[28..], be), .y = getF64(b[36..], be), .z = getF64(b[44..], be) }},
        }};
    }}
    pub const SetBoolResp = struct {{ success: bool, message: []const u8 }};
    pub fn encodeSetBoolReq(be: bool, v: bool, out: []u8) ?usize {{
        if (out.len < 8) return null; out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0;
        out[4]=if (v) 1 else 0; out[5]=0; out[6]=0; out[7]=0; return 8;
    }}
    pub fn decodeSetBoolReq(b: []const u8) ?bool {{
        _ = hdr(b) orelse return null;
        const ok = (b.len == 5 and b[3] == 0) or (b.len == 8 and (b[3] == 0 or b[3] == 3) and b[5] == 0 and b[6] == 0 and b[7] == 0);
        if (!ok or b[4] > 1) return null; return b[4] != 0;
    }}
    pub fn encodeSetBoolResp(be: bool, ok: bool, msg: []const u8, out: []u8) ?usize {{
        if (@as(u64, msg.len) >= 0xffffffff or out.len < 13 or msg.len > out.len - 13 or !validUtf8(msg, true)) return null;
        out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0; out[4]=if (ok) 1 else 0; out[5]=0; out[6]=0; out[7]=0;
        putU32(out[8..], @intCast(msg.len + 1), be); @memcpy(out[12 .. 12 + msg.len], msg); out[12 + msg.len] = 0; return 13 + msg.len;
    }}
    pub fn decodeSetBoolResp(b: []const u8) ?SetBoolResp {{
        const be = hdr(b) orelse return null;
        if (b.len < 13 or b[4] > 1 or b[5] != 0 or b[6] != 0 or b[7] != 0) return null;
        const l: usize = @intCast(getU32(b[8..], be));
        if (l == 0 or l > b.len - 12) return null;
        const end = 12 + l;
        if (b[end - 1] != 0 or !checkTail(b[3], end, b.len) or !validUtf8(b[12 .. end - 1], true)) return null;
        return .{{ .success = b[4] != 0, .message = b[12 .. end - 1] }};
    }}
    pub fn encodeAddTwoIntsReq(be: bool, a: i64, b: i64, out: []u8) ?usize {{
        if (out.len < 20) return null; out[0]=0; out[1]=if (be) 0 else 1; out[2]=0; out[3]=0;
        putU64(out[4..], @bitCast(a), be); putU64(out[12..], @bitCast(b), be); return 20;
    }}
    pub fn decodeAddTwoIntsReq(b: []const u8) ?struct {{ a: i64, b: i64 }} {{
        const be = hdrFixed(b) orelse return null; if (b.len != 20) return null;
        return .{{ .a = @bitCast(getU64(b[4..], be)), .b = @bitCast(getU64(b[12..], be)) }};
    }}
}};

{facades}
"""


def _emit_odin(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    status_cases = "\n".join(f'        case {v}: return "{k}"' for k, v in summary["statuses"])
    dom_cnt_cases = "\n".join(f'        case "{d}": return {len(summary["domain_ops"][d])}' for d in summary["domains"])
    sch_cnt_cases = "\n".join(f'        case "{s["name"]}": return {s["field_count"]}' for s in summary["schema_details"])
    facades = "\n".join(
        f"{cls} :: struct {{ cap: u64, handle: u64, generation: u64, seq: u64 }}\n"
        f"{cls.lower()}_next_seq :: proc(s: ^{cls}) -> u64 {{ s.seq += 1; return s.seq }}"
        for cls, _dom, _doc in summary["facades"]
    ) + f"""

domain_op_count :: proc(name: string) -> int {{
    switch name {{
{dom_cnt_cases}
    }}
    return 0
}}
schema_field_count :: proc(name: string) -> int {{
    switch name {{
{sch_cnt_cases}
    }}
    return 0
}}
RequestKey :: struct {{ session, sequence: u64 }}
Stamp :: struct {{ clock, epoch: u64, nanoseconds: i64 }}
CreationReceipt :: struct {{ key, request, state, status, effect: u64, cleanup_debt: bool }}
ReservationRef :: struct {{ endpoint, provider_generation, sequence, nonce: u64 }}
ReadyRecord :: struct {{ source, token, events, sequence: u64 }}
encode_creation_receipt :: proc(r: CreationReceipt, out: []u8) -> int {{
    if len(out) < 48 {{ return 0 }}
    put_u64_e(out[0:], r.key, false); put_u64_e(out[8:], r.request, false); put_u64_e(out[16:], r.state, false)
    put_u64_e(out[24:], r.status, false); put_u64_e(out[32:], r.effect, false)
    put_u64_e(out[40:], r.cleanup_debt ? u64(1) : u64(0), false); return 48
}}
decode_creation_receipt :: proc(b: []u8) -> (CreationReceipt, bool) {{
    if len(b) != 48 {{ return CreationReceipt{{}}, false }}
    return CreationReceipt{{get_u64_e(b[0:], false), get_u64_e(b[8:], false), get_u64_e(b[16:], false), get_u64_e(b[24:], false), get_u64_e(b[32:], false), get_u64_e(b[40:], false) != 0}}, true
}}"""
    return f"""// Generated by src/abi/generate_language_bindings.py.
package ros

DOMAIN_COUNT :: {summary['domain_count']}
OPERATION_COUNT :: {summary['operation_count']}
STATUS_COUNT :: {summary['status_count']}
SCHEMA_COUNT :: {summary['schema_count']}

DOMAINS := [{summary['domain_count']}]string{{{dom_arr}}}
OPERATIONS := [{summary['operation_count']}]string{{{op_arr}}}
SCHEMAS := [{summary['schema_count']}]string{{{sch_arr}}}

has_domain :: proc(name: string) -> bool {{ switch name {{ case {dom_arr}: return true }}; return false }}
has_operation :: proc(name: string) -> bool {{ switch name {{ case {op_arr}: return true }}; return false }}
has_schema :: proc(name: string) -> bool {{ switch name {{ case {sch_arr}: return true }}; return false }}
status_name :: proc(code: u32) -> string {{
    switch code {{
{status_cases}
        case: return "unknown"
    }}
}}

put_u32_e :: proc(b: []u8, v: u32, be: bool) {{
    if be {{ b[0]=u8(v>>24); b[1]=u8(v>>16); b[2]=u8(v>>8); b[3]=u8(v) }}
    else {{ b[0]=u8(v); b[1]=u8(v>>8); b[2]=u8(v>>16); b[3]=u8(v>>24) }}
}}
get_u32_e :: proc(b: []u8, be: bool) -> u32 {{
    if be {{ return (u32(b[0])<<24)|(u32(b[1])<<16)|(u32(b[2])<<8)|u32(b[3]) }}
    return u32(b[0])|(u32(b[1])<<8)|(u32(b[2])<<16)|(u32(b[3])<<24)
}}
put_u64_e :: proc(b: []u8, v: u64, be: bool) {{
    if be {{
        b[0]=u8(v>>56); b[1]=u8(v>>48); b[2]=u8(v>>40); b[3]=u8(v>>32)
        b[4]=u8(v>>24); b[5]=u8(v>>16); b[6]=u8(v>>8); b[7]=u8(v)
    }} else {{
        b[0]=u8(v); b[1]=u8(v>>8); b[2]=u8(v>>16); b[3]=u8(v>>24)
        b[4]=u8(v>>32); b[5]=u8(v>>40); b[6]=u8(v>>48); b[7]=u8(v>>56)
    }}
}}
get_u64_e :: proc(b: []u8, be: bool) -> u64 {{
    if be {{
        return (u64(b[0])<<56)|(u64(b[1])<<48)|(u64(b[2])<<40)|(u64(b[3])<<32)|
               (u64(b[4])<<24)|(u64(b[5])<<16)|(u64(b[6])<<8)|u64(b[7])
    }}
    return u64(b[0])|(u64(b[1])<<8)|(u64(b[2])<<16)|(u64(b[3])<<24)|
           (u64(b[4])<<32)|(u64(b[5])<<40)|(u64(b[6])<<48)|u64(b[7])<<56
}}
valid_utf8_bytes :: proc(b: []u8, forbid_nul: bool) -> bool {{
    i := 0
    for i + 8 <= len(b) {{
        w := u64(b[i]) | (u64(b[i+1])<<8) | (u64(b[i+2])<<16) | (u64(b[i+3])<<24) |
             (u64(b[i+4])<<32) | (u64(b[i+5])<<40) | (u64(b[i+6])<<48) | (u64(b[i+7])<<56)
        if (w & 0x8080808080808080) != 0 {{ break }}
        if forbid_nul && ((~(w + 0x7f7f7f7f7f7f7f7f) & 0x8080808080808080) != 0) {{ return false }}
        i += 8
    }}
    for i < len(b) {{
        b0 := b[i]
        if b0 < 0x80 {{
            if forbid_nul && b0 == 0 {{ return false }}
            i += 1; continue
        }}
        if b0 >= 0xc2 && b0 <= 0xdf {{
            if i + 2 > len(b) || (b[i+1] & 0xc0) != 0x80 {{ return false }}
            i += 2; continue
        }}
        if b0 >= 0xe0 && b0 <= 0xef {{
            if i + 3 > len(b) {{ return false }}
            b1, b2 := b[i+1], b[i+2]
            if (b1 & 0xc0) != 0x80 || (b2 & 0xc0) != 0x80 {{ return false }}
            if (b0 == 0xe0 && b1 < 0xa0) || (b0 == 0xed && b1 > 0x9f) {{ return false }}
            i += 3; continue
        }}
        if b0 >= 0xf0 && b0 <= 0xf4 {{
            if i + 4 > len(b) {{ return false }}
            b1, b2, b3 := b[i+1], b[i+2], b[i+3]
            if (b1 & 0xc0) != 0x80 || (b2 & 0xc0) != 0x80 || (b3 & 0xc0) != 0x80 {{ return false }}
            if (b0 == 0xf0 && b1 < 0x90) || (b0 == 0xf4 && b1 > 0x8f) {{ return false }}
            i += 4; continue
        }}
        return false
    }}
    return true
}}
valid_utf8 :: proc(s: string, forbid_nul: bool) -> bool {{
    return valid_utf8_bytes(transmute([]u8)s, forbid_nul)
}}
put_f64_e :: proc(b: []u8, v: f64, be: bool) {{ put_u64_e(b, transmute(u64)v, be) }}
get_f64_e :: proc(b: []u8, be: bool) -> f64 {{ return transmute(f64)get_u64_e(b, be) }}

Vec3 :: struct {{ x, y, z: f64 }}
Quaternion :: struct {{ x, y, z, w: f64 }}
Pose :: struct {{ position: Vec3, orientation: Quaternion }}
Twist :: struct {{ linear, angular: Vec3 }}

tf2_compose :: proc(a, b: Pose) -> Pose {{
    px, py, pz := b.position.x, b.position.y, b.position.z
    ax, ay, az, aw := a.orientation.x, a.orientation.y, a.orientation.z, a.orientation.w
    cx := ay * pz - az * py + aw * px
    cy := az * px - ax * pz + aw * py
    cz := ax * py - ay * px + aw * pz
    bx, by, bz, bw := b.orientation.x, b.orientation.y, b.orientation.z, b.orientation.w
    return Pose{{
        position = Vec3{{a.position.x + px + 2 * (ay * cz - az * cy), a.position.y + py + 2 * (az * cx - ax * cz), a.position.z + pz + 2 * (ax * cy - ay * cx)}},
        orientation = Quaternion{{aw*bx + ax*bw + ay*bz - az*by, aw*by - ax*bz + ay*bw + az*bx, aw*bz + ax*by - ay*bx + az*bw, aw*bw - ax*bx - ay*by - az*bz}},
    }}
}}

ros1_encode_pose :: proc(p: Pose, out: []u8) -> int {{
    if len(out) < 56 {{ return 0 }}
    put_f64_e(out[0:], p.position.x, false); put_f64_e(out[8:], p.position.y, false); put_f64_e(out[16:], p.position.z, false)
    put_f64_e(out[24:], p.orientation.x, false); put_f64_e(out[32:], p.orientation.y, false)
    put_f64_e(out[40:], p.orientation.z, false); put_f64_e(out[48:], p.orientation.w, false); return 56
}}
ros1_decode_pose :: proc(b: []u8) -> (Pose, bool) {{
    if len(b) != 56 {{ return Pose{{}}, false }}
    return Pose{{Vec3{{get_f64_e(b[0:], false), get_f64_e(b[8:], false), get_f64_e(b[16:], false)}}, Quaternion{{get_f64_e(b[24:], false), get_f64_e(b[32:], false), get_f64_e(b[40:], false), get_f64_e(b[48:], false)}}}}, true
}}
ros1_encode_twist :: proc(t: Twist, out: []u8) -> int {{
    if len(out) < 48 {{ return 0 }}
    put_f64_e(out[0:], t.linear.x, false); put_f64_e(out[8:], t.linear.y, false); put_f64_e(out[16:], t.linear.z, false)
    put_f64_e(out[24:], t.angular.x, false); put_f64_e(out[32:], t.angular.y, false); put_f64_e(out[40:], t.angular.z, false); return 48
}}
ros1_decode_twist :: proc(b: []u8) -> (Twist, bool) {{
    if len(b) != 48 {{ return Twist{{}}, false }}
    return Twist{{Vec3{{get_f64_e(b[0:], false), get_f64_e(b[8:], false), get_f64_e(b[16:], false)}}, Vec3{{get_f64_e(b[24:], false), get_f64_e(b[32:], false), get_f64_e(b[40:], false)}}}}, true
}}
cdr1_hdr :: proc(b: []u8) -> (bool, bool) {{
    if len(b) < 4 || b[0] != 0 || b[1] > 1 || b[2] != 0 || b[3] > 3 {{ return false, false }}
    return b[1] == 0, true
}}
cdr1_hdr_fixed :: proc(b: []u8) -> (bool, bool) {{
    if len(b) < 4 || b[0] != 0 || b[1] > 1 || b[2] != 0 || b[3] != 0 {{ return false, false }}
    return b[1] == 0, true
}}
cdr1_encode_pose :: proc(be: bool, p: Pose, out: []u8) -> int {{
    if len(out) < 60 {{ return 0 }}
    out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0
    put_f64_e(out[4:], p.position.x, be); put_f64_e(out[12:], p.position.y, be); put_f64_e(out[20:], p.position.z, be)
    put_f64_e(out[28:], p.orientation.x, be); put_f64_e(out[36:], p.orientation.y, be)
    put_f64_e(out[44:], p.orientation.z, be); put_f64_e(out[52:], p.orientation.w, be); return 60
}}
cdr1_decode_pose :: proc(b: []u8) -> (Pose, bool) {{
    be, ok := cdr1_hdr_fixed(b); if !ok || len(b) != 60 {{ return Pose{{}}, false }}
    return Pose{{Vec3{{get_f64_e(b[4:], be), get_f64_e(b[12:], be), get_f64_e(b[20:], be)}}, Quaternion{{get_f64_e(b[28:], be), get_f64_e(b[36:], be), get_f64_e(b[44:], be), get_f64_e(b[52:], be)}}}}, true
}}
cdr1_encode_twist :: proc(be: bool, t: Twist, out: []u8) -> int {{
    if len(out) < 52 {{ return 0 }}
    out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0
    put_f64_e(out[4:], t.linear.x, be); put_f64_e(out[12:], t.linear.y, be); put_f64_e(out[20:], t.linear.z, be)
    put_f64_e(out[28:], t.angular.x, be); put_f64_e(out[36:], t.angular.y, be); put_f64_e(out[44:], t.angular.z, be); return 52
}}
cdr1_decode_twist :: proc(b: []u8) -> (Twist, bool) {{
    be, ok := cdr1_hdr_fixed(b); if !ok || len(b) != 52 {{ return Twist{{}}, false }}
    return Twist{{Vec3{{get_f64_e(b[4:], be), get_f64_e(b[12:], be), get_f64_e(b[20:], be)}}, Vec3{{get_f64_e(b[28:], be), get_f64_e(b[36:], be), get_f64_e(b[44:], be)}}}}, true
}}
cdr1_encode_add_two_ints_req :: proc(be: bool, a, b: i64, out: []u8) -> int {{
    if len(out) < 20 {{ return 0 }}; out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0
    put_u64_e(out[4:], u64(a), be); put_u64_e(out[12:], u64(b), be); return 20
}}
cdr1_decode_add_two_ints_req :: proc(b: []u8) -> (i64, i64, bool) {{
    be, ok := cdr1_hdr_fixed(b); if !ok || len(b) != 20 {{ return 0, 0, false }}
    return i64(get_u64_e(b[4:], be)), i64(get_u64_e(b[12:], be)), true
}}
WireWriter :: struct {{ buf: []u8, pos: int }}
wire_writer_init :: proc(buf: []u8) -> WireWriter {{ return WireWriter{{buf = buf, pos = 0}} }}
wire_write_u32 :: proc(w: ^WireWriter, v: u32) -> bool {{
    if w.pos > len(w.buf) || len(w.buf) - w.pos < 4 {{ return false }}
    put_u32_e(w.buf[w.pos:], v, false); w.pos += 4; return true
}}
wire_write_u64 :: proc(w: ^WireWriter, v: u64) -> bool {{
    if w.pos > len(w.buf) || len(w.buf) - w.pos < 8 {{ return false }}
    put_u64_e(w.buf[w.pos:], v, false); w.pos += 8; return true
}}
wire_write_f64 :: proc(w: ^WireWriter, v: f64) -> bool {{ return wire_write_u64(w, transmute(u64)v) }}
wire_write_blob :: proc(w: ^WireWriter, b: []u8) -> bool {{
    if w.pos > len(w.buf) || len(w.buf) - w.pos < 8 || len(b) > len(w.buf) - w.pos - 8 {{ return false }}
    put_u64_e(w.buf[w.pos:], u64(len(b)), false); w.pos += 8
    copy(w.buf[w.pos:], b); w.pos += len(b); return true
}}
wire_write_text :: proc(w: ^WireWriter, s: string) -> bool {{
    if !valid_utf8(s, false) {{ return false }}
    return wire_write_blob(w, transmute([]u8)s)
}}
wire_writer_written :: proc(w: WireWriter) -> []u8 {{ return w.buf[:w.pos] }}

WireReader :: struct {{ buf: []u8, pos: int }}
wire_reader_init :: proc(buf: []u8) -> WireReader {{ return WireReader{{buf = buf, pos = 0}} }}
wire_read_u32 :: proc(r: ^WireReader) -> (u32, bool) {{
    if r.pos > len(r.buf) || len(r.buf) - r.pos < 4 {{ return 0, false }}
    v := get_u32_e(r.buf[r.pos:], false); r.pos += 4; return v, true
}}
wire_read_u64 :: proc(r: ^WireReader) -> (u64, bool) {{
    if r.pos > len(r.buf) || len(r.buf) - r.pos < 8 {{ return 0, false }}
    v := get_u64_e(r.buf[r.pos:], false); r.pos += 8; return v, true
}}
wire_read_f64 :: proc(r: ^WireReader) -> (f64, bool) {{
    u, ok := wire_read_u64(r); if !ok {{ return 0.0, false }}; return transmute(f64)u, true
}}
wire_read_blob :: proc(r: ^WireReader) -> ([]u8, bool) {{
    saved := r.pos
    n64, ok := wire_read_u64(r); if !ok {{ return nil, false }}
    if n64 > u64(len(r.buf) - r.pos) {{ r.pos = saved; return nil, false }}
    n := int(n64); s := r.buf[r.pos : r.pos + n]; r.pos += n; return s, true
}}
wire_read_text :: proc(r: ^WireReader) -> (string, bool) {{
    saved := r.pos
    s, ok := wire_read_blob(r); if !ok {{ r.pos = saved; return "", false }}
    if !valid_utf8_bytes(s, false) {{ r.pos = saved; return "", false }}
    return transmute(string)s, true
}}
wire_reader_complete :: proc(r: WireReader) -> bool {{ return r.pos == len(r.buf) }}

cdr1_check_tail :: proc(tail: u8, end, total: int) -> bool {{
    left := total - end
    exp_tail := (4 - ((end - 4) & 3)) & 3
    return left <= 3 && int(tail) == left && (tail == 0 || int(tail) == exp_tail)
}}
ros1_encode_string :: proc(s: string, out: []u8) -> int {{
    n := len(s); if len(out) < 4 || n < 0 || n > len(out) - 4 || u64(n) > 0xffffffff || !valid_utf8(s, false) {{ return 0 }}
    put_u32_e(out[0:], u32(n), false); copy(out[4:], s); return 4 + n
}}
ros1_decode_string :: proc(b: []u8) -> (string, bool) {{
    if len(b) < 4 {{ return "", false }}
    n := int(get_u32_e(b[0:], false))
    if n != len(b) - 4 || !valid_utf8_bytes(b[4:], false) {{ return "", false }}
    return transmute(string)b[4:], true
}}
ros1_encode_set_bool_req :: proc(v: bool, out: []u8) -> int {{
    if len(out) < 1 {{ return 0 }}; out[0] = v ? 1 : 0; return 1
}}
ros1_decode_set_bool_req :: proc(b: []u8) -> (bool, bool) {{
    if len(b) != 1 || b[0] > 1 {{ return false, false }}; return b[0] != 0, true
}}
ros1_encode_set_bool_resp :: proc(ok: bool, msg: string, out: []u8) -> int {{
    n := len(msg); if len(out) < 5 || n < 0 || n > len(out) - 5 || u64(n) > 0xffffffff || !valid_utf8(msg, false) {{ return 0 }}
    out[0] = ok ? 1 : 0; put_u32_e(out[1:], u32(n), false); copy(out[5:], msg); return 5 + n
}}
ros1_decode_set_bool_resp :: proc(b: []u8) -> (bool, string, bool) {{
    if len(b) < 5 || b[0] > 1 {{ return false, "", false }}
    n := int(get_u32_e(b[1:], false))
    if n != len(b) - 5 || !valid_utf8_bytes(b[5:], false) {{ return false, "", false }}
    return b[0] != 0, transmute(string)b[5:], true
}}
cdr1_encode_string :: proc(be: bool, s: string, out: []u8) -> int {{
    n := len(s); if len(out) < 9 || n < 0 || n > len(out) - 9 || u64(n) >= 0xffffffff || !valid_utf8(s, true) {{ return 0 }}
    out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0
    put_u32_e(out[4:], u32(n + 1), be); copy(out[8:], s); out[8 + n] = 0; return 9 + n
}}
cdr1_decode_string :: proc(b: []u8) -> (string, bool) {{
    be, ok := cdr1_hdr(b); if !ok || len(b) < 9 {{ return "", false }}
    l := int(get_u32_e(b[4:], be))
    if l <= 0 || l > len(b) - 8 {{ return "", false }}
    end := 8 + l
    if b[end - 1] != 0 || !cdr1_check_tail(b[3], end, len(b)) || !valid_utf8_bytes(b[8 : end - 1], true) {{ return "", false }}
    return transmute(string)b[8 : end - 1], true
}}
cdr1_encode_set_bool_req :: proc(be: bool, v: bool, out: []u8) -> int {{
    if len(out) < 8 {{ return 0 }}; out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0
    out[4] = v ? 1 : 0; out[5] = 0; out[6] = 0; out[7] = 0; return 8
}}
cdr1_decode_set_bool_req :: proc(b: []u8) -> (bool, bool) {{
    _, ok := cdr1_hdr(b); if !ok {{ return false, false }}
    valid := (len(b) == 5 && b[3] == 0) || (len(b) == 8 && (b[3] == 0 || b[3] == 3) && b[5] == 0 && b[6] == 0 && b[7] == 0)
    if !valid || b[4] > 1 {{ return false, false }}; return b[4] != 0, true
}}
cdr1_encode_set_bool_resp :: proc(be: bool, ok: bool, msg: string, out: []u8) -> int {{
    n := len(msg); if len(out) < 13 || n < 0 || n > len(out) - 13 || u64(n) >= 0xffffffff || !valid_utf8(msg, true) {{ return 0 }}
    out[0] = 0; out[1] = be ? 0 : 1; out[2] = 0; out[3] = 0; out[4] = ok ? 1 : 0; out[5] = 0; out[6] = 0; out[7] = 0
    put_u32_e(out[8:], u32(n + 1), be); copy(out[12:], msg); out[12 + n] = 0; return 13 + n
}}
cdr1_decode_set_bool_resp :: proc(b: []u8) -> (bool, string, bool) {{
    be, ok := cdr1_hdr(b); if !ok || len(b) < 13 || b[4] > 1 || b[5] != 0 || b[6] != 0 || b[7] != 0 {{ return false, "", false }}
    l := int(get_u32_e(b[8:], be))
    if l <= 0 || l > len(b) - 12 {{ return false, "", false }}
    end := 12 + l
    if b[end - 1] != 0 || !cdr1_check_tail(b[3], end, len(b)) || !valid_utf8_bytes(b[12 : end - 1], true) {{ return false, "", false }}
    return b[4] != 0, transmute(string)b[12 : end - 1], true
}}

{facades}
"""


def _emit_odin_domains(summary: dict) -> str:
    lines = [
        "// Generated by src/abi/generate_language_bindings.py.",
        "package ros",
        "",
        'call_record :: proc(fn: proc "c" (i64, i32, i64, i64, i64, i64, i64) -> i32, cap: u64, mem: u32, req: []u8, dst: []u8) -> (int, u32) {',
        "    dummy := [1]u8{0}",
        "    sp := len(req) > 0 ? i64(uintptr(&req[0])) : i64(uintptr(&dummy[0]))",
        "    dp := len(dst) > 0 ? i64(uintptr(&dst[0])) : i64(uintptr(&dummy[0]))",
        "    written: u64 = 0",
        "    if mem != 0 do return 0, 22",
        "    st := u32(fn(i64(cap), i32(mem), sp, i64(len(req)), dp, i64(len(dst)), i64(uintptr(&written))))",
        "    return int(written), st",
        "}",
        "",
        "Capability_Owner :: struct { cap: u64 }",
        "owner_close :: proc(o: ^Capability_Owner) -> u32 { if o.cap == 0 { return 0 }; st := u32(capability_close(i64(o.cap))); o.cap = 0; return st }",
        "",
    ]
    for dom in summary["domains"]:
        lines.append(f"// Domain {dom}")
        for row in summary["ops_by_domain"][dom]:
            ci = row["c_ident"]
            mem = row["member"]
            fn_name = f"dom_{dom}_{mem}"
            if row["kind"] == "abi":
                lines.append(f"{fn_name} :: proc() -> u32 {{ return u32(abi()) }}")
            elif row["kind"] == "cap_close":
                lines.append(f"{fn_name} :: proc(id: u64) -> u32 {{ return u32(capability_close(i64(id))) }}")
            elif row["kind"] == "cap_open":
                lines += [
                    f"{fn_name} :: proc(alias: []u8, mem: u32 = 0) -> (u64, u32) {{",
                    "    dummy := [1]u8{0}; out: u64 = 0",
                    "    ap := len(alias) > 0 ? i64(uintptr(&alias[0])) : i64(uintptr(&dummy[0]))",
                    "    if mem != 0 do return 0, 22",
                    "    st := u32(capability_open(i32(mem), ap, i64(len(alias)), i64(uintptr(&out))))",
                    "    return out, st",
                    "}",
                ]
            else:
                lines.append(
                    f"{fn_name} :: proc(cap: u64, mem: u32, req: []u8, dst: []u8) -> (int, u32) {{ return call_record({ci}, cap, mem, req, dst) }}"
                )
        lines.append("")
    for cls, _dom, _doc in summary["facades"]:
        fl = cls.lower()
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            ci = op_c_ident(op_name)
            lines.append(
                f"hl_{fl}_{m_name} :: proc(s: ^{cls}, req: []u8, dst: []u8) -> (int, u32) {{ return call_record({ci}, s.cap, 0, req, dst) }}"
            )
    return "\n".join(lines) + "\n"


def _emit_nim_domains(summary: dict) -> dict[Path, str]:
    files: dict[Path, str] = {}
    for dom in summary["domains"]:
        lines = [
            "# Generated by src/abi/generate_language_bindings.py.",
            "import ../uwrosv2",
            "export uwrosv2",
            "",
        ]
        for row in summary["ops_by_domain"][dom]:
            ci = row["c_ident"]
            mem = _camel_l(row["member"])
            if row["kind"] == "abi":
                lines.append(f"proc {mem}*(): uint32 = wr_{ci}()")
            elif row["kind"] == "cap_close":
                lines.append(f"proc {mem}*(id: uint64): uint32 = wr_{ci}(id)")
            elif row["kind"] == "cap_open":
                lines += [
                    f"proc {mem}*(aliasBytes: openArray[uint8], memory: uint32 = 0'u32): tuple[status: uint32, cap: uint64] =",
                    "  var dummy: array[1, uint8] = [0'u8]",
                    "  var openedCap: uint64 = 0'u64",
                    "  let ap = if aliasBytes.len > 0: cast[uint64](unsafeAddr aliasBytes[0]) else: cast[uint64](addr dummy[0])",
                    "  if memory != 0: return (22'u32, 0'u64)",
                    f"  let st = wr_{ci}(memory, ap, uint64(aliasBytes.len), cast[uint64](addr openedCap))",
                    "  (st, openedCap)",
                ]
            else:
                lines += [
                    f"proc {mem}Record*(cap: uint64, memory: uint32, req: openArray[uint8], dst: var openArray[uint8]): tuple[status: uint32, written: int] =",
                    "  var dummy: array[1, uint8] = [0'u8]",
                    "  var w: uint64 = 0'u64",
                    "  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])",
                    "  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])",
                    "  if memory != 0: return (22'u32, 0)",
                    f"  let st = wr_{ci}(cap, memory, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr w))",
                    "  (st, int(w))",
                ]
        files[BASE / f"nim/uwrosv2/{dom}.nim"] = "\n".join(lines) + "\n"
    return files


def _emit_nim(summary: dict) -> str:
    dom_arr = ", ".join(f'"{d}"' for d in summary["domains"])
    op_arr = ", ".join(f'"{o}"' for o in summary["operations"])
    sch_arr = ", ".join(f'"{s}"' for s in summary["schemas"])
    status_cases = "\n".join(f'    of {v}\'u32: "{k}"' for k, v in summary["statuses"])
    dom_cnt_cases = "\n".join(f'    of "{d}": {len(summary["domain_ops"][d])}' for d in summary["domains"])
    sch_cnt_cases = "\n".join(f'    of "{s["name"]}": {s["field_count"]}' for s in summary["schema_details"])
    fac_objs = "\n".join(
        f"  {cls}* = object\n    cap*, handle*, generation*, seq*: uint64"
        for cls, _dom, _doc in summary["facades"]
    )
    fac_procs = []
    for cls, _dom, _doc in summary["facades"]:
        fl = cls[0].lower() + cls[1:]
        for m_name, op_name in summary["facade_methods"].get(cls, ()):
            ci = op_c_ident(op_name)
            mc = _camel_u(m_name)
            fac_procs.append(
                f"proc {fl}{mc}*(s: {cls}, req: openArray[uint8], dst: var openArray[uint8]): tuple[status: uint32, written: int] =\n"
                f"  callNimRecord(wr_{ci}, s.cap, 0'u32, req, dst)"
            )
    facades = fac_objs + f"""
  CapabilityOwner* = object
    cap*: uint64
  RequestKey* = object
    session*, sequence*: uint64
  Stamp* = object
    clock*, epoch*: uint64
    nanoseconds*: int64
  CreationReceipt* = object
    key*, request*, state*, status*, effect*: uint64
    cleanupDebt*: bool
  ReservationRef* = object
    endpoint*, providerGeneration*, sequence*, nonce*: uint64
  ReadyRecord* = object
    source*, token*, events*, sequence*: uint64

proc callNimRecord(fn: proc(a0: uint64, a1: uint32, a2, a3, a4, a5, a6: uint64): uint32 {{.cdecl.}},
                   cap: uint64, memory: uint32, req: openArray[uint8], dst: var openArray[uint8]): tuple[status: uint32, written: int] =
  var dummy: array[1, uint8] = [0'u8]
  var w: uint64 = 0'u64
  let sp = if req.len > 0: cast[uint64](unsafeAddr req[0]) else: cast[uint64](addr dummy[0])
  let dp = if dst.len > 0: cast[uint64](addr dst[0]) else: cast[uint64](addr dummy[0])
  if memory != 0: return (22'u32, 0)
  let st = fn(cap, memory, sp, uint64(req.len), dp, uint64(dst.len), cast[uint64](addr w))
  (st, int(w))

proc close*(o: var CapabilityOwner): uint32 =
  if o.cap == 0'u64: return 0'u32
  result = wr_capability_close(o.cap)
  o.cap = 0'u64

proc domainOpCount*(name: string): int =
  case name
{dom_cnt_cases}
    else: 0

proc schemaFieldCount*(name: string): int =
  case name
{sch_cnt_cases}
    else: 0

""" + "\n".join(fac_procs)
    return f"""# Generated by src/abi/generate_language_bindings.py.
import uwrosv2
export uwrosv2

const DomainCount* = {summary['domain_count']}
const OperationCount* = {summary['operation_count']}
const StatusCount* = {summary['status_count']}
const SchemaCount* = {summary['schema_count']}

const Domains* = [{dom_arr}]
const Operations* = [{op_arr}]
const Schemas* = [{sch_arr}]

proc hasDomain*(name: string): bool =
  case name
  of {dom_arr}: true
  else: false
proc hasOperation*(name: string): bool =
  case name
  of {op_arr}: true
  else: false
proc hasSchema*(name: string): bool =
  case name
  of {sch_arr}: true
  else: false
proc statusName*(code: uint32): string =
  case code
{status_cases}
    else: "unknown"

proc putU32E(dst: var seq[uint8], off: int, v: uint32, be: bool) =
  if be: dst[off]=uint8((v shr 24) and 0xff); dst[off+1]=uint8((v shr 16) and 0xff); dst[off+2]=uint8((v shr 8) and 0xff); dst[off+3]=uint8(v and 0xff)
  else: dst[off]=uint8(v and 0xff); dst[off+1]=uint8((v shr 8) and 0xff); dst[off+2]=uint8((v shr 16) and 0xff); dst[off+3]=uint8((v shr 24) and 0xff)
proc getU32E(src: openArray[uint8], off: int, be: bool): uint32 =
  if be: (uint32(src[off]) shl 24) or (uint32(src[off+1]) shl 16) or (uint32(src[off+2]) shl 8) or uint32(src[off+3])
  else: uint32(src[off]) or (uint32(src[off+1]) shl 8) or (uint32(src[off+2]) shl 16) or (uint32(src[off+3]) shl 24)
proc putU64E(dst: var seq[uint8], off: int, v: uint64, be: bool) =
  if be:
    dst[off]=uint8((v shr 56) and 0xff); dst[off+1]=uint8((v shr 48) and 0xff); dst[off+2]=uint8((v shr 40) and 0xff); dst[off+3]=uint8((v shr 32) and 0xff)
    dst[off+4]=uint8((v shr 24) and 0xff); dst[off+5]=uint8((v shr 16) and 0xff); dst[off+6]=uint8((v shr 8) and 0xff); dst[off+7]=uint8(v and 0xff)
  else:
    dst[off]=uint8(v and 0xff); dst[off+1]=uint8((v shr 8) and 0xff); dst[off+2]=uint8((v shr 16) and 0xff); dst[off+3]=uint8((v shr 24) and 0xff)
    dst[off+4]=uint8((v shr 32) and 0xff); dst[off+5]=uint8((v shr 40) and 0xff); dst[off+6]=uint8((v shr 48) and 0xff); dst[off+7]=uint8((v shr 56) and 0xff)
proc getU64E(src: openArray[uint8], off: int, be: bool): uint64 =
  if be:
    return (uint64(src[off]) shl 56) or (uint64(src[off+1]) shl 48) or (uint64(src[off+2]) shl 40) or (uint64(src[off+3]) shl 32) or
      (uint64(src[off+4]) shl 24) or (uint64(src[off+5]) shl 16) or (uint64(src[off+6]) shl 8) or uint64(src[off+7])
  uint64(src[off]) or (uint64(src[off+1]) shl 8) or (uint64(src[off+2]) shl 16) or (uint64(src[off+3]) shl 24) or
    (uint64(src[off+4]) shl 32) or (uint64(src[off+5]) shl 40) or (uint64(src[off+6]) shl 48) or (uint64(src[off+7]) shl 56)
proc validUtf8Bytes(s: openArray[uint8], start, n: int, forbidNul: bool): bool =
  var i = start
  let stop = start + n
  while i < stop:
    let b0 = s[i]
    if b0 < 0x80'u8:
      if forbidNul and b0 == 0'u8: return false
      i += 1
    elif b0 >= 0xc2'u8 and b0 <= 0xdf'u8:
      if i + 2 > stop or (s[i + 1] and 0xc0'u8) != 0x80'u8: return false
      i += 2
    elif b0 >= 0xe0'u8 and b0 <= 0xef'u8:
      if i + 3 > stop: return false
      let b1 = s[i + 1]; let b2 = s[i + 2]
      if (b1 and 0xc0'u8) != 0x80'u8 or (b2 and 0xc0'u8) != 0x80'u8: return false
      if (b0 == 0xe0'u8 and b1 < 0xa0'u8) or (b0 == 0xed'u8 and b1 > 0x9f'u8): return false
      i += 3
    elif b0 >= 0xf0'u8 and b0 <= 0xf4'u8:
      if i + 4 > stop: return false
      let b1 = s[i + 1]; let b2 = s[i + 2]; let b3 = s[i + 3]
      if (b1 and 0xc0'u8) != 0x80'u8 or (b2 and 0xc0'u8) != 0x80'u8 or (b3 and 0xc0'u8) != 0x80'u8: return false
      if (b0 == 0xf0'u8 and b1 < 0x90'u8) or (b0 == 0xf4'u8 and b1 > 0x8f'u8): return false
      i += 4
    else:
      return false
  true
proc validUtf8Str(s: string, forbidNul: bool): bool =
  if s.len == 0: return true
  validUtf8Bytes(s.toOpenArrayByte(0, s.len - 1), 0, s.len, forbidNul)
proc cdrCheckTail(tail: uint8, ending, total: int): bool =
  let left = total - ending
  let expTail = (4 - ((ending - 4) and 3)) and 3
  left <= 3 and int(tail) == left and (tail == 0'u8 or int(tail) == expTail)

type
  Vec3* = object
    x*, y*, z*: float64
  Quaternion* = object
    x*, y*, z*, w*: float64
  Pose* = object
    position*: Vec3
    orientation*: Quaternion
  Twist* = object
    linear*, angular*: Vec3
{facades}

proc tf2Compose*(a, b: Pose): Pose =
  let (px, py, pz) = (b.position.x, b.position.y, b.position.z)
  let (ax, ay, az, aw) = (a.orientation.x, a.orientation.y, a.orientation.z, a.orientation.w)
  let cx = ay * pz - az * py + aw * px
  let cy = az * px - ax * pz + aw * py
  let cz = ax * py - ay * px + aw * pz
  let (bx, by, bz, bw) = (b.orientation.x, b.orientation.y, b.orientation.z, b.orientation.w)
  Pose(
    position: Vec3(x: a.position.x + px + 2.0 * (ay * cz - az * cy), y: a.position.y + py + 2.0 * (az * cx - ax * cz), z: a.position.z + pz + 2.0 * (ax * cy - ay * cx)),
    orientation: Quaternion(x: aw*bx + ax*bw + ay*bz - az*by, y: aw*by - ax*bz + ay*bw + az*bx, z: aw*bz + ax*by - ay*bx + az*bw, w: aw*bw - ax*bx - ay*by - az*bz),
  )

proc ros1EncodeString*(s: string): seq[uint8] =
  if uint64(s.len) > 0xffffffff'u64 or not validUtf8Str(s, false): return @[]
  result = newSeq[uint8](4 + s.len)
  putU32E(result, 0, uint32(s.len), false)
  for i in 0 ..< s.len: result[4 + i] = uint8(s[i])

proc ros1DecodeString*(b: openArray[uint8]): tuple[ok: bool, val: string] =
  if b.len < 4: return (false, "")
  let n64 = uint64(getU32E(b, 0, false))
  if n64 != uint64(b.len - 4): return (false, "")
  let n = int(n64)
  if not validUtf8Bytes(b, 4, n, false): return (false, "")
  var s = newString(n)
  for i in 0 ..< n: s[i] = char(b[4 + i])
  (true, s)

proc ros1EncodeTwist*(t: Twist): seq[uint8] =
  result = newSeq[uint8](48)
  putU64E(result, 0, cast[uint64](t.linear.x), false); putU64E(result, 8, cast[uint64](t.linear.y), false); putU64E(result, 16, cast[uint64](t.linear.z), false)
  putU64E(result, 24, cast[uint64](t.angular.x), false); putU64E(result, 32, cast[uint64](t.angular.y), false); putU64E(result, 40, cast[uint64](t.angular.z), false)

proc ros1DecodeTwist*(b: openArray[uint8]): tuple[ok: bool, val: Twist] =
  if b.len != 48: return (false, Twist())
  (true, Twist(linear: Vec3(x: cast[float64](getU64E(b,0,false)), y: cast[float64](getU64E(b,8,false)), z: cast[float64](getU64E(b,16,false))),
               angular: Vec3(x: cast[float64](getU64E(b,24,false)), y: cast[float64](getU64E(b,32,false)), z: cast[float64](getU64E(b,40,false)))))

proc cdr1EncodeString*(be: bool, s: string): seq[uint8] =
  if uint64(s.len) >= 0xffffffff'u64 or not validUtf8Str(s, true): return @[]
  result = newSeq[uint8](9 + s.len)
  result[0] = 0; result[1] = (if be: 0'u8 else: 1'u8); result[2] = 0; result[3] = 0
  putU32E(result, 4, uint32(s.len + 1), be)
  for i in 0 ..< s.len: result[8 + i] = uint8(s[i])
  result[8 + s.len] = 0

proc cdr1DecodeString*(b: openArray[uint8]): tuple[ok: bool, val: string] =
  if b.len < 9 or b[0] != 0 or b[1] > 1 or b[2] != 0 or b[3] > 3: return (false, "")
  let be = b[1] == 0
  let n64 = uint64(getU32E(b, 4, be))
  if n64 == 0'u64 or n64 > uint64(b.len - 8): return (false, "")
  let n = int(n64)
  let ending = 8 + n
  if b[ending - 1] != 0 or not cdrCheckTail(b[3], ending, b.len) or not validUtf8Bytes(b, 8, n - 1, true): return (false, "")
  var s = newString(n - 1)
  for i in 0 ..< (n - 1): s[i] = char(b[8 + i])
  (true, s)

proc cdr1EncodeTwist*(be: bool, t: Twist): seq[uint8] =
  result = newSeq[uint8](52); result[0] = 0; result[1] = (if be: 0'u8 else: 1'u8); result[2] = 0; result[3] = 0
  putU64E(result, 4, cast[uint64](t.linear.x), be); putU64E(result, 12, cast[uint64](t.linear.y), be); putU64E(result, 20, cast[uint64](t.linear.z), be)
  putU64E(result, 28, cast[uint64](t.angular.x), be); putU64E(result, 36, cast[uint64](t.angular.y), be); putU64E(result, 44, cast[uint64](t.angular.z), be)

proc cdr1DecodeTwist*(b: openArray[uint8]): tuple[ok: bool, val: Twist] =
  if b.len != 52 or b[0] != 0 or b[1] > 1 or b[2] != 0 or b[3] != 0: return (false, Twist())
  let be = b[1] == 0
  (true, Twist(linear: Vec3(x: cast[float64](getU64E(b,4,be)), y: cast[float64](getU64E(b,12,be)), z: cast[float64](getU64E(b,20,be))),
               angular: Vec3(x: cast[float64](getU64E(b,28,be)), y: cast[float64](getU64E(b,36,be)), z: cast[float64](getU64E(b,44,be)))))

proc cdr1EncodeAddTwoIntsReq*(be: bool, a, b: int64): seq[uint8] =
  result = newSeq[uint8](20); result[0] = 0; result[1] = (if be: 0'u8 else: 1'u8); result[2] = 0; result[3] = 0
  putU64E(result, 4, cast[uint64](a), be); putU64E(result, 12, cast[uint64](b), be)

proc cdr1DecodeAddTwoIntsReq*(b: openArray[uint8]): tuple[ok: bool, a, bv: int64] =
  if b.len != 20 or b[0] != 0 or b[1] > 1 or b[2] != 0 or b[3] != 0: return (false, 0'i64, 0'i64)
  let be = b[1] == 0
  (true, cast[int64](getU64E(b, 4, be)), cast[int64](getU64E(b, 12, be)))

proc ros1DecodeSetBoolReq*(b: openArray[uint8]): tuple[ok: bool, val: bool] =
  if b.len != 1 or b[0] > 1'u8: return (false, false)
  (true, b[0] != 0'u8)

proc ros1DecodeSetBoolResp*(b: openArray[uint8]): tuple[ok: bool, success: bool, msg: string] =
  if b.len < 5 or b[0] > 1'u8: return (false, false, "")
  let n64 = uint64(getU32E(b, 1, false))
  if n64 != uint64(b.len - 5): return (false, false, "")
  let n = int(n64)
  if not validUtf8Bytes(b, 5, n, false): return (false, false, "")
  var m = newString(n)
  for i in 0 ..< n: m[i] = char(b[5 + i])
  (true, b[0] != 0'u8, m)

proc cdr1DecodeSetBoolReq*(b: openArray[uint8]): tuple[ok: bool, val: bool] =
  if b.len < 5 or b[0] != 0'u8 or b[1] > 1'u8 or b[2] != 0'u8 or b[3] > 3'u8: return (false, false)
  let okLen = (b.len == 5 and b[3] == 0'u8) or (b.len == 8 and (b[3] == 0'u8 or b[3] == 3'u8) and b[5] == 0'u8 and b[6] == 0'u8 and b[7] == 0'u8)
  if not okLen or b[4] > 1'u8: return (false, false)
  (true, b[4] != 0'u8)

proc cdr1DecodeSetBoolResp*(b: openArray[uint8]): tuple[ok: bool, success: bool, msg: string] =
  if b.len < 13 or b[0] != 0'u8 or b[1] > 1'u8 or b[2] != 0'u8 or b[3] > 3'u8 or b[4] > 1'u8 or b[5] != 0'u8 or b[6] != 0'u8 or b[7] != 0'u8:
    return (false, false, "")
  let be = b[1] == 0'u8
  let n64 = uint64(getU32E(b, 8, be))
  if n64 == 0'u64 or n64 > uint64(b.len - 12): return (false, false, "")
  let n = int(n64)
  let ending = 12 + n
  if b[ending - 1] != 0'u8 or not cdrCheckTail(b[3], ending, b.len) or not validUtf8Bytes(b, 12, n - 1, true):
    return (false, false, "")
  var m = newString(n - 1)
  for i in 0 ..< (n - 1): m[i] = char(b[12 + i])
  (true, b[4] != 0'u8, m)
"""


def _emit_wat(summary: dict) -> str:
    return f""";; Generated by src/abi/generate_language_bindings.py.
;; Memory64-ready pure guest helpers: u2rosv2 contract counts, LE scalars, ROS1 / XCDRv1 framing.
(module
  (memory (export "memory") i64 1)
  (func (export "u2r_domain_count") (result i32) (i32.const {summary['domain_count']}))
  (func (export "u2r_operation_count") (result i32) (i32.const {summary['operation_count']}))
  (func (export "u2r_status_count") (result i32) (i32.const {summary['status_count']}))
  (func (export "u2r_schema_count") (result i32) (i32.const {summary['schema_count']}))
  (func (export "u2r_put_u32_le") (param $p i64) (param $v i32)
    (i32.store (local.get $p) (local.get $v)))
  (func (export "u2r_get_u32_le") (param $p i64) (result i32)
    (i32.load (local.get $p)))
  (func (export "u2r_put_u64_le") (param $p i64) (param $v i64)
    (i64.store (local.get $p) (local.get $v)))
  (func (export "u2r_get_u64_le") (param $p i64) (result i64)
    (i64.load (local.get $p)))
  (func (export "u2r_ros1_encode_add_two_ints_req") (param $p i64) (param $a i64) (param $b i64) (result i32)
    (i64.store (local.get $p) (local.get $a))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $b))
    (i32.const 16))
  (func (export "u2r_cdr1_encode_add_two_ints_req_le") (param $p i64) (param $a i64) (param $b i64) (result i32)
    (i32.store (local.get $p) (i32.const 256))
    (i64.store (i64.add (local.get $p) (i64.const 4)) (local.get $a))
    (i64.store (i64.add (local.get $p) (i64.const 12)) (local.get $b))
    (i32.const 20))
  (func (export "u2r_cdr1_encode_time_le") (param $p i64) (param $sec i32) (param $nsec i32) (result i32)
    (i32.store (local.get $p) (i32.const 256))
    (i32.store (i64.add (local.get $p) (i64.const 4)) (local.get $sec))
    (i32.store (i64.add (local.get $p) (i64.const 8)) (local.get $nsec))
    (i32.const 12))
  (func (export "u2r_tf2_translate_dot") (param $ax f64) (param $ay f64) (param $az f64) (param $bx f64) (param $by f64) (param $bz f64) (result f64)
    (f64.add (f64.add (f64.mul (local.get $ax) (local.get $bx)) (f64.mul (local.get $ay) (local.get $by))) (f64.mul (local.get $az) (local.get $bz))))
  (func (export "u2r_encode_request_key") (param $p i64) (param $sess i64) (param $seq i64) (result i32)
    (i64.store (local.get $p) (local.get $sess))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $seq))
    (i32.const 16))
  (func (export "u2r_encode_stamp") (param $p i64) (param $clk i64) (param $ep i64) (param $ns i64) (result i32)
    (i64.store (local.get $p) (local.get $clk))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $ep))
    (i64.store (i64.add (local.get $p) (i64.const 16)) (local.get $ns))
    (i32.const 24))
  (func (export "u2r_encode_creation_receipt") (param $p i64) (param $k i64) (param $r i64) (param $s i64) (param $st i64) (param $ef i64) (param $cd i64) (result i32)
    (i64.store (local.get $p) (local.get $k))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $r))
    (i64.store (i64.add (local.get $p) (i64.const 16)) (local.get $s))
    (i64.store (i64.add (local.get $p) (i64.const 24)) (local.get $st))
    (i64.store (i64.add (local.get $p) (i64.const 32)) (local.get $ef))
    (i64.store (i64.add (local.get $p) (i64.const 40)) (local.get $cd))
    (i32.const 48))
  (func (export "u2r_encode_reservation_ref") (param $p i64) (param $e i64) (param $g i64) (param $s i64) (param $n i64) (result i32)
    (i64.store (local.get $p) (local.get $e))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $g))
    (i64.store (i64.add (local.get $p) (i64.const 16)) (local.get $s))
    (i64.store (i64.add (local.get $p) (i64.const 24)) (local.get $n))
    (i32.const 32))
  (func (export "u2r_encode_ready_record") (param $p i64) (param $src i64) (param $tok i64) (param $ev i64) (param $seq i64) (result i32)
    (i64.store (local.get $p) (local.get $src))
    (i64.store (i64.add (local.get $p) (i64.const 8)) (local.get $tok))
    (i64.store (i64.add (local.get $p) (i64.const 16)) (local.get $ev))
    (i64.store (i64.add (local.get $p) (i64.const 24)) (local.get $seq))
    (i32.const 32))
  (func (export "u2r_facade_count") (result i32) (i32.const 23))
)
"""


def render_systems(summary: dict) -> dict[Path, str]:
    """Render c, cpp, objc, objcpp, rust, go/tinygo, zig, odin, nim, and wat universal modules."""
    scene_hh, univ_hh = _emit_objcpp(summary)
    out = {
        BASE / "c/uwrosv2/universal.h": _emit_c(summary),
        BASE / "c++/uwrosv2/universal.hpp": _emit_cpp(summary),
        BASE / "objc/uwrosv2/objc/Universal.h": _emit_objc(summary),
        BASE / "objcpp/uwrosv2/objcpp/Scene.hh": scene_hh,
        BASE / "objcpp/uwrosv2/objcpp/Universal.hh": univ_hh,
        BASE / "rust/uwrosv2/src/universal.rs": _emit_rust(summary),
        BASE / "go/universal.go": _emit_go(summary),
        BASE / "go/domains.go": _emit_go_domains(summary),
        BASE / "zig/universal.zig": _emit_zig(summary),
        BASE / "odin/universal.odin": _emit_odin(summary),
        BASE / "odin/domains.odin": _emit_odin_domains(summary),
        BASE / "nim/uwrosv2_universal.nim": _emit_nim(summary),
        BASE / "wat/uwrosv2/universal.wat": _emit_wat(summary),
    }
    out.update(_emit_nim_domains(summary))
    return out
