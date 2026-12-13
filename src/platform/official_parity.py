"""Shared official-level API parity, registry chunking, and AGP\\1 attachment-paging helpers."""
from __future__ import annotations

import re

from contracts_loader import (
    named_profiles,
    named_wire_types,
    native_methods_summary,
    official_constants,
    official_records,
    rt_operations,
)

AGP_MAGIC_BYTES: tuple[int, int, int, int] = (0x41, 0x47, 0x50, 0x01)
AGP_MAGIC_U32: int = 0x01504741
AGP_HEADER_LEN: int = 24

MUJOCO_DRIVER_SUBMIT_TEMPLATE_288: tuple[int, ...] = (
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x08, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x13, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x73, 0x69, 0x6D, 0x75, 0x6C, 0x61, 0x74, 0x69, 0x6F, 0x6E, 0x2E, 0x70, 0x6F, 0x73, 0x69, 0x74,
    0x69, 0x6F, 0x6E, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x24, 0xAE, 0x95, 0x88, 0x42,
    0x51, 0x20, 0xE8, 0xF9, 0x80, 0x6A, 0x7C, 0xB1, 0x67, 0x77, 0x99, 0xB1, 0x4C, 0xE7, 0xD9, 0x15,
    0xE8, 0x2F, 0xC3, 0x3B, 0x7E, 0xF6, 0xB1, 0x69, 0x7E, 0xBC, 0xC4, 0x19, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x73, 0x69, 0x6D, 0x75, 0x6C, 0x61, 0x74, 0x69, 0x6F, 0x6E, 0x2E, 0x72, 0x61,
    0x64, 0x69, 0x61, 0x6E, 0x2E, 0x6C, 0x6F, 0x67, 0x69, 0x63, 0x61, 0x6C, 0x20, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xDD, 0x64, 0x8E, 0xC1, 0xE0, 0x0B, 0xB0, 0xAC, 0x63, 0x44, 0x0E, 0x21,
    0x22, 0xC9, 0xE3, 0xDC, 0x9B, 0xE9, 0xE6, 0x35, 0xFF, 0x3B, 0xB2, 0xF7, 0x7C, 0x8A, 0x45, 0x3A,
    0x20, 0x04, 0xAA, 0x24, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x73, 0x69, 0x6D, 0x75,
    0x6C, 0x61, 0x74, 0x69, 0x6F, 0x6E, 0x2E, 0x6A, 0x6F, 0x69, 0x6E, 0x74, 0x04, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x6C, 0x65, 0x36, 0x34, 0x08, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
)


def sanitize_ident(raw: str) -> str:
    """Normalize arbitrary symbol segments into uppercase ASCII identifier pieces."""
    s = re.sub(r"[^A-Za-z0-9]+", "_", raw).strip("_").upper()
    if not s:
        return "ITEM"
    if s[0].isdigit():
        return "N_" + s
    return s


def dedupe_name(candidate: str, used: set[str]) -> str:
    """Return a unique identifier distinct from everything already in `used`."""
    name = candidate
    if name in used:
        idx = 2
        while f"{name}_{idx}" in used:
            idx += 1
        name = f"{name}_{idx}"
    used.add(name)
    return name


def clean_const_str_value(raw_val: str) -> str:
    """Unwrap balanced double quotes around IDL/ROS string constant values."""
    s = str(raw_val)
    if len(s) >= 2 and s[0] == '"' and s[-1] == '"':
        return s[1:-1]
    return s


def c_string_literal(s: str) -> str:
    """Encode an ASCII/UTF-8 Python string as a C/C++/Java/JS/TS/Rust double-quoted literal."""
    out: list[str] = ['"']
    for ch in s:
        o = ord(ch)
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif 32 <= o <= 126:
            out.append(ch)
        else:
            out.append(f"\\x{o:02x}")
    out.append('"')
    return "".join(out)


