"""Load the canonical 36-platform master contract and provide shared schema helpers."""

from __future__ import annotations

import json
from pathlib import Path
import struct

HERE = Path(__file__).resolve().parent
CONTRACTS_PATH = HERE / "platform_contracts.json"

ALL_NON_GENERIC = (
    "abb",
    "agibot",
    "agilex",
    "booster",
    "boston_dynamics",
    "clearpath",
    "deep_robotics",
    "dobot",
    "doosan",
    "elephant",
    "fanuc",
    "flexiv",
    "fourier",
    "franka",
    "hello_robot",
    "kinova",
    "kuka",
    "leju",
    "limx",
    "nvidia",
    "nvidia-groot",
    "nvidia-isaac-ros",
    "nvidia-isaac-sim",
    "pal",
    "realman",
    "robotis",
    "ros",
    "ros1",
    "ros2",
    "trossen",
    "ubtech",
    "ufactory",
    "unitree",
    "universal_robots",
    "wasi",
    "yaskawa",
)

PACK_FMT = {
    "bool": "B",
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

ALL_33_LANGUAGES = (
    "ada",
    "as",
    "c",
    "cl",
    "cpp",
    "csharp",
    "d",
    "fortran",
    "fsharp",
    "go",
    "java",
    "js",
    "kotlin",
    "lua",
    "moonbit",
    "nim",
    "objc",
    "objcpp",
    "odin",
    "pascal",
    "perl",
    "php",
    "py",
    "r",
    "ruby",
    "rust",
    "swift",
    "tcl",
    "tinygo",
    "typescript",
    "visual-basic",
    "wat",
    "zig",
)


def load_contracts() -> dict:
    if not CONTRACTS_PATH.is_file():
        raise FileNotFoundError(
            f"Missing master platform contract {CONTRACTS_PATH}; run extract_platform_contracts.py first"
        )
    doc = json.loads(CONTRACTS_PATH.read_text(encoding="utf-8"))
    if doc.get("non_generic_count") != 36 or set(doc["platforms"]) != set(ALL_NON_GENERIC):
        raise ValueError("platform_contracts.json must cover all 36 non-generic platforms")
    # Generate SDK discovery tables from the complete extractor inventory.
    # Do not reassign any route, type, or profile IDs in the wire contract.
    from native_inventory import inventory
    for platform, names in inventory(CONTRACTS_PATH)["lookups"].items():
        api = doc["platforms"][platform]["official_api"]
        api["native_methods"] = names
        api["native_method_count"] = len(names)
    return doc["platforms"]


def pascal_case(name: str) -> str:
    return "".join(p[:1].upper() + p[1:] for p in name.replace("-", "_").split("_") if p)


def camel_case(name: str) -> str:
    s = pascal_case(name)
    return (s[:1].lower() + s[1:]) if s else name


def sample_observation_bytes(contract: dict) -> bytes:
    return bytes.fromhex(contract["observation"]["example_hex"])


def fn_sym(name: str) -> str:
    return name.replace(".", "_").replace("-", "_")


def safe_upper_ident(name: str) -> str:
    import re
    s = re.sub(r"[^A-Za-z0-9]+", "_", name).strip("_").upper()
    if not s or s[0].isdigit():
        s = "N_" + s
    return s


def named_profiles(contract: dict) -> list[tuple[str, int, str, int, int]]:
    """Return deduplicated (CONST_NAME, id, raw_name, version, ros) tuples."""
    seen = set()
    out = []
    for pr in contract["profiles"]:
        base = "PROFILE_" + safe_upper_ident(pr["name"])
        key = base
        n = 2
        while key in seen:
            key = f"{base}_{n}"
            n += 1
        seen.add(key)
        out.append((key, int(pr["id"]), pr["name"], int(pr["version"]), int(pr["ros"])))
    return out


def named_wire_types(contract: dict) -> list[tuple[str, int, int, str]]:
    """Return deduplicated (CONST_NAME, id, hash_id, raw_name) tuples."""
    seen = set()
    out = []
    for wt in contract["wire_types"]:
        base = "WIRE_TYPE_" + safe_upper_ident(wt["name"])
        key = base
        n = 2
        while key in seen:
            key = f"{base}_{n}"
            n += 1
        seen.add(key)
        out.append((key, int(wt["id"]), int(wt.get("hash_id", wt["id"])), wt["name"]))
    return out


def sample_observation_be_bytes(contract: dict) -> bytes | None:
    hx = contract["observation"].get("example_be_hex")
    return bytes.fromhex(hx) if hx else None


def wire_sample_bytes(contract: dict) -> dict:
    ws = contract["wire_sample"]
    return {
        "profile_id": int(ws["profile_id"]),
        "type_id": int(ws["type_id"]),
        "guest": bytes.fromhex(ws["guest_hex"]),
        "wire": bytes.fromhex(ws["wire_hex"]),
        "bad_wire": bytes.fromhex(ws["bad_wire_hex"]),
        "type_name": ws["type_name"],
    }


def rt_sample_bytes(contract: dict) -> dict | None:
    rt = contract.get("rt_sample")
    if not rt:
        return None
    return {
        "profile_id": int(rt["profile_id"]),
        "type_id": int(rt["type_id"]),
        "validate_type_id": int(rt.get("validate_type_id", rt["type_id"])),
        "op_kind": int(rt["op_kind"]),
        "input": bytes.fromhex(rt["input_hex"]),
        "output": bytes.fromhex(rt["output_hex"]),
    }


def reading_sample_bits(reading: dict) -> int:
    ft = reading["field_type"]
    val = reading["sample"]
    if ft == "bool":
        return 1 if val else 0
    return int.from_bytes(struct.pack("<" + PACK_FMT[ft], val), "little")


def reading_sample_i64(reading: dict) -> int:
    u = reading_sample_bits(reading)
    return u - (1 << 64) if u >= (1 << 63) else u


def compute_reading_offsets(obs: dict, platform: str = "") -> list[dict]:
    """Compute exact byte offsets within SAMPLE_FRAME for every reading in `obs`."""
    items = build_record_default_items(obs, platform)
    mode = obs["mode"]
    cdr = mode in (1, 3)
    big = (mode == 2)
    prefix = 4 if cdr else (8 if mode == 2 else 0)
    off = 0
    field_offsets: list[tuple[int | None, int, int]] = []
    for item in items:
        fw = item["width"]
        fr = item["repeat"]
        vals = item["values"]
        if fr == 0:
            if cdr:
                off += (4 - (off & 3)) & 3
            off += 4
        if fw == 0:
            for s in vals:
                if cdr:
                    off += (4 - (off & 3)) & 3
                slen = len(s.encode("utf-8")) + (1 if cdr else 0)
                off += 4 + slen
            field_offsets.append((None, len(vals), 0))
            continue
        if cdr and fw > 1 and len(vals) > 0:
            off += (fw - (off & (fw - 1))) & (fw - 1)
        elem_start = prefix + off
        off += len(vals) * fw
        field_offsets.append((elem_start, len(vals), fw))

    out: list[dict] = []
    for r in obs["readings"]:
        elem_start, _count, fw = field_offsets[r["number"]]
        idx = r["example_index"] * r["step"] + r["base"]
        byte_off = elem_start + idx * fw
        out.append({
            "name": r["name"],
            "field_type": r["field_type"],
            "width": fw,
            "byte_offset": byte_off,
            "big_endian": big,
            "indexed": bool(r["indexed"]),
            "step": int(r["step"]),
            "base": int(r["base"]),
            "field_number": int(r["number"]),
            "sample": r["sample"],
            "raw_u64": reading_sample_bits(r),
            "raw_i64": reading_sample_i64(r),
        })
    return out


RESERVED_WORDS: dict[str, frozenset[str]] = {
    "c": frozenset({"auto", "break", "case", "char", "const", "continue", "default", "do", "double", "else", "enum", "extern", "float", "for", "goto", "if", "inline", "int", "long", "register", "restrict", "return", "short", "signed", "sizeof", "static", "struct", "switch", "typedef", "union", "unsigned", "void", "volatile", "while", "_Bool"}),
    "d": frozenset({"debug", "version", "align", "in", "out", "ref", "body", "module", "import", "struct", "class", "function", "delegate", "scope", "shared", "immutable", "const"}),
    "fortran": frozenset({"index", "type", "class", "program", "module", "function", "subroutine", "result", "data", "end", "if", "do", "call", "use", "in", "out", "real", "integer", "logical"}),
    "nim": frozenset({"result", "type", "var", "let", "const", "proc", "func", "method", "object", "tuple", "enum", "in", "notin", "is", "isnot", "of", "end", "if", "elif", "else", "for", "while", "block", "break", "continue", "return", "discard", "import", "export", "include", "from"}),
    "odin": frozenset({"in", "map", "matrix", "type", "import", "package", "proc", "struct", "union", "enum", "bit_set", "for", "if", "else", "when", "switch", "case", "return", "defer", "foreign", "using", "context"}),
    "pascal": frozenset({"index", "type", "record", "array", "object", "program", "unit", "uses", "var", "const", "begin", "end", "function", "procedure", "in", "mod", "div", "and", "or", "not", "set", "file", "string", "label", "packed", "with"}),
    "rust": frozenset({"type", "in", "ref", "match", "loop", "mod", "fn", "let", "mut", "const", "static", "struct", "enum", "trait", "impl", "pub", "use", "crate", "self", "super", "as", "where", "async", "await", "dyn", "move"}),
    "zig": frozenset({"type", "test", "error", "struct", "enum", "union", "fn", "const", "var", "pub", "comptime", "inline", "export", "extern", "align", "packed", "volatile", "allowzero", "async", "await", "resume", "suspend", "defer", "errdefer", "orelse", "catch", "try", "switch", "and", "or", "unreachable"}),
}


def safe_field_name(lang: str, name: str) -> str:
    """Return a keyword/intrinsic-safe struct/record identifier for `lang`."""
    bad = RESERVED_WORDS.get(lang, frozenset())
    if lang == "nim":
        # Nim is style-insensitive after the first character
        norm = name.lower().replace("_", "")
        if norm in {w.lower().replace("_", "") for w in bad}:
            return f"f_{name}"
        return name
    if lang in ("fortran", "pascal", "ada", "visual-basic"):
        if name.lower() in bad:
            return f"f_{name}"
        return name
    if name in bad:
        return f"f_{name}"
    return name


def hex_c_array(data: bytes, indent: str = "    ") -> str:
    if not data:
        return indent + "0x00"
    return ",\n".join(
        indent + ", ".join(f"0x{b:02x}" for b in data[i : i + 12])
        for i in range(0, len(data), 12)
    )


def hex_py_bytes(data: bytes) -> str:
    return repr(data)


def driver_submit_sample(seq: int = 7, deadline_ns: int = 1000000, payload: bytes = b"\x01\x02\x03\x04") -> bytes:
    return struct.pack("<QQQ", seq, deadline_ns, len(payload)) + payload


def driver_result_sample(status: int = 0, payload: bytes = b"\x05\x06\x07\x08") -> bytes:
    return struct.pack("<QQ", status, len(payload)) + payload


def driver_describe_sample(phase: int = 2, seq: int = 7, status: int = 0, effect_unknown: int = 0) -> bytes:
    return struct.pack("<QQQQ", phase, seq, status, effect_unknown)


FRANKA_ELBOW_VALUES = (
    [1.125, -1.0],
    [-0.75, 1.0],
    [0.25, -1.0],
    [0.03125, -0.0625],
    [0.125, -0.25],
)


def build_record_default_items(obs: dict, platform: str = "") -> list[dict]:
    """Return concrete sample values for every field in observation layout matching model.Record.example()."""
    mode = obs["mode"]
    reads_by_field = {}
    for r in obs["readings"]:
        idx = r["example_index"] * r["step"] + r["base"]
        reads_by_field.setdefault(r["field"], {})[idx] = r["sample"]

    items = []
    for fi, f in enumerate(obs["fields"]):
        repeat = f["repeat"]
        count = repeat if repeat > 0 else (2 if repeat >= -1 else 2 * (-1 - repeat))
        ex = reads_by_field.get(f["name"], {})
        if (platform == "franka" or obs.get("type") == "franka_msgs/ElbowState") and len(obs["fields"]) == 5 and count == 2:
            vals = list(FRANKA_ELBOW_VALUES[fi])
        else:
            vals = []
            for idx in range(count):
                if f["type"] == "str":
                    vals.append(("joint" + str(idx)) if repeat != 1 else "frame")
                elif f["kind"] == 2:
                    vals.append(2)
                else:
                    v = ex.get(idx, 0)
                    if f["type"] == "bool":
                        v = bool(v)
                    vals.append(v)
        items.append({
            "name": f["name"],
            "type": f["type"],
            "repeat": repeat,
            "kind": f["kind"],
            "width": f["width"],
            "count": count,
            "is_scalar": (repeat == 1 and f["type"] != "str"),
            "is_string_scalar": (repeat == 1 and f["type"] == "str"),
            "values": vals,
            "cdr": mode in (1, 3),
        })
    return items


def official_records(contract: dict) -> list[dict]:
    """Return 100% of extracted official records for a platform."""
    return list(contract.get("official_api", {}).get("records", []))


def official_constants(contract: dict) -> list[dict]:
    """Return all extracted official constants/enums for a platform."""
    return list(contract.get("official_api", {}).get("constants", []))


def rt_operations(contract: dict) -> list[dict]:
    """Return all real-time operations registered for a platform (e.g. Franka RT)."""
    return list(contract.get("official_api", {}).get("rt_operations", []))


def native_methods_summary(contract: dict) -> dict:
    """Return native vendor API summary metadata (counts, groups, source_kind)."""
    oa = contract.get("official_api", {})
    return {
        "source_kind": oa.get("source_kind", "vm_wire_and_observation"),
        "total_records": int(oa.get("total_records", len(contract.get("wire_types", [])))),
        "catalog_record_count": int(oa.get("catalog_record_count", len(contract.get("wire_types", [])))),
        "cdr_record_count": int(oa.get("cdr_record_count", 0)),
        "total_constants": int(oa.get("total_constants", 0)),
        "total_routes": int(oa.get("total_routes", contract.get("routes_summary", {}).get("total", 0))),
        "services_count": int(oa.get("services_count", 0)),
        "actions_count": int(oa.get("actions_count", 0)),
        "native_method_count": int(oa.get("native_method_count", 0)),
        "rt_op_count": int(oa.get("rt_op_count", 0)),
        "native_groups": list(oa.get("native_groups", [])),
    }


def chunked_registry_strings(items: list[str], max_bytes: int = 12000) -> list[str]:
    """Split semicolon-joined strings into <= `max_bytes` UTF-8 chunks for JVM/Kotlin/<clinit>-safe storage."""
    chunks: list[str] = []
    cur: list[str] = []
    cur_len = 0
    for item in items:
        item_len = len(item.encode("utf-8")) + 1
        if cur and cur_len + item_len > max_bytes:
            chunks.append(";".join(cur))
            cur = [item]
            cur_len = item_len
        else:
            cur.append(item)
            cur_len += item_len
    if cur:
        chunks.append(";".join(cur))
    return chunks or [""]