def single_quote_escape(s: str, *, back_escape: bool = True) -> str:
    """Encode a string inside single quotes for Nim/Pascal/Ruby/Perl/Lua/Python/VB."""
    if not back_escape:
        # Pascal / VB double single/double quotes; here used for Pascal '...'
        return "'" + s.replace("'", "''") + "'"
    s2 = s.replace("\\", "\\\\").replace("'", "\\'").replace("\n", "\\n").replace("\r", "\\r")
    return "'" + s2 + "'"


def named_official_constants(contract: dict, reserved: set[str] | None = None) -> list[dict]:
    """Return deduplicated official constants with language-safe identifiers and typed values.

    Returns list of dicts with keys:
      - `cname`: uppercase identifier `CONST_<RECORD>_<NAME>`
      - `kind`: `"str"` or `"int"`
      - `value`: cleaned `str` or `int`
      - `record`: original record name
      - `orig_name`: original constant name
      - `orig_type`: original IDL type (`int8`, `uint32`, `string`, ...)
    """
    used = set(reserved or ())
    out: list[dict] = []
    for c in official_constants(contract):
        rec_s = sanitize_ident(str(c.get("record", "")))
        nm_s = sanitize_ident(str(c.get("name", "")))
        cname = dedupe_name(f"CONST_{rec_s}_{nm_s}", used)
        ctype = str(c.get("type", "int32"))
        if ctype == "string":
            kind = "str"
            val: int | str = clean_const_str_value(str(c.get("value", "")))
        else:
            kind = "int"
            val = int(str(c.get("value", "0")), 0)
        out.append({
            "cname": cname,
            "kind": kind,
            "value": val,
            "record": str(c.get("record", "")),
            "orig_name": str(c.get("name", "")),
            "orig_type": ctype,
        })
    return out


def registry_comma_chunks(names: list[str], max_bytes: int = 1800) -> list[str]:
    """Pack names into `<= max_bytes` comma-bounded chunks (`,a,b,c,`).

    Guarantees at least one chunk (`[""]`) when `names` is empty so static C/compiled
    fixed-size arrays never become invalid zero-length arrays.
    """
    clean = [n for n in names if n and "," not in n]
    if not clean:
        return [""]
    chunks: list[str] = []
    cur: list[str] = []
    cur_len = 1  # leading comma
    for item in clean:
        add_len = len(item) + 1  # item + trailing comma
        if cur and cur_len + add_len > max_bytes:
            chunks.append("," + ",".join(cur) + ",")
            cur = [item]
            cur_len = 1 + add_len
        else:
            cur.append(item)
            cur_len += add_len
    if cur:
        chunks.append("," + ",".join(cur) + ",")
    return chunks


def wrap_code_items(items: list[str], per_line: int = 4, indent: str = "  ", sep: str = ", ") -> list[str]:
    """Split long horizontal lists across bounded lines (avoids GNU R 4096B / Flang 132-col limits)."""
    if not items:
        return []
    trail = sep.rstrip()
    lines: list[str] = []
    for i in range(0, len(items), per_line):
        seg = sep.join(items[i : i + per_line])
        if i + per_line < len(items):
            lines.append(f"{indent}{seg}{trail}")
        else:
            lines.append(f"{indent}{seg}")
    return lines


def fortran_chunk_lines(s: str, chunk_len: int = 68) -> list[str]:
    """Break a long ASCII string literal into <= 100-col Fortran `// &` continuation lines."""
    if not s:
        return ['""']
    parts = [c_string_literal(s[i : i + chunk_len]) for i in range(0, len(s), chunk_len)]
    out: list[str] = []
    for idx, p in enumerate(parts):
        if idx + 1 < len(parts):
            out.append(f"      {p} // &")
        else:
            out.append(f"      {p}")
    return out


def parity_context(contract: dict) -> dict:
    """Gather all non-truncated official API registries and parity metrics for one platform."""
    profs = named_profiles(contract)
    wtypes = named_wire_types(contract)
    recs = official_records(contract)
    rt_ops = rt_operations(contract)
    summary = native_methods_summary(contract)
    routes = list(contract.get("routes", []))
    reserved = {x[0] for x in profs} | {x[0] for x in wtypes} | {
        "EXTENSION_MODULE", "DEFAULT_VERSION", "DEFAULT_PROFILE_ID",
        "HAS_PROFILE", "HAS_RT", "BIG_ENDIAN_CDR_FLAG", "RMW_BUFFER_FLAG",
        "PROFILE_COUNT", "WIRE_TYPE_COUNT", "OFFICIAL_RECORD_COUNT",
        "OFFICIAL_CONSTANT_COUNT", "ROUTE_COUNT", "ROUTE_SAMPLE_COUNT",
        "FEEDBACK_ROUTE_COUNT", "COMMAND_ROUTE_COUNT", "MOTION_ROUTE_COUNT",
        "RT_OP_COUNT", "NATIVE_METHOD_COUNT",
    }
    consts = named_official_constants(contract, reserved=reserved)
    rec_names = [str(r.get("name", "")) for r in recs if r.get("name")]
    route_eps = [str(r.get("endpoint", "")) for r in routes if r.get("endpoint")]
    rs = contract.get("routes_summary", {})
    raw_fb = [str(r.get("endpoint", "")) for r in routes if r.get("endpoint") and int(r.get("role", 0)) == 0]
    raw_cmd = [str(r.get("endpoint", "")) for r in routes if r.get("endpoint") and int(r.get("role", 0)) != 0]
    fb_routes = list(dict.fromkeys(raw_fb))
    fb_set = set(fb_routes)
    cmd_routes = [ep for ep in dict.fromkeys(raw_cmd) if ep not in fb_set]
    fb_count = int(rs.get("feedback", len(raw_fb)))
    cmd_count = int(rs.get("command", len(raw_cmd)))
    motion_count = int(rs.get("motion", sum(1 for r in routes if r.get("motion"))))
    domain_sdk = contract.get("domain_sdk", {})
    oa = contract.get("official_api", {})
    nat_methods = [str(m) for m in oa.get("native_methods", []) if m]
    nat_groups = [str(g) for g in oa.get("native_groups", []) if g]
    return {
        "profiles": profs,
        "wire_types": wtypes,
        "records": recs,
        "record_names": rec_names,
        "record_chunks": registry_comma_chunks(rec_names, max_bytes=1800),
        "constants": consts,
        "routes": routes,
        "route_endpoints": route_eps,
        "route_chunks": registry_comma_chunks(route_eps, max_bytes=1800),
        "feedback_route_endpoints": fb_routes,
        "command_route_endpoints": cmd_routes,
        "feedback_route_chunks": registry_comma_chunks(fb_routes, max_bytes=1800),
        "command_route_chunks": registry_comma_chunks(cmd_routes, max_bytes=1800),
        "rt_ops": rt_ops,
        "summary": summary,
        "profile_count": len(profs),
        "wire_type_count": len(wtypes),
        "official_record_count": len(recs),
        "official_constant_count": len(consts),
        "route_count": int(summary.get("total_routes", len(routes))),
        "route_sample_count": len(route_eps),
        "feedback_route_count": fb_count,
        "command_route_count": cmd_count,
        "motion_route_count": motion_count,
        "rt_op_count": len(rt_ops),
        "native_method_count": int(summary.get("native_method_count", 0)),
        "native_methods": nat_methods,
        "native_method_chunks": registry_comma_chunks(nat_methods, max_bytes=1800),
        "native_groups": nat_groups,
        "native_group_chunks": registry_comma_chunks(nat_groups, max_bytes=1800),
        "domain_sdk": domain_sdk,
        "domain_dof": int(domain_sdk.get("dof", 6)),
        "domain_control_hz": int(domain_sdk.get("control_hz", 100)),
        "domain_vendor_sdk": str(domain_sdk.get("vendor_sdk", "")),
        "domain_protocol": str(domain_sdk.get("protocol", "")),
        "domain_enums": list(domain_sdk.get("enums", [])),
        "domain_records": list(domain_sdk.get("records", [])),
        "domain_subsystems": list(domain_sdk.get("subsystems", [])),
        "mujoco_sim": dict(domain_sdk.get("mujoco_sim", {})),
        "mujoco_template_288": list(MUJOCO_DRIVER_SUBMIT_TEMPLATE_288),
    }
