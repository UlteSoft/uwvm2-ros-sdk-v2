"""Emit all 36 x 33 = 1,188 commented guest examples, Xmake scripts, PEP 8 build.py, and English docs.

Preserves custom vendor guest sources on 16 curated directories while still generating
normative xmake.lua (set_wros_*()), executable build.py (wros_build), and English README.md
across every platform x language directory.
"""
from __future__ import annotations

from pathlib import Path
import struct

from contracts_loader import (
    PACK_FMT,
    compute_reading_offsets,
    hex_c_array,
    pascal_case,
    rt_sample_bytes,
    safe_field_name,
    sample_observation_be_bytes,
    sample_observation_bytes,
    wire_sample_bytes,
)
from official_parity import c_string_literal, parity_context
from wat import wat_module
from wros_build import WrosProject, render_build_py, render_xmake_lua

CUSTOM_EXAMPLES: frozenset[tuple[str, str]] = frozenset({
    ("abb", "go"),
    ("abb", "tinygo"),
    ("abb", "java"),
    ("franka", "go"),
    ("franka", "tinygo"),
    ("universal_robots", "zig"),
    ("unitree", "c"),
    ("unitree", "cpp"),
    ("unitree", "rust"),
    ("unitree", "go"),
    ("unitree", "tinygo"),
    ("unitree", "py"),
    ("unitree", "wat"),
    ("unitree", "as"),
    ("unitree", "js"),
    ("unitree", "typescript"),
})

HOST_CALL_LANGUAGES: frozenset[str] = frozenset({
    "c", "cpp", "objc", "objcpp", "rust", "zig", "odin", "d", "nim",
    "fortran", "pascal", "ada", "moonbit", "swift", "go", "tinygo",
    "java", "kotlin", "csharp", "fsharp", "visual-basic", "as", "js",
    "typescript", "py",
})

SCRIPT_LANGUAGES: tuple[str, ...] = ("lua", "cl", "perl", "php", "r", "ruby", "tcl")


def _go_camel(name: str) -> str:
    parts = [part for part in name.replace("-", "_").split("_") if part]
    return "".join(part.capitalize() for part in parts) if parts else name


def _operations_for(contract: dict, ident: str) -> list[str]:
    ops = [f"{ident}.version"]
    if contract["has_profile"]:
        ops.append(f"{ident}.profile")
    ops += [
        f"{ident}.{contract['decode_fn']}",
        f"{ident}.{contract['encode_fn']}",
    ]
    if contract["has_rt"]:
        ops += [f"{ident}.rt.compute", f"{ident}.rt.validate"]
    ops += [
        f"{ident}.feedback.submit",
        f"{ident}.feedback.take",
        f"{ident}.command.submit",
        f"{ident}.command.result",
    ]
    return ops


def _le_bytes_of(r: dict) -> list[int]:
    u = int(r["raw_u64"])
    w = int(r["width"])
    return [(u >> (8 * k)) & 0xFF for k in range(w)]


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
        v = int(val)
        return "(-9223372036854775807LL - 1LL)" if v == -(1 << 63) else f"INT64_C({v})"
    if ft == "u32":
        return f"{int(val)}u"
    return str(int(val))


def _field_eq(expr_a: str, expr_b: str, ft: str, lang: str) -> str:
    return f"({expr_a} != {expr_b})"


def _rt_check_len_ok(ws: dict) -> bool:
    return len(ws["wire"]) <= 168


def _make_example_project(p: str, lang: str, ident: str, contract: dict) -> WrosProject:
    proj = WrosProject(f"{p}-{lang}-robot", version="2.0.0")
    t = proj.target(f"{p}-{lang}-robot")
    t.set_kind("binary")
    t.set_language(lang)
    t.set_platform(p)

    files_map = {
        "c": ["main.c"],
        "cpp": ["main.cpp"],
        "objc": ["main.m"],
        "objcpp": ["main.mm"],
        "rust": ["main.rs"],
        "zig": ["main.zig"],
        "odin": ["main.odin"],
        "d": ["main.d"],
        "nim": ["main.nim"],
        "fortran": ["main.f90"],
        "pascal": ["main.pas"],
        "ada": ["main.adb"],
        "moonbit": ["moon.mod"],
        "swift": ["main.swift", "main.c"],
        "go": ["go.mod"],
        "tinygo": ["go.mod"],
        "java": ["Main.java"],
        "kotlin": ["Main.kt"],
        "csharp": ["Program.cs"],
        "fsharp": ["Program.fs"],
        "visual-basic": ["Program.vb"],
        "as": ["main.ts"],
        "js": ["main.mjs"],
        "typescript": ["main.ts"],
        "py": ["main.py"],
        "wat": ["main.wat"],
        "cl": ["main.lisp"],
        "lua": ["main.lua"],
        "perl": ["main.pl"],
        "php": ["main.php"],
        "r": ["main.R"],
        "ruby": ["main.rb"],
        "tcl": ["main.tcl"],
    }
    t.add_files(*files_map[lang])

    if lang == "rust":
        t.set_reactor(True)
    elif lang == "objcpp":
        t.set_std("c++17")
    elif lang == "java":
        t.set_main_class("example.Main")
    elif lang == "kotlin":
        t.set_main_class("example.MainKt")
    elif lang in ("ada", "cl", "lua", "perl", "php", "r", "ruby", "tcl"):
        t.set_entry(files_map[lang][0])

    if lang in ("js", "typescript", "py"):
        t.add_operations(*_operations_for(contract, ident))

    query_map = {
        "c": ("platform-extension",),
        "cpp": ("platform-extension",),
        "objc": ("platform-extension",),
        "objcpp": ("platform-extension",),
        "rust": ("platform-extension",),
        "as": ("platform-extension",),
        "zig": ("platform-extension", "zig-runtime"),
        "odin": ("platform-extension", "odin-runtime"),
        "d": ("platform-extension", "d-runtime"),
        "nim": ("platform-extension", "nim-runtime"),
        "fortran": ("platform-extension", "fortran-runtime"),
        "pascal": ("platform-extension", "pascal-runtime"),
        "ada": ("platform-extension", "ada-runtime"),
        "moonbit": ("platform-extension", "moonbit-runtime"),
        "swift": ("platform-extension", "swift-runtime"),
        "go": ("platform-extension", "go-runtime"),
        "tinygo": ("platform-extension", "go-runtime"),
        "java": ("platform-extension", "realtime-clock", "java-runtime"),
        "kotlin": ("platform-extension", "realtime-clock", "java-runtime"),
        "csharp": ("platform-extension", "dotnet-runtime"),
        "fsharp": ("platform-extension", "dotnet-runtime"),
        "visual-basic": ("platform-extension", "dotnet-runtime"),
        "js": ("platform-extension", "realtime-clock", "js-runtime"),
        "typescript": ("platform-extension", "realtime-clock", "js-runtime"),
        "py": ("platform-extension", "python-runtime"),
        "wat": (),
        "cl": ("cl-runtime",),
        "lua": ("lua-runtime",),
        "perl": ("perl-runtime",),
        "php": ("php-runtime",),
        "r": ("r-runtime",),
        "ruby": ("ruby-runtime",),
        "tcl": ("tcl-runtime",),
    }
    queries = query_map[lang]
    if queries:
        t.set_test_queries(*queries)
    t.add_tests("int", "aot")
    return proj


def _dom(pm: dict):
    d_recs = pm["domain_records"]
    d_subs = pm["domain_subsystems"]
    rmap = {r["name"]: r for r in d_recs}
    return d_recs[0], d_recs[1], d_recs[2], d_recs[3], d_subs[0], d_subs[1], d_subs[2], d_subs[3], rmap


def _render_readme(p: str, lang: str, record, contract: dict, proj: WrosProject, custom: bool) -> str:
    t = proj.targets[0]
    ident = record.ident
    ext_mod = contract["extension_module"]
    msg_type = contract["observation"].get("type", f"{p}/Observation")
    wire_types = contract.get("wire_types", [])
    profiles = contract.get("profiles", [])
    pm = parity_context(contract)
    d_recs = pm["domain_records"]
    d_subs = pm["domain_subsystems"]
    prof_text = (
        ", ".join(f"`{pr['name']}` (`{pr['id']}`)" for pr in profiles[:6])
        + (" ..." if len(profiles) > 6 else "")
        if profiles else "`0` (version-keyed extension)"
    )
    readings = ", ".join(f"`{r.name}` (`{r.field.type}`)" for r in record.readings)
    notes = (
        "Preserves the vendor-specific guest implementation while providing "
        "normative Xmake (`set_wros_*()`) and PEP 8 Python (`build.py`) build scripts for this binding."
        if custom else
        "Demonstrates the example workflow using project-specific domain subsystems, "
        "typed 24-byte LE records with field checks, a projected `ObservationRecord`, "
        "`DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\\1` batching."
    )
    lines = [
        f"# `{p}` / `{lang}` WROS SDK Example",
        "",
        notes,
        "",
        "The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.",
        "",
        "## Platform and SDK contract",
        "",
        f"- **Platform**: `{p}` (`{ident}`)",
        f"- **Vendor Domain SDK / Protocol**: `{pm['domain_vendor_sdk']}` (`{pm['domain_protocol']}`, `{pm['domain_dof']}` DOF @ `{pm['domain_control_hz']}` Hz)",
        f"- **Host Extension Module**: `{ext_mod}` (`v{contract['default_version']}` / profile `{contract['default_profile_id']}`)",
        f"- **Profiles**: {prof_text}",
        f"- **Wire Serialization**: `encode` = `{contract['encode_fn']}`, `decode` = `{contract['decode_fn']}` (`{pm['wire_type_count']}` registered wire types)",
        f"- **Interface inventory**: `{pm['official_record_count']}` official records, `{pm['official_constant_count']}` official constants, `{pm['route_count']}` routes, `{pm['rt_op_count']}` RT ops, `{pm['native_method_count']}` native methods, plus 24-byte `AGP\\1` attachment paging",
        f"- **MuJoCo 3.9.0 Simulation Model**: `{pm['mujoco_sim'].get('model', p)}` (`{pm['mujoco_sim'].get('actuation', '')}`, `nq={pm['mujoco_sim'].get('nq', 1)} nv={pm['mujoco_sim'].get('nv', 1)} nu={pm['mujoco_sim'].get('nu', 1)}`, `{pm['mujoco_sim'].get('submit_bytes', 288)}B` submit / `{pm['mujoco_sim'].get('result_bytes', 40)}B` result)",
        f"- **Real-Time Ops**: `{'enabled (rt.compute / rt.validate)' if contract['has_rt'] else 'standard wire & driver routing'}`",
        f"- **Observation Message**: `{msg_type}` (fields: {readings})",
        f"- **Build Target**: `{t.name}` (`kind={t.kind}`, `language={t.language}`, `tests={', '.join(t.tests) or 'int, aot'}`)",
        "",
        "### Domain Records (24-Byte LE Wire Codecs)",
        "",
        "| Record | Magic | Fields & Safety Bounds | Summary |",
        "| --- | --- | --- | --- |",
    ]
    for rec in d_recs:
        flist = "; ".join(f"`{f['snake']}` ({f['unit']}, `[{f['min']}..{f['max']}]`)" for f in rec["fields"])
        lines.append(f"| `{rec['name']}` | `{rec['magic']}` | {flist} | {rec['summary']} |")
    lines += [
        "",
        "### Subsystem Client Wrappers",
        "",
        "| Subsystem Client | Method | Record | Route Kind | Upstream API |",
        "| --- | --- | --- | --- | --- |",
    ]
    for sub in d_subs:
        lines.append(
            f"| `{sub['class_name']}` | `{sub['method_snake']}` | `{sub['record_name']}` | `{sub['route_kind']}` | `{sub['upstream_api']}` |"
        )
    lines += [
        "",
        "## 5-Phase Robotics Workflow",
        "",
        "1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.",
        f"2. **Phase 2 — Lifecycle / Mode Control** (`{d_subs[0]['class_name']}`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.",
        f"3. **Phase 3 — Primary Motion Control** (`{d_subs[1]['class_name']}`): Enforce physical safety limits and sequence monotonicity on `{d_subs[1]['record_name']}` frames.",
        f"4. **Phase 4 — End-Effector / Aux Control** (`{d_subs[2]['class_name']}`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `{d_subs[2]['record_name']}`.",
        f"5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\\1`** (`{d_subs[3]['class_name']}`): Exercise `{d_subs[3]['record_name']}`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`" + (" plus `rt_validate`/`rt_compute`" if contract["has_rt"] else "") + ", and split/reassemble a 48-byte 2-page `AGP\\1` batch.",
        f"6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.",
        "",
        "## Build and Test with Xmake",
        "",
        "Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `" + p + "/" + lang + "`, then run:",
        "",
        "```bash",
        "xmake f -y",
        "xmake build",
        "xmake test -j1",
        "```",
        "",
        "To target a specific Wasm ABI profile (for example Wasm32 or Memory64 WasmMTE):",
        "",
        "```bash",
        "xmake f -y -a wasm64_adm16 --wros_mte=y",
        "xmake build && xmake test -j1",
        "```",
        "",
        "## Build and Test with Python (`build.py`)",
        "",
        "Every example also ships an executable PEP 8 Python build driver delegating cleanly to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`:",
        "",
        "```bash",
        "python3 build.py info --json",
        "python3 build.py configure",
        "python3 build.py build",
        "python3 build.py test",
        "```",
        "",
        "See also [Python Build Guide](../../../document/en/python-build.md) and [Xmake Build Guide](../../../document/en/install-xmake.md).",
        "",
    ]
    return "\n".join(lines)


def _emit_c_and_cpp_ex(p: str, ident: str, record, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]
    upper = ident.upper()

    # C example
    c = [
        "/*",
        f" * Complete {p} C guest example exercising ObservationRecord, DriverEnvelope,",
        " * and live WasmMTE-safe RobotClient host imports.",
        " */",
        f"#include <uwrosv2/{ident}/robot.h>",
        "#include <string.h>",
        "",
        f"static const uint8_t sample_frame[{len(sample)}] = {{",
        hex_c_array(sample),
        "};",
    ]
    if big is not None:
        c += [
            f"static const uint8_t sample_be[{len(big)}] = {{",
            hex_c_array(big),
            "};",
        ]
    c += [
        f"static const uint8_t ws_guest[{max(1, len(ws['guest']))}] = {{",
        hex_c_array(ws["guest"] or b"\x00"),
        "};",
        f"static const uint8_t ws_wire[{max(1, len(ws['wire']))}] = {{",
        hex_c_array(ws["wire"] or b"\x00"),
        "};",
        f"static const uint8_t ws_bad[{max(1, len(ws['bad_wire']))}] = {{",
        hex_c_array(ws["bad_wire"] or b"\x00"),
        "};",
        "",
        "static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {",
        "    /* Step 2a: Decode observation frame into strongly-typed ObservationRecord. */",
        f"    uwrosv2_{ident}_observation_t expected = uwrosv2_{ident}_observation_sample();",
        f"    uwrosv2_{ident}_observation_t actual;",
        f"    if (!uwrosv2_{ident}_observation_decode(frame, n, &actual)) __builtin_trap();",
        f"    if (uwrosv2_{ident}_observation_decode(frame, n - 1u, &actual)) __builtin_trap();",
    ]
    for r in offsets:
        fname = safe_field_name("c", r["name"])
        c.append(f"    if (actual.{fname} != expected.{fname}) __builtin_trap();")
    c += [
        "}",
        "",
        "void _start(void) UWROSV2_OBS_NOEXCEPT {",
        "    /* Step 1 & 2: Verify canonical and big-endian CDR observation frames + encode round-trip. */",
        "    check_obs(sample_frame, sizeof sample_frame);",
    ]
    if big is not None:
        c.append("    check_obs(sample_be, sizeof sample_be);")
    c += [
        f"    uwrosv2_{ident}_observation_t sample = uwrosv2_{ident}_observation_sample();",
        "    uint8_t reencoded[sizeof sample_frame];",
        f"    if (uwrosv2_{ident}_observation_encode(&sample, reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();",
        "    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();",
        "",
        "    /* Step 3: Verify DriverEnvelope command encode and feedback decode round-trip. */",
        "    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};",
        "    uint8_t env[12];",
        f"    size_t elen = uwrosv2_{ident}_driver_encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);",
        "    if (elen != sizeof env) __builtin_trap();",
        "    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;",
        f"    if (!uwrosv2_{ident}_driver_decode_feedback(env, elen, &seq, &back, &blen)) __builtin_trap();",
        "    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();",
        f"    if (uwrosv2_{ident}_driver_decode_feedback(env, 7u, &seq, &back, &blen)) __builtin_trap();",
        "",
        "    /* Step 4: Verify live RobotClient version/profile, wire decode/encode round-trip, and bad wire rejection. */",
        f"    uwrosv2_{ident}_client_t client = uwrosv2_{ident}_client_init(0u, UINT64_C(0));",
        f"    if (uwrosv2_{ident}_client_version() != UWROSV2_{upper}_DEFAULT_VERSION) __builtin_trap();",
        f"    if (uwrosv2_{ident}_client_profile() != {'UWROSV2_' + upper + '_DEFAULT_PROFILE_ID' if has_prof else '0u'}) __builtin_trap();",
        f"    uint8_t gbuf[{len(ws['guest']) + 64}];",
        f"    uint8_t wbuf[{len(ws['wire']) + 64}];",
        "    uint64_t gw = 0u, ww = 0u;",
        f"    if (uwrosv2_{ident}_client_decode_wire(&client, UINT32_C({ws['type_id']}), 0, ws_wire, {len(ws['wire'])}, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();",
        f"    if (gw != {len(ws['guest'])}u || memcmp(gbuf, ws_guest, {len(ws['guest'])}) != 0) __builtin_trap();",
        f"    if (uwrosv2_{ident}_client_encode_wire(&client, UINT32_C({ws['type_id']}), 0, gbuf, (size_t)gw, wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();",
        f"    if (ww != {len(ws['wire'])}u || memcmp(wbuf, ws_wire, {len(ws['wire'])}) != 0) __builtin_trap();",
        f"    if (uwrosv2_{ident}_client_decode_wire(&client, UINT32_C({ws['type_id']}), 0, ws_bad, {len(ws['bad_wire'])}, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();",
    ]
    if has_rt:
        c += [
            f"    if (uwrosv2_{ident}_client_rt_validate(&client, UINT64_C({ws['type_id']}), ws_wire, {len(ws['wire'])}, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();",
            f"    (void)uwrosv2_{ident}_client_rt_compute(&client, UINT64_C({ws['type_id']}), ws_wire, {min(len(ws['wire']), 168)}, gbuf, sizeof gbuf, &gw);",
        ]
    c += [
        "",
        "    /* Phase 1: Verify domain kinematics, vendor enums, official API parity counts & routes. */",
        f"    if (UWROSV2_{upper}_DOMAIN_DOF != {pm['domain_dof']}u || UWROSV2_{upper}_DOMAIN_CONTROL_HZ != {pm['domain_control_hz']}u) __builtin_trap();",
        f"    if (UWROSV2_{upper}_{pm['domain_enums'][0]['name']} != INT32_C({pm['domain_enums'][0]['value']})) __builtin_trap();",
        f"    if (UWROSV2_{upper}_WIRE_TYPE_COUNT != {pm['wire_type_count']}u || UWROSV2_{upper}_OFFICIAL_RECORD_COUNT != {pm['official_record_count']}u || UWROSV2_{upper}_ROUTE_COUNT != {pm['route_count']}u) __builtin_trap();",
        f"    if (uwrosv2_{ident}_has_official_record(\"__wros_nonexistent__\") || uwrosv2_{ident}_has_route(\"/__wros_nonexistent__\")) __builtin_trap();",
        *([f"    if (!uwrosv2_{ident}_has_official_record({c_string_literal(pm['record_names'][0])})) __builtin_trap();"] if pm["record_names"] else []),
        *([f"    if (!uwrosv2_{ident}_has_route({c_string_literal(pm['route_endpoints'][0])})) __builtin_trap();"] if pm["route_endpoints"] else []),
        *([f"    if (!uwrosv2_{ident}_has_native_method({c_string_literal(pm['native_methods'][0])}) || uwrosv2_{ident}_has_native_method(\"__wros_nonexistent__\")) __builtin_trap();"] if pm["native_methods"] else []),
        *([f"    if (!uwrosv2_{ident}_has_native_group({c_string_literal(pm['native_groups'][0])})) __builtin_trap();"] if pm["native_groups"] else []),
    ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    for phase_no, sub in enumerate((s0, s1, s2, s3), start=2):
        rec = rmap[sub["record_name"]]
        rs = rec["snake"]
        ss = sub["snake"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        cmp_all = " || ".join(f"dec.{f['snake']} != cmd.{f['snake']}" for f in rec["fields"])
        c += [
            f"    /* Phase {min(phase_no, 5)}: Subsystem {sub['class_name']} ({sub['upstream_api']}) -> {rec['name']} */",
            "    {",
            f"        uwrosv2_{ident}_{ss}_t sub = uwrosv2_{ident}_{ss}_init(&client);",
            f"        uwrosv2_{ident}_{rs}_t cmd = uwrosv2_{ident}_{rs}_sample();",
            f"        uwrosv2_{ident}_{rs}_t bad = cmd; bad.{f0['snake']} = INT32_C({f0['invalid']});",
            f"        uwrosv2_{ident}_{rs}_t dec;",
            "        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;",
            f"        if (uwrosv2_{ident}_{rs}_validate(&bad) != 0 || uwrosv2_{ident}_{rs}_encode(&bad, w24, sizeof w24) != 0u) __builtin_trap();",
            f"        if (uwrosv2_{ident}_{ss}_{ms}(&sub, &bad, rb, sizeof rb, &rw) != 22u || sub.next_seq != UINT64_C(1)) __builtin_trap();",
            f"        if (uwrosv2_{ident}_{rs}_validate(&cmd) == 0 || uwrosv2_{ident}_{rs}_encode(&cmd, w24, sizeof w24) != 24u) __builtin_trap();",
            f"        if (!uwrosv2_{ident}_{rs}_decode(w24, sizeof w24, &dec) || ({cmp_all})) __builtin_trap();",
            f"        if (uwrosv2_{ident}_{rs}_decode(w24, 23u, &dec)) __builtin_trap();",
            "        w24[0] ^= 0xffu;",
            f"        if (uwrosv2_{ident}_{rs}_decode(w24, sizeof w24, &dec)) __builtin_trap();",
            f"        if (uwrosv2_{ident}_{ss}_{ms}(&sub, &cmd, rb, sizeof rb, &rw) == 0u || sub.next_seq != UINT64_C(2)) __builtin_trap();",
            "    }",
        ]
    c += [
        "    /* Phase 5b: Multi-page 48-byte AGP\\1 batch split, reassembly, and corruption rejection. */",
        "    {",
        "        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];",
        f"        uwrosv2_{ident}_{r1['snake']}_t b1 = uwrosv2_{ident}_{r1['snake']}_sample();",
        f"        uwrosv2_{ident}_{r3['snake']}_t b3 = uwrosv2_{ident}_{r3['snake']}_sample();",
        f"        if (uwrosv2_{ident}_{r1['snake']}_encode(&b1, batch48, 24u) != 24u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_{r3['snake']}_encode(&b3, batch48 + 24u, 24u) != 24u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();",
        f"        if (uwrosv2_{ident}_agp_encode_page(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_agp_encode_page(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_agp_encode_page(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();",
        f"        uwrosv2_{ident}_agp_page_t dp0, dp1;",
        f"        if (!uwrosv2_{ident}_agp_decode_page(ap0, sizeof ap0, &dp0) || !uwrosv2_{ident}_agp_decode_page(ap1, sizeof ap1, &dp1)) __builtin_trap();",
        "        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();",
        "        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);",
        f"        uwrosv2_{ident}_{r1['snake']}_t d1; uwrosv2_{ident}_{r3['snake']}_t d3;",
        f"        if (!uwrosv2_{ident}_{r1['snake']}_decode(reasm, 24u, &d1) || !uwrosv2_{ident}_{r3['snake']}_decode(reasm + 24u, 24u, &d3)) __builtin_trap();",
        f"        if (d1.{r1['fields'][0]['snake']} != b1.{r1['fields'][0]['snake']} || d3.{r3['fields'][0]['snake']} != b3.{r3['fields'][0]['snake']}) __builtin_trap();",
        f"        if (uwrosv2_{ident}_agp_decode_page(ap0, 23u, &dp0)) __builtin_trap();",
        "        ap0[0] = 0x42u;",
        f"        if (uwrosv2_{ident}_agp_decode_page(ap0, sizeof ap0, &dp0)) __builtin_trap();",
        "    }",
        "    /* Phase 6: MuJoCo 3.9.0 protocol, closed-loop PD, 288-byte submit codec & 40-byte result decode. */",
        "    {",
        "        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;",
        f"        if (UWROSV2_{upper}_MUJOCO_SUBMIT_BYTES != 288u || UWROSV2_{upper}_MUJOCO_RESULT_BYTES != 40u) __builtin_trap();",
        f"        if (!uwrosv2_{ident}_mujoco_admit_target_mrad(500) || uwrosv2_{ident}_mujoco_admit_target_mrad(2000)) __builtin_trap();",
        f"        if (uwrosv2_{ident}_mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();",
        f"        if (uwrosv2_{ident}_mujoco_compute_pd_milli(-500, 100, 200) != -1000) __builtin_trap();",
        f"        if (uwrosv2_{ident}_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();",
        "        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();",
        "        mj_r40[8] = 16u; mj_r40[16] = 7u;",
        f"        if (!uwrosv2_{ident}_mujoco_decode_driver_result(mj_r40, sizeof mj_r40, &mj_st, &mj_bl, &mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();",
        f"        if (uwrosv2_{ident}_mujoco_decode_driver_result(mj_r40, 23u, &mj_st, &mj_bl, &mj_sq)) __builtin_trap();",
        "    }",
    ]
    c += ["}", ""]
    out[f"src/examples/{p}/c/main.c"] = "\n".join(c)

    # C++ example
    cpp = [
        "/*",
        f" * Complete {p} C++ guest example exercising ObservationRecord, DriverEnvelope,",
        " * and live WasmMTE-safe RobotClient host imports.",
        " */",
        f"#include <uwrosv2/{ident}/robot.hpp>",
        "#include <string.h>",
        "",
        f"static const uint8_t sample_frame[{len(sample)}] = {{",
        hex_c_array(sample),
        "};",
    ]
    if big is not None:
        cpp += [
            f"static const uint8_t sample_be[{len(big)}] = {{",
            hex_c_array(big),
            "};",
        ]
    cpp += [
        f"static const uint8_t ws_guest[{max(1, len(ws['guest']))}] = {{",
        hex_c_array(ws["guest"] or b"\x00"),
        "};",
        f"static const uint8_t ws_wire[{max(1, len(ws['wire']))}] = {{",
        hex_c_array(ws["wire"] or b"\x00"),
        "};",
        f"static const uint8_t ws_bad[{max(1, len(ws['bad_wire']))}] = {{",
        hex_c_array(ws["bad_wire"] or b"\x00"),
        "};",
        "",
        f"using uwrosv2::{ident}::ObservationRecord;",
        f"using uwrosv2::{ident}::DriverEnvelope;",
        f"using uwrosv2::{ident}::RobotClient;",
        "",
        "static void check_obs(const uint8_t *frame, size_t n) UWROSV2_OBS_NOEXCEPT {",
        "    ObservationRecord expected = ObservationRecord::sample();",
        "    ObservationRecord actual;",
        "    if (!ObservationRecord::decode(frame, n, actual)) __builtin_trap();",
        "    if (ObservationRecord::decode(frame, n - 1u, actual)) __builtin_trap();",
    ]
    for r in offsets:
        fname = safe_field_name("c", r["name"])
        cpp.append(f"    if (actual.raw.{fname} != expected.raw.{fname}) __builtin_trap();")
    cpp += [
        "}",
        "",
        'extern "C" void _start(void) UWROSV2_OBS_NOEXCEPT {',
        "    check_obs(sample_frame, sizeof sample_frame);",
    ]
    if big is not None:
        cpp.append("    check_obs(sample_be, sizeof sample_be);")
    cpp += [
        "    ObservationRecord sample = ObservationRecord::sample();",
        "    uint8_t reencoded[sizeof sample_frame];",
        "    if (sample.encode(reencoded, sizeof reencoded) != sizeof sample_frame) __builtin_trap();",
        "    if (memcmp(reencoded, sample_frame, sizeof sample_frame) != 0) __builtin_trap();",
        "",
        "    const uint8_t cmd_payload[4] = {0x11u, 0x22u, 0x33u, 0x44u};",
        "    uint8_t env[12];",
        "    size_t elen = DriverEnvelope::encode_command(UINT64_C(42), cmd_payload, sizeof cmd_payload, env, sizeof env);",
        "    if (elen != sizeof env) __builtin_trap();",
        "    uint64_t seq = 0u; const uint8_t *back = NULL; size_t blen = 0u;",
        "    if (!DriverEnvelope::decode_feedback(env, elen, seq, &back, &blen)) __builtin_trap();",
        "    if (seq != UINT64_C(42) || blen != sizeof cmd_payload || memcmp(back, cmd_payload, sizeof cmd_payload) != 0) __builtin_trap();",
        "    if (DriverEnvelope::decode_feedback(env, 7u, seq, &back, &blen)) __builtin_trap();",
        "",
        "    RobotClient client;",
        f"    if (client.version() != uwrosv2::{ident}::DEFAULT_VERSION) __builtin_trap();",
        f"    if (client.profile() != {'uwrosv2::' + ident + '::DEFAULT_PROFILE_ID' if has_prof else '0u'}) __builtin_trap();",
        f"    uint8_t gbuf[{len(ws['guest']) + 64}];",
        f"    uint8_t wbuf[{len(ws['wire']) + 64}];",
        "    uint64_t gw = 0u, ww = 0u;",
        f"    if (client.decode_wire(UINT32_C({ws['type_id']}), false, ws_wire, {len(ws['wire'])}, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();",
        f"    if (gw != {len(ws['guest'])}u || memcmp(gbuf, ws_guest, {len(ws['guest'])}) != 0) __builtin_trap();",
        f"    if (client.encode_wire(UINT32_C({ws['type_id']}), false, gbuf, static_cast<size_t>(gw), wbuf, sizeof wbuf, &ww) != 0u) __builtin_trap();",
        f"    if (ww != {len(ws['wire'])}u || memcmp(wbuf, ws_wire, {len(ws['wire'])}) != 0) __builtin_trap();",
        f"    if (client.decode_wire(UINT32_C({ws['type_id']}), false, ws_bad, {len(ws['bad_wire'])}, gbuf, sizeof gbuf, &gw) == 0u) __builtin_trap();",
    ]
    if has_rt:
        cpp += [
            f"    if (client.rt_validate(UINT64_C({ws['type_id']}), ws_wire, {len(ws['wire'])}, gbuf, sizeof gbuf, &gw) != 0u) __builtin_trap();",
            f"    (void)client.rt_compute(UINT64_C({ws['type_id']}), ws_wire, {min(len(ws['wire']), 168)}, gbuf, sizeof gbuf, &gw);",
        ]
    cpp += [
        f"    if (uwrosv2::{ident}::DOMAIN_DOF != {pm['domain_dof']}u || uwrosv2::{ident}::DOMAIN_CONTROL_HZ != {pm['domain_control_hz']}u) __builtin_trap();",
        f"    if (uwrosv2::{ident}::{pm['domain_enums'][0]['name']} != INT32_C({pm['domain_enums'][0]['value']})) __builtin_trap();",
        f"    if (uwrosv2::{ident}::WIRE_TYPE_COUNT != {pm['wire_type_count']}u || uwrosv2::{ident}::OFFICIAL_RECORD_COUNT != {pm['official_record_count']}u || uwrosv2::{ident}::ROUTE_COUNT != {pm['route_count']}u) __builtin_trap();",
        f"    if (uwrosv2::{ident}::has_official_record(\"__wros_nonexistent__\") || uwrosv2::{ident}::has_route(\"/__wros_nonexistent__\")) __builtin_trap();",
        *([f"    if (!uwrosv2::{ident}::has_official_record({c_string_literal(pm['record_names'][0])})) __builtin_trap();"] if pm["record_names"] else []),
        *([f"    if (!uwrosv2::{ident}::has_route({c_string_literal(pm['route_endpoints'][0])})) __builtin_trap();"] if pm["route_endpoints"] else []),
        *([f"    if (!uwrosv2::{ident}::has_native_method({c_string_literal(pm['native_methods'][0])}) || uwrosv2::{ident}::has_native_method(\"__wros_nonexistent__\")) __builtin_trap();"] if pm["native_methods"] else []),
        *([f"    if (!uwrosv2::{ident}::has_native_group({c_string_literal(pm['native_groups'][0])})) __builtin_trap();"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        cmp_all = " || ".join(f"dec.{f['snake']} != cmd.{f['snake']}" for f in rec["fields"])
        cpp += [
            "    {",
            f"        uwrosv2::{ident}::{sp} sub(client);",
            f"        uwrosv2::{ident}::{rp} cmd = uwrosv2::{ident}::{rp}::sample();",
            f"        uwrosv2::{ident}::{rp} bad = cmd; bad.{f0['snake']} = INT32_C({f0['invalid']});",
            f"        uwrosv2::{ident}::{rp} dec;",
            "        uint8_t w24[24]; uint8_t rb[32] = {0}; uint64_t rw = 0u;",
            "        if (bad.validate() || bad.encode(w24, sizeof w24) != 0u) __builtin_trap();",
            f"        if (sub.{ms}(bad, rb, sizeof rb, &rw) != 22u || sub.next_sequence() != UINT64_C(1)) __builtin_trap();",
            "        if (!cmd.validate() || cmd.encode(w24, sizeof w24) != 24u) __builtin_trap();",
            f"        if (!uwrosv2::{ident}::{rp}::decode(w24, sizeof w24, dec) || ({cmp_all})) __builtin_trap();",
            f"        if (uwrosv2::{ident}::{rp}::decode(w24, 23u, dec)) __builtin_trap();",
            "        w24[0] ^= 0xffu;",
            f"        if (uwrosv2::{ident}::{rp}::decode(w24, sizeof w24, dec)) __builtin_trap();",
            f"        if (sub.{ms}(cmd, rb, sizeof rb, &rw) == 0u || sub.next_sequence() != UINT64_C(2)) __builtin_trap();",
            "    }",
        ]
    cpp += [
        "    {",
        "        uint8_t batch48[48]; uint8_t ap0[48]; uint8_t ap1[48]; uint8_t reasm[48];",
        f"        uwrosv2::{ident}::{r1['name']} b1 = uwrosv2::{ident}::{r1['name']}::sample();",
        f"        uwrosv2::{ident}::{r3['name']} b3 = uwrosv2::{ident}::{r3['name']}::sample();",
        "        if (b1.encode(batch48, 24u) != 24u || b3.encode(batch48 + 24u, 24u) != 24u) __builtin_trap();",
        f"        if (uwrosv2::{ident}::agp_page_count(UINT64_C(48), 24u) != UINT64_C(2)) __builtin_trap();",
        f"        if (uwrosv2::{ident}::AgpPage::encode(1u, UINT64_C(48), 0u, batch48, 24u, ap0, sizeof ap0) != 48u) __builtin_trap();",
        f"        if (uwrosv2::{ident}::AgpPage::encode(1u, UINT64_C(48), 24u, batch48 + 24u, 24u, ap1, sizeof ap1) != 48u) __builtin_trap();",
        f"        if (uwrosv2::{ident}::AgpPage::encode(1u, UINT64_C(48), 25u, batch48, 24u, ap0, sizeof ap0) != 0u) __builtin_trap();",
        f"        uwrosv2::{ident}::AgpPage dp0, dp1;",
        f"        if (!uwrosv2::{ident}::AgpPage::decode(ap0, sizeof ap0, dp0) || !uwrosv2::{ident}::AgpPage::decode(ap1, sizeof ap1, dp1)) __builtin_trap();",
        "        if (dp0.flags != 1u || dp0.total_len != UINT64_C(48) || dp0.page_len != 24u || dp1.page_offset != 24u || dp1.page_len != 24u) __builtin_trap();",
        "        memcpy(reasm, dp0.payload, 24u); memcpy(reasm + 24u, dp1.payload, 24u);",
        f"        uwrosv2::{ident}::{r1['name']} d1; uwrosv2::{ident}::{r3['name']} d3;",
        f"        if (!uwrosv2::{ident}::{r1['name']}::decode(reasm, 24u, d1) || !uwrosv2::{ident}::{r3['name']}::decode(reasm + 24u, 24u, d3)) __builtin_trap();",
        f"        if (d1.{r1['fields'][0]['snake']} != b1.{r1['fields'][0]['snake']} || d3.{r3['fields'][0]['snake']} != b3.{r3['fields'][0]['snake']}) __builtin_trap();",
        f"        if (uwrosv2::{ident}::AgpPage::decode(ap0, 23u, dp0)) __builtin_trap();",
        "        ap0[0] = 0x42u;",
        f"        if (uwrosv2::{ident}::AgpPage::decode(ap0, sizeof ap0, dp0)) __builtin_trap();",
        "    }",
        "    {",
        "        uint8_t mj_buf[288]; uint8_t mj_r40[40] = {0}; uint64_t mj_st = 1u, mj_bl = 0u, mj_sq = 0u;",
        f"        if (uwrosv2::{ident}::MUJOCO_SUBMIT_BYTES != 288u || uwrosv2::{ident}::MUJOCO_RESULT_BYTES != 40u) __builtin_trap();",
        f"        if (!uwrosv2::{ident}::mujoco_admit_target_mrad(500) || uwrosv2::{ident}::mujoco_admit_target_mrad(2000)) __builtin_trap();",
        f"        if (uwrosv2::{ident}::mujoco_compute_pd_milli(500, 100, 200) != 780) __builtin_trap();",
        f"        if (uwrosv2::{ident}::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 2000, mj_buf, sizeof mj_buf) != 0u) __builtin_trap();",
        f"        if (uwrosv2::{ident}::mujoco_encode_driver_submit(UINT64_C(7), UINT64_C(1000000), 500, mj_buf, sizeof mj_buf) != 288u) __builtin_trap();",
        "        if (mj_buf[262] != 0xe0u || mj_buf[263] != 0x3fu) __builtin_trap();",
        "        mj_r40[8] = 16u; mj_r40[16] = 7u;",
        f"        if (!uwrosv2::{ident}::mujoco_decode_driver_result(mj_r40, sizeof mj_r40, mj_st, mj_bl, mj_sq) || mj_st != 0u || mj_bl != 16u || mj_sq != 7u) __builtin_trap();",
        f"        if (uwrosv2::{ident}::mujoco_decode_driver_result(mj_r40, 23u, mj_st, mj_bl, mj_sq)) __builtin_trap();",
        "    }",
    ]
    cpp += ["}", ""]
    out[f"src/examples/{p}/cpp/main.cpp"] = "\n".join(cpp)


def _emit_objc_and_objcpp_ex(p: str, ident: str, contract: dict, out: dict[str, str]) -> None:
    p_ident = "".join(part.capitalize() for part in ident.split("_") if part)
    cls = "UWRRobot" + pascal_case(ident)
    mj_cls = "UWRMujoco" + p_ident
    mj_pp_cls = "UWRMujoco" + p_ident + "Cpp"
    sample = sample_observation_bytes(contract)
    pm = parity_context(contract)
    m = [
        f"// Complete {p} Objective-C example testing ObservationRecord, DriverEnvelope, and RobotClient.",
        f"#include <uwrosv2/{ident}/Robot.h>",
        "",
        "void _start(void) {",
        "    // Step 1: Allocate runtime-managed observation instance.",
        f"    UWRObs{pascal_case(ident)} *obsObj = [UWRObs{pascal_case(ident)} create];",
        f"    if (!obsObj || [UWRObs{pascal_case(ident)} sampleSize] != {len(sample)}u) __builtin_trap();",
        "    // Step 2: Check host extension version and active profile.",
        f"    if ([{cls} hostVersion] != [{cls} defaultVersion]) __builtin_trap();",
        f"    if ([{cls} hostProfile] != {'[' + cls + ' defaultProfileId]' if contract['has_profile'] else '0u'}) __builtin_trap();",
        "    // Step 3: Verify observation decode/encode round-trip, DriverEnvelope, wire transcoding, parity & AGP\\1.",
        f"    if ([{cls} verifyObservationRoundTrip] != 1) __builtin_trap();",
        f"    if ([{cls} verifyDriverEnvelope] != 1) __builtin_trap();",
        f"    if ([{cls} verifyWireRoundTrip] != 1) __builtin_trap();",
        f"    if ([{cls} wireTypeCount] != {pm['wire_type_count']}u || [{cls} officialRecordCount] != {pm['official_record_count']}u || [{cls} routeCount] != {pm['route_count']}u) __builtin_trap();",
        *([f"    if ([{cls} hasOfficialRecord:{c_string_literal(pm['record_names'][0])}] != 1) __builtin_trap();"] if pm["record_names"] else []),
        f"    if ([{cls} hasOfficialRecord:\"__wros_nonexistent__\"] != 0) __builtin_trap();",
        *([f"    if ([{mj_cls} hasNativeMethod:{c_string_literal(pm['native_methods'][0])}] != 1 || [{mj_cls} hasNativeMethod:\"__wros_nonexistent__\"] != 0) __builtin_trap();"] if pm["native_methods"] else []),
        f"    if ([{cls} verifyAgpPaging] != 1) __builtin_trap();",
        f"    if ([{mj_cls} verifyProtocol] != 1 || [{mj_cls} submitBytes] != 288u) __builtin_trap();",
        *[f"    if ([UWR{sub['class_name']} validateSample] != 1 || [UWR{sub['class_name']} {sub['method_camel']}Default:UINT64_C(0)] == 0u) __builtin_trap();" for sub in pm["domain_subsystems"]],
        "    [obsObj dispose];",
        "}",
        "",
    ]
    out[f"src/examples/{p}/objc/main.m"] = "\n".join(m)

    mm = [
        f"// Complete {p} Objective-C++ example testing ObservationRecord, DriverEnvelope, and RobotClient.",
        f"#include <uwrosv2/{ident}/Robot.hh>",
        "",
        'extern "C" void _start(void) {',
        f"    UWRObs{pascal_case(ident)}Cpp *obsObj = [UWRObs{pascal_case(ident)}Cpp create];",
        f"    if (!obsObj || [UWRObs{pascal_case(ident)}Cpp ready] != 1u) __builtin_trap();",
        f"    if ([{cls}Cpp hostVersion] != [{cls}Cpp defaultVersion]) __builtin_trap();",
        f"    if ([{cls}Cpp hostProfile] != {'[' + cls + 'Cpp defaultProfileId]' if contract['has_profile'] else '0u'}) __builtin_trap();",
        f"    if ([{cls}Cpp wireTypeCount] != {pm['wire_type_count']}u || [{cls}Cpp officialRecordCount] != {pm['official_record_count']}u || [{cls}Cpp routeCount] != {pm['route_count']}u) __builtin_trap();",
        f"    if ([{cls}Cpp hasOfficialRecord:\"__wros_nonexistent__\"] != 0) __builtin_trap();",
        *([f"    if ([{mj_pp_cls} hasNativeMethod:{c_string_literal(pm['native_methods'][0])}] != 1 || [{mj_pp_cls} hasNativeMethod:\"__wros_nonexistent__\"] != 0) __builtin_trap();"] if pm["native_methods"] else []),
        f"    if ([{cls}Cpp verifyAgpPaging] != 1) __builtin_trap();",
        f"    if ([{cls}Cpp verifyAll] != 1 || [{mj_pp_cls} verifyProtocol] != 1 || [{mj_pp_cls} submitBytes] != 288u) __builtin_trap();",
        *[f"    if ([UWR{sub['class_name']}Cpp validateRoundTrip] != 1 || [UWR{sub['class_name']}Cpp {sub['method_camel']}Default:UINT64_C(0)] == 0u) __builtin_trap();" for sub in pm["domain_subsystems"]],
        "    [obsObj dispose];",
        "}",
        "",
    ]
    out[f"src/examples/{p}/objcpp/main.mm"] = "\n".join(mm)


def _emit_rust_ex(p: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    rs = [
        f"//! Complete {p} no_std Rust guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "#![no_std]",
        "",
        '#[cfg(target_arch = "wasm32")]',
        "use core::arch::wasm32::unreachable;",
        '#[cfg(target_arch = "wasm64")]',
        "use wros_runtime::abort as unreachable;",
        "use core::{hint::black_box, panic::PanicInfo};",
        "use wros_observation::*;",
        "",
        "#[panic_handler]",
        "fn panic(_: &PanicInfo) -> ! { unreachable() }",
        "",
        f"const WS_GUEST: &[u8] = &[{', '.join(f'0x{b:02x}' for b in ws['guest'])}];",
        f"const WS_WIRE: &[u8] = &[{', '.join(f'0x{b:02x}' for b in ws['wire'])}];",
        f"const WS_BAD: &[u8] = &[{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}];",
    ]
    if big is not None:
        rs.append(f"const SAMPLE_BE: &[u8] = &[{', '.join(f'0x{b:02x}' for b in big)}];")
    rs += [
        "",
        "fn check_obs(frame: &[u8]) {",
        "    let expected = ObservationRecord::sample();",
        "    let actual = ObservationRecord::decode(frame).unwrap_or_else(|| unreachable());",
        "    if actual != expected { unreachable(); }",
        "    if ObservationRecord::decode(&frame[..frame.len() - 1]).is_some() { unreachable(); }",
        "}",
        "",
        "#[no_mangle]",
        'pub extern "C" fn _start() {',
        "    // Step 1 & 2: Decode canonical and big-endian CDR frames and verify encode round-trip.",
        "    check_obs(black_box(&SAMPLE_FRAME));",
    ]
    if big is not None:
        rs.append("    check_obs(black_box(SAMPLE_BE));")
    rs += [
        "    let sample = ObservationRecord::sample();",
        f"    let mut reenc = [0u8; {len(sample)}];",
        "    if sample.encode(&mut reenc) != Some(SAMPLE_FRAME.len()) || reenc != SAMPLE_FRAME { unreachable(); }",
        "",
        "    // Step 3: Verify DriverEnvelope encode/decode and short-frame rejection.",
        "    let cmd = [0x11u8, 0x22u8, 0x33u8, 0x44u8];",
        "    let mut env = [0u8; 12];",
        "    let elen = DriverEnvelope::encode_command(42, &cmd, &mut env).unwrap_or_else(|| unreachable());",
        "    let (seq, back) = DriverEnvelope::decode_feedback(&env[..elen]).unwrap_or_else(|| unreachable());",
        "    if seq != 42 || back != cmd { unreachable(); }",
        "    if DriverEnvelope::decode_feedback(&env[..7]).is_some() { unreachable(); }",
        "",
        "    // Step 4: Live RobotClient host version, profile, wire transcoding, and error paths.",
        "    let client = RobotClient::new(0, 0);",
        "    if client.version() != DEFAULT_VERSION { unreachable(); }",
        f"    if client.profile() != {'DEFAULT_PROFILE_ID' if has_prof else '0'} {{ unreachable(); }}",
        f"    let mut gbuf = [0u8; {len(ws['guest']) + 64}];",
        f"    let mut wbuf = [0u8; {len(ws['wire']) + 64}];",
        f"    let gw = client.decode_wire({ws['type_id']}, false, WS_WIRE, &mut gbuf).unwrap_or_else(|_| unreachable());",
        "    if gw != WS_GUEST.len() || &gbuf[..gw] != WS_GUEST { unreachable(); }",
        f"    let ww = client.encode_wire({ws['type_id']}, false, &gbuf[..gw], &mut wbuf).unwrap_or_else(|_| unreachable());",
        "    if ww != WS_WIRE.len() || &wbuf[..ww] != WS_WIRE { unreachable(); }",
        f"    if client.decode_wire({ws['type_id']}, false, WS_BAD, &mut gbuf).is_ok() {{ unreachable(); }}",
    ]
    if has_rt:
        rs += [
            f"    if client.rt_validate({ws['type_id']} as u64, WS_WIRE, &mut gbuf).is_err() {{ unreachable(); }}",
            f"    let _ = client.rt_compute({ws['type_id']} as u64, &WS_WIRE[..WS_WIRE.len().min(168)], &mut gbuf);",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    rs += [
        "    // Phase 1-5: Domain kinematics, 4 subsystem clients, and 48-byte 2-page AGP\\1 batch.",
        f"    if DOMAIN_DOF != {pm['domain_dof']} || DOMAIN_CONTROL_HZ != {pm['domain_control_hz']} || {pm['domain_enums'][0]['name']} != {pm['domain_enums'][0]['value']} {{ unreachable(); }}",
        f"    if WIRE_TYPE_COUNT != {pm['wire_type_count']} || OFFICIAL_RECORD_COUNT != {pm['official_record_count']} || ROUTE_COUNT != {pm['route_count']} {{ unreachable(); }}",
        '    if has_official_record("__wros_nonexistent__") || has_route("/__wros_nonexistent__") { unreachable(); }',
        *([f"    if !has_official_record({c_string_literal(pm['record_names'][0])}) {{ unreachable(); }}"] if pm["record_names"] else []),
        *([f"    if !has_route({c_string_literal(pm['route_endpoints'][0])}) {{ unreachable(); }}"] if pm["route_endpoints"] else []),
        *([f"    if !has_native_method({c_string_literal(pm['native_methods'][0])}) || has_native_method(\"__wros_nonexistent__\") {{ unreachable(); }}"] if pm["native_methods"] else []),
        *([f"    if !has_native_group({c_string_literal(pm['native_groups'][0])}) {{ unreachable(); }}"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        rs += [
            "    {",
            f"        let mut sub = {sp}::new(client);",
            f"        let cmd = {rp}::sample();",
            f"        let bad = {rp}::invalid_sample();",
            "        let mut w24 = [0u8; 24];",
            "        let mut rb = [0u8; 32];",
            "        if bad.validate() || bad.encode(&mut w24).is_some() { unreachable(); }",
            f"        if sub.{ms}(&bad, &mut rb) != Err(22) || sub.next_seq != 1 {{ unreachable(); }}",
            "        if !cmd.validate() || cmd.encode(&mut w24) != Some(24) { unreachable(); }",
            f"        if {rp}::decode(&w24) != Some(cmd) || {rp}::decode(&w24[..23]).is_some() {{ unreachable(); }}",
            "        w24[0] ^= 0xff;",
            f"        if {rp}::decode(&w24).is_some() {{ unreachable(); }}",
            f"        if sub.{ms}(&cmd, &mut rb).is_ok() || sub.next_seq != 2 {{ unreachable(); }}",
            "    }",
        ]
    rs += [
        "    let mut batch48 = [0u8; 48];",
        f"    let b1 = {r1['name']}::sample(); let b3 = {r3['name']}::sample();",
        "    if b1.encode(&mut batch48[..24]) != Some(24) || b3.encode(&mut batch48[24..]) != Some(24) { unreachable(); }",
        "    if agp_page_count(48, 24) != 2 { unreachable(); }",
        "    let mut ap0 = [0u8; 48]; let mut ap1 = [0u8; 48];",
        "    if AgpPage::encode(1, 48, 0, &batch48[..24], &mut ap0) != Some(48) { unreachable(); }",
        "    if AgpPage::encode(1, 48, 24, &batch48[24..], &mut ap1) != Some(48) { unreachable(); }",
        "    if AgpPage::encode(1, 48, 25, &batch48[..24], &mut ap0).is_some() { unreachable(); }",
        "    let dp0 = AgpPage::decode(&ap0).unwrap_or_else(|| unreachable());",
        "    let dp1 = AgpPage::decode(&ap1).unwrap_or_else(|| unreachable());",
        "    if dp0.flags != 1 || dp0.total_len != 48 || dp0.payload.len() != 24 || dp1.page_offset != 24 { unreachable(); }",
        "    let mut reasm = [0u8; 48];",
        "    reasm[..24].copy_from_slice(dp0.payload); reasm[24..].copy_from_slice(dp1.payload);",
        f"    if {r1['name']}::decode(&reasm[..24]) != Some(b1) || {r3['name']}::decode(&reasm[24..]) != Some(b3) {{ unreachable(); }}",
        "    if AgpPage::decode(&ap0[..23]).is_some() { unreachable(); }",
        "    ap0[0] = 0x42;",
        "    if AgpPage::decode(&ap0).is_some() { unreachable(); }",
        "    if MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujoco_admit_target_mrad(500) || mujoco_admit_target_mrad(2000) { unreachable(); }",
        "    if mujoco_compute_pd_milli(500, 100, 200) != 780 || mujoco_compute_pd_milli(-500, 100, 200) != -1000 { unreachable(); }",
        "    let mut mj_buf = [0u8; 288];",
        "    if mujoco_encode_driver_submit(7, 1_000_000, 2000, &mut mj_buf).is_some() { unreachable(); }",
        "    if mujoco_encode_driver_submit(7, 1_000_000, 500, &mut mj_buf) != Some(288) || mj_buf[262] != 0xe0 || mj_buf[263] != 0x3f { unreachable(); }",
        "    let mut mj_r40 = [0u8; 40]; mj_r40[8] = 16; mj_r40[16] = 7;",
        "    match mujoco_decode_driver_result(&mj_r40) {",
        "        Some(res) => if res.remote_status != 0 || res.body_len != 16 || res.echoed_seq != 7 { unreachable(); },",
        "        None => unreachable(),",
        "    }",
        "    if mujoco_decode_driver_result(&mj_r40[..23]).is_some() { unreachable(); }",
    ]
    rs += ["}", ""]
    out[f"src/examples/{p}/rust/main.rs"] = "\n".join(rs)


def _emit_zig_ex(p: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    z = [
        f"// Complete {p} Zig guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        'const std = @import("std");',
        f'const plat = @import("{p}");',
        "const robot = plat.robot;",
        "",
        f"const ws_guest = [_]u8{{ {', '.join(f'0x{b:02x}' for b in ws['guest'])} }};",
        f"const ws_wire = [_]u8{{ {', '.join(f'0x{b:02x}' for b in ws['wire'])} }};",
        f"const ws_bad = [_]u8{{ {', '.join(f'0x{b:02x}' for b in ws['bad_wire'])} }};",
    ]
    if big is not None:
        z.append(f"const sample_be = [_]u8{{ {', '.join(f'0x{b:02x}' for b in big)} }};")
    z += [
        "",
        "fn checkObs(frame: []const u8) void {",
        "    const expected = robot.ObservationRecord.sample();",
        "    const actual = robot.ObservationRecord.decode(frame) orelse @trap();",
        "    if (robot.ObservationRecord.decode(frame[0 .. frame.len - 1]) != null) @trap();",
    ]
    for r in offsets:
        fname = safe_field_name("zig", r["name"])
        z.append(f"    if (actual.{fname} != expected.{fname}) @trap();")
    z += [
        "}",
        "",
        "pub fn main() void {",
        "    // Step 1 & 2: ObservationRecord decode/encode verification.",
        "    checkObs(&robot.sample_frame);",
    ]
    if big is not None:
        z.append("    checkObs(&sample_be);")
    z += [
        "    const sample = robot.ObservationRecord.sample();",
        f"    var reenc: [{len(sample)}]u8 = undefined;",
        "    const n = sample.encode(&reenc) orelse @trap();",
        "    if (n != robot.sample_frame.len or !std.mem.eql(u8, reenc[0..n], &robot.sample_frame)) @trap();",
        "",
        "    // Step 3: DriverEnvelope command encode and feedback decode verification.",
        "    const payload = [_]u8{ 0x11, 0x22, 0x33, 0x44 };",
        "    var env: [12]u8 = undefined;",
        "    const elen = robot.DriverEnvelope.encodeCommand(42, &payload, &env) orelse @trap();",
        "    const fb = robot.DriverEnvelope.decodeFeedback(env[0..elen]) orelse @trap();",
        "    if (fb.seq != 42 or !std.mem.eql(u8, fb.payload, &payload)) @trap();",
        "    if (robot.DriverEnvelope.decodeFeedback(env[0..7]) != null) @trap();",
        "",
        "    // Step 4: Live RobotClient host version, profile, wire transcoding, and error checks.",
        "    const client = robot.RobotClient.init(0, 0);",
        "    if (client.version() != robot.default_version) @trap();",
        f"    if (client.profile() != {'robot.default_profile_id' if has_prof else '0'}) @trap();",
        f"    var gbuf: [{len(ws['guest']) + 64}]u8 = undefined;",
        f"    var wbuf: [{len(ws['wire']) + 64}]u8 = undefined;",
        f"    const gw = client.decodeWire({ws['type_id']}, false, &ws_wire, &gbuf) catch @trap();",
        "    if (gw != ws_guest.len or !std.mem.eql(u8, gbuf[0..gw], &ws_guest)) @trap();",
        f"    const ww = client.encodeWire({ws['type_id']}, false, gbuf[0..gw], &wbuf) catch @trap();",
        "    if (ww != ws_wire.len or !std.mem.eql(u8, wbuf[0..ww], &ws_wire)) @trap();",
        f"    if (client.decodeWire({ws['type_id']}, false, &ws_bad, &gbuf)) |_| @trap() else |_| {{}}",
    ]
    if has_rt:
        z += [
            f"    _ = client.rtValidate({ws['type_id']}, &ws_wire, &gbuf) catch @trap();",
            f"    _ = client.rtCompute({ws['type_id']}, ws_wire[0..@min(ws_wire.len, 168)], &gbuf) catch {{}};",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    z += [
        f"    if (robot.domain_dof != {pm['domain_dof']} or robot.domain_control_hz != {pm['domain_control_hz']} or robot.domain_enums.{pm['domain_enums'][0]['name']} != {pm['domain_enums'][0]['value']}) @trap();",
        f"    if (robot.wire_type_count != {pm['wire_type_count']} or robot.official_record_count != {pm['official_record_count']} or robot.route_count != {pm['route_count']}) @trap();",
        '    if (robot.hasOfficialRecord("__wros_nonexistent__") or robot.hasRoute("/__wros_nonexistent__")) @trap();',
        *([f"    if (!robot.hasOfficialRecord({c_string_literal(pm['record_names'][0])})) @trap();"] if pm["record_names"] else []),
        *([f"    if (!robot.hasRoute({c_string_literal(pm['route_endpoints'][0])})) @trap();"] if pm["route_endpoints"] else []),
        *([f"    if (!robot.hasNativeMethod({c_string_literal(pm['native_methods'][0])}) or robot.hasNativeMethod(\"__wros_nonexistent__\")) @trap();"] if pm["native_methods"] else []),
        *([f"    if (!robot.hasNativeGroup({c_string_literal(pm['native_groups'][0])})) @trap();"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        z += [
            "    {",
            f"        var sub = robot.{sp}.init(client);",
            f"        const cmd = robot.{rp}.sample();",
            f"        const bad = robot.{rp}.invalidSample();",
            "        var w24: [24]u8 = undefined;",
            "        var rb: [32]u8 = [_]u8{0} ** 32;",
            "        if (bad.validate() or bad.encode(&w24) != null) @trap();",
            f"        if (sub.{mc}(bad, &rb)) |_| @trap() else |err| {{ if (err != error.InvalidInput or sub.next_seq != 1) @trap(); }}",
            "        if (!cmd.validate() or (cmd.encode(&w24) orelse 0) != 24) @trap();",
            f"        const drec = robot.{rp}.decode(&w24) orelse @trap();",
            f"        if (drec.{f0['snake']} != cmd.{f0['snake']}) @trap();",
            f"        if (robot.{rp}.decode(w24[0..23]) != null) @trap();",
            "        w24[0] ^= 0xff;",
            f"        if (robot.{rp}.decode(&w24) != null) @trap();",
            f"        if (sub.{mc}(cmd, &rb)) |_| @trap() else |_| {{}}",
            "        if (sub.next_seq != 2) @trap();",
            "    }",
        ]
    z += [
        "    var batch48: [48]u8 = undefined;",
        f"    const b1 = robot.{r1['name']}.sample(); const b3 = robot.{r3['name']}.sample();",
        "    if ((b1.encode(batch48[0..24]) orelse 0) != 24 or (b3.encode(batch48[24..48]) orelse 0) != 24) @trap();",
        "    if (robot.agpPageCount(48, 24) != 2) @trap();",
        "    var ap0: [48]u8 = undefined; var ap1: [48]u8 = undefined;",
        "    if ((robot.AgpPage.encode(1, 48, 0, batch48[0..24], &ap0) orelse 0) != 48) @trap();",
        "    if ((robot.AgpPage.encode(1, 48, 24, batch48[24..48], &ap1) orelse 0) != 48) @trap();",
        "    if (robot.AgpPage.encode(1, 48, 25, batch48[0..24], &ap0) != null) @trap();",
        "    const dp0 = robot.AgpPage.decode(&ap0) orelse @trap();",
        "    const dp1 = robot.AgpPage.decode(&ap1) orelse @trap();",
        "    if (dp0.flags != 1 or dp0.total_len != 48 or dp0.payload.len != 24 or dp1.page_offset != 24) @trap();",
        "    var reasm: [48]u8 = undefined;",
        "    @memcpy(reasm[0..24], dp0.payload);",
        "    @memcpy(reasm[24..48], dp1.payload);",
        f"    const r1dec = robot.{r1['name']}.decode(reasm[0..24]) orelse @trap();",
        f"    const r3dec = robot.{r3['name']}.decode(reasm[24..48]) orelse @trap();",
        f"    if (r1dec.{r1['fields'][0]['snake']} != b1.{r1['fields'][0]['snake']} or r3dec.{r3['fields'][0]['snake']} != b3.{r3['fields'][0]['snake']}) @trap();",
        "    if (robot.AgpPage.decode(ap0[0..23]) != null) @trap();",
        "    ap0[0] = 0x42;",
        "    if (robot.AgpPage.decode(&ap0) != null) @trap();",
        "    if (robot.mujoco_submit_bytes != 288 or robot.mujoco_result_bytes != 40 or !robot.mujocoAdmitTargetMrad(500) or robot.mujocoAdmitTargetMrad(2000)) @trap();",
        "    if (robot.mujocoComputePdMilli(500, 100, 200) != 780 or robot.mujocoComputePdMilli(-500, 100, 200) != -1000) @trap();",
        "    var mj_buf: [288]u8 = undefined;",
        "    if (robot.mujocoEncodeDriverSubmit(7, 1_000_000, 2000, &mj_buf) != null) @trap();",
        "    if ((robot.mujocoEncodeDriverSubmit(7, 1_000_000, 500, &mj_buf) orelse 0) != 288 or mj_buf[262] != 0xe0 or mj_buf[263] != 0x3f) @trap();",
        "    var mj_r40 = [_]u8{0} ** 40; mj_r40[8] = 16; mj_r40[16] = 7;",
        "    const mj_dec = robot.mujocoDecodeDriverResult(&mj_r40) orelse @trap();",
        "    if (mj_dec.remote_status != 0 or mj_dec.body_len != 16 or mj_dec.echoed_seq != 7) @trap();",
        "    if (robot.mujocoDecodeDriverResult(mj_r40[0..23]) != null) @trap();",
    ]
    z += ["}", ""]
    out[f"src/examples/{p}/zig/main.zig"] = "\n".join(z)


def _emit_odin_ex(p: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    od = [
        f"// Complete {p} Odin guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "package main",
        'import "wros:platform"',
        "",
        "bytes_eq :: proc(a: []u8, b: []u8) -> bool {",
        "    if len(a) != len(b) do return false",
        "    for i := 0; i < len(a); i += 1 do if a[i] != b[i] do return false",
        "    return true",
        "}",
        "",
        "check_obs :: proc(frame: []u8) {",
        "    expected := platform.observation_sample()",
        "    actual, ok := platform.observation_decode(frame)",
        '    if !ok do panic("decode")',
        "    _, bad := platform.observation_decode(frame[:len(frame)-1])",
        '    if bad do panic("trunc")',
    ]
    for r in offsets:
        fname = safe_field_name("odin", r["name"])
        od.append(f'    if actual.{fname} != expected.{fname} do panic("{fname}")')
    od += [
        "}",
        "",
        "main :: proc() {",
        "    s := platform.SAMPLE_FRAME",
        "    check_obs(s[:])",
    ]
    if big is not None:
        od += [
            f"    be := [?]u8{{ {', '.join(f'0x{b:02x}' for b in big)} }}",
            "    check_obs(be[:])",
        ]
    od += [
        "    smp := platform.observation_sample()",
        f"    reenc: [{len(sample)}]u8",
        "    rn, rok := platform.observation_encode(smp, reenc[:])",
        '    if !rok || rn != len(s) || !bytes_eq(reenc[:rn], s[:]) do panic("encode")',
        "",
        "    payload := [?]u8{ 0x11, 0x22, 0x33, 0x44 }",
        "    env: [12]u8",
        "    elen, eok := platform.driver_encode_command(42, payload[:], env[:])",
        '    if !eok || elen != 12 do panic("env encode")',
        "    seq, back, fb_ok := platform.driver_decode_feedback(env[:elen])",
        '    if !fb_ok || seq != 42 || !bytes_eq(back, payload[:]) do panic("env decode")',
        "    _, _, bad_fb := platform.driver_decode_feedback(env[:7])",
        '    if bad_fb do panic("short env")',
        "",
        "    client := platform.client_init(0, 0)",
        '    if platform.client_version(client) != platform.DEFAULT_VERSION do panic("version")',
        f'    if platform.client_profile(client) != {"platform.DEFAULT_PROFILE_ID" if has_prof else "0"} do panic("profile")',
        f"    ws_guest := [?]u8{{ {', '.join(f'0x{b:02x}' for b in ws['guest'])} }}",
        f"    ws_wire := [?]u8{{ {', '.join(f'0x{b:02x}' for b in ws['wire'])} }}",
        f"    ws_bad := [?]u8{{ {', '.join(f'0x{b:02x}' for b in ws['bad_wire'])} }}",
        f"    gbuf: [{len(ws['guest']) + 64}]u8",
        f"    wbuf: [{len(ws['wire']) + 64}]u8",
        f"    gw, gst := platform.client_decode_wire(client, {ws['type_id']}, false, ws_wire[:], gbuf[:])",
        '    if gst != 0 || gw != len(ws_guest) || !bytes_eq(gbuf[:gw], ws_guest[:]) do panic("decode_wire")',
        f"    ww, wst := platform.client_encode_wire(client, {ws['type_id']}, false, gbuf[:gw], wbuf[:])",
        '    if wst != 0 || ww != len(ws_wire) || !bytes_eq(wbuf[:ww], ws_wire[:]) do panic("encode_wire")',
        f"    _, bst := platform.client_decode_wire(client, {ws['type_id']}, false, ws_bad[:], gbuf[:])",
        '    if bst == 0 do panic("bad_wire accepted")',
    ]
    if has_rt:
        od += [
            f"    _, vst := platform.client_rt_validate(client, {ws['type_id']}, ws_wire[:], gbuf[:])",
            '    if vst != 0 do panic("rt_validate")',
            f"    _, _ = platform.client_rt_compute(client, {ws['type_id']}, ws_wire[:min(len(ws_wire), 168)], gbuf[:])",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    od += [
        f'    if platform.DOMAIN_DOF != {pm["domain_dof"]} || platform.DOMAIN_CONTROL_HZ != {pm["domain_control_hz"]} || platform.{pm["domain_enums"][0]["name"]} != {pm["domain_enums"][0]["value"]} do panic("dom_meta")',
        f'    if platform.WIRE_TYPE_COUNT != {pm["wire_type_count"]} || platform.OFFICIAL_RECORD_COUNT != {pm["official_record_count"]} || platform.ROUTE_COUNT != {pm["route_count"]} do panic("parity")',
        '    if platform.has_official_record("__wros_nonexistent__") || platform.has_route("/__wros_nonexistent__") do panic("neg_lookup")',
        *([f'    if !platform.has_official_record({c_string_literal(pm["record_names"][0])}) do panic("rec_lookup")'] if pm["record_names"] else []),
        *([f'    if !platform.has_route({c_string_literal(pm["route_endpoints"][0])}) do panic("route_lookup")'] if pm["route_endpoints"] else []),
        *([f'    if !platform.has_native_method({c_string_literal(pm["native_methods"][0])}) || platform.has_native_method("__wros_nonexistent__") do panic("nm_lookup")'] if pm["native_methods"] else []),
        *([f'    if !platform.has_native_group({c_string_literal(pm["native_groups"][0])}) do panic("ng_lookup")'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rs = rec["snake"]
        ss = sub["snake"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        od += [
            "    {",
            f"        sub := platform.{ss}_init(client)",
            f"        cmd := platform.{rs}_sample()",
            f"        bad := cmd; bad.{f0['snake']} = {f0['invalid']}",
            "        w24: [24]u8; rb: [32]u8",
            f'        if platform.{rs}_validate(bad) do panic("bad_val")',
            f'        _, bad_eok := platform.{rs}_encode(bad, w24[:]); if bad_eok do panic("bad_enc")',
            f'        _, bst := platform.{ss}_{ms}(&sub, bad, rb[:]); if bst != 22 || sub.next_seq != 1 do panic("sub_bad")',
            f'        wn, wok := platform.{rs}_encode(cmd, w24[:]); if !wok || wn != 24 do panic("cmd_enc")',
            f'        drec, dok := platform.{rs}_decode(w24[:]); if !dok || drec.{f0["snake"]} != cmd.{f0["snake"]} do panic("cmd_dec")',
            f'        _, tok := platform.{rs}_decode(w24[:23]); if tok do panic("trunc24")',
            "        w24[0] ~= 0xff",
            f'        _, mok := platform.{rs}_decode(w24[:]); if mok do panic("magic24")',
            f'        _, ost := platform.{ss}_{ms}(&sub, cmd, rb[:]); if ost == 0 || sub.next_seq != 2 do panic("sub_ok")',
            "    }",
        ]
    od += [
        "    batch48: [48]u8; ap0: [48]u8; ap1: [48]u8; reasm: [48]u8",
        f"    b1 := platform.{r1['snake']}_sample(); b3 := platform.{r3['snake']}_sample()",
        f'    n1, ok1 := platform.{r1["snake"]}_encode(b1, batch48[:24]); n3, ok3 := platform.{r3["snake"]}_encode(b3, batch48[24:])',
        '    if !ok1 || n1 != 24 || !ok3 || n3 != 24 do panic("batch48")',
        '    if platform.agp_page_count(48, 24) != 2 do panic("agp_cnt")',
        '    an0, aok0 := platform.agp_encode_page(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 do panic("ap0")',
        '    an1, aok1 := platform.agp_encode_page(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 do panic("ap1")',
        '    _, abok := platform.agp_encode_page(1, 48, 25, batch48[:24], ap0[:]); if abok do panic("ap_ovf")',
        "    dp0, dok0 := platform.agp_decode_page(ap0[:]); dp1, dok1 := platform.agp_decode_page(ap1[:])",
        '    if !dok0 || !dok1 || dp0.flags != 1 || dp0.total_len != 48 || len(dp0.payload) != 24 || dp1.page_offset != 24 do panic("ap_dec")',
        "    copy(reasm[:24], dp0.payload); copy(reasm[24:], dp1.payload)",
        f'    d1, d1ok := platform.{r1["snake"]}_decode(reasm[:24]); d3, d3ok := platform.{r3["snake"]}_decode(reasm[24:])',
        f'    if !d1ok || !d3ok || d1.{r1["fields"][0]["snake"]} != b1.{r1["fields"][0]["snake"]} || d3.{r3["fields"][0]["snake"]} != b3.{r3["fields"][0]["snake"]} do panic("reasm")',
        '    _, asok := platform.agp_decode_page(ap0[:23]); if asok do panic("agp short")',
        "    ap0[0] = 0x42",
        '    _, amok := platform.agp_decode_page(ap0[:]); if amok do panic("agp magic")',
        '    if platform.MUJOCO_SUBMIT_BYTES != 288 || platform.MUJOCO_RESULT_BYTES != 40 || !platform.mujoco_admit_target_mrad(500) || platform.mujoco_admit_target_mrad(2000) do panic("mj_meta")',
        '    if platform.mujoco_compute_pd_milli(500, 100, 200) != 780 || platform.mujoco_compute_pd_milli(-500, 100, 200) != -1000 do panic("mj_pd")',
        "    mj_buf: [288]u8",
        '    _, mj_rej := platform.mujoco_encode_driver_submit(7, 1000000, 2000, mj_buf[:]); if mj_rej do panic("mj_rej")',
        '    mj_n, mj_ok := platform.mujoco_encode_driver_submit(7, 1000000, 500, mj_buf[:]); if !mj_ok || mj_n != 288 || mj_buf[262] != 0xe0 || mj_buf[263] != 0x3f do panic("mj_enc")',
        "    mj_r40: [40]u8; mj_r40[8] = 16; mj_r40[16] = 7",
        '    mj_dec, mj_dok := platform.mujoco_decode_driver_result(mj_r40[:]); if !mj_dok || mj_dec.remote_status != 0 || mj_dec.body_len != 16 || mj_dec.echoed_seq != 7 do panic("mj_dec")',
        '    _, mj_sok := platform.mujoco_decode_driver_result(mj_r40[:23]); if mj_sok do panic("mj_short")',
    ]
    od += ["}", ""]
    out[f"src/examples/{p}/odin/main.odin"] = "\n".join(od)


def _emit_d_and_nim_ex(p: str, ident: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    # D (`main.d`)
    d = [
        f"// Complete {p} D -betterC guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        f"import uwrosv2.{ident}.robot;",
        "",
        "@nogc nothrow bool bytesEq(scope const(ubyte)[] a, scope const(ubyte)[] b) {",
        "    if (a.length != b.length) return false;",
        "    foreach (i; 0 .. a.length) if (a[i] != b[i]) return false;",
        "    return true;",
        "}",
        "",
        "@nogc nothrow bool checkObs(scope const(ubyte)[] frame) {",
        "    ObservationRecord expected = ObservationRecord.sample();",
        "    ObservationRecord actual;",
        "    if (!ObservationRecord.decode(frame, actual)) return false;",
        "    ObservationRecord trunc;",
        "    if (ObservationRecord.decode(frame[0 .. $ - 1], trunc)) return false;",
    ]
    for r in offsets:
        fname = safe_field_name("d", r["name"])
        d.append(f"    if (actual.{fname} != expected.{fname}) return false;")
    d += [
        "    return true;",
        "}",
        "",
        "int main() {",
        "    if (!checkObs(SAMPLE_FRAME[])) return 1;",
    ]
    if big is not None:
        d += [
            f"    immutable ubyte[{len(big)}] sampleBe = [{', '.join(f'0x{b:02x}' for b in big)}];",
            "    if (!checkObs(sampleBe[])) return 2;",
        ]
    d += [
        "    ObservationRecord smp = ObservationRecord.sample();",
        f"    ubyte[{len(sample)}] reenc;",
        "    if (smp.encode(reenc[]) != SAMPLE_FRAME.length || !bytesEq(reenc[], SAMPLE_FRAME[])) return 3;",
        "",
        "    immutable ubyte[4] payload = [0x11, 0x22, 0x33, 0x44];",
        "    ubyte[12] env;",
        "    if (DriverEnvelope.encodeCommand(42UL, payload[], env[]) != 12) return 4;",
        "    ulong seq = 0; const(ubyte)[] back;",
        "    if (!DriverEnvelope.decodeFeedback(env[], seq, back) || seq != 42UL || !bytesEq(back, payload[])) return 5;",
        "    if (DriverEnvelope.decodeFeedback(env[0 .. 7], seq, back)) return 6;",
        "",
        "    RobotClient client;",
        "    if (client.hostVersion() != DEFAULT_VERSION) return 7;",
        f"    if (client.hostProfile() != {'DEFAULT_PROFILE_ID' if has_prof else '0u'}) return 8;",
        f"    immutable ubyte[{len(ws['guest'])}] wsGuest = [{', '.join(f'0x{b:02x}' for b in ws['guest'])}];",
        f"    immutable ubyte[{len(ws['wire'])}] wsWire = [{', '.join(f'0x{b:02x}' for b in ws['wire'])}];",
        f"    immutable ubyte[{len(ws['bad_wire'])}] wsBad = [{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}];",
        f"    ubyte[{len(ws['guest']) + 64}] gbuf;",
        f"    ubyte[{len(ws['wire']) + 64}] wbuf;",
        "    ulong gw = 0, ww = 0;",
        f"    if (client.decodeWire({ws['type_id']}u, false, wsWire[], gbuf[], gw) != 0 || gw != wsGuest.length || !bytesEq(gbuf[0 .. cast(size_t)gw], wsGuest[])) return 9;",
        f"    if (client.encodeWire({ws['type_id']}u, false, gbuf[0 .. cast(size_t)gw], wbuf[], ww) != 0 || ww != wsWire.length || !bytesEq(wbuf[0 .. cast(size_t)ww], wsWire[])) return 10;",
        f"    if (client.decodeWire({ws['type_id']}u, false, wsBad[], gbuf[], gw) == 0) return 11;",
    ]
    if has_rt:
        d += [
            f"    if (client.rtValidate({ws['type_id']}UL, wsWire[], gbuf[], gw) != 0) return 12;",
            f"    cast(void)client.rtCompute({ws['type_id']}UL, wsWire[0 .. {min(len(ws['wire']), 168)}], gbuf[], gw);",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    d += [
        f"    if (DOMAIN_DOF != {pm['domain_dof']} || DOMAIN_CONTROL_HZ != {pm['domain_control_hz']} || {pm['domain_enums'][0]['name']} != {pm['domain_enums'][0]['value']}) return 12;",
        f"    if (WIRE_TYPE_COUNT != {pm['wire_type_count']} || OFFICIAL_RECORD_COUNT != {pm['official_record_count']} || ROUTE_COUNT != {pm['route_count']}) return 13;",
        '    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) return 14;',
        *([f"    if (!hasOfficialRecord({c_string_literal(pm['record_names'][0])})) return 15;"] if pm["record_names"] else []),
        *([f"    if (!hasRoute({c_string_literal(pm['route_endpoints'][0])})) return 16;"] if pm["route_endpoints"] else []),
        *([f"    if (!hasNativeMethod({c_string_literal(pm['native_methods'][0])}) || hasNativeMethod(\"__wros_nonexistent__\")) return 17;"] if pm["native_methods"] else []),
        *([f"    if (!hasNativeGroup({c_string_literal(pm['native_groups'][0])})) return 18;"] if pm["native_groups"] else []),
    ]
    ec = 19
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        d += [
            "    {",
            f"        {sp} sub = {sp}(client);",
            f"        {rp} cmd = {rp}.sample();",
            f"        {rp} bad = cmd; bad.{f0['camel']} = {f0['invalid']};",
            f"        {rp} drec;",
            "        ubyte[24] w24; ubyte[32] rb; ulong rw = 0;",
            f"        if (bad.validate() || bad.encode(w24[]) != 0) return {ec};",
            f"        if (sub.{mc}(bad, rb[], rw) != 22u || sub.nextSeq != 1UL) return {ec + 1};",
            f"        if (!cmd.validate() || cmd.encode(w24[]) != 24) return {ec + 2};",
            f"        if (!{rp}.decode(w24[], drec) || drec.{f0['camel']} != cmd.{f0['camel']}) return {ec + 3};",
            f"        if ({rp}.decode(w24[0 .. 23], drec)) return {ec + 4};",
            "        w24[0] ^= 0xff;",
            f"        if ({rp}.decode(w24[], drec)) return {ec + 5};",
            f"        if (sub.{mc}(cmd, rb[], rw) == 0u || sub.nextSeq != 2UL) return {ec + 6};",
            "    }",
        ]
        ec += 7
    d += [
        "    ubyte[48] batch48; ubyte[48] ap0; ubyte[48] ap1; ubyte[48] reasm;",
        f"    {r1['name']} b1 = {r1['name']}.sample(); {r3['name']} b3 = {r3['name']}.sample();",
        f"    if (b1.encode(batch48[0 .. 24]) != 24 || b3.encode(batch48[24 .. 48]) != 24) return {ec};",
        f"    if (agpPageCount(48UL, 24u) != 2UL) return {ec + 1};",
        f"    if (AgpPage.encode(1u, 48UL, 0u, batch48[0 .. 24], ap0[]) != 48) return {ec + 2};",
        f"    if (AgpPage.encode(1u, 48UL, 24u, batch48[24 .. 48], ap1[]) != 48) return {ec + 3};",
        f"    if (AgpPage.encode(1u, 48UL, 25u, batch48[0 .. 24], ap0[]) != 0) return {ec + 4};",
        "    AgpPage dp0; AgpPage dp1;",
        f"    if (!AgpPage.decode(ap0[], dp0) || !AgpPage.decode(ap1[], dp1) || dp0.flags != 1u || dp0.totalLen != 48UL || dp0.payload.length != 24 || dp1.pageOffset != 24u) return {ec + 5};",
        "    foreach (k; 0 .. 24) { reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]; }",
        f"    {r1['name']} d1; {r3['name']} d3;",
        f"    if (!{r1['name']}.decode(reasm[0 .. 24], d1) || !{r3['name']}.decode(reasm[24 .. 48], d3)) return {ec + 6};",
        f"    if (d1.{r1['fields'][0]['camel']} != b1.{r1['fields'][0]['camel']} || d3.{r3['fields'][0]['camel']} != b3.{r3['fields'][0]['camel']}) return {ec + 7};",
        f"    if (AgpPage.decode(ap0[0 .. 23], dp0)) return {ec + 8};",
        "    ap0[0] = 0x42;",
        f"    if (AgpPage.decode(ap0[], dp0)) return {ec + 9};",
        f"    if (MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujocoAdmitTargetMrad(500) || mujocoAdmitTargetMrad(2000)) return {ec + 10};",
        f"    if (mujocoComputePdMilli(500, 100, 200) != 780 || mujocoComputePdMilli(-500, 100, 200) != -1000) return {ec + 11};",
        "    ubyte[288] mjBuf;",
        f"    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf[]) != 0) return {ec + 12};",
        f"    if (mujocoEncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf[]) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return {ec + 13};",
        "    ubyte[40] mjR40 = 0; mjR40[8] = 16; mjR40[16] = 7;",
        "    MujocoDriverResult mjRes;",
        f"    if (!mujocoDecodeDriverResult(mjR40[], mjRes) || mjRes.remoteStatus != 0UL || mjRes.bodyLen != 16UL || mjRes.echoedSeq != 7UL) return {ec + 14};",
        f"    if (mujocoDecodeDriverResult(mjR40[0 .. 23], mjRes)) return {ec + 15};",
    ]
    d += ["    return 0;", "}", ""]
    out[f"src/examples/{p}/d/main.d"] = "\n".join(d)

    # Nim (`main.nim`)
    nim = [
        f"# Complete {p} Nim guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "import wros_platform_obs",
        "import wros_platform_robot",
        "",
        "proc bytesEq(a, b: openArray[byte]): bool =",
        "  if a.len != b.len: return false",
        "  for i in 0 ..< a.len:",
        "    if a[i] != b[i]: return false",
        "  true",
        "",
        "proc checkObs(frame: openArray[byte]) =",
        "  let expected = sampleObservation()",
        "  var actual: ObservationRecord",
        "  if not decodeObservation(frame, actual): quit(1)",
        "  if decodeObservation(frame.toOpenArray(0, frame.len - 2), actual): quit(2)",
    ]
    for r in offsets:
        fname = safe_field_name("nim", r["name"])
        nim.append(f"  if actual.{fname} != expected.{fname}: quit(3)")
    nim += [
        "",
        "checkObs(sampleFrame)",
    ]
    if big is not None:
        nim += [
            f"const sampleBe = [{', '.join(f'0x{b:02x}' + chr(39) + 'u8' for b in big)}]",
            "checkObs(sampleBe)",
        ]
    nim += [
        "let smp = sampleObservation()",
        f"var reenc: array[{len(sample)}, byte]",
        "if encodeObservation(smp, reenc) != sampleFrame.len or not bytesEq(reenc, sampleFrame): quit(4)",
        "",
        "const payload = [0x11'u8, 0x22'u8, 0x33'u8, 0x44'u8]",
        "var env: array[12, byte]",
        "if driverEncodeCommand(42'u64, payload, env) != 12: quit(5)",
        "var seqOut = 0'u64",
        "var backOut: seq[byte] = @[]",
        "if not driverDecodeFeedback(env, seqOut, backOut) or seqOut != 42'u64 or not bytesEq(backOut, payload): quit(6)",
        "if driverDecodeFeedback(env.toOpenArray(0, 6), seqOut, backOut): quit(7)",
        "",
        "let client = initRobotClient(0'u32, 0'u64)",
        "if version(client) != DefaultVersion: quit(8)",
        f"if profile(client) != {'DefaultProfileId' if has_prof else '0' + chr(39) + 'u32'}: quit(9)",
        f"const wsGuest = [{', '.join(f'0x{b:02x}' + chr(39) + 'u8' for b in ws['guest'])}]",
        f"const wsWire = [{', '.join(f'0x{b:02x}' + chr(39) + 'u8' for b in ws['wire'])}]",
        f"const wsBad = [{', '.join(f'0x{b:02x}' + chr(39) + 'u8' for b in ws['bad_wire'])}]",
        f"var gbuf: array[{len(ws['guest']) + 64}, byte]",
        f"var wbuf: array[{len(ws['wire']) + 64}, byte]",
        "var gw = 0'u64",
        "var ww = 0'u64",
        f"if decodeWire(client, {ws['type_id']}'u32, false, wsWire, gbuf, gw) != 0'u32 or gw != uint64(wsGuest.len) or not bytesEq(gbuf.toOpenArray(0, int(gw) - 1), wsGuest): quit(10)",
        f"if encodeWire(client, {ws['type_id']}'u32, false, gbuf.toOpenArray(0, int(gw) - 1), wbuf, ww) != 0'u32 or ww != uint64(wsWire.len) or not bytesEq(wbuf.toOpenArray(0, int(ww) - 1), wsWire): quit(11)",
        f"if decodeWire(client, {ws['type_id']}'u32, false, wsBad, gbuf, gw) == 0'u32: quit(12)",
    ]
    if has_rt:
        nim += [
            f"if rtValidate(client, {ws['type_id']}'u64, wsWire, gbuf, gw) != 0'u32: quit(13)",
            f"discard rtCompute(client, {ws['type_id']}'u64, wsWire.toOpenArray(0, {min(len(ws['wire']), 168) - 1}), gbuf, gw)",
        ]
    nim += [
        f"if DomainDof != {pm['domain_dof']} or DomainControlHz != {pm['domain_control_hz']} or {pm['domain_enums'][0]['name']} != int32({pm['domain_enums'][0]['value']}): quit(13)",
        f"if WireTypeCount != {pm['wire_type_count']} or OfficialRecordCount != {pm['official_record_count']} or RouteCount != {pm['route_count']}: quit(14)",
        'if hasOfficialRecord("__wros_nonexistent__") or hasRoute("/__wros_nonexistent__"): quit(15)',
        *([f"if not hasOfficialRecord({c_string_literal(pm['record_names'][0])}): quit(16)"] if pm["record_names"] else []),
        *([f"if not hasRoute({c_string_literal(pm['route_endpoints'][0])}): quit(17)"] if pm["route_endpoints"] else []),
        *([f"if not hasNativeMethod({c_string_literal(pm['native_methods'][0])}) or hasNativeMethod(\"__wros_nonexistent__\"): quit(18)"] if pm["native_methods"] else []),
        *([f"if not hasNativeGroup({c_string_literal(pm['native_groups'][0])}): quit(19)"] if pm["native_groups"] else []),
    ]
    nq = 20
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        nim += [
            "block:",
            f"  var sub = init{sp}(client)",
            f"  let cmd = sample{rp}()",
            f"  var bad = cmd; bad.{f0['camel']} = int32({f0['invalid']})",
            f"  var drec: {rp}",
            "  var w24: array[24, byte]; var rb: array[32, byte]; var rw = 0'u64",
            f"  if validate(bad) or encode(bad, w24) != 0: quit({nq})",
            f"  if {mc}(sub, bad, rb, rw) != 22'u32 or sub.nextSeq != 1'u64: quit({nq + 1})",
            f"  if not validate(cmd) or encode(cmd, w24) != 24: quit({nq + 2})",
            f"  if not decode{rp}(w24, drec) or drec.{f0['camel']} != cmd.{f0['camel']}: quit({nq + 3})",
            f"  if decode{rp}(w24.toOpenArray(0, 22), drec): quit({nq + 4})",
            "  w24[0] = w24[0] xor 0xff'u8",
            f"  if decode{rp}(w24, drec): quit({nq + 5})",
            f"  if {mc}(sub, cmd, rb, rw) == 0'u32 or sub.nextSeq != 2'u64: quit({nq + 6})",
        ]
        nq += 7
    nim += [
        "var batch48: array[48, byte]; var ap0: array[48, byte]; var ap1: array[48, byte]; var reasm: array[48, byte]",
        f"let b1 = sample{r1['name']}(); let b3 = sample{r3['name']}()",
        f"if encode(b1, batch48.toOpenArray(0, 23)) != 24 or encode(b3, batch48.toOpenArray(24, 47)) != 24: quit({nq})",
        f"if agpPageCount(48'u64, 24'u32) != 2'u64: quit({nq + 1})",
        f"if agpEncodePage(1'u32, 48'u64, 0'u32, batch48.toOpenArray(0, 23), ap0) != 48: quit({nq + 2})",
        f"if agpEncodePage(1'u32, 48'u64, 24'u32, batch48.toOpenArray(24, 47), ap1) != 48: quit({nq + 3})",
        f"if agpEncodePage(1'u32, 48'u64, 25'u32, batch48.toOpenArray(0, 23), ap0) != 0: quit({nq + 4})",
        "var dp0, dp1: AgpPage",
        f"if not agpDecodePage(ap0, dp0) or not agpDecodePage(ap1, dp1) or dp0.flags != 1'u32 or dp0.totalLen != 48'u64 or dp0.payload.len != 24 or dp1.pageOffset != 24'u32: quit({nq + 5})",
        "for k in 0 ..< 24: reasm[k] = dp0.payload[k]; reasm[24 + k] = dp1.payload[k]",
        f"var d1: {r1['name']}; var d3: {r3['name']}",
        f"if not decode{r1['name']}(reasm.toOpenArray(0, 23), d1) or not decode{r3['name']}(reasm.toOpenArray(24, 47), d3): quit({nq + 6})",
        f"if d1.{r1['fields'][0]['camel']} != b1.{r1['fields'][0]['camel']} or d3.{r3['fields'][0]['camel']} != b3.{r3['fields'][0]['camel']}: quit({nq + 7})",
        f"if agpDecodePage(ap0.toOpenArray(0, 22), dp0): quit({nq + 8})",
        "ap0[0] = 0x42'u8",
        f"if agpDecodePage(ap0, dp0): quit({nq + 9})",
        f"if MujocoSubmitBytes != 288 or MujocoResultBytes != 40 or not mujocoAdmitTargetMrad(500'i32) or mujocoAdmitTargetMrad(2000'i32): quit({nq + 10})",
        f"if mujocoComputePdMilli(500'i32, 100'i32, 200'i32) != 780'i32 or mujocoComputePdMilli(-500'i32, 100'i32, 200'i32) != -1000'i32: quit({nq + 11})",
        "var mjBuf: array[288, byte]",
        f"if mujocoEncodeDriverSubmit(7'u64, 1000000'u64, 2000'i32, mjBuf) != 0: quit({nq + 12})",
        f"if mujocoEncodeDriverSubmit(7'u64, 1000000'u64, 500'i32, mjBuf) != 288 or mjBuf[262] != 0xe0'u8 or mjBuf[263] != 0x3f'u8: quit({nq + 13})",
        "var mjR40: array[40, byte]",
        "mjR40[8] = 16'u8; mjR40[16] = 7'u8",
        "var mjRes: MujocoDriverResult",
        f"if not mujocoDecodeDriverResult(mjR40, mjRes) or mjRes.remoteStatus != 0'u64 or mjRes.bodyLen != 16'u64 or mjRes.echoedSeq != 7'u64: quit({nq + 14})",
        f"if mujocoDecodeDriverResult(mjR40.toOpenArray(0, 22), mjRes): quit({nq + 15})",
    ]
    nim.append("")
    out[f"src/examples/{p}/nim/main.nim"] = "\n".join(nim)


def _emit_c_bridge_examples(p: str, record, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    has_prof = contract["has_profile"]
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)

    def f_bytes(bs: bytes) -> str:
        vals = [f"{b - 256 if b > 127 else b}_c_int8_t" for b in bs]
        lines = ["    " + ", ".join(vals[i:i + 8]) + (", &" if i + 8 < len(vals) else " &")
                 for i in range(0, len(vals), 8)]
        return "\n".join(lines)

    # Fortran (`main.f90`)
    f_ex = [
        f"! Complete {p} Fortran guest example exercising observation readers, DriverEnvelope, and RobotClient.",
        "program main",
        "  use, intrinsic :: iso_c_binding",
        "  use wros_platform_obs",
        "  use wros_platform_robot",
        "  implicit none",
        f"  integer(c_int8_t), parameter :: sample({len(sample)}) = [ &",
        f_bytes(sample),
        "  ]",
    ]
    if big is not None:
        f_ex += [f"  integer(c_int8_t), parameter :: big_sample({len(big)}) = [ &", f_bytes(big), "  ]"]
    decl_done = set()
    for r in record.readings:
        ft = {"bool": "integer(c_int8_t)", "i8": "integer(c_int8_t)", "u8": "integer(c_int8_t)",
              "i16": "integer(c_int16_t)", "u16": "integer(c_int16_t)", "i32": "integer(c_int32_t)",
              "u32": "integer(c_int32_t)", "i64": "integer(c_int64_t)", "u64": "integer(c_int64_t)",
              "f32": "real(c_float)", "f64": "real(c_double)"}[r.field.type]
        if r.name not in decl_done:
            f_ex.append(f"  {ft} :: v_{r.name}")
            decl_done.add(r.name)
    f_ex += [
        "  integer(c_int8_t) :: cmd_p(4) = [1_c_int8_t, 2_c_int8_t, 3_c_int8_t, 4_c_int8_t]",
        "  integer(c_int8_t) :: env_b(12)",
        "  integer(c_int64_t) :: seq_out",
        "  integer(c_size_t) :: elen",
        "  integer(c_int32_t) :: f5_arr(5), dom_st",
        "  integer(c_int8_t) :: dom_rb(32)",
        "  integer(c_int64_t) :: dom_wr",
        "  integer(c_int8_t) :: mj_buf(288), mj_r40(40)",
        "  integer(c_int64_t) :: mj_st, mj_bl, mj_sq",
        "  integer(c_size_t) :: mj_n",
    ]
    for r in record.readings:
        idx = ", 1_c_size_t" if r.indexed else ""
        if r.field.type == "bool":
            exp = f"{1 if r.sample else 0}_c_int8_t"
        elif r.field.type == "f32":
            exp = f"{float(r.sample)!r}_c_float"
        elif r.field.type == "f64":
            exp = f"{float(r.sample)!r}_c_double"
        else:
            w = r.field.width * 8
            sv = int(r.sample)
            signed = sv - (1 << w) if (r.field.type.startswith("u") and sv >= (1 << (w - 1))) else sv
            exp = f"(-9223372036854775807_c_int64_t - 1_c_int64_t)" if signed == -(1 << 63) else f"{signed}_c_int{w}_t"
        f_ex += [
            f"  if (wros_plat_read_{r.name}(sample, {len(sample)}_c_size_t{idx}, v_{r.name}) /= 1 .or. v_{r.name} /= {exp}) stop 1",
            f"  if (wros_plat_read_{r.name}(sample, {len(sample) - 1}_c_size_t{idx}, v_{r.name}) /= 0) stop 2",
        ]
        if big is not None:
            f_ex.append(f"  if (wros_plat_read_{r.name}(big_sample, {len(big)}_c_size_t{idx}, v_{r.name}) /= 1 .or. v_{r.name} /= {exp}) stop 3")
    f_ex += [
        "  elen = wros_plat_driver_encode_cmd(42_c_int64_t, cmd_p, 4_c_size_t, env_b, 12_c_size_t)",
        "  if (elen /= 12_c_size_t) stop 4",
        "  if (wros_plat_driver_decode_fb(env_b, elen, seq_out) /= 1 .or. seq_out /= 42_c_int64_t) stop 5",
        "  if (wros_plat_version() /= wros_plat_default_version()) stop 6",
        f"  if (wros_plat_profile() /= {'wros_plat_default_profile()' if has_prof else '0_c_int32_t'}) stop 7",
        "  if (wros_plat_verify_robot() /= 1) stop 8",
        "  if (wros_plat_wire_type_count() /= WROS_WIRE_TYPE_CNT) stop 9",
        "  if (wros_plat_official_record_count() /= WROS_RECORD_CNT) stop 10",
        "  if (wros_plat_route_count() /= WROS_ROUTE_CNT) stop 11",
        "  if (wros_plat_verify_agp() /= 1) stop 12",
        "  if (wros_plat_verify_parity() /= 1) stop 13",
        "  if (wros_plat_dom_dof() /= WROS_DOMAIN_DOF) stop 14",
        "  if (wros_plat_dom_control_hz() /= WROS_DOMAIN_HZ) stop 15",
    ]
    for si, sub in enumerate((s0, s1, s2, s3), start=16):
        rec = rmap[sub["record_name"]]
        ss = sub["snake"]
        ms = sub["method_snake"]
        inv_lits = ", ".join(f"{f['invalid'] if k == 0 else f['sample']}_c_int32_t" for k, f in enumerate(rec["fields"]))
        val_lits = ", ".join(f"{f['sample']}_c_int32_t" for f in rec["fields"])
        f_ex += [
            f"  f5_arr = [{inv_lits}]",
            f"  if (wros_plat_{ss}_{ms}(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop {si}",
            f"  f5_arr = [{val_lits}]",
            f"  dom_st = wros_plat_{ss}_{ms}(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)",
            f"  if (dom_st == 0_c_int32_t) stop {si + 10}",
        ]
    f_ex += [
        "  if (wros_plat_verify_domain_workflow() /= 1) stop 30",
        "  if (wros_plat_has_first_native_method() /= 1) stop 31",
        "  if (wros_plat_verify_mujoco_protocol() /= 1) stop 32",
        "  if (wros_plat_mujoco_admit_target_mrad(500_c_int32_t) /= 1) stop 33",
        "  if (wros_plat_mujoco_admit_target_mrad(2000_c_int32_t) /= 0) stop 34",
        "  if (wros_plat_mujoco_compute_pd_milli(500_c_int32_t, 100_c_int32_t, &",
        "    200_c_int32_t) /= 780_c_int32_t) stop 35",
        "  mj_n = wros_plat_mujoco_encode_driver_submit(7_c_int64_t, &",
        "    1000000_c_int64_t, 500_c_int32_t, mj_buf, 288_c_size_t)",
        "  if (mj_n /= 288_c_size_t) stop 36",
        "  if (mj_buf(263) /= -32_c_int8_t .or. mj_buf(264) /= 63_c_int8_t) stop 37",
        "  mj_r40 = 0_c_int8_t; mj_r40(9) = 16_c_int8_t; mj_r40(17) = 7_c_int8_t",
        "  if (wros_plat_mujoco_decode_driver_result(mj_r40, 40_c_size_t, &",
        "    mj_st, mj_bl, mj_sq) /= 1) stop 38",
        "  if (mj_st /= 0_c_int64_t .or. mj_bl /= 16_c_int64_t .or. &",
        "    mj_sq /= 7_c_int64_t) stop 39",
        "end program main",
        "",
    ]
    out[f"src/examples/{p}/fortran/main.f90"] = "\n".join(f_ex)

    # Pascal (`main.pas`)
    pas = [
        f"{{ Complete {p} Pascal example verifying ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. }}",
        "program RobotTest;",
        "{$i wros_platform.inc}",
        "function wros_pas_verify_sample(truncate_one: Integer): Integer; external;",
        "function wros_plat_verify_robot: Integer; external;",
        "function wros_plat_verify_agp: Integer; external;",
        "function wros_plat_verify_parity: Integer; external;",
        "function wros_plat_version: LongWord; external;",
        "function wros_plat_default_version: LongWord; external;",
        "procedure VerifyDomainRecords;",
        "var",
        *[f"  d{idx}: {rec['name']};" for idx, rec in enumerate((r0, r1, r2, r3))],
        "begin",
        *[f"  d{idx}.{rec['fields'][0]['pascal']} := {rec['fields'][0]['sample']};" for idx, rec in enumerate((r0, r1, r2, r3))],
        "  if " + " or ".join(f"(d{idx}.{rec['fields'][0]['pascal']} <> {rec['fields'][0]['sample']})" for idx, rec in enumerate((r0, r1, r2, r3))) + " then Halt(10);",
        "end;",
        "procedure VerifyMujocoProtocol;",
        "var",
        "  mj_buf, mj_r40: WrosMujocoBuf;",
        "  mj_st, mj_bl, mj_sq: Integer;",
        "  mj_i: Integer;",
        "begin",
        "  if wros_plat_has_first_native_method <> 1 then Halt(11);",
        "  if wros_plat_verify_mujoco_protocol <> 1 then Halt(12);",
        "  if (WrosMujocoSubmitBytes <> 288) or (WrosMujocoResultBytes <> 40) then Halt(13);",
        "  if (wros_plat_mujoco_admit_target_mrad(500) <> 1) or (wros_plat_mujoco_admit_target_mrad(2000) <> 0) then Halt(14);",
        "  if (wros_plat_mujoco_compute_pd_milli(500, 100, 200) <> 780) or (wros_plat_mujoco_compute_pd_milli(-500, 100, 200) <> -1000) then Halt(15);",
        "  if wros_plat_mujoco_encode_driver_submit_32(7, 1000000, 0, 500, mj_buf, 288) <> 288 then Halt(16);",
        "  if (Ord(mj_buf[262]) <> 224) or (Ord(mj_buf[263]) <> 63) then Halt(17);",
        "  for mj_i := 0 to 39 do mj_r40[mj_i] := Chr(0);",
        "  mj_r40[8] := Chr(16); mj_r40[16] := Chr(7);",
        "  if wros_plat_mujoco_decode_driver_result_32(mj_r40, 40, mj_st, mj_bl, mj_sq) <> 1 then Halt(18);",
        "  if (mj_st <> 0) or (mj_bl <> 16) or (mj_sq <> 7) then Halt(19);",
        "end;",
        "begin",
        "  if wros_pas_verify_sample(0) <> 1 then Halt(1);",
        "  if wros_pas_verify_sample(1) <> 1 then Halt(2);",
        "  if wros_plat_version <> wros_plat_default_version then Halt(3);",
        "  if wros_plat_verify_robot <> 1 then Halt(4);",
        "  if wros_plat_verify_agp <> 1 then Halt(5);",
        "  if wros_plat_verify_parity <> 1 then Halt(6);",
        "  if wros_plat_dom_dof <> WrosDomainDof then Halt(7);",
        "  if wros_plat_dom_control_hz <> WrosDomainControlHz then Halt(8);",
        "  VerifyDomainRecords;",
        "  if wros_plat_verify_domain_workflow <> 1 then Halt(9);",
        "  VerifyMujocoProtocol;",
        "end.",
        "",
    ]
    out[f"src/examples/{p}/pascal/main.pas"] = "\n".join(pas)

    # Ada (`main.adb`)
    ada = [
        f"--  Complete {p} Ada guest example verifying ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.",
        "with System;",
        "with Interfaces;",
        "with Interfaces.C; use Interfaces.C;",
        "with Wros_Platform;",
        "with Wros_Robot;",
        "procedure Main is",
        "   pragma Assert (Wros_Platform.Verify_Sample (0) = 1);",
        "   pragma Assert (Wros_Platform.Verify_Sample (1) = 1);",
        "   use type Interfaces.Integer_32;",
        "   type Arr5 is array (1 .. 5) of Interfaces.Integer_32;",
        "   pragma Convention (C, Arr5);",
        "   F5 : Arr5;",
        "   Rb : Interfaces.C.char_array (1 .. 32) := (others => Interfaces.C.nul);",
        "   Wr : aliased Interfaces.Unsigned_64 := 0;",
        "   St : Interfaces.Unsigned_32;",
        "   Mj_Buf : Interfaces.C.char_array (0 .. 287) := (others => Interfaces.C.nul);",
        "   Mj_R40 : Interfaces.C.char_array (0 .. 39) := (others => Interfaces.C.nul);",
        "   Mj_St, Mj_Bl, Mj_Sq : aliased Interfaces.Unsigned_64 := 0;",
        "   Mj_N : Interfaces.C.size_t;",
        *[f"   D_{idx} : Wros_Robot.{rec['ada']};" for idx, rec in enumerate((r0, r1, r2, r3))],
        "begin",
        "   if Wros_Platform.Verify_Sample (0) /= 1 or else Wros_Platform.Verify_Sample (1) /= 1 then",
        "      raise Program_Error;",
        "   end if;",
        "   if Interfaces.\"=\" (Wros_Robot.Version, Wros_Robot.Default_Version) = False then",
        "      raise Program_Error;",
        "   end if;",
        "   if Wros_Robot.Verify_Robot_Client /= 1 or else Wros_Robot.Verify_Agp /= 1 or else Wros_Robot.Verify_Parity /= 1 then",
        "      raise Program_Error;",
        "   end if;",
        "   if Interfaces.\"=\" (Wros_Robot.Domain_Dof_Query, Wros_Robot.Domain_Dof) = False",
        "     or else Interfaces.\"=\" (Wros_Robot.Domain_Hz_Query, Wros_Robot.Domain_Control_Hz) = False then",
        "      raise Program_Error;",
        "   end if;",
        *[f"   D_{idx}.{rec['fields'][0]['ada']} := {rec['fields'][0]['sample']};" for idx, rec in enumerate((r0, r1, r2, r3))],
        *[f"   if Interfaces.\"=\" (D_{idx}.{rec['fields'][0]['ada']}, {rec['fields'][0]['sample']}) = False then raise Program_Error; end if;" for idx, rec in enumerate((r0, r1, r2, r3))],
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        ada += [
            *[f"   F5 ({k + 1}) := {f['invalid'] if k == 0 else f['sample']};" for k, f in enumerate(rec["fields"])],
            f"   St := Wros_Robot.{sub['ada']}_{sub['method_ada']} (0, 1, F5'Address, Rb'Address, 32, Wr'Address);",
            "   if Interfaces.\"=\" (St, 22) = False then raise Program_Error; end if;",
        ]
    ada += [
        "   if Wros_Robot.Verify_Domain_Workflow /= 1 or else Wros_Robot.Has_First_Native_Method /= 1 or else Wros_Robot.Verify_Mujoco_Protocol /= 1 then",
        "      raise Program_Error;",
        "   end if;",
        "   if Wros_Robot.Mujoco_Admit_Target_Mrad (500) /= 1 or else Wros_Robot.Mujoco_Admit_Target_Mrad (2000) /= 0 then",
        "      raise Program_Error;",
        "   end if;",
        "   if Interfaces.\"=\" (Wros_Robot.Mujoco_Compute_Pd_Milli (500, 100, 200), 780) = False then",
        "      raise Program_Error;",
        "   end if;",
        "   Mj_N := Wros_Robot.Mujoco_Encode_Driver_Submit (7, 1_000_000, 500, Mj_Buf'Address, 288);",
        "   if Mj_N /= 288 or else char'Pos (Mj_Buf (262)) /= 224 or else char'Pos (Mj_Buf (263)) /= 63 then",
        "      raise Program_Error;",
        "   end if;",
        "   Mj_R40 (8) := char'Val (16); Mj_R40 (16) := char'Val (7);",
        "   if Wros_Robot.Mujoco_Decode_Driver_Result (Mj_R40'Address, 40, Mj_St'Address, Mj_Bl'Address, Mj_Sq'Address) /= 1 then",
        "      raise Program_Error;",
        "   end if;",
        "   if Interfaces.\"=\" (Mj_St, 0) = False or else Interfaces.\"=\" (Mj_Bl, 16) = False or else Interfaces.\"=\" (Mj_Sq, 7) = False then",
        "      raise Program_Error;",
        "   end if;",
        "end Main;",
        "",
    ]
    out[f"src/examples/{p}/ada/main.adb"] = "\n".join(ada)

    # Swift (`main.swift` + `main.c`)
    sw = [
        f"// Complete {p} Embedded Swift example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.",
        '@_cdecl("wros_swift_platform_main")',
        "public func platformMain() -> Int32 {",
        "    if wrosVerifyPlatformSample(0) != 1 { return 1 }",
        "    if wrosVerifyPlatformSample(1) != 1 { return 2 }",
        "    if wrosPlatformVersion() != wrosDefaultVersion { return 3 }",
        f"    if wrosPlatformProfile() != {'wrosDefaultProfileId' if has_prof else '0'} {{ return 4 }}",
        "    if wrosVerifyRobotClient() != 1 { return 5 }",
        "    if wrosVerifyAgp() != 1 { return 6 }",
        "    if wrosVerifyParity() != 1 { return 7 }",
        "    if wrosDomainDofQuery() != wrosDomainDof || wrosDomainControlHzQuery() != wrosDomainControlHz { return 8 }",
        "    var rb: (UInt64, UInt64, UInt64, UInt64) = (0, 0, 0, 0)",
    ]
    sw_err = 9
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        sw += [
            "    do {",
            f"        let cmd = {rp}.sample()",
            f"        var bad = cmd; bad.{f0['camel']} = {f0['invalid']}",
            f"        if !cmd.validate() || bad.validate() {{ return {sw_err} }}",
            f"        var sub = {sp}(capability: 0)",
            f"        let bst = withUnsafeMutableBytes(of: &rb) {{ raw in sub.{mc}(bad, dst: raw.bindMemory(to: UInt8.self)) }}",
            f"        if bst != 22 || sub.nextSeq != 1 {{ return {sw_err + 1} }}",
            f"        let ost = withUnsafeMutableBytes(of: &rb) {{ raw in sub.{mc}(cmd, dst: raw.bindMemory(to: UInt8.self)) }}",
            f"        if ost == 0 || sub.nextSeq != 2 {{ return {sw_err + 2} }}",
            "    }",
        ]
        sw_err += 3
    sw += [
        f"    if wrosVerifyDomainWorkflow() != 1 {{ return {sw_err} }}",
        f"    if wrosHasFirstNativeMethod() != 1 || !wrosHasNativeMethod(wrosFirstNativeMethod) || wrosHasNativeMethod(\"__wros_nonexistent__\") {{ return {sw_err + 1} }}",
        f"    if wrosVerifyMujocoProtocol() != 1 || wrosMujocoSubmitBytes != 288 || wrosMujocoAdmitTargetMrad(500) != 1 || wrosMujocoAdmitTargetMrad(2000) != 0 || wrosMujocoComputePdMilli(500, 100, 200) != 780 {{ return {sw_err + 2} }}",
        "    var mjBuf: ((UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64), (UInt64, UInt64, UInt64, UInt64)) = ((0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0),(0,0,0,0))",
        "    let mjN = withUnsafeMutableBytes(of: &mjBuf) { raw in wrosMujocoEncodeDriverSubmit(7, 1_000_000, 500, raw.baseAddress!.assumingMemoryBound(to: UInt8.self), 288) }",
        f"    if mjN != 288 {{ return {sw_err + 3} }}",
        "    let f64Ok = withUnsafeBytes(of: &mjBuf) { raw in let p = raw.baseAddress!.assumingMemoryBound(to: UInt8.self); return p[262] == 0xe0 && p[263] == 0x3f }",
        f"    if !f64Ok {{ return {sw_err + 4} }}",
        "    var mjR40: (UInt64, UInt64, UInt64, UInt64, UInt64) = (0, 16, 7, 0, 0)",
        "    var mjSt: UInt64 = 1; var mjBl: UInt64 = 0; var mjSq: UInt64 = 0",
        "    let mjDok = withUnsafeBytes(of: &mjR40) { raw in wrosMujocoDecodeDriverResult(raw.baseAddress!.assumingMemoryBound(to: UInt8.self), 40, &mjSt, &mjBl, &mjSq) }",
        f"    if mjDok != 1 || mjSt != 0 || mjBl != 16 || mjSq != 7 {{ return {sw_err + 5} }}",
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
    out[f"src/examples/{p}/swift/main.swift"] = "\n".join(sw)
    out[f"src/examples/{p}/swift/main.c"] = "\n".join(sw_c)

    # MoonBit (`moon.mod`, `moon.pkg`, `main.mbt`)
    out[f"src/examples/{p}/moonbit/moon.mod"] = f'name = "wros-sdk/{p}-robot"\nversion = "0.1.0"\n'
    out[f"src/examples/{p}/moonbit/moon.pkg"] = 'pkgtype(kind: "executable")\n'
    mbt = [f"// Complete {p} MoonBit example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.", "fn check(data : Array[Int], len : Int) -> Unit {"]
    for r in record.readings:
        idx = ", 1" if r.indexed else ""
        fmt = PACK_FMT[r.field.type]
        ebits = int.from_bytes(b"\x01" if (r.field.type == "bool" and r.sample) else (b"\x00" if r.field.type == "bool" else struct.pack("<" + fmt, r.sample)), "little")
        mbt += [
            f'  if read_bits_{r.name}(data, len{idx}) != Some({ebits}UL) {{ abort("{r.name}") }}',
            f'  if read_bits_{r.name}(data, len - 1{idx}) != None {{ abort("trunc") }}',
        ]
    mbt += [
        "}",
        "fn main {",
        "  check(sample_frame, sample_frame.length())",
    ]
    if big is not None:
        mbt += [
            "  let be : Array[Int] = [" + ", ".join(str(b) for b in big) + "]",
            "  check(be, be.length())",
        ]
    mbt += [
        "  let env = driver_encode_command(42UL, [0x11, 0x22, 0x33, 0x44])",
        "  match driver_decode_feedback(env) {",
        '    None => abort("env")',
        '    Some((seq, payload)) => if seq != 42UL || payload != [0x11, 0x22, 0x33, 0x44] { abort("fb") }',
        "  }",
        '  if client_version() != default_version { abort("ver") }',
        f'  if client_profile() != {"default_profile_id" if has_prof else "0U"} {{ abort("prof") }}',
        '  if !verify_robot_client() { abort("robot") }',
        '  if !verify_agp() || !verify_parity() { abort("parity") }',
        '  if domain_dof_query().to_int() != domain_dof || domain_hz_query().to_int() != domain_control_hz { abort("dom_meta") }',
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        bad_lit = ", ".join(f"{f['snake']}: {f['invalid'] if i == 0 else f['sample']}" for i, f in enumerate(rec["fields"]))
        mbt += [
            f"  let sub_{ms} = {sp}::new()",
            f"  let cmd_{ms} = {rp}::sample()",
            f"  let bad_{ms} : {rp} = {{ {bad_lit} }}",
            f'  if !cmd_{ms}.validate() || bad_{ms}.validate() {{ abort("val_{ms}") }}',
            f'  match bad_{ms}.encode() {{ Some(_) => abort("enc_bad_{ms}"); None => () }}',
            f'  match sub_{ms}.{ms}(bad_{ms}) {{ Some(_) => abort("sub_bad_{ms}"); None => () }}',
            f'  if sub_{ms}.next_seq != 1UL {{ abort("seq1_{ms}") }}',
            f'  match sub_{ms}.{ms}(cmd_{ms}) {{',
            f'    None => abort("sub_ok_{ms}")',
            f'    Some(ev) => match driver_decode_feedback(ev) {{',
            f'      None => abort("ev_{ms}")',
            f'      Some((sq, py)) => if sq != 1UL {{ abort("sq_{ms}") }} else {{ match {rp}::decode(py) {{ None => abort("dec_{ms}"); Some(dr) => if dr.{f0["snake"]} != cmd_{ms}.{f0["snake"]} {{ abort("cmp_{ms}") }} }} }}',
            '    }',
            '  }',
            f'  if sub_{ms}.next_seq != 2UL {{ abort("seq2_{ms}") }}',
        ]
    mbt += [
        f"  match ({r1['name']}::sample().encode(), {r3['name']}::sample().encode()) {{",
        '    (Some(w1), Some(w3)) => {',
        "      match (agp_encode_page(1U, 48UL, 0U, w1), agp_encode_page(1U, 48UL, 24U, w3)) {",
        '        (Some(p0), Some(p1)) => match (agp_decode_page(p0), agp_decode_page(p1)) {',
        "          (Some((fl0, tl0, _off0, pay0)), Some((_fl1, _tl1, off1, pay1))) => {",
        f'            if fl0 != 1U || tl0 != 48UL || off1 != 24U {{ abort("agp_hdr") }}',
        f'            match ({r1["name"]}::decode(pay0), {r3["name"]}::decode(pay1)) {{ (Some(_), Some(_)) => (); _ => abort("agp_pay") }}',
        "          }",
        '          _ => abort("agp_dec")',
        "        }",
        '        _ => abort("agp_enc")',
        "      }",
        "    }",
        '    _ => abort("batch")',
        "  }",
        '  if !verify_domain_workflow() || !has_first_native_method() || !verify_mujoco_protocol() { abort("dom_wf") }',
        *([f'  if !has_native_method({c_string_literal(pm["native_methods"][0])}) || has_native_method("__wros_nonexistent__") {{ abort("nm") }}'] if pm["native_methods"] else []),
        *([f'  if !has_native_group({c_string_literal(pm["native_groups"][0])}) {{ abort("ng") }}'] if pm["native_groups"] else []),
        '  if mujoco_submit_bytes != 288 || mujoco_result_bytes != 40 || !mujoco_admit_target_mrad(500) || mujoco_admit_target_mrad(2000) { abort("mj_meta") }',
        '  if mujoco_compute_pd_milli(500, 100, 200) != 780 || mujoco_compute_pd_milli(-500, 100, 200) != -1000 { abort("mj_pd") }',
        "  match mujoco_encode_driver_submit(7UL, 1000000UL, 500) {",
        '    None => abort("mj_enc")',
        '    Some(mb) => if mb.length() != 288 || mb[262] != 0xe0 || mb[263] != 0x3f { abort("mj_f64") }',
        "  }",
        '  match mujoco_encode_driver_submit(7UL, 1000000UL, 2000) { Some(_) => abort("mj_rej"); None => () }',
        "  let mj_r40 = [0,0,0,0,0,0,0,0, 16,0,0,0,0,0,0,0, 7,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0, 0,0,0,0,0,0,0,0]",
        "  match mujoco_decode_driver_result(mj_r40) {",
        '    None => abort("mj_dec")',
        '    Some((st, bl, sq)) => if st != 0UL || bl != 16UL || sq != 7UL { abort("mj_dec_v") }',
        "  }",
        "}",
        "",
    ]
    out[f"src/examples/{p}/moonbit/main.mbt"] = "\n".join(mbt)


def _emit_go_tinygo_ex(p: str, lang: str, contract: dict, root: Path, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    mod_rel = f"src/examples/{p}/{lang}/go.mod"
    if not (root / mod_rel).is_file():
        out[mod_rel] = (
            f"module examples.local/{p}-{lang}\n\ngo 1.24.0\n\n"
            f"require github.com/UlteSoft/uwvm2-ros-sdk-v2/{p} v0.0.0\n"
        )

    go = [
        f"// Complete {p} ({lang}) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "package main",
        "",
        "import (",
        '    "bytes"',
        f'    "github.com/UlteSoft/uwvm2-ros-sdk-v2/{p}/robot"',
        ")",
        "",
        f"var sampleBe = []byte{{{', '.join(f'0x{b:02x}' for b in big)}}}" if big is not None else "// single-endian observation layout",
        f"var wsGuest = []byte{{{', '.join(f'0x{b:02x}' for b in ws['guest'])}}}",
        f"var wsWire = []byte{{{', '.join(f'0x{b:02x}' for b in ws['wire'])}}}",
        f"var wsBad = []byte{{{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}}}",
        "",
        "func checkObs(frame []byte) {",
        "    expected := robot.SampleObservation()",
        "    actual, ok := robot.DecodeObservation(frame)",
        '    if !ok { panic("decode") }',
        '    if _, ok := robot.DecodeObservation(frame[:len(frame)-1]); ok { panic("trunc") }',
    ]
    for r in offsets:
        gf = _go_camel(r["name"])
        go.append(f'    if actual.{gf} != expected.{gf} {{ panic("{gf}") }}')
    go += [
        "}",
        "",
        "func main() {",
        "    // Step 1 & 2: Decode sample frames and verify encode round-trip.",
        "    sf := robot.SampleFrame()",
        "    checkObs(sf)",
    ]
    if big is not None:
        go.append("    checkObs(sampleBe)")
    go += [
        f"    reenc := make([]byte, {len(sample)})",
        "    n, ok := robot.SampleObservation().Encode(reenc)",
        '    if !ok || n != len(sf) || !bytes.Equal(reenc[:n], sf) { panic("encode") }',
        "",
        "    // Step 3: DriverEnvelope command/feedback round-trip.",
        "    payload := []byte{0x11, 0x22, 0x33, 0x44}",
        "    var env [12]byte",
        "    elen, eok := robot.EncodeCommandEnvelope(42, payload, env[:])",
        '    if !eok || elen != 12 { panic("env encode") }',
        "    seq, back, fbOk := robot.DecodeFeedbackEnvelope(env[:elen])",
        '    if !fbOk || seq != 42 || !bytes.Equal(back, payload) { panic("env decode") }',
        '    if _, _, ok := robot.DecodeFeedbackEnvelope(env[:7]); ok { panic("short env") }',
        "",
        "    // Step 4: Live RobotClient host calls.",
        "    client := robot.NewClient(0, 0)",
        '    if client.Version() != robot.DefaultVersion { panic("version") }',
        f'    if client.Profile() != {"robot.DefaultProfileID" if has_prof else "0"} {{ panic("profile") }}',
        f"    gbuf := make([]byte, {len(ws['guest']) + 64})",
        f"    wbuf := make([]byte, {len(ws['wire']) + 64})",
        f"    gw, st := client.DecodeWire({ws['type_id']}, false, wsWire, gbuf)",
        '    if st != 0 || gw != len(wsGuest) || !bytes.Equal(gbuf[:gw], wsGuest) { panic("decode_wire") }',
        f"    ww, st := client.EncodeWire({ws['type_id']}, false, gbuf[:gw], wbuf)",
        '    if st != 0 || ww != len(wsWire) || !bytes.Equal(wbuf[:ww], wsWire) { panic("encode_wire") }',
        f"    if _, bst := client.DecodeWire({ws['type_id']}, false, wsBad, gbuf); bst == 0 {{ panic(\"bad_wire accepted\") }}",
    ]
    if has_rt:
        go += [
            f'    if _, vst := client.RtValidate({ws["type_id"]}, wsWire, gbuf); vst != 0 {{ panic("rt_validate") }}',
            f"    rtSlice := wsWire; if len(rtSlice) > 168 {{ rtSlice = rtSlice[:168] }}",
            f"    _, _ = client.RtCompute({ws['type_id']}, rtSlice, gbuf)",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    go += [
        f'    if robot.DomainDOF != {pm["domain_dof"]} || robot.DomainControlHz != {pm["domain_control_hz"]} || robot.{pm["domain_enums"][0]["name"]} != {pm["domain_enums"][0]["value"]} {{ panic("dom_meta") }}',
        f'    if robot.WireTypeCount != {pm["wire_type_count"]} || robot.OfficialRecordCount != {pm["official_record_count"]} || robot.RouteCount != {pm["route_count"]} {{ panic("parity") }}',
        '    if robot.HasOfficialRecord("__wros_nonexistent__") || robot.HasRoute("/__wros_nonexistent__") { panic("neg_lookup") }',
        *([f'    if !robot.HasOfficialRecord({c_string_literal(pm["record_names"][0])}) {{ panic("rec") }}'] if pm["record_names"] else []),
        *([f'    if !robot.HasRoute({c_string_literal(pm["route_endpoints"][0])}) {{ panic("route") }}'] if pm["route_endpoints"] else []),
        *([f'    if !robot.HasNativeMethod({c_string_literal(pm["native_methods"][0])}) || robot.HasNativeMethod("__wros_nonexistent__") {{ panic("nm") }}'] if pm["native_methods"] else []),
        *([f'    if !robot.HasNativeGroup({c_string_literal(pm["native_groups"][0])}) {{ panic("ng") }}'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mp = sub["method_pascal"]
        f0 = rec["fields"][0]
        go += [
            "    {",
            f"        sub := robot.New{sp}(client)",
            f"        cmd := robot.Sample{rp}()",
            f"        bad := cmd; bad.{f0['pascal']} = {f0['invalid']}",
            "        var w24 [24]byte; var rb [32]byte",
            '        if bad.Validate() || bad.Encode(w24[:]) != 0 { panic("bad_val") }',
            f'        if _, bst := sub.{mp}(bad, rb[:]); bst != 22 || sub.NextSeq != 1 {{ panic("sub_bad") }}',
            '        if !cmd.Validate() || cmd.Encode(w24[:]) != 24 { panic("cmd_enc") }',
            f'        dec, dok := robot.Decode{rp}(w24[:]); if !dok || dec.{f0["pascal"]} != cmd.{f0["pascal"]} {{ panic("cmd_dec") }}',
            f'        if _, tok := robot.Decode{rp}(w24[:23]); tok {{ panic("trunc24") }}',
            "        w24[0] ^= 0xff",
            f'        if _, mok := robot.Decode{rp}(w24[:]); mok {{ panic("magic24") }}',
            f'        if _, ost := sub.{mp}(cmd, rb[:]); ost == 0 || sub.NextSeq != 2 {{ panic("sub_ok") }}',
            "    }",
        ]
    go += [
        "    var batch48 [48]byte; var ap0 [48]byte; var ap1 [48]byte; var reasm [48]byte",
        f"    b1 := robot.Sample{r1['name']}(); b3 := robot.Sample{r3['name']}()",
        '    if b1.Encode(batch48[:24]) != 24 || b3.Encode(batch48[24:]) != 24 { panic("batch48") }',
        '    if robot.AgpPageCount(48, 24) != 2 { panic("agp_cnt") }',
        '    an0, aok0 := robot.EncodeAgpPage(1, 48, 0, batch48[:24], ap0[:]); if !aok0 || an0 != 48 { panic("ap0") }',
        '    an1, aok1 := robot.EncodeAgpPage(1, 48, 24, batch48[24:], ap1[:]); if !aok1 || an1 != 48 { panic("ap1") }',
        '    if _, abok := robot.EncodeAgpPage(1, 48, 25, batch48[:24], ap0[:]); abok { panic("ap_ovf") }',
        '    dp0, dok0 := robot.DecodeAgpPage(ap0[:]); dp1, dok1 := robot.DecodeAgpPage(ap1[:])',
        '    if !dok0 || !dok1 || dp0.Flags != 1 || dp0.TotalLen != 48 || len(dp0.Payload) != 24 || dp1.PageOffset != 24 { panic("ap_dec") }',
        "    copy(reasm[:24], dp0.Payload); copy(reasm[24:], dp1.Payload)",
        f'    d1, d1ok := robot.Decode{r1["name"]}(reasm[:24]); d3, d3ok := robot.Decode{r3["name"]}(reasm[24:])',
        f'    if !d1ok || !d3ok || d1.{r1["fields"][0]["pascal"]} != b1.{r1["fields"][0]["pascal"]} || d3.{r3["fields"][0]["pascal"]} != b3.{r3["fields"][0]["pascal"]} {{ panic("reasm") }}',
        '    if _, sok := robot.DecodeAgpPage(ap0[:23]); sok { panic("agp short") }',
        "    ap0[0] = 0x42",
        '    if _, mok := robot.DecodeAgpPage(ap0[:]); mok { panic("agp magic") }',
        '    if robot.MujocoSubmitBytes != 288 || robot.MujocoResultBytes != 40 || !robot.MujocoAdmitTargetMrad(500) || robot.MujocoAdmitTargetMrad(2000) { panic("mj_meta") }',
        '    if robot.MujocoComputePdMilli(500, 100, 200) != 780 || robot.MujocoComputePdMilli(-500, 100, 200) != -1000 { panic("mj_pd") }',
        "    var mjBuf [288]byte",
        '    if _, rejOk := robot.MujocoEncodeDriverSubmit(7, 1000000, 2000, mjBuf[:]); rejOk { panic("mj_rej") }',
        '    mjN, mjOk := robot.MujocoEncodeDriverSubmit(7, 1000000, 500, mjBuf[:]); if !mjOk || mjN != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f { panic("mj_enc") }',
        "    var mjR40 [40]byte; mjR40[8] = 16; mjR40[16] = 7",
        '    mjDec, mjDok := robot.MujocoDecodeDriverResult(mjR40[:]); if !mjDok || mjDec.RemoteStatus != 0 || mjDec.BodyLen != 16 || mjDec.EchoedSeq != 7 { panic("mj_dec") }',
        '    if _, mjSok := robot.MujocoDecodeDriverResult(mjR40[:23]); mjSok { panic("mj_short") }',
    ]
    go += ["}", ""]
    out[f"src/examples/{p}/{lang}/main.go"] = "\n".join(go)


def _emit_java_and_kotlin_ex(p: str, ident: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    def b_lit(bs: bytes) -> str:
        return ", ".join(f"(byte)0x{b:02x}" for b in bs)

    # Java (`Main.java`)
    j = [
        f"// Complete {p} Java (TeaVM) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "package example;",
        "",
        "import java.util.Arrays;",
        f"import u2rosv2.platform.{ident}.Robot;",
        "",
        "public final class Main {",
        f"    private static final byte[] WS_GUEST = new byte[]{{{b_lit(ws['guest'])}}};",
        f"    private static final byte[] WS_WIRE = new byte[]{{{b_lit(ws['wire'])}}};",
        f"    private static final byte[] WS_BAD = new byte[]{{{b_lit(ws['bad_wire'])}}};",
        "",
        "    private static void checkObs(byte[] frame) {",
        "        Robot.ObservationRecord expected = Robot.ObservationRecord.sample();",
        "        Robot.ObservationRecord actual = Robot.ObservationRecord.decode(frame);",
        '        if (actual == null) throw new RuntimeException("decode");',
        "        byte[] trunc = new byte[frame.length - 1];",
        "        System.arraycopy(frame, 0, trunc, 0, trunc.length);",
        '        if (Robot.ObservationRecord.decode(trunc) != null) throw new RuntimeException("trunc");',
    ]
    for r in offsets:
        fname = safe_field_name("java", r["name"])
        j.append(f'        if (actual.{fname} != expected.{fname}) throw new RuntimeException("{fname}");')
    j += [
        "    }",
        "",
        "    public static void main(String[] args) {",
        "        byte[] sf = Robot.sampleFrame();",
        "        checkObs(sf);",
    ]
    if big is not None:
        j.append(f"        checkObs(new byte[]{{{b_lit(big)}}});")
    j += [
        f"        byte[] reenc = new byte[{len(sample)}];",
        "        int rn = Robot.ObservationRecord.sample().encode(reenc);",
        '        if (rn != sf.length || !Arrays.equals(reenc, sf)) throw new RuntimeException("encode");',
        "",
        "        byte[] payload = new byte[]{(byte)0x11, (byte)0x22, (byte)0x33, (byte)0x44};",
        "        byte[] env = new byte[12];",
        '        if (Robot.DriverEnvelope.encodeCommand(42L, payload, env) != 12) throw new RuntimeException("env enc");',
        "        long seq = Robot.DriverEnvelope.decodeFeedbackSeq(env);",
        "        byte[] back = Robot.DriverEnvelope.decodeFeedbackPayload(env);",
        '        if (seq != 42L || !Arrays.equals(back, payload)) throw new RuntimeException("env dec");',
        "        byte[] shortEnv = new byte[7];",
        '        if (Robot.DriverEnvelope.decodeFeedbackPayload(shortEnv) != null) throw new RuntimeException("short");',
        "",
        "        Robot.RobotClient client = new Robot.RobotClient(0, 0L);",
        '        if (client.version() != Robot.DEFAULT_VERSION) throw new RuntimeException("version");',
        f'        if (client.profile() != {"Robot.DEFAULT_PROFILE_ID" if has_prof else "0"}) throw new RuntimeException("profile");',
        f"        byte[] gbuf = new byte[{len(ws['guest']) + 64}];",
        f"        byte[] wbuf = new byte[{len(ws['wire']) + 64}];",
        f"        int gw = client.decodeWire({ws['type_id']}, false, WS_WIRE, gbuf);",
        '        if (gw != WS_GUEST.length) throw new RuntimeException("decodeWire len");',
        '        for (int i = 0; i < gw; ++i) if (gbuf[i] != WS_GUEST[i]) throw new RuntimeException("decodeWire data");',
        f"        int ww = client.encodeWire({ws['type_id']}, false, Arrays.copyOf(gbuf, gw), wbuf);",
        '        if (ww != WS_WIRE.length) throw new RuntimeException("encodeWire len");',
        '        for (int i = 0; i < ww; ++i) if (wbuf[i] != WS_WIRE[i]) throw new RuntimeException("encodeWire data");',
        f'        if (client.decodeWire({ws["type_id"]}, false, WS_BAD, gbuf) >= 0) throw new RuntimeException("badWire");',
    ]
    if has_rt:
        j += [
            f'        if (client.rtValidate((long)({ws["type_id"]}) & 0xffffffffL, WS_WIRE, gbuf) < 0) throw new RuntimeException("rtValidate");',
            f"        client.rtCompute((long)({ws['type_id']}) & 0xffffffffL, Arrays.copyOf(WS_WIRE, Math.min(WS_WIRE.length, 168)), gbuf);",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    j += [
        f'        if (Robot.DOMAIN_DOF != {pm["domain_dof"]} || Robot.DOMAIN_CONTROL_HZ != {pm["domain_control_hz"]} || Robot.{pm["domain_enums"][0]["name"]} != {pm["domain_enums"][0]["value"]}) throw new RuntimeException("dom_meta");',
        f'        if (Robot.WIRE_TYPE_COUNT != {pm["wire_type_count"]} || Robot.OFFICIAL_RECORD_COUNT != {pm["official_record_count"]} || Robot.ROUTE_COUNT != {pm["route_count"]}) throw new RuntimeException("parity");',
        '        if (Robot.hasOfficialRecord("__wros_nonexistent__") || Robot.hasRoute("/__wros_nonexistent__")) throw new RuntimeException("neg");',
        *([f'        if (!Robot.hasOfficialRecord({c_string_literal(pm["record_names"][0])})) throw new RuntimeException("rec");'] if pm["record_names"] else []),
        *([f'        if (!Robot.hasRoute({c_string_literal(pm["route_endpoints"][0])})) throw new RuntimeException("route");'] if pm["route_endpoints"] else []),
        *([f'        if (!Robot.hasNativeMethod({c_string_literal(pm["native_methods"][0])}) || Robot.hasNativeMethod("__wros_nonexistent__")) throw new RuntimeException("nm");'] if pm["native_methods"] else []),
        *([f'        if (!Robot.hasNativeGroup({c_string_literal(pm["native_groups"][0])})) throw new RuntimeException("ng");'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        j += [
            "        {",
            f"            Robot.{sp} sub = new Robot.{sp}(client);",
            f"            Robot.{rp} cmd = Robot.{rp}.sample();",
            f"            Robot.{rp} bad = Robot.{rp}.sample(); bad.{f0['camel']} = {f0['invalid']};",
            "            byte[] w24 = new byte[24]; byte[] rb = new byte[32];",
            '            if (bad.validate() || bad.encode(w24) >= 0) throw new RuntimeException("bad_val");',
            f'            if (sub.{mc}(bad, rb) != -22 || sub.nextSeq != 1L) throw new RuntimeException("sub_bad");',
            '            if (!cmd.validate() || cmd.encode(w24) != 24) throw new RuntimeException("cmd_enc");',
            f'            Robot.{rp} dec = Robot.{rp}.decode(w24); if (dec == null || dec.{f0["camel"]} != cmd.{f0["camel"]}) throw new RuntimeException("cmd_dec");',
            f'            if (Robot.{rp}.decode(Arrays.copyOf(w24, 23)) != null) throw new RuntimeException("trunc24");',
            "            w24[0] = (byte)(w24[0] ^ 0xff);",
            f'            if (Robot.{rp}.decode(w24) != null) throw new RuntimeException("magic24");',
            f'            if (sub.{mc}(cmd, rb) >= 0 || sub.nextSeq != 2L) throw new RuntimeException("sub_ok");',
            "        }",
        ]
    j += [
        "        byte[] batch48 = new byte[48];",
        f"        Robot.{r1['name']} b1 = Robot.{r1['name']}.sample(); Robot.{r3['name']} b3 = Robot.{r3['name']}.sample();",
        "        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];",
        '        if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) throw new RuntimeException("batch48");',
        "        System.arraycopy(bw1, 0, batch48, 0, 24); System.arraycopy(bw3, 0, batch48, 24, 24);",
        '        if (Robot.agpPageCount(48L, 24) != 2L) throw new RuntimeException("agp_cnt");',
        "        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];",
        '        if (Robot.AgpPage.encode(1, 48L, 0, bw1, ap0) != 48 || Robot.AgpPage.encode(1, 48L, 24, bw3, ap1) != 48) throw new RuntimeException("ap_enc");',
        '        if (Robot.AgpPage.encode(1, 48L, 25, bw1, ap0) >= 0) throw new RuntimeException("ap_ovf");',
        "        Robot.AgpPage dp0 = Robot.AgpPage.decode(ap0); Robot.AgpPage dp1 = Robot.AgpPage.decode(ap1);",
        '        if (dp0 == null || dp1 == null || dp0.flags != 1 || dp0.totalLen != 48L || dp0.payload.length != 24 || dp1.pageOffset != 24) throw new RuntimeException("ap_dec");',
        "        System.arraycopy(dp0.payload, 0, reasm, 0, 24); System.arraycopy(dp1.payload, 0, reasm, 24, 24);",
        f"        Robot.{r1['name']} d1 = Robot.{r1['name']}.decode(Arrays.copyOfRange(reasm, 0, 24));",
        f"        Robot.{r3['name']} d3 = Robot.{r3['name']}.decode(Arrays.copyOfRange(reasm, 24, 48));",
        f'        if (d1 == null || d3 == null || d1.{r1["fields"][0]["camel"]} != b1.{r1["fields"][0]["camel"]} || d3.{r3["fields"][0]["camel"]} != b3.{r3["fields"][0]["camel"]}) throw new RuntimeException("reasm");',
        '        if (Robot.AgpPage.decode(Arrays.copyOf(ap0, 23)) != null) throw new RuntimeException("agp short");',
        "        ap0[0] = (byte)0x42;",
        '        if (Robot.AgpPage.decode(ap0) != null) throw new RuntimeException("agp magic");',
        '        if (Robot.MUJOCO_SUBMIT_BYTES != 288 || Robot.MUJOCO_RESULT_BYTES != 40 || !Robot.mujocoAdmitTargetMrad(500) || Robot.mujocoAdmitTargetMrad(2000)) throw new RuntimeException("mj_meta");',
        '        if (Robot.mujocoComputePdMilli(500, 100, 200) != 780 || Robot.mujocoComputePdMilli(-500, 100, 200) != -1000) throw new RuntimeException("mj_pd");',
        "        byte[] mjBuf = new byte[288];",
        '        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 2000, mjBuf) >= 0) throw new RuntimeException("mj_rej");',
        '        if (Robot.mujocoEncodeDriverSubmit(7L, 1000000L, 500, mjBuf) != 288 || (mjBuf[262] & 0xff) != 0xe0 || (mjBuf[263] & 0xff) != 0x3f) throw new RuntimeException("mj_enc");',
        "        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;",
        "        Robot.MujocoDriverResult mjDec = Robot.mujocoDecodeDriverResult(mjR40);",
        '        if (mjDec == null || mjDec.remoteStatus != 0L || mjDec.bodyLen != 16L || mjDec.echoedSeq != 7L) throw new RuntimeException("mj_dec");',
        '        if (Robot.mujocoDecodeDriverResult(Arrays.copyOf(mjR40, 23)) != null) throw new RuntimeException("mj_short");',
    ]
    j += ["    }", "}", ""]
    out[f"src/examples/{p}/java/Main.java"] = "\n".join(j)

    # Kotlin (`Main.kt`)
    def kt_bytes(bs: bytes) -> str:
        return ", ".join(f"0x{b:02x}.toByte()" for b in bs)

    k = [
        f"// Complete {p} Kotlin (TeaVM) guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "package example",
        "",
        f"import u2rosv2.platform.{ident}.*",
        "",
        f"private val wsGuest = byteArrayOf({kt_bytes(ws['guest'])})",
        f"private val wsWire = byteArrayOf({kt_bytes(ws['wire'])})",
        f"private val wsBad = byteArrayOf({kt_bytes(ws['bad_wire'])})",
        "",
        "private fun checkObs(frame: ByteArray) {",
        "    val expected = Robot.ObservationRecord.sample()",
        '    val actual = Robot.ObservationRecord.decode(frame) ?: error("decode")',
        '    if (Robot.ObservationRecord.decode(frame.copyOf(frame.size - 1)) != null) error("trunc")',
    ]
    for r in offsets:
        fname = safe_field_name("java", r["name"])
        k.append(f'    if (actual.{fname} != expected.{fname}) error("{fname}")')
    k += [
        "}",
        "",
        "fun main() {",
        "    val sf = Robot.sampleFrame()",
        "    checkObs(sf)",
    ]
    if big is not None:
        k.append(f"    checkObs(byteArrayOf({kt_bytes(big)}))")
    k += [
        f"    val reenc = ByteArray({len(sample)})",
        "    val rn = Robot.ObservationRecord.sample().encode(reenc)",
        '    if (rn != sf.size || !reenc.contentEquals(sf)) error("encode")',
        "",
        "    val payload = byteArrayOf(0x11.toByte(), 0x22.toByte(), 0x33.toByte(), 0x44.toByte())",
        "    val env = ByteArray(12)",
        '    if (Robot.DriverEnvelope.encodeCommand(42L, payload, env) != 12) error("env enc")',
        "    val seq = Robot.DriverEnvelope.decodeFeedbackSeq(env)",
        '    val back = Robot.DriverEnvelope.decodeFeedbackPayload(env) ?: error("env dec")',
        '    if (seq != 42L || !back.contentEquals(payload)) error("env cmp")',
        '    if (Robot.DriverEnvelope.decodeFeedbackPayload(ByteArray(7)) != null) error("short")',
        "",
        "    val client = KotlinRobotClient(0, 0L)",
        '    if (client.version() != Robot.DEFAULT_VERSION) error("version")',
        f'    if (client.profile() != {"Robot.DEFAULT_PROFILE_ID" if has_prof else "0"}) error("profile")',
        f"    val gbuf = ByteArray({len(ws['guest']) + 64})",
        f"    val wbuf = ByteArray({len(ws['wire']) + 64})",
        f"    val gw = client.decodeWire({ws['type_id']}, false, wsWire, gbuf)",
        '    if (gw != wsGuest.size || !gbuf.copyOf(gw).contentEquals(wsGuest)) error("decodeWire")',
        f"    val ww = client.encodeWire({ws['type_id']}, false, gbuf.copyOf(gw), wbuf)",
        '    if (ww != wsWire.size || !wbuf.copyOf(ww).contentEquals(wsWire)) error("encodeWire")',
        f'    if (client.decodeWire({ws["type_id"]}, false, wsBad, gbuf) >= 0) error("badWire")',
    ]
    if has_rt:
        k += [
            f'    if (client.rtValidate({ws["type_id"]}L, wsWire, gbuf) < 0) error("rtValidate")',
            f"    client.rtCompute({ws['type_id']}L, wsWire.copyOf(minOf(wsWire.size, 168)), gbuf)",
        ]
    k += [
        f'    if (KotlinDomainSpec.dof != {pm["domain_dof"]} || KotlinDomainSpec.controlHz != {pm["domain_control_hz"]} || Robot.{pm["domain_enums"][0]["name"]} != {pm["domain_enums"][0]["value"]}) error("dom_meta")',
        f'    if (client.wireTypeCount != {pm["wire_type_count"]} || client.officialRecordCount != {pm["official_record_count"]} || client.routeCount != {pm["route_count"]}) error("parity")',
        '    if (client.hasOfficialRecord("__wros_nonexistent__") || client.hasRoute("/__wros_nonexistent__")) error("neg")',
        *([f'    if (!client.hasOfficialRecord({c_string_literal(pm["record_names"][0])})) error("rec")'] if pm["record_names"] else []),
        *([f'    if (!client.hasRoute({c_string_literal(pm["route_endpoints"][0])})) error("route")'] if pm["route_endpoints"] else []),
        *([f'    if (!client.hasNativeMethod({c_string_literal(pm["native_methods"][0])}) || client.hasNativeMethod("__wros_nonexistent__")) error("nm")'] if pm["native_methods"] else []),
        *([f'    if (!client.hasNativeGroup({c_string_literal(pm["native_groups"][0])})) error("ng")'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        k += [
            "    run {",
            f"        val sub = Kotlin{sp}(client)",
            f"        val cmd = Robot.{rp}.sample()",
            f"        val bad = Robot.{rp}.sample(); bad.{f0['camel']} = {f0['invalid']}",
            "        val w24 = ByteArray(24); val rb = ByteArray(32)",
            '        if (bad.validate() || bad.encode(w24) >= 0) error("bad_val")',
            f'        if (sub.{mc}(bad, rb) != -22 || sub.nextSeq != 1L) error("sub_bad")',
            '        if (!cmd.validate() || cmd.encode(w24) != 24) error("cmd_enc")',
            f'        val dec = Robot.{rp}.decode(w24) ?: error("cmd_dec")',
            f'        if (dec.{f0["camel"]} != cmd.{f0["camel"]}) error("cmp")',
            f'        if (Robot.{rp}.decode(w24.copyOf(23)) != null) error("trunc24")',
            "        w24[0] = (w24[0].toInt() xor 0xff).toByte()",
            f'        if (Robot.{rp}.decode(w24) != null) error("magic24")',
            f'        if (sub.{mc}(cmd, rb) >= 0 || sub.nextSeq != 2L) error("sub_ok")',
            "    }",
        ]
    k += [
        "    val bw1 = ByteArray(24); val bw3 = ByteArray(24)",
        f"    val b1 = Robot.{r1['name']}.sample(); val b3 = Robot.{r3['name']}.sample()",
        '    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) error("batch48")',
        '    if (client.agpPageCount(48L, 24) != 2L) error("agp_cnt")',
        "    val ap0 = ByteArray(48); val ap1 = ByteArray(48)",
        '    if (client.encodeAgpPage(1, 48L, 0, bw1, ap0) != 48 || client.encodeAgpPage(1, 48L, 24, bw3, ap1) != 48) error("ap_enc")',
        '    if (client.encodeAgpPage(1, 48L, 25, bw1, ap0) >= 0) error("ap_ovf")',
        '    val dp0 = client.decodeAgpPage(ap0) ?: error("ap_dec0")',
        '    val dp1 = client.decodeAgpPage(ap1) ?: error("ap_dec1")',
        '    if (dp0.flags != 1 || dp0.totalLen != 48L || dp0.payload.size != 24 || dp1.pageOffset != 24) error("ap_hdr")',
        f'    val d1 = Robot.{r1["name"]}.decode(dp0.payload) ?: error("d1")',
        f'    val d3 = Robot.{r3["name"]}.decode(dp1.payload) ?: error("d3")',
        f'    if (d1.{r1["fields"][0]["camel"]} != b1.{r1["fields"][0]["camel"]} || d3.{r3["fields"][0]["camel"]} != b3.{r3["fields"][0]["camel"]}) error("reasm")',
        '    if (client.decodeAgpPage(ap0.copyOf(23)) != null) error("agp short")',
        "    ap0[0] = 0x42.toByte()",
        '    if (client.decodeAgpPage(ap0) != null) error("agp magic")',
        '    if (client.mujocoSubmitBytes != 288 || !client.mujocoAdmitTargetMrad(500) || client.mujocoAdmitTargetMrad(2000)) error("mj_meta")',
        '    if (client.mujocoComputePdMilli(500, 100, 200) != 780 || client.mujocoComputePdMilli(-500, 100, 200) != -1000) error("mj_pd")',
        "    val mjBuf = ByteArray(288)",
        '    if (client.mujocoEncodeDriverSubmit(7L, 1000000L, 2000, mjBuf) >= 0) error("mj_rej")',
        '    if (client.mujocoEncodeDriverSubmit(7L, 1000000L, 500, mjBuf) != 288 || (mjBuf[262].toInt() and 0xff) != 0xe0 || (mjBuf[263].toInt() and 0xff) != 0x3f) error("mj_enc")',
        "    val mjR40 = ByteArray(40); mjR40[8] = 16.toByte(); mjR40[16] = 7.toByte()",
        '    val mjDec = client.mujocoDecodeDriverResult(mjR40) ?: error("mj_dec")',
        '    if (mjDec.remoteStatus != 0L || mjDec.bodyLen != 16L || mjDec.echoedSeq != 7L) error("mj_dec_v")',
        '    if (client.mujocoDecodeDriverResult(mjR40.copyOf(23)) != null) error("mj_short")',
    ]
    k += ["}", ""]
    out[f"src/examples/{p}/kotlin/Main.kt"] = "\n".join(k)


def _emit_dotnet_ex(p: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    # C# (`Program.cs`)
    cs = [
        f"// Complete {p} C# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "using System;",
        "using UwRosV2.Platform;",
        "",
        "internal static class Program {",
        f"    private static readonly byte[] WsGuest = new byte[]{{{', '.join(f'0x{b:02x}' for b in ws['guest'])}}};",
        f"    private static readonly byte[] WsWire = new byte[]{{{', '.join(f'0x{b:02x}' for b in ws['wire'])}}};",
        f"    private static readonly byte[] WsBad = new byte[]{{{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}}};",
        "",
        "    private static bool BytesEq(byte[] a, int alen, byte[] b) {",
        "        if (alen != b.Length) return false;",
        "        for (int i = 0; i < alen; ++i) if (a[i] != b[i]) return false;",
        "        return true;",
        "    }",
        "",
        "    private static bool CheckObs(byte[] frame) {",
        "        ObservationRecord expected = ObservationRecord.Sample();",
        "        ObservationRecord actual = ObservationRecord.Decode(frame);",
        "        if (actual == null) return false;",
        "        byte[] trunc = new byte[frame.Length - 1];",
        "        Array.Copy(frame, 0, trunc, 0, trunc.Length);",
        "        if (ObservationRecord.Decode(trunc) != null) return false;",
    ]
    for r in offsets:
        fn = pascal_case(r["name"])
        cs.append(f"        if (actual.{fn} != expected.{fn}) return false;")
    cs += [
        "        return true;",
        "    }",
        "",
        "    public static int Main() {",
        "        byte[] sf = Observation.SampleFrame();",
        "        if (!CheckObs(sf)) return 1;",
    ]
    if big is not None:
        cs.append(f"        if (!CheckObs(new byte[]{{{', '.join(f'0x{b:02x}' for b in big)}}})) return 2;")
    cs += [
        f"        byte[] reenc = new byte[{len(sample)}];",
        "        int rn = ObservationRecord.Sample().Encode(reenc);",
        "        if (rn != sf.Length || !BytesEq(reenc, rn, sf)) return 3;",
        "",
        "        byte[] payload = new byte[]{0x11, 0x22, 0x33, 0x44};",
        "        byte[] env = new byte[12];",
        "        if (DriverEnvelope.EncodeCommand(42UL, payload, env) != 12) return 4;",
        "        ulong seq; byte[] back;",
        "        if (!DriverEnvelope.DecodeFeedback(env, out seq, out back) || seq != 42UL || !BytesEq(back, back.Length, payload)) return 5;",
        "        if (DriverEnvelope.DecodeFeedback(new byte[7], out seq, out back)) return 6;",
        "",
        "        RobotClient client = new RobotClient(0u, 0UL);",
        "        if (client.Version() != RobotClient.DefaultVersion) return 7;",
        f"        if (client.Profile() != {'RobotClient.DefaultProfileId' if has_prof else '0u'}) return 8;",
        f"        byte[] gbuf = new byte[{len(ws['guest']) + 64}];",
        f"        byte[] wbuf = new byte[{len(ws['wire']) + 64}];",
        "        int gw = 0, ww = 0;",
        f"        if (client.DecodeWire({ws['type_id']}u, false, WsWire, gbuf, out gw) != 0u || !BytesEq(gbuf, gw, WsGuest)) return 9;",
        "        byte[] decSlice = new byte[gw]; Array.Copy(gbuf, 0, decSlice, 0, gw);",
        f"        if (client.EncodeWire({ws['type_id']}u, false, decSlice, wbuf, out ww) != 0u || !BytesEq(wbuf, ww, WsWire)) return 10;",
        f"        if (client.DecodeWire({ws['type_id']}u, false, WsBad, gbuf, out gw) == 0u) return 11;",
    ]
    if has_rt:
        cs += [
            f"        if (client.RtValidate({ws['type_id']}UL, WsWire, gbuf, out gw) != 0u) return 12;",
            f"        byte[] rtIn = new byte[Math.Min(WsWire.Length, 168)]; Array.Copy(WsWire, 0, rtIn, 0, rtIn.Length);",
            f"        client.RtCompute({ws['type_id']}UL, rtIn, gbuf, out gw);",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    cs += [
        f"        if (DomainSpec.DomainDof != {pm['domain_dof']} || DomainSpec.DomainControlHz != {pm['domain_control_hz']} || DomainSpec.{pm['domain_enums'][0]['name']} != {pm['domain_enums'][0]['value']}) return 12;",
        f"        if (RobotClient.WireTypeCount != {pm['wire_type_count']} || RobotClient.OfficialRecordCount != {pm['official_record_count']} || RobotClient.RouteCount != {pm['route_count']}) return 13;",
        '        if (RobotClient.HasOfficialRecord("__wros_nonexistent__") || RobotClient.HasRoute("/__wros_nonexistent__")) return 14;',
        *([f"        if (!RobotClient.HasOfficialRecord({c_string_literal(pm['record_names'][0])})) return 15;"] if pm["record_names"] else []),
        *([f"        if (!RobotClient.HasRoute({c_string_literal(pm['route_endpoints'][0])})) return 16;"] if pm["route_endpoints"] else []),
        *([f"        if (!MujocoProtocol.HasNativeMethod({c_string_literal(pm['native_methods'][0])}) || MujocoProtocol.HasNativeMethod(\"__wros_nonexistent__\")) return 17;"] if pm["native_methods"] else []),
        *([f"        if (!MujocoProtocol.HasNativeGroup({c_string_literal(pm['native_groups'][0])})) return 18;"] if pm["native_groups"] else []),
    ]
    csec = 19
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mp = sub["method_pascal"]
        f0 = rec["fields"][0]
        cs += [
            "        {",
            f"            {sp} sub = new {sp}(client);",
            f"            {rp} cmd = {rp}.Sample();",
            f"            {rp} bad = {rp}.Sample(); bad.{f0['pascal']} = {f0['invalid']};",
            "            byte[] w24 = new byte[24]; byte[] rb = new byte[32]; int rw = 0;",
            f"            if (bad.Validate() || bad.Encode(w24) >= 0) return {csec};",
            f"            if (sub.{mp}(bad, rb, out rw) != 22u || sub.NextSeq != 1UL) return {csec + 1};",
            f"            if (!cmd.Validate() || cmd.Encode(w24) != 24) return {csec + 2};",
            f"            {rp} drec = {rp}.Decode(w24);",
            f"            if (drec == null || drec.{f0['pascal']} != cmd.{f0['pascal']}) return {csec + 3};",
            f"            byte[] t23 = new byte[23]; Array.Copy(w24, 0, t23, 0, 23);",
            f"            if ({rp}.Decode(t23) != null) return {csec + 4};",
            "            w24[0] ^= 0xff;",
            f"            if ({rp}.Decode(w24) != null) return {csec + 5};",
            f"            if (sub.{mp}(cmd, rb, out rw) == 0u || sub.NextSeq != 2UL) return {csec + 6};",
            "        }",
        ]
        csec += 7
    cs += [
        "        byte[] bw1 = new byte[24]; byte[] bw3 = new byte[24];",
        f"        {r1['name']} b1 = {r1['name']}.Sample(); {r3['name']} b3 = {r3['name']}.Sample();",
        f"        if (b1.Encode(bw1) != 24 || b3.Encode(bw3) != 24) return {csec};",
        "        byte[] ap0 = new byte[48]; byte[] ap1 = new byte[48]; byte[] reasm = new byte[48];",
        f"        if (RobotClient.AgpPageCount(48UL, 24u) != 2UL) return {csec + 1};",
        f"        if (AgpPage.Encode(1u, 48UL, 0u, bw1, ap0) != 48 || AgpPage.Encode(1u, 48UL, 24u, bw3, ap1) != 48) return {csec + 2};",
        f"        if (AgpPage.Encode(1u, 48UL, 25u, bw1, ap0) >= 0) return {csec + 3};",
        "        AgpPage dp0 = AgpPage.Decode(ap0); AgpPage dp1 = AgpPage.Decode(ap1);",
        f"        if (dp0 == null || dp1 == null || dp0.Flags != 1u || dp0.TotalLen != 48UL || dp0.Payload.Length != 24 || dp1.PageOffset != 24u) return {csec + 4};",
        "        Array.Copy(dp0.Payload, 0, reasm, 0, 24); Array.Copy(dp1.Payload, 0, reasm, 24, 24);",
        "        byte[] sl1 = new byte[24]; byte[] sl3 = new byte[24];",
        "        Array.Copy(reasm, 0, sl1, 0, 24); Array.Copy(reasm, 24, sl3, 0, 24);",
        f"        {r1['name']} d1 = {r1['name']}.Decode(sl1); {r3['name']} d3 = {r3['name']}.Decode(sl3);",
        f"        if (d1 == null || d3 == null || d1.{r1['fields'][0]['pascal']} != b1.{r1['fields'][0]['pascal']} || d3.{r3['fields'][0]['pascal']} != b3.{r3['fields'][0]['pascal']}) return {csec + 5};",
        "        byte[] apShort = new byte[23]; Array.Copy(ap0, 0, apShort, 0, 23);",
        f"        if (AgpPage.Decode(apShort) != null) return {csec + 6};",
        "        ap0[0] = 0x42;",
        f"        if (AgpPage.Decode(ap0) != null) return {csec + 7};",
        f"        if (MujocoProtocol.SubmitBytes != 288 || MujocoProtocol.ResultBytes != 40 || !MujocoProtocol.AdmitTargetMrad(500) || MujocoProtocol.AdmitTargetMrad(2000)) return {csec + 8};",
        f"        if (MujocoProtocol.ComputePdMilli(500, 100, 200) != 780 || MujocoProtocol.ComputePdMilli(-500, 100, 200) != -1000) return {csec + 9};",
        "        byte[] mjBuf = new byte[288];",
        f"        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf) >= 0) return {csec + 10};",
        f"        if (MujocoProtocol.EncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) return {csec + 11};",
        "        byte[] mjR40 = new byte[40]; mjR40[8] = 16; mjR40[16] = 7;",
        "        MujocoDriverResult mjDec = MujocoProtocol.DecodeDriverResult(mjR40);",
        f"        if (mjDec == null || mjDec.RemoteStatus != 0UL || mjDec.BodyLen != 16UL || mjDec.EchoedSeq != 7UL) return {csec + 12};",
        "        byte[] mjShort = new byte[23]; Array.Copy(mjR40, 0, mjShort, 0, 23);",
        f"        if (MujocoProtocol.DecodeDriverResult(mjShort) != null) return {csec + 13};",
    ]
    cs += ["        return 0;", "    }", "}", ""]
    out[f"src/examples/{p}/csharp/Program.cs"] = "\n".join(cs)

    # F# (`Program.fs`)
    fs = [
        f"// Complete {p} F# guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "module Program",
        "open UwRosV2.PlatformObservation",
        "open UwRosV2.PlatformRobot",
        "",
        f"let wsGuest = [| {'; '.join(f'0x{b:02x}uy' for b in ws['guest'])} |]",
        f"let wsWire = [| {'; '.join(f'0x{b:02x}uy' for b in ws['wire'])} |]",
        f"let wsBad = [| {'; '.join(f'0x{b:02x}uy' for b in ws['bad_wire'])} |]",
        "",
        "let checkObs (frame: byte array) =",
        "    let expected = sampleObservation ()",
        '    match decodeObservation frame with',
        '    | None -> failwith "decode"',
        "    | Some actual ->",
    ]
    for r in offsets:
        fn = pascal_case(r["name"])
        fs.append(f'        if actual.{fn} <> expected.{fn} then failwith "{fn}"')
    fs += [
        '    if (decodeObservation frame.[0 .. frame.Length - 2]).IsSome then failwith "trunc"',
        "",
        "[<EntryPoint>]",
        "let main _ =",
        "    checkObs sampleFrame",
    ]
    if big is not None:
        fs.append(f"    checkObs [| {'; '.join(f'0x{b:02x}uy' for b in big)} |]")
    fs += [
        f"    let reenc = Array.zeroCreate<byte> {len(sample)}",
        "    let rn = encodeObservation (sampleObservation ()) reenc",
        '    if rn <> sampleFrame.Length || reenc <> sampleFrame then failwith "encode"',
        "",
        "    let payload = [| 0x11uy; 0x22uy; 0x33uy; 0x44uy |]",
        "    let env = Array.zeroCreate<byte> 12",
        '    if encodeCommandEnvelope 42UL payload env <> 12 then failwith "env enc"',
        "    match decodeFeedbackEnvelope env with",
        '    | Some (seq, back) when seq = 42UL && back = payload -> ()',
        '    | _ -> failwith "env dec"',
        '    if (decodeFeedbackEnvelope (Array.zeroCreate<byte> 7)).IsSome then failwith "short"',
        "",
        "    let client = RobotClient(0u, 0UL)",
        '    if client.Version() <> defaultVersion then failwith "version"',
        f'    if client.Profile() <> {"defaultProfileId" if has_prof else "0u"} then failwith "profile"',
        f"    let gbuf = Array.zeroCreate<byte> {len(ws['guest']) + 64}",
        f"    let wbuf = Array.zeroCreate<byte> {len(ws['wire']) + 64}",
        f"    let (st1, gw) = client.DecodeWire({ws['type_id']}u, false, wsWire, gbuf)",
        '    if st1 <> 0u || gw <> wsGuest.Length || gbuf.[0 .. gw - 1] <> wsGuest then failwith "decodeWire"',
        f"    let (st2, ww) = client.EncodeWire({ws['type_id']}u, false, gbuf.[0 .. gw - 1], wbuf)",
        '    if st2 <> 0u || ww <> wsWire.Length || wbuf.[0 .. ww - 1] <> wsWire then failwith "encodeWire"',
        f'    let (st3, _) = client.DecodeWire({ws["type_id"]}u, false, wsBad, gbuf)',
        '    if st3 = 0u then failwith "badWire"',
    ]
    if has_rt:
        fs += [
            f'    let (st4, _) = client.RtValidate({ws["type_id"]}UL, wsWire, gbuf)',
            '    if st4 <> 0u then failwith "rtValidate"',
            f"    ignore (client.RtCompute({ws['type_id']}UL, wsWire.[0 .. min wsWire.Length 168 - 1], gbuf))",
        ]
    fs += [
        f'    if domainDof <> {pm["domain_dof"]} || domainControlHz <> {pm["domain_control_hz"]} || {pm["domain_enums"][0]["name"]} <> {pm["domain_enums"][0]["value"]} then failwith "dom_meta"',
        f'    if wireTypeCount <> {pm["wire_type_count"]} || officialRecordCount <> {pm["official_record_count"]} || routeCount <> {pm["route_count"]} then failwith "parity"',
        '    if hasOfficialRecord "__wros_nonexistent__" || hasRoute "/__wros_nonexistent__" then failwith "neg"',
        *([f'    if not (hasOfficialRecord {c_string_literal(pm["record_names"][0])}) then failwith "rec"'] if pm["record_names"] else []),
        *([f'    if not (hasRoute {c_string_literal(pm["route_endpoints"][0])}) then failwith "route"'] if pm["route_endpoints"] else []),
        *([f'    if not (hasNativeMethod {c_string_literal(pm["native_methods"][0])}) || hasNativeMethod "__wros_nonexistent__" then failwith "nm"'] if pm["native_methods"] else []),
        *([f'    if not (hasNativeGroup {c_string_literal(pm["native_groups"][0])}) then failwith "ng"'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mp = sub["method_pascal"]
        f0 = rec["fields"][0]
        fs += [
            f"    let sub_{sp} = {sp}(client)",
            f"    let cmd_{sp} = {rp}.Sample()",
            f"    let bad_{sp} = {{ cmd_{sp} with {f0['pascal']} = {f0['invalid']} }}",
            f"    let w24_{sp} = Array.zeroCreate<byte> 24",
            f"    let rb_{sp} = Array.zeroCreate<byte> 32",
            f'    if bad_{sp}.Validate() || bad_{sp}.Encode(w24_{sp}) >= 0 then failwith "bad_val"',
            f'    let (bst_{sp}, _) = sub_{sp}.{mp}(bad_{sp}, rb_{sp})',
            f'    if bst_{sp} <> 22u || sub_{sp}.NextSeq <> 1UL then failwith "sub_bad"',
            f'    if not (cmd_{sp}.Validate()) || cmd_{sp}.Encode(w24_{sp}) <> 24 then failwith "cmd_enc"',
            f'    match {rp}.Decode(w24_{sp}) with',
            f'    | Some d when d.{f0["pascal"]} = cmd_{sp}.{f0["pascal"]} -> ()',
            '    | _ -> failwith "cmd_dec"',
            f'    if ({rp}.Decode(w24_{sp}.[0 .. 22])).IsSome then failwith "trunc24"',
            f"    w24_{sp}.[0] <- w24_{sp}.[0] ^^^ 0xffuy",
            f'    if ({rp}.Decode(w24_{sp})).IsSome then failwith "magic24"',
            f'    let (ost_{sp}, _) = sub_{sp}.{mp}(cmd_{sp}, rb_{sp})',
            f'    if ost_{sp} = 0u || sub_{sp}.NextSeq <> 2UL then failwith "sub_ok"',
        ]
    fs += [
        "    let bw1 = Array.zeroCreate<byte> 24",
        "    let bw3 = Array.zeroCreate<byte> 24",
        f"    let b1 = {r1['name']}.Sample()",
        f"    let b3 = {r3['name']}.Sample()",
        '    if b1.Encode(bw1) <> 24 || b3.Encode(bw3) <> 24 then failwith "batch48"',
        '    if agpPageCount 48UL 24u <> 2UL then failwith "agp_cnt"',
        "    let ap0 = Array.zeroCreate<byte> 48",
        "    let ap1 = Array.zeroCreate<byte> 48",
        '    if encodeAgpPage 1u 48UL 0u bw1 ap0 <> 48 || encodeAgpPage 1u 48UL 24u bw3 ap1 <> 48 then failwith "ap_enc"',
        '    if encodeAgpPage 1u 48UL 25u bw1 ap0 >= 0 then failwith "ap_ovf"',
        "    match (decodeAgpPage ap0, decodeAgpPage ap1) with",
        '    | (Some dp0, Some dp1) when dp0.Flags = 1u && dp0.TotalLen = 48UL && dp0.Payload.Length = 24 && dp1.PageOffset = 24u ->',
        "        let reasm = Array.append dp0.Payload dp1.Payload",
        f"        match ({r1['name']}.Decode(reasm.[0 .. 23]), {r3['name']}.Decode(reasm.[24 .. 47])) with",
        f'        | (Some d1, Some d3) when d1.{r1["fields"][0]["pascal"]} = b1.{r1["fields"][0]["pascal"]} && d3.{r3["fields"][0]["pascal"]} = b3.{r3["fields"][0]["pascal"]} -> ()',
        '        | _ -> failwith "reasm"',
        '    | _ -> failwith "ap_dec"',
        '    if (decodeAgpPage ap0.[0 .. 22]).IsSome then failwith "agp short"',
        "    ap0.[0] <- 0x42uy",
        '    if (decodeAgpPage ap0).IsSome then failwith "agp magic"',
        '    if mujocoSubmitBytes <> 288 || mujocoResultBytes <> 40 || not (mujocoAdmitTargetMrad 500) || mujocoAdmitTargetMrad 2000 then failwith "mj_meta"',
        '    if mujocoComputePdMilli 500 100 200 <> 780 || mujocoComputePdMilli -500 100 200 <> -1000 then failwith "mj_pd"',
        "    let mjBuf = Array.zeroCreate<byte> 288",
        '    if mujocoEncodeDriverSubmit 7UL 1000000UL 2000 mjBuf >= 0 then failwith "mj_rej"',
        '    if mujocoEncodeDriverSubmit 7UL 1000000UL 500 mjBuf <> 288 || mjBuf.[262] <> 0xe0uy || mjBuf.[263] <> 0x3fuy then failwith "mj_enc"',
        "    let mjR40 = Array.zeroCreate<byte> 40",
        "    mjR40.[8] <- 16uy; mjR40.[16] <- 7uy",
        "    match mujocoDecodeDriverResult mjR40 with",
        '    | Some r when r.RemoteStatus = 0UL && r.BodyLen = 16UL && r.EchoedSeq = 7UL -> ()',
        '    | _ -> failwith "mj_dec"',
        '    if (mujocoDecodeDriverResult mjR40.[0 .. 22]).IsSome then failwith "mj_short"',
    ]
    fs += ["    0", ""]
    out[f"src/examples/{p}/fsharp/Program.fs"] = "\n".join(fs)

    # Visual Basic (`Program.vb`)
    vb = [
        f"' Complete {p} Visual Basic guest example exercising ObservationRecord, DriverEnvelope, and RobotClient.",
        "Option Strict On",
        "Imports System",
        "",
        "Module Program",
        f"    Private ReadOnly WsGuest As Byte() = New Byte() {{{', '.join(str(b) for b in ws['guest'])}}}",
        f"    Private ReadOnly WsWire As Byte() = New Byte() {{{', '.join(str(b) for b in ws['wire'])}}}",
        f"    Private ReadOnly WsBad As Byte() = New Byte() {{{', '.join(str(b) for b in ws['bad_wire'])}}}",
        "",
        "    Private Function BytesEq(ByVal a As Byte(), ByVal alen As Integer, ByVal b As Byte()) As Boolean",
        "        If alen <> b.Length Then Return False",
        "        For i As Integer = 0 To alen - 1",
        "            If a(i) <> b(i) Then Return False",
        "        Next",
        "        Return True",
        "    End Function",
        "",
        "    Private Function CheckObs(ByVal frame As Byte()) As Boolean",
        "        Dim expected As VbObservationRecord = UwRosV2VbRobot.SampleObservation()",
        "        Dim actual As VbObservationRecord = UwRosV2VbRobot.DecodeObservation(frame)",
        "        If actual Is Nothing Then Return False",
        "        Dim trunc(frame.Length - 2) As Byte",
        "        Array.Copy(frame, 0, trunc, 0, trunc.Length)",
        "        If UwRosV2VbRobot.DecodeObservation(trunc) IsNot Nothing Then Return False",
    ]
    for r in offsets:
        fn = pascal_case(r["name"])
        vb.append(f"        If actual.{fn} <> expected.{fn} Then Return False")
    vb += [
        "        Return True",
        "    End Function",
        "",
        "    Public Function Main() As Integer",
        "        Dim sf As Byte() = UwRosV2VbObs.SampleFrame()",
        "        If Not CheckObs(sf) Then Return 1",
    ]
    if big is not None:
        vb.append(f"        If Not CheckObs(New Byte() {{{', '.join(str(b) for b in big)}}}) Then Return 2")
    vb += [
        f"        Dim reenc({len(sample) - 1}) As Byte",
        "        Dim rn As Integer = UwRosV2VbRobot.EncodeObservation(UwRosV2VbRobot.SampleObservation(), reenc)",
        "        If rn <> sf.Length OrElse Not BytesEq(reenc, rn, sf) Then Return 3",
        "",
        "        Dim payload As Byte() = New Byte() {17, 34, 51, 68}",
        "        Dim env(11) As Byte",
        "        If UwRosV2VbRobot.EncodeCommandEnvelope(42UL, payload, env) <> 12 Then Return 4",
        "        Dim seq As ULong = 0UL",
        "        Dim back As Byte() = Nothing",
        "        If Not UwRosV2VbRobot.DecodeFeedbackEnvelope(env, seq, back) OrElse seq <> 42UL OrElse Not BytesEq(back, back.Length, payload) Then Return 5",
        "        Dim shortEnv(6) As Byte",
        "        If UwRosV2VbRobot.DecodeFeedbackEnvelope(shortEnv, seq, back) Then Return 6",
        "",
        "        Dim client As New VbRobotClient(0UI, 0UL)",
        "        If client.Version() <> UwRosV2VbRobot.DefaultVersion Then Return 7",
        f"        If client.Profile() <> {'UwRosV2VbRobot.DefaultProfileId' if has_prof else '0UI'} Then Return 8",
        f"        Dim gbuf({len(ws['guest']) + 63}) As Byte",
        f"        Dim wbuf({len(ws['wire']) + 63}) As Byte",
        "        Dim gw As Integer = 0",
        "        Dim ww As Integer = 0",
        f"        If client.DecodeWire({ws['type_id']}UI, False, WsWire, gbuf, gw) <> 0UI OrElse Not BytesEq(gbuf, gw, WsGuest) Then Return 9",
        "        Dim decSlice(gw - 1) As Byte",
        "        Array.Copy(gbuf, 0, decSlice, 0, gw)",
        f"        If client.EncodeWire({ws['type_id']}UI, False, decSlice, wbuf, ww) <> 0UI OrElse Not BytesEq(wbuf, ww, WsWire) Then Return 10",
        f"        If client.DecodeWire({ws['type_id']}UI, False, WsBad, gbuf, gw) = 0UI Then Return 11",
    ]
    if has_rt:
        vb += [
            f"        If client.RtValidate({ws['type_id']}UL, WsWire, gbuf, gw) <> 0UI Then Return 12",
            "        Dim rtLen As Integer = Math.Min(WsWire.Length, 168)",
            "        Dim rtIn(rtLen - 1) As Byte",
            "        Array.Copy(WsWire, 0, rtIn, 0, rtLen)",
            f"        client.RtCompute({ws['type_id']}UL, rtIn, gbuf, gw)",
        ]
    vb += [
        f"        If UwRosV2VbRobot.DomainDof <> {pm['domain_dof']} OrElse UwRosV2VbRobot.DomainControlHz <> {pm['domain_control_hz']} OrElse UwRosV2VbRobot.{pm['domain_enums'][0]['name']} <> {pm['domain_enums'][0]['value']} Then Return 12",
        f"        If UwRosV2VbRobot.WireTypeCount <> {pm['wire_type_count']} OrElse UwRosV2VbRobot.OfficialRecordCount <> {pm['official_record_count']} OrElse UwRosV2VbRobot.RouteCount <> {pm['route_count']} Then Return 13",
        '        If UwRosV2VbRobot.HasOfficialRecord("__wros_nonexistent__") OrElse UwRosV2VbRobot.HasRoute("/__wros_nonexistent__") Then Return 14',
        *([f"        If Not UwRosV2VbRobot.HasOfficialRecord({c_string_literal(pm['record_names'][0])}) Then Return 15"] if pm["record_names"] else []),
        *([f"        If Not UwRosV2VbRobot.HasRoute({c_string_literal(pm['route_endpoints'][0])}) Then Return 16"] if pm["route_endpoints"] else []),
        *([f'        If Not UwRosV2VbRobot.HasNativeMethod({c_string_literal(pm["native_methods"][0])}) OrElse UwRosV2VbRobot.HasNativeMethod("__wros_nonexistent__") Then Return 17'] if pm["native_methods"] else []),
        *([f"        If Not UwRosV2VbRobot.HasNativeGroup({c_string_literal(pm['native_groups'][0])}) Then Return 18"] if pm["native_groups"] else []),
        "        Dim w24(23) As Byte : Dim t23(22) As Byte : Dim rb(31) As Byte : Dim rw As Integer = 0",
    ]
    vbec = 19
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mp = sub["method_pascal"]
        f0 = rec["fields"][0]
        vb += [
            f"        Dim sub_{sp} As New {sp}(client)",
            f"        Dim cmd_{sp} As {rp} = {rp}.Sample()",
            f"        Dim bad_{sp} As {rp} = {rp}.Sample() : bad_{sp}.{f0['pascal']} = {f0['invalid']}",
            f"        If bad_{sp}.Validate() OrElse bad_{sp}.Encode(w24) >= 0 Then Return {vbec}",
            f"        If sub_{sp}.{mp}(bad_{sp}, rb, rw) <> 22UI OrElse sub_{sp}.NextSeq <> 1UL Then Return {vbec + 1}",
            f"        If Not cmd_{sp}.Validate() OrElse cmd_{sp}.Encode(w24) <> 24 Then Return {vbec + 2}",
            f"        Dim dec_{sp} As {rp} = {rp}.Decode(w24)",
            f"        If dec_{sp} Is Nothing OrElse dec_{sp}.{f0['pascal']} <> cmd_{sp}.{f0['pascal']} Then Return {vbec + 3}",
            f"        Array.Copy(w24, 0, t23, 0, 23)",
            f"        If {rp}.Decode(t23) IsNot Nothing Then Return {vbec + 4}",
            f"        w24(0) = CByte(w24(0) Xor &HFF)",
            f"        If {rp}.Decode(w24) IsNot Nothing Then Return {vbec + 5}",
            f"        If sub_{sp}.{mp}(cmd_{sp}, rb, rw) = 0UI OrElse sub_{sp}.NextSeq <> 2UL Then Return {vbec + 6}",
        ]
        vbec += 7
    vb += [
        f"        Dim b1 As {r1['name']} = {r1['name']}.Sample() : Dim b3 As {r3['name']} = {r3['name']}.Sample()",
        "        Dim bw1(23) As Byte : Dim bw3(23) As Byte : Dim ap0(47) As Byte : Dim ap1(47) As Byte",
        f"        If b1.Encode(bw1) <> 24 OrElse b3.Encode(bw3) <> 24 Then Return {vbec}",
        f"        If UwRosV2VbRobot.AgpPageCount(48UL, 24UI) <> 2UL Then Return {vbec + 1}",
        f"        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 0UI, bw1, ap0) <> 48 OrElse UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 24UI, bw3, ap1) <> 48 Then Return {vbec + 2}",
        f"        If UwRosV2VbRobot.EncodeAgpPage(1UI, 48UL, 25UI, bw1, ap0) >= 0 Then Return {vbec + 3}",
        "        Dim fl0 As UInteger = 0UI, off0 As UInteger = 0UI, fl1 As UInteger = 0UI, off1 As UInteger = 0UI",
        "        Dim tl0 As ULong = 0UL, tl1 As ULong = 0UL : Dim p0p As Byte() = Nothing : Dim p1p As Byte() = Nothing",
        f"        If Not UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) OrElse Not UwRosV2VbRobot.DecodeAgpPage(ap1, fl1, tl1, off1, p1p) Then Return {vbec + 4}",
        f"        If fl0 <> 1UI OrElse tl0 <> 48UL OrElse p0p.Length <> 24 OrElse off1 <> 24UI Then Return {vbec + 5}",
        f"        Dim d1 As {r1['name']} = {r1['name']}.Decode(p0p) : Dim d3 As {r3['name']} = {r3['name']}.Decode(p1p)",
        f"        If d1 Is Nothing OrElse d3 Is Nothing OrElse d1.{r1['fields'][0]['pascal']} <> b1.{r1['fields'][0]['pascal']} OrElse d3.{r3['fields'][0]['pascal']} <> b3.{r3['fields'][0]['pascal']} Then Return {vbec + 6}",
        "        Dim apShort(22) As Byte : Array.Copy(ap0, 0, apShort, 0, 23)",
        f"        If UwRosV2VbRobot.DecodeAgpPage(apShort, fl0, tl0, off0, p0p) Then Return {vbec + 7}",
        "        ap0(0) = &H42",
        f"        If UwRosV2VbRobot.DecodeAgpPage(ap0, fl0, tl0, off0, p0p) Then Return {vbec + 8}",
        f"        If UwRosV2VbRobot.MujocoSubmitBytes <> 288 OrElse UwRosV2VbRobot.MujocoResultBytes <> 40 OrElse Not UwRosV2VbRobot.MujocoAdmitTargetMrad(500) OrElse UwRosV2VbRobot.MujocoAdmitTargetMrad(2000) Then Return {vbec + 9}",
        f"        If UwRosV2VbRobot.MujocoComputePdMilli(500, 100, 200) <> 780 OrElse UwRosV2VbRobot.MujocoComputePdMilli(-500, 100, 200) <> -1000 Then Return {vbec + 10}",
        "        Dim mjBuf(287) As Byte",
        f"        If UwRosV2VbRobot.MujocoEncodeDriverSubmit(7UL, 1000000UL, 2000, mjBuf) >= 0 Then Return {vbec + 11}",
        f"        If UwRosV2VbRobot.MujocoEncodeDriverSubmit(7UL, 1000000UL, 500, mjBuf) <> 288 OrElse mjBuf(262) <> &HE0 OrElse mjBuf(263) <> &H3F Then Return {vbec + 12}",
        "        Dim mjR40(39) As Byte : mjR40(8) = 16 : mjR40(16) = 7",
        "        Dim mjSt As ULong = 1UL, mjBl As ULong = 0UL, mjSq As ULong = 0UL",
        f"        If Not UwRosV2VbRobot.MujocoDecodeDriverResult(mjR40, mjSt, mjBl, mjSq) OrElse mjSt <> 0UL OrElse mjBl <> 16UL OrElse mjSq <> 7UL Then Return {vbec + 13}",
    ]
    vb += ["        Return 0", "    End Function", "End Module", ""]
    out[f"src/examples/{p}/visual-basic/Program.vb"] = "\n".join(vb)


def _emit_as_js_ts_ex(p: str, contract: dict, out: dict[str, str]) -> None:
    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    dom_imports = ", ".join([
        "DOMAIN_DOF", "DOMAIN_CONTROL_HZ", "agpPageCount",
        "MUJOCO_SUBMIT_BYTES", "MUJOCO_RESULT_BYTES", "hasNativeMethod", "hasNativeGroup",
        "mujocoAdmitTargetMrad", "mujocoComputePdMilli", "mujocoEncodeDriverSubmit", "mujocoDecodeDriverResult",
        pm["domain_enums"][0]["name"],
        *[r["name"] for r in pm["domain_records"]],
        *[s["class_name"] for s in pm["domain_subsystems"]],
    ])

    # 1. AssemblyScript (`main.ts`)
    as_lines = [
        f"/** Complete {p} AssemblyScript WasmMTE example exercising ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. */",
        "import {",
        "    DEFAULT_VERSION, DEFAULT_PROFILE_ID,",
        "    WIRE_TYPE_COUNT, OFFICIAL_RECORD_COUNT, ROUTE_COUNT,",
        "    hasOfficialRecord, hasRoute, AgpPage,",
        "    sampleFrame, ObservationRecord, DriverEnvelope, RobotClient,",
        f"    {dom_imports},",
        f'}} from "uwrosv2/platform/{p}/robot";',
        "",
        "function makeArr(src: StaticArray<u8>): Uint8Array {",
        "    const out = new Uint8Array(src.length);",
        "    for (let i = 0; i < src.length; ++i) out[i] = unchecked(src[i]);",
        "    return out;",
        "}",
        "",
        "function eqBytes(a: Uint8Array, alen: i32, b: Uint8Array): bool {",
        "    if (alen != b.length) return false;",
        "    for (let i = 0; i < alen; ++i) if (a[i] != b[i]) return false;",
        "    return true;",
        "}",
        "",
        "function checkObs(frame: Uint8Array): void {",
        "    const expected = ObservationRecord.sample();",
        "    const actual = ObservationRecord.decode(frame);",
        "    if (actual === null) { unreachable(); return; }",
        "    const trunc = frame.subarray(0, frame.length - 1);",
        "    if (ObservationRecord.decode(trunc) !== null) unreachable();",
    ]
    for r in offsets:
        fname = safe_field_name("as", r["name"])
        as_lines.append(f"    if (actual.{fname} != expected.{fname}) unreachable();")
    as_lines += [
        "}",
        "",
        f"const WS_GUEST_DATA: StaticArray<u8> = [{', '.join(f'0x{b:02x}' for b in ws['guest'])}];",
        f"const WS_WIRE_DATA: StaticArray<u8> = [{', '.join(f'0x{b:02x}' for b in ws['wire'])}];",
        f"const WS_BAD_DATA: StaticArray<u8> = [{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}];",
    ]
    if big is not None:
        as_lines.append(f"const BE_DATA: StaticArray<u8> = [{', '.join(f'0x{b:02x}' for b in big)}];")
    as_lines += [
        "",
        "export function _start(): void {",
        "    const sf = sampleFrame();",
        "    checkObs(sf);",
    ]
    if big is not None:
        as_lines.append("    checkObs(makeArr(BE_DATA));")
    as_lines += [
        "    const reenc = new Uint8Array(sf.length);",
        "    if (ObservationRecord.sample().encode(reenc) != sf.length || !eqBytes(reenc, sf.length, sf)) unreachable();",
        "",
        "    const payload = new Uint8Array(4);",
        "    payload[0] = 0x11; payload[1] = 0x22; payload[2] = 0x33; payload[3] = 0x44;",
        "    const env = new Uint8Array(12);",
        "    if (DriverEnvelope.encodeCommand(42, payload, env) != 12) unreachable();",
        "    if (DriverEnvelope.decodeFeedbackSeq(env) != 42) unreachable();",
        "    const back = DriverEnvelope.decodeFeedbackPayload(env);",
        "    if (back === null || !eqBytes(back, back.length, payload)) unreachable();",
        "    if (DriverEnvelope.decodeFeedbackPayload(new Uint8Array(7)) !== null) unreachable();",
        "",
        "    const client = new RobotClient(0, 0);",
        "    if (client.version() != DEFAULT_VERSION) unreachable();",
        f"    if (client.profile() != {'DEFAULT_PROFILE_ID' if has_prof else '0'}) unreachable();",
        "    const wsGuest = makeArr(WS_GUEST_DATA);",
        "    const wsWire = makeArr(WS_WIRE_DATA);",
        "    const wsBad = makeArr(WS_BAD_DATA);",
        f"    const gbuf = new Uint8Array({len(ws['guest']) + 64});",
        f"    const wbuf = new Uint8Array({len(ws['wire']) + 64});",
        f"    const gw = client.decodeWire({ws['type_id']}, false, wsWire, gbuf);",
        "    if (gw != wsGuest.length || !eqBytes(gbuf, gw, wsGuest)) unreachable();",
        f"    const ww = client.encodeWire({ws['type_id']}, false, gbuf.subarray(0, gw), wbuf);",
        "    if (ww != wsWire.length || !eqBytes(wbuf, ww, wsWire)) unreachable();",
        f"    if (client.decodeWire({ws['type_id']}, false, wsBad, gbuf) >= 0) unreachable();",
    ]
    if has_rt:
        as_lines += [
            f"    if (client.rtValidate({ws['type_id']}, wsWire, gbuf) < 0) unreachable();",
            f"    client.rtCompute({ws['type_id']}, wsWire.subarray(0, wsWire.length < 168 ? wsWire.length : 168), gbuf);",
        ]
    as_lines += [
        f"    if (DOMAIN_DOF != {pm['domain_dof']} || DOMAIN_CONTROL_HZ != {pm['domain_control_hz']} || {pm['domain_enums'][0]['name']} != {pm['domain_enums'][0]['value']}) unreachable();",
        f"    if (WIRE_TYPE_COUNT != {pm['wire_type_count']} || OFFICIAL_RECORD_COUNT != {pm['official_record_count']} || ROUTE_COUNT != {pm['route_count']}) unreachable();",
        '    if (hasOfficialRecord("__wros_nonexistent__") || hasRoute("/__wros_nonexistent__")) unreachable();',
        *([f"    if (!hasOfficialRecord({c_string_literal(pm['record_names'][0])})) unreachable();"] if pm["record_names"] else []),
        *([f"    if (!hasRoute({c_string_literal(pm['route_endpoints'][0])})) unreachable();"] if pm["route_endpoints"] else []),
        *([f"    if (!hasNativeMethod({c_string_literal(pm['native_methods'][0])}) || hasNativeMethod(\"__wros_nonexistent__\")) unreachable();"] if pm["native_methods"] else []),
        *([f"    if (!hasNativeGroup({c_string_literal(pm['native_groups'][0])})) unreachable();"] if pm["native_groups"] else []),
        "    const w24 = new Uint8Array(24); const t23 = new Uint8Array(23); const rb = new Uint8Array(32);",
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        as_lines += [
            "    {",
            f"        const sub = new {sp}(client);",
            f"        const cmd = {rp}.sample();",
            f"        const bad = {rp}.sample(); bad.{f0['camel']} = {f0['invalid']};",
            "        if (bad.validate() || bad.encode(w24) >= 0) unreachable();",
            f"        if (sub.{mc}(bad, rb) != -22 || sub.nextSeq != 1) unreachable();",
            "        if (!cmd.validate() || cmd.encode(w24) != 24) unreachable();",
            f"        const dec = {rp}.decode(w24);",
            "        if (dec === null) { unreachable(); return; }",
            f"        if (dec.{f0['camel']} != cmd.{f0['camel']}) unreachable();",
            "        for (let i = 0; i < 23; ++i) t23[i] = w24[i];",
            f"        if ({rp}.decode(t23) !== null) unreachable();",
            "        w24[0] ^= 0xff;",
            f"        if ({rp}.decode(w24) !== null) unreachable();",
            f"        if (sub.{mc}(cmd, rb) >= 0 || sub.nextSeq != 2) unreachable();",
            "    }",
        ]
    as_lines += [
        f"    const b1 = {r1['name']}.sample(); const b3 = {r3['name']}.sample();",
        "    const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);",
        "    if (b1.encode(bw1) != 24 || b3.encode(bw3) != 24) unreachable();",
        "    if (agpPageCount(48, 24) != 2) unreachable();",
        "    const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);",
        "    if (AgpPage.encode(1, 48, 0, bw1, ap0) != 48 || AgpPage.encode(1, 48, 24, bw3, ap1) != 48) unreachable();",
        "    if (AgpPage.encode(1, 48, 25, bw1, ap0) >= 0) unreachable();",
        "    const dp0 = AgpPage.decode(ap0); if (dp0 === null) { unreachable(); return; }",
        "    const dp1 = AgpPage.decode(ap1); if (dp1 === null) { unreachable(); return; }",
        "    if (dp0.flags != 1 || dp0.totalLen != 48 || dp0.payload.length != 24 || dp1.pageOffset != 24) unreachable();",
        f"    const d1 = {r1['name']}.decode(dp0.payload); if (d1 === null) {{ unreachable(); return; }}",
        f"    const d3 = {r3['name']}.decode(dp1.payload); if (d3 === null) {{ unreachable(); return; }}",
        f"    if (d1.{r1['fields'][0]['camel']} != b1.{r1['fields'][0]['camel']} || d3.{r3['fields'][0]['camel']} != b3.{r3['fields'][0]['camel']}) unreachable();",
        "    if (AgpPage.decode(ap0.subarray(0, 23)) !== null) unreachable();",
        "    ap0[0] = 0x42;",
        "    if (AgpPage.decode(ap0) !== null) unreachable();",
        "    if (MUJOCO_SUBMIT_BYTES != 288 || MUJOCO_RESULT_BYTES != 40 || !mujocoAdmitTargetMrad(500) || mujocoAdmitTargetMrad(2000)) unreachable();",
        "    if (mujocoComputePdMilli(500, 100, 200) != 780 || mujocoComputePdMilli(-500, 100, 200) != -1000) unreachable();",
        "    const mjBuf = new Uint8Array(288);",
        "    if (mujocoEncodeDriverSubmit(7, 1000000, 2000, mjBuf) >= 0) unreachable();",
        "    if (mujocoEncodeDriverSubmit(7, 1000000, 500, mjBuf) != 288 || mjBuf[262] != 0xe0 || mjBuf[263] != 0x3f) unreachable();",
        "    const mjR40 = new Uint8Array(40); mjR40[8] = 16; mjR40[16] = 7;",
        "    const mjDec = mujocoDecodeDriverResult(mjR40); if (mjDec === null) { unreachable(); return; }",
        "    if (mjDec.remoteStatus != 0 || mjDec.bodyLen != 16 || mjDec.echoedSeq != 7) unreachable();",
        "    if (mujocoDecodeDriverResult(mjR40.subarray(0, 23)) !== null) unreachable();",
        "}",
    ]
    as_lines.append("")
    out[f"src/examples/{p}/as/main.ts"] = "\n".join(as_lines)

    # 2. JS (`main.mjs`) and TypeScript (`main.ts`)
    def render_js_or_ts(is_ts: bool) -> str:
        t_u8 = ": Uint8Array" if is_ts else ""
        t_i = ": number" if is_ts else ""
        t_v = ": void" if is_ts else ""
        t_b = ": boolean" if is_ts else ""
        ext = "ts" if is_ts else "mjs"
        lines = [
            f'/** Complete {p} {"TypeScript" if is_ts else "QuickJS"} WasmMTE example exercising ObservationRecord, DriverEnvelope, and RobotClient. */',
            f'import * as robot from "uwrosv2/platform/{p}/robot";',
            "",
            f"const wsGuest = new Uint8Array([{', '.join(f'0x{b:02x}' for b in ws['guest'])}]);",
            f"const wsWire = new Uint8Array([{', '.join(f'0x{b:02x}' for b in ws['wire'])}]);",
            f"const wsBad = new Uint8Array([{', '.join(f'0x{b:02x}' for b in ws['bad_wire'])}]);",
        ]
        if big is not None:
            lines.append(f"const sampleBe = new Uint8Array([{', '.join(f'0x{b:02x}' for b in big)}]);")
        lines += [
            "",
            f"function eqBytes(a{t_u8}, n{t_i}, b{t_u8}){t_b} {{",
            "    if (n !== b.length) return false;",
            "    for (let i = 0; i < n; ++i) if (a[i] !== b[i]) return false;",
            "    return true;",
            "}",
            "",
            f"function checkObs(frame{t_u8}){t_v} {{",
            "    const expected = robot.ObservationRecord.sample();",
            "    const actual = robot.ObservationRecord.decode(frame);",
            '    if (actual === null) throw Error("decode");',
            '    if (robot.ObservationRecord.decode(frame.subarray(0, frame.length - 1)) !== null) throw Error("trunc");',
        ]
        for r in offsets:
            fname = safe_field_name("typescript" if is_ts else "js", r["name"])
            lines.append(f'    if (actual.{fname} !== expected.{fname}) throw Error("{fname}");')
        lines += [
            "}",
            "",
            "checkObs(robot.SAMPLE_FRAME);",
        ]
        if big is not None:
            lines.append("checkObs(sampleBe);")
        lines += [
            "const reenc = new Uint8Array(robot.SAMPLE_FRAME.length);",
            'if (robot.ObservationRecord.sample().encode(reenc) !== robot.SAMPLE_FRAME.length || !eqBytes(reenc, reenc.length, robot.SAMPLE_FRAME)) throw Error("encode");',
            "",
            "const payload = new Uint8Array([0x11, 0x22, 0x33, 0x44]);",
            "const env = new Uint8Array(12);",
            'if (robot.DriverEnvelope.encodeCommand(42n, payload, env) !== 12) throw Error("env enc");',
            "const fb = robot.DriverEnvelope.decodeFeedback(env);",
            'if (fb === null || fb.sequence !== 42n || !eqBytes(fb.payload, fb.payload.length, payload)) throw Error("env dec");',
            'if (robot.DriverEnvelope.decodeFeedback(new Uint8Array(7)) !== null) throw Error("short env");',
            "",
            "const client = new robot.RobotClient(0, 0n);",
            'if (client.version() !== robot.DEFAULT_VERSION) throw Error("version");',
            f'if (client.profile() !== {"robot.DEFAULT_PROFILE_ID" if has_prof else "0"}) throw Error("profile");',
            f"const gbuf = new Uint8Array({len(ws['guest']) + 64});",
            f"const wbuf = new Uint8Array({len(ws['wire']) + 64});",
            f"const decRes = client.decodeWire({ws['type_id']}, false, wsWire, gbuf);",
            'if (decRes.status !== 0 || !eqBytes(gbuf, decRes.written, wsGuest)) throw Error("decodeWire");',
            f"const encRes = client.encodeWire({ws['type_id']}, false, gbuf.subarray(0, decRes.written), wbuf);",
            'if (encRes.status !== 0 || !eqBytes(wbuf, encRes.written, wsWire)) throw Error("encodeWire");',
            f'if (client.decodeWire({ws["type_id"]}, false, wsBad, gbuf).status === 0) throw Error("badWire accepted");',
        ]
        if has_rt:
            lines += [
                f'if (client.rtValidate({ws["type_id"]}, wsWire, gbuf).status !== 0) throw Error("rtValidate");',
                f"client.rtCompute({ws['type_id']}, wsWire.subarray(0, Math.min(wsWire.length, 168)), gbuf);",
            ]
        lines += [
            f'if (robot.DOMAIN_DOF !== {pm["domain_dof"]} || robot.DOMAIN_CONTROL_HZ !== {pm["domain_control_hz"]} || robot.DomainEnums.{pm["domain_enums"][0]["name"]} !== {pm["domain_enums"][0]["value"]}) throw Error("dom_meta");',
            f'if (robot.WIRE_TYPE_COUNT !== {pm["wire_type_count"]} || robot.OFFICIAL_RECORD_COUNT !== {pm["official_record_count"]} || robot.ROUTE_COUNT !== {pm["route_count"]}) throw Error("parity");',
            'if (robot.hasOfficialRecord("__wros_nonexistent__") || robot.hasRoute("/__wros_nonexistent__")) throw Error("neg");',
            *([f'if (!robot.hasOfficialRecord({c_string_literal(pm["record_names"][0])})) throw Error("rec");'] if pm["record_names"] else []),
            *([f'if (!robot.hasRoute({c_string_literal(pm["route_endpoints"][0])})) throw Error("route");'] if pm["route_endpoints"] else []),
            *([f'if (!robot.hasNativeMethod({c_string_literal(pm["native_methods"][0])}) || robot.hasNativeMethod("__wros_nonexistent__")) throw Error("nm");'] if pm["native_methods"] else []),
            *([f'if (!robot.hasNativeGroup({c_string_literal(pm["native_groups"][0])})) throw Error("ng");'] if pm["native_groups"] else []),
            "const dw24 = new Uint8Array(24); const drb = new Uint8Array(32);",
        ]
        for sub in (s0, s1, s2, s3):
            rec = rmap[sub["record_name"]]
            rp = rec["name"]
            sp = sub["class_name"]
            mc = sub["method_camel"]
            f0 = rec["fields"][0]
            lines += [
                "{",
                f"    const sub = new robot.{sp}(client);",
                f"    const cmd = robot.{rp}.sample();",
                f"    const bad = new robot.{rp}({{ {f0['camel']}: {f0['invalid']} }});",
                '    if (bad.validate() || bad.encode(dw24) >= 0) throw Error("bad_val");',
                f'    if (sub.{mc}(bad, drb).status !== 22 || sub.getNextSeq() !== 1n) throw Error("sub_bad");',
                '    if (!cmd.validate() || cmd.encode(dw24) !== 24) throw Error("cmd_enc");',
                f'    const dec = robot.{rp}.decode(dw24); if (dec === null || dec.{f0["camel"]} !== cmd.{f0["camel"]}) throw Error("cmd_dec");',
                f'    if (robot.{rp}.decode(dw24.subarray(0, 23)) !== null) throw Error("trunc24");',
                "    dw24[0] ^= 0xff;",
                f'    if (robot.{rp}.decode(dw24) !== null) throw Error("magic24");',
                f'    if (sub.{mc}(cmd, drb).status === 0 || sub.getNextSeq() !== 2n) throw Error("sub_ok");',
                "}",
            ]
        lines += [
            f"const b1 = robot.{r1['name']}.sample(); const b3 = robot.{r3['name']}.sample();",
            "const bw1 = new Uint8Array(24); const bw3 = new Uint8Array(24);",
            'if (b1.encode(bw1) !== 24 || b3.encode(bw3) !== 24) throw Error("batch48");',
            'if (robot.agpPageCount(48n, 24) !== 2n) throw Error("agp_cnt");',
            "const ap0 = new Uint8Array(48); const ap1 = new Uint8Array(48);",
            'if (robot.AgpPage.encode(1, 48n, 0, bw1, ap0) !== 48 || robot.AgpPage.encode(1, 48n, 24, bw3, ap1) !== 48) throw Error("ap_enc");',
            'if (robot.AgpPage.encode(1, 48n, 25, bw1, ap0) >= 0) throw Error("ap_ovf");',
            "const dp0 = robot.AgpPage.decode(ap0); const dp1 = robot.AgpPage.decode(ap1);",
            'if (dp0 === null || dp1 === null || dp0.flags !== 1 || dp0.totalLen !== 48n || dp0.payload.length !== 24 || dp1.pageOffset !== 24) throw Error("ap_dec");',
            f'const d1 = robot.{r1["name"]}.decode(dp0.payload); const d3 = robot.{r3["name"]}.decode(dp1.payload);',
            f'if (d1 === null || d3 === null || d1.{r1["fields"][0]["camel"]} !== b1.{r1["fields"][0]["camel"]} || d3.{r3["fields"][0]["camel"]} !== b3.{r3["fields"][0]["camel"]}) throw Error("reasm");',
            'if (robot.AgpPage.decode(ap0.subarray(0, 23)) !== null) throw Error("agp short");',
            "ap0[0] = 0x42;",
            'if (robot.AgpPage.decode(ap0) !== null) throw Error("agp magic");',
            'if (robot.MUJOCO_SUBMIT_BYTES !== 288 || robot.MUJOCO_RESULT_BYTES !== 40 || !robot.mujocoAdmitTargetMrad(500) || robot.mujocoAdmitTargetMrad(2000)) throw Error("mj_meta");',
            'if (robot.mujocoComputePdMilli(500, 100, 200) !== 780 || robot.mujocoComputePdMilli(-500, 100, 200) !== -1000) throw Error("mj_pd");',
            "const mjBuf = new Uint8Array(288);",
            'if (robot.mujocoEncodeDriverSubmit(7n, 1000000n, 2000, mjBuf) >= 0) throw Error("mj_rej");',
            'if (robot.mujocoEncodeDriverSubmit(7n, 1000000n, 500, mjBuf) !== 288 || mjBuf[262] !== 0xe0 || mjBuf[263] !== 0x3f) throw Error("mj_enc");',
            "const mjR40 = new Uint8Array(40); mjR40[8] = 16; mjR40[16] = 7;",
            'const mjDec = robot.mujocoDecodeDriverResult(mjR40); if (mjDec === null || mjDec.remoteStatus !== 0n || mjDec.bodyLen !== 16n || mjDec.echoedSeq !== 7n) throw Error("mj_dec");',
            'if (robot.mujocoDecodeDriverResult(mjR40.subarray(0, 23)) !== null) throw Error("mj_short");',
        ]
        lines.append("")
        return "\n".join(lines)

    out[f"src/examples/{p}/js/main.mjs"] = render_js_or_ts(False)
    out[f"src/examples/{p}/typescript/main.ts"] = render_js_or_ts(True)


def _emit_python_ex(p: str, ident: str, contract: dict, out: dict[str, str]) -> None:
    big = sample_observation_be_bytes(contract)
    ws = wire_sample_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    has_prof = contract["has_profile"]
    has_rt = contract["has_rt"]

    py = [
        f'"""Complete {p} CPython WasmMTE guest example exercising ObservationRecord, DriverEnvelope, and RobotClient."""',
        f"import {ident}_observation as obs",
        f"import {ident}_robot as robot",
        "",
        f"WS_GUEST = bytes([{', '.join(str(b) for b in ws['guest'])}])",
        f"WS_WIRE = bytes([{', '.join(str(b) for b in ws['wire'])}])",
        f"WS_BAD = bytes([{', '.join(str(b) for b in ws['bad_wire'])}])",
    ]
    if big is not None:
        py.append(f"SAMPLE_BE = bytes([{', '.join(str(b) for b in big)}])")
    py += [
        "",
        "def check_obs(frame):",
        "    # Step 2: Decode frame into ObservationRecord and reject truncated slices.",
        "    expected = robot.ObservationRecord.sample()",
        "    actual = robot.ObservationRecord.decode(frame)",
        '    assert actual is not None, "decode failed"',
        '    assert robot.ObservationRecord.decode(frame[:-1]) is None, "truncated accepted"',
    ]
    for r in offsets:
        fname = safe_field_name("py", r["name"])
        py.append(f'    assert actual.{fname} == expected.{fname}, "{fname} mismatch"')
    py += [
        "",
        "check_obs(robot.SAMPLE_FRAME)",
    ]
    if big is not None:
        py.append("check_obs(SAMPLE_BE)")
    py += [
        "assert robot.ObservationRecord.sample().encode() == robot.SAMPLE_FRAME",
        "",
        "# Step 3: DriverEnvelope command encode & feedback decode round-trip.",
        'env = robot.DriverEnvelope.encode_command(42, b"\\x11\\x22\\x33\\x44")',
        'assert len(env) == 12 and robot.DriverEnvelope.decode_feedback(env) == (42, b"\\x11\\x22\\x33\\x44")',
        "assert robot.DriverEnvelope.decode_feedback(env[:7]) is None",
        "",
        "# Step 4: Live RobotClient host version, profile, wire transcoding, and invalid frame rejection.",
        "client = robot.RobotClient(0, 0)",
        "assert client.version() == robot.DEFAULT_VERSION",
        f"assert client.profile() == {'robot.DEFAULT_PROFILE_ID' if has_prof else '0'}",
        f"st, dec_bytes, gw = client.decode_wire({ws['type_id']}, WS_WIRE, capacity={len(ws['guest']) + 64})",
        "assert st == 0 and gw == len(WS_GUEST) and dec_bytes == WS_GUEST",
        f"st, enc_bytes, ww = client.encode_wire({ws['type_id']}, dec_bytes, capacity={len(ws['wire']) + 64})",
        "assert st == 0 and ww == len(WS_WIRE) and enc_bytes == WS_WIRE",
        f"st_bad, _, _ = client.decode_wire({ws['type_id']}, WS_BAD, capacity={len(ws['guest']) + 64})",
        "assert st_bad != 0",
    ]
    if has_rt:
        py += [
            f"st_val, _, _ = client.rt_validate({ws['type_id']}, WS_WIRE, capacity={len(ws['guest']) + 64})",
            "assert st_val == 0",
            f"client.rt_compute({ws['type_id']}, WS_WIRE[:min(len(WS_WIRE), 168)], capacity={len(ws['guest']) + 64})",
        ]
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    py += [
        "",
        "# Phase 1-5: Domain kinematics, 4 subsystem clients, official parity, and 48-byte 2-page AGP\\1.",
        f"assert robot.DOMAIN_DOF == {pm['domain_dof']} and robot.DOMAIN_CONTROL_HZ == {pm['domain_control_hz']} and robot.DomainEnums.{pm['domain_enums'][0]['name']} == {pm['domain_enums'][0]['value']}",
        f"assert robot.WIRE_TYPE_COUNT == {pm['wire_type_count']} and robot.OFFICIAL_RECORD_COUNT == {pm['official_record_count']} and robot.ROUTE_COUNT == {pm['route_count']}",
        'assert not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__")',
        *([f"assert robot.has_official_record({c_string_literal(pm['record_names'][0])})"] if pm["record_names"] else []),
        *([f"assert robot.has_route({c_string_literal(pm['route_endpoints'][0])})"] if pm["route_endpoints"] else []),
        *([f"assert robot.has_native_method({c_string_literal(pm['native_methods'][0])}) and not robot.has_native_method('__wros_nonexistent__')"] if pm["native_methods"] else []),
        *([f"assert robot.has_native_group({c_string_literal(pm['native_groups'][0])})"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        py += [
            f"_sub = robot.{sp}(client)",
            f"_cmd = robot.{rp}.sample()",
            f"_bad = robot.{rp}.sample(); _bad.{f0['snake']} = {f0['invalid']}",
            "assert not _bad.validate() and _bad.encode() is None",
            f"_stb, _, _ = _sub.{ms}(_bad); assert _stb == 22 and _sub.next_seq == 1",
            "_w24 = _cmd.encode(); assert _w24 is not None and len(_w24) == 24",
            f"_dec = robot.{rp}.decode(_w24); assert _dec is not None and _dec.{f0['snake']} == _cmd.{f0['snake']}",
            f"assert robot.{rp}.decode(_w24[:-1]) is None and robot.{rp}.decode(bytes([_w24[0] ^ 0xff]) + _w24[1:]) is None",
            f"_sto, _, _ = _sub.{ms}(_cmd); assert _sto != 0 and _sub.next_seq == 2",
        ]
    py += [
        f"_b1 = robot.{r1['name']}.sample(); _b3 = robot.{r3['name']}.sample()",
        "_bw1 = _b1.encode(); _bw3 = _b3.encode(); assert _bw1 is not None and _bw3 is not None",
        "assert robot.agp_page_count(48, 24) == 2",
        "_ap0 = robot.AgpPage.encode(1, 48, 0, _bw1); _ap1 = robot.AgpPage.encode(1, 48, 24, _bw3)",
        "assert _ap0 is not None and len(_ap0) == 48 and _ap1 is not None and len(_ap1) == 48",
        "assert robot.AgpPage.encode(1, 48, 25, _bw1) is None",
        "_dp0 = robot.AgpPage.decode(_ap0); _dp1 = robot.AgpPage.decode(_ap1)",
        "assert _dp0 == (1, 48, 0, 24, _bw1) and _dp1 == (1, 48, 24, 24, _bw3)",
        f"_d1 = robot.{r1['name']}.decode(_dp0[4]); _d3 = robot.{r3['name']}.decode(_dp1[4])",
        f"assert _d1 is not None and _d3 is not None and _d1.{r1['fields'][0]['snake']} == _b1.{r1['fields'][0]['snake']} and _d3.{r3['fields'][0]['snake']} == _b3.{r3['fields'][0]['snake']}",
        "assert robot.AgpPage.decode(_ap0[:23]) is None and robot.AgpPage.decode(b'B' + _ap0[1:]) is None",
        "assert robot.MUJOCO_SUBMIT_BYTES == 288 and robot.MUJOCO_RESULT_BYTES == 40",
        "assert robot.mujoco_admit_target_mrad(500) and not robot.mujoco_admit_target_mrad(2000)",
        "assert robot.mujoco_compute_pd_milli(500, 100, 200) == 780 and robot.mujoco_compute_pd_milli(-500, 100, 200) == -1000",
        "assert robot.mujoco_encode_driver_submit(7, 1000000, 2000) is None",
        "_mj = robot.mujoco_encode_driver_submit(7, 1000000, 500)",
        "assert _mj is not None and len(_mj) == 288 and _mj[262] == 0xe0 and _mj[263] == 0x3f",
        "_mj_r40 = bytearray(40); _mj_r40[8] = 16; _mj_r40[16] = 7",
        "_mj_dec = robot.mujoco_decode_driver_result(_mj_r40)",
        "assert _mj_dec == {'remote_status': 0, 'body_len': 16, 'echoed_seq': 7} and robot.mujoco_decode_driver_result(_mj_r40[:23]) is None",
    ]
    py.append("")
    out[f"src/examples/{p}/py/main.py"] = "\n".join(py)


def _emit_script_examples(p: str, record, contract: dict, out: dict[str, str]) -> None:
    def _sq(s: str) -> str:
        return "'" + s.replace("\\", "\\\\").replace("'", "\\'") + "'"

    def _tcl(s: str) -> str:
        esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("$", "\\$").replace("[", "\\[").replace("]", "\\]")
        return f'"{esc}"'

    sample = sample_observation_bytes(contract)
    big = sample_observation_be_bytes(contract)
    pm = parity_context(contract)
    r0, r1, r2, r3, s0, s1, s2, s3, rmap = _dom(pm)
    offsets = compute_reading_offsets(contract["observation"], p)
    first_field = offsets[0]["name"]
    first_le = _le_bytes_of(offsets[0])
    has_prof = contract["has_profile"]

    # 1. Lua (`main.lua`)
    lua = [
        f"-- Complete {p} Lua example verifying ObservationRecord, DriverEnvelope, and RobotClient.",
        f'local obs = require("uwrosv2/platform/{p}/observation")',
        f'local robot = require("uwrosv2/platform/{p}/robot")',
        "",
        "local function eq(a, b)",
        "    if not a or not b or #a ~= #b then return false end",
        "    for i = 1, #a do if a[i] ~= b[i] then return false end end",
        "    return true",
        "end",
        "",
        "local function check_obs(frame)",
        "    local expected = robot.sample_observation()",
        "    local actual = robot.decode_observation(frame)",
        "    assert(actual ~= nil)",
        f'    assert(eq(actual["{first_field}"], expected["{first_field}"]))',
        "    local trunc = {}",
        "    for i = 1, #frame - 1 do trunc[i] = frame[i] end",
        "    assert(robot.decode_observation(trunc) == nil)",
        "end",
        "",
        "check_obs(robot.SAMPLE_FRAME)",
    ]
    if big is not None:
        lua.append(f"check_obs({{ {', '.join(str(b) for b in big)} }})")
    lua += [
        "assert(eq(robot.encode_observation(robot.sample_observation()), robot.SAMPLE_FRAME))",
        "local env = robot.encode_command_envelope(42, {0x11, 0x22, 0x33, 0x44})",
        "local seq, back = robot.decode_feedback_envelope(env)",
        "assert(seq == 42 and eq(back, {0x11, 0x22, 0x33, 0x44}))",
        "assert(robot.decode_feedback_envelope({1, 2, 3}) == nil)",
        "local client = robot.new_client(0, 0)",
        "assert(client:version() == robot.DEFAULT_VERSION)",
        f"assert(client:profile() == {'robot.DEFAULT_PROFILE_ID' if has_prof else '0'})",
        "local st, enc = client:encode_wire(1, {0xaa, 0xbb}, false)",
        "assert(st == 0 and eq(enc, {0xaa, 0xbb}))",
        "local st2, dec = client:decode_wire(1, enc, false)",
        "assert(st2 == 0 and eq(dec, {0xaa, 0xbb}))",
        "assert(client:decode_observation(robot.SAMPLE_FRAME) ~= nil)",
        f"assert(robot.DOMAIN_DOF == {pm['domain_dof']} and robot.DOMAIN_CONTROL_HZ == {pm['domain_control_hz']} and robot.DOMAIN_ENUMS.{pm['domain_enums'][0]['name']} == {pm['domain_enums'][0]['value']})",
        f"assert(robot.WIRE_TYPE_COUNT == {pm['wire_type_count']} and robot.OFFICIAL_RECORD_COUNT == {pm['official_record_count']} and robot.ROUTE_COUNT == {pm['route_count']})",
        'assert(not robot.has_official_record("__wros_nonexistent__") and not robot.has_route("/__wros_nonexistent__"))',
        *([f"assert(robot.has_official_record({c_string_literal(pm['record_names'][0])}))"] if pm["record_names"] else []),
        *([f"assert(robot.has_route({c_string_literal(pm['route_endpoints'][0])}))"] if pm["route_endpoints"] else []),
        *([f"assert(robot.has_native_method({_sq(pm['native_methods'][0])}) and not robot.has_native_method('__wros_nonexistent__'))"] if pm["native_methods"] else []),
        *([f"assert(robot.has_native_group({_sq(pm['native_groups'][0])}))"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        lua += [
            "do",
            f"    local sub = robot.{sp}(client)",
            f"    local cmd = robot.{rp}.sample()",
            f"    local bad = robot.{rp}.sample(); bad.{f0['snake']} = {f0['invalid']}",
            f"    assert(not robot.{rp}.validate(bad) and robot.{rp}.encode(bad) == nil)",
            f"    local bst = sub:{ms}(bad); assert(bst == 22 and sub.next_seq == 1)",
            f"    local w24 = robot.{rp}.encode(cmd); assert(w24 ~= nil and #w24 == 24)",
            f"    local dec = robot.{rp}.decode(w24); assert(dec ~= nil and dec.{f0['snake']} == cmd.{f0['snake']})",
            f"    w24[1] = (w24[1] + 1) % 256; assert(robot.{rp}.decode(w24) == nil)",
            f"    local ost, env32 = sub:{ms}(cmd); assert(ost == 0 and sub.next_seq == 2)",
            f"    local sq, py = robot.decode_feedback_envelope(env32); assert(sq == 1 and robot.{rp}.decode(py).{f0['snake']} == cmd.{f0['snake']})",
            "end",
        ]
    lua += [
        f"local b1 = robot.{r1['name']}.sample(); local b3 = robot.{r3['name']}.sample()",
        f"local bw1 = robot.{r1['name']}.encode(b1); local bw3 = robot.{r3['name']}.encode(b3)",
        "assert(bw1 ~= nil and bw3 ~= nil and robot.agp_page_count(48, 24) == 2)",
        "local ap0 = robot.agp_encode_page(1, 48, 0, bw1); local ap1 = robot.agp_encode_page(1, 48, 24, bw3)",
        "assert(ap0 ~= nil and #ap0 == 48 and ap1 ~= nil and #ap1 == 48)",
        "assert(robot.agp_encode_page(1, 48, 25, bw1) == nil)",
        "local dp0 = robot.agp_decode_page(ap0); local dp1 = robot.agp_decode_page(ap1)",
        "assert(dp0 ~= nil and dp1 ~= nil and dp0.flags == 1 and dp0.total_len == 48 and dp1.page_offset == 24)",
        f"local d1 = robot.{r1['name']}.decode(dp0.payload); local d3 = robot.{r3['name']}.decode(dp1.payload)",
        f"assert(d1 ~= nil and d3 ~= nil and d1.{r1['fields'][0]['snake']} == b1.{r1['fields'][0]['snake']} and d3.{r3['fields'][0]['snake']} == b3.{r3['fields'][0]['snake']})",
        "ap0[1] = 0x42",
        "assert(robot.agp_decode_page(ap0) == nil)",
        "assert(robot.MUJOCO_SUBMIT_BYTES == 288 and robot.MUJOCO_RESULT_BYTES == 40)",
        "assert(robot.mujoco_admit_target_mrad(500) and not robot.mujoco_admit_target_mrad(2000))",
        "assert(robot.mujoco_compute_pd_milli(500, 100, 200) == 780 and robot.mujoco_compute_pd_milli(-500, 100, 200) == -1000)",
        "assert(robot.mujoco_encode_driver_submit(7, 1000000, 2000) == nil)",
        "local _mj = robot.mujoco_encode_driver_submit(7, 1000000, 500)",
        "assert(_mj ~= nil and #_mj == 288 and _mj[263] == 0xe0 and _mj[264] == 0x3f)",
        "local _mj_r40 = {}; for _i = 1, 40 do _mj_r40[_i] = 0 end; _mj_r40[9] = 16; _mj_r40[17] = 7",
        "local _mj_dec = robot.mujoco_decode_driver_result(_mj_r40)",
        "assert(_mj_dec ~= nil and _mj_dec.remote_status == 0 and _mj_dec.body_len == 16 and _mj_dec.echoed_seq == 7)",
        "",
    ]
    out[f"src/examples/{p}/lua/main.lua"] = "\n".join(lua)

    # 2. Common Lisp (`main.lisp`)
    cl = [
        f";; Complete {p} Common Lisp example verifying ObservationRecord, DriverEnvelope, and RobotClient.",
        f'(load "uwrosv2/platform/{p}/observation.lisp" :verbose nil :print nil)',
        f'(load "uwrosv2/platform/{p}/robot.lisp" :verbose nil :print nil)',
        "(defun check-obs (frame)",
        "  (let ((expected (uwrosv2-robot:sample-observation))",
        "        (actual (uwrosv2-robot:decode-observation frame)))",
        "    (assert actual)",
        "    (mapc (lambda (e a) (assert (eq (car e) (car a))) (assert (equalp (cdr e) (cdr a)))) expected actual)",
        "    (assert (null (uwrosv2-robot:decode-observation (subseq frame 0 (- (length frame) 1)))))))",
        "(check-obs uwrosv2-robot:*sample-frame*)",
    ]
    if big is not None:
        cl.append(f"(check-obs #({' '.join(str(b) for b in big)}))")
    cl += [
        "(assert (equalp (uwrosv2-robot:encode-observation (uwrosv2-robot:sample-observation)) uwrosv2-robot:*sample-frame*))",
        "(let ((env (uwrosv2-robot:encode-command-envelope 42 #(17 34 51 68))))",
        "  (multiple-value-bind (seq back) (uwrosv2-robot:decode-feedback-envelope env)",
        "    (assert (= seq 42))",
        "    (assert (equalp back #(17 34 51 68)))))",
        "(assert (null (uwrosv2-robot:decode-feedback-envelope #(1 2 3))))",
        "(let ((client (uwrosv2-robot:make-robot-client)))",
        "  (assert (= (uwrosv2-robot:robot-version client) uwrosv2-robot:*default-version*))",
        f"  (assert (= (uwrosv2-robot:robot-profile client) {'uwrosv2-robot:*default-profile-id*' if has_prof else '0'})))",
        f"(assert (= uwrosv2-robot:*domain-dof* {pm['domain_dof']}))",
        f"(assert (= uwrosv2-robot:*domain-control-hz* {pm['domain_control_hz']}))",
        f"(assert (= uwrosv2-robot:*{pm['domain_enums'][0]['lisp']}* {pm['domain_enums'][0]['value']}))",
        f"(assert (= uwrosv2-robot:*wire-type-count* {pm['wire_type_count']}))",
        f"(assert (= uwrosv2-robot:*official-record-count* {pm['official_record_count']}))",
        f"(assert (= uwrosv2-robot:*route-count* {pm['route_count']}))",
        '(assert (not (uwrosv2-robot:has-official-record "__wros_nonexistent__")))',
        '(assert (not (uwrosv2-robot:has-route "/__wros_nonexistent__")))',
        *([f"(assert (uwrosv2-robot:has-official-record {c_string_literal(pm['record_names'][0])}))"] if pm["record_names"] else []),
        *([f"(assert (uwrosv2-robot:has-route {c_string_literal(pm['route_endpoints'][0])}))"] if pm["route_endpoints"] else []),
        *([f"(assert (uwrosv2-robot:has-native-method {c_string_literal(pm['native_methods'][0])}))"] if pm["native_methods"] else []),
        '(assert (not (uwrosv2-robot:has-native-method "__wros_nonexistent__")))',
        *([f"(assert (uwrosv2-robot:has-native-group {c_string_literal(pm['native_groups'][0])}))"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rl = rec["lisp"]
        sl = sub["lisp"]
        ml = sub["method_lisp"]
        f0 = rec["fields"][0]
        cl += [
            f"(let ((sub (uwrosv2-robot:make-{sl} :client (uwrosv2-robot:make-robot-client)))",
            f"      (cmd (uwrosv2-robot:make-{rl}))",
            f"      (bad (uwrosv2-robot:make-{rl} :{f0['lisp']} {f0['invalid']})))",
            f"  (assert (not (uwrosv2-robot:{rl}-validate bad)))",
            f"  (assert (null (uwrosv2-robot:{rl}-encode bad)))",
            f"  (multiple-value-bind (bst _bout) (uwrosv2-robot:{sl}-{ml} sub bad)",
            "    (declare (ignore _bout))",
            "    (assert (= bst 22)))",
            f"  (let* ((w24 (uwrosv2-robot:{rl}-encode cmd))",
            f"         (dec (uwrosv2-robot:{rl}-decode w24)))",
            "    (assert (and w24 (= (length w24) 24) dec)))",
            f"  (multiple-value-bind (ost env32) (uwrosv2-robot:{sl}-{ml} sub cmd)",
            "    (assert (= ost 0))",
            "    (multiple-value-bind (seq pay) (uwrosv2-robot:decode-feedback-envelope env32)",
            f"      (assert (and (= seq 1) (not (null (uwrosv2-robot:{rl}-decode pay))))))))",
        ]
    cl += [
        f"(let* ((bw1 (uwrosv2-robot:{r1['lisp']}-encode (uwrosv2-robot:make-{r1['lisp']})))",
        f"       (bw3 (uwrosv2-robot:{r3['lisp']}-encode (uwrosv2-robot:make-{r3['lisp']})))",
        "       (ap0 (uwrosv2-robot:agp-encode-page 1 48 0 bw1))",
        "       (ap1 (uwrosv2-robot:agp-encode-page 1 48 24 bw3))",
        "       (dp0 (uwrosv2-robot:agp-decode-page ap0))",
        "       (dp1 (uwrosv2-robot:agp-decode-page ap1)))",
        "  (assert (= (uwrosv2-robot:agp-page-count 48 24) 2))",
        "  (assert (and ap0 (= (length ap0) 48) ap1 (= (length ap1) 48)))",
        "  (assert (null (uwrosv2-robot:agp-encode-page 1 48 25 bw1)))",
        "  (assert (and dp0 dp1 (= (first dp0) 1) (= (second dp0) 48) (= (third dp1) 24)))",
        f"  (assert (and (uwrosv2-robot:{r1['lisp']}-decode (fifth dp0)) (uwrosv2-robot:{r3['lisp']}-decode (fifth dp1))))",
        "  (setf (aref ap0 0) #x42)",
        "  (assert (null (uwrosv2-robot:agp-decode-page ap0))))",
        "(assert (and (= uwrosv2-robot:*mujoco-submit-bytes* 288) (= uwrosv2-robot:*mujoco-result-bytes* 40)))",
        "(assert (and (uwrosv2-robot:mujoco-admit-target-mrad 500) (not (uwrosv2-robot:mujoco-admit-target-mrad 2000))))",
        "(assert (and (= (uwrosv2-robot:mujoco-compute-pd-milli 500 100 200) 780) (= (uwrosv2-robot:mujoco-compute-pd-milli -500 100 200) -1000)))",
        "(assert (null (uwrosv2-robot:mujoco-encode-driver-submit 7 1000000 2000)))",
        "(let* ((mj (uwrosv2-robot:mujoco-encode-driver-submit 7 1000000 500))",
        "       (r40 (make-array 40 :initial-element 0)))",
        "  (assert (and mj (= (length mj) 288) (= (aref mj 262) #xe0) (= (aref mj 263) #x3f)))",
        "  (setf (aref r40 8) 16 (aref r40 16) 7)",
        "  (let ((dec (uwrosv2-robot:mujoco-decode-driver-result r40)))",
        "    (assert (and dec (= (getf dec :remote-status) 0) (= (getf dec :body-len) 16) (= (getf dec :echoed-seq) 7))))",
        "  (assert (null (uwrosv2-robot:mujoco-decode-driver-result #(0 1 2)))))",
        "",
    ]
    out[f"src/examples/{p}/cl/main.lisp"] = "\n".join(cl)

    # 3. Perl (`main.pl`)
    pl = [
        f"# Complete {p} Perl example verifying ObservationRecord, DriverEnvelope, and RobotClient.",
        "use strict; use warnings;",
        f'require "uwrosv2/platform/{p}/Observation.pm";',
        f'require "uwrosv2/platform/{p}/Robot.pm";',
        "sub check_obs {",
        "    my ($frame) = @_;",
        "    my $expected = UwRosV2::PlatformRobot::sample_observation();",
        "    my $actual = UwRosV2::PlatformRobot::decode_observation($frame);",
        '    die "decode" unless defined($actual);',
        f'    die "cmp" unless join(",", @{{$actual->{{{first_field}}}}}) eq join(",", @{{$expected->{{{first_field}}}}});',
        "    my @trunc = @{$frame}[0 .. $#$frame - 1];",
        '    die "trunc" if defined(UwRosV2::PlatformRobot::decode_observation(\\@trunc));',
        "}",
        "check_obs(\\@UwRosV2::PlatformRobot::SAMPLE_FRAME);",
    ]
    if big is not None:
        pl.append(f"check_obs([{', '.join(str(b) for b in big)}]);")
    pl += [
        "my $reenc = UwRosV2::PlatformRobot::encode_observation(UwRosV2::PlatformRobot::sample_observation());",
        'die "encode" unless defined($reenc) && join(",", @$reenc) eq join(",", @UwRosV2::PlatformRobot::SAMPLE_FRAME);',
        "my $env = UwRosV2::PlatformRobot::encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44]);",
        "my ($seq, $back) = UwRosV2::PlatformRobot::decode_feedback_envelope($env);",
        'die "env" unless defined($seq) && $seq == 42 && join(",", @$back) eq "17,34,51,68";',
        "my ($bs, $bb) = UwRosV2::PlatformRobot::decode_feedback_envelope([1, 2, 3]);",
        'die "short" if defined($bs);',
        "my $client = UwRosV2::PlatformRobot->new_client(0, 0);",
        'die "ver" unless $client->version() == $UwRosV2::PlatformRobot::DEFAULT_VERSION;',
        f'die "prof" unless $client->profile() == {"0" if not has_prof else "$UwRosV2::PlatformRobot::DEFAULT_PROFILE_ID"};',
        f'die "dom" unless $UwRosV2::PlatformRobot::DOMAIN_DOF == {pm["domain_dof"]} && $UwRosV2::PlatformRobot::DOMAIN_CONTROL_HZ == {pm["domain_control_hz"]} && $UwRosV2::PlatformRobot::{pm["domain_enums"][0]["name"]} == {pm["domain_enums"][0]["value"]};',
        f'die "par" unless $UwRosV2::PlatformRobot::WIRE_TYPE_COUNT == {pm["wire_type_count"]} && $UwRosV2::PlatformRobot::OFFICIAL_RECORD_COUNT == {pm["official_record_count"]} && $UwRosV2::PlatformRobot::ROUTE_COUNT == {pm["route_count"]};',
        'die "neg" if UwRosV2::PlatformRobot::has_official_record("__wros_nonexistent__") || UwRosV2::PlatformRobot::has_route("/__wros_nonexistent__");',
        *([f'die "rec" unless UwRosV2::PlatformRobot::has_official_record({c_string_literal(pm["record_names"][0])});'] if pm["record_names"] else []),
        *([f'die "rte" unless UwRosV2::PlatformRobot::has_route({c_string_literal(pm["route_endpoints"][0])});'] if pm["route_endpoints"] else []),
        *([f'die "nm" unless UwRosV2::PlatformRobot::has_native_method({_sq(pm["native_methods"][0])}) && !UwRosV2::PlatformRobot::has_native_method(\'__wros_nonexistent__\');'] if pm["native_methods"] else []),
        *([f'die "ng" unless UwRosV2::PlatformRobot::has_native_group({_sq(pm["native_groups"][0])});'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        rs = rec["snake"]
        ss = sub["snake"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        pl += [
            "{",
            f"    my $sub = UwRosV2::PlatformRobot->new_{ss}($client);",
            f"    my $cmd = UwRosV2::PlatformRobot::{rp}();",
            f"    my $bad = UwRosV2::PlatformRobot::{rp}(); $bad->{{{f0['snake']}}} = {f0['invalid']};",
            f'    die "bad" if UwRosV2::PlatformRobot::{rs}_validate($bad) || defined(UwRosV2::PlatformRobot::{rs}_encode($bad));',
            f'    my $br = $sub->{ms}($bad); die "sbad" unless $br->[0] == 22 && $sub->{{next_seq}} == 1;',
            f'    my $w24 = UwRosV2::PlatformRobot::{rs}_encode($cmd); die "enc" unless defined($w24) && scalar(@$w24) == 24;',
            f'    my $dec = UwRosV2::PlatformRobot::{rs}_decode($w24); die "dec" unless defined($dec) && $dec->{{{f0["snake"]}}} == $cmd->{{{f0["snake"]}}};',
            f'    $w24->[0] = ($w24->[0] + 1) % 256; die "mag" if defined(UwRosV2::PlatformRobot::{rs}_decode($w24));',
            f'    my $or = $sub->{ms}($cmd); die "sok" unless $or->[0] == 0 && $sub->{{next_seq}} == 2;',
            f'    my ($osq, $opy) = UwRosV2::PlatformRobot::decode_feedback_envelope($or->[1]);',
            f'    die "env" unless defined($osq) && $osq == 1 && defined(UwRosV2::PlatformRobot::{rs}_decode($opy));',
            "}",
        ]
    pl += [
        f"my $bw1 = UwRosV2::PlatformRobot::{r1['snake']}_encode(UwRosV2::PlatformRobot::{r1['name']}());",
        f"my $bw3 = UwRosV2::PlatformRobot::{r3['snake']}_encode(UwRosV2::PlatformRobot::{r3['name']}());",
        'die "agp_cnt" unless UwRosV2::PlatformRobot::agp_page_count(48, 24) == 2;',
        "my $ap0 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 0, $bw1);",
        "my $ap1 = UwRosV2::PlatformRobot::agp_encode_page(1, 48, 24, $bw3);",
        'die "agp_e" unless defined($ap0) && scalar(@$ap0) == 48 && defined($ap1) && scalar(@$ap1) == 48;',
        'die "agp_o" if defined(UwRosV2::PlatformRobot::agp_encode_page(1, 48, 25, $bw1));',
        "my $dp0 = UwRosV2::PlatformRobot::agp_decode_page($ap0); my $dp1 = UwRosV2::PlatformRobot::agp_decode_page($ap1);",
        'die "agp_d" unless defined($dp0) && defined($dp1) && $dp0->{flags} == 1 && $dp0->{total_len} == 48 && $dp1->{page_offset} == 24;',
        f'die "agp_p" unless defined(UwRosV2::PlatformRobot::{r1["snake"]}_decode($dp0->{{payload}})) && defined(UwRosV2::PlatformRobot::{r3["snake"]}_decode($dp1->{{payload}}));',
        "$ap0->[0] = 0x42;",
        'die "agp_m" if defined(UwRosV2::PlatformRobot::agp_decode_page($ap0));',
        'die "mj_meta" unless $UwRosV2::PlatformRobot::MUJOCO_SUBMIT_BYTES == 288 && $UwRosV2::PlatformRobot::MUJOCO_RESULT_BYTES == 40;',
        'die "mj_adm" unless UwRosV2::PlatformRobot::mujoco_admit_target_mrad(500) && !UwRosV2::PlatformRobot::mujoco_admit_target_mrad(2000);',
        'die "mj_pd" unless UwRosV2::PlatformRobot::mujoco_compute_pd_milli(500, 100, 200) == 780 && UwRosV2::PlatformRobot::mujoco_compute_pd_milli(-500, 100, 200) == -1000;',
        'die "mj_rej" if defined(UwRosV2::PlatformRobot::mujoco_encode_driver_submit(7, 1000000, 2000));',
        'my $mj = UwRosV2::PlatformRobot::mujoco_encode_driver_submit(7, 1000000, 500);',
        'die "mj_enc" unless defined($mj) && scalar(@$mj) == 288 && $mj->[262] == 0xe0 && $mj->[263] == 0x3f;',
        'my $mj_r40 = [(0) x 40]; $mj_r40->[8] = 16; $mj_r40->[16] = 7;',
        'my $mj_dec = UwRosV2::PlatformRobot::mujoco_decode_driver_result($mj_r40);',
        'die "mj_dec" unless defined($mj_dec) && $mj_dec->{remote_status} == 0 && $mj_dec->{body_len} == 16 && $mj_dec->{echoed_seq} == 7;',
        "",
    ]
    out[f"src/examples/{p}/perl/main.pl"] = "\n".join(pl)

    # 4. PHP (`main.php`)
    php = [
        "<?php",
        "declare(strict_types=1);",
        f"require_once __DIR__ . '/uwrosv2/platform/{p}/observation.php';",
        f"require_once __DIR__ . '/uwrosv2/platform/{p}/robot.php';",
        "use UwRosV2\\Platform\\Robot;",
        "function checkObs(array $frame): void {",
        "    $expected = Robot::sampleObservation();",
        "    $actual = Robot::decodeObservation($frame);",
        "    if ($actual === null || $actual !== $expected) exit(1);",
        "    if (Robot::decodeObservation(array_slice($frame, 0, count($frame) - 1)) !== null) exit(2);",
        "}",
        "checkObs(Robot::SAMPLE_FRAME);",
    ]
    if big is not None:
        php.append(f"checkObs([{', '.join(str(b) for b in big)}]);")
    php += [
        "if (Robot::encodeObservation(Robot::sampleObservation()) !== Robot::SAMPLE_FRAME) exit(3);",
        "$env = Robot::encodeCommandEnvelope(42, [0x11, 0x22, 0x33, 0x44]);",
        "$fb = Robot::decodeFeedbackEnvelope($env);",
        'if ($fb === null || $fb["sequence"] !== 42 || $fb["payload"] !== [0x11, 0x22, 0x33, 0x44]) exit(4);',
        "if (Robot::decodeFeedbackEnvelope([1, 2, 3]) !== null) exit(5);",
        "$client = new Robot();",
        "if ($client->version() !== Robot::DEFAULT_VERSION) exit(6);",
        f"if ($client->profile() !== {'Robot::DEFAULT_PROFILE_ID' if has_prof else '0'}) exit(7);",
        f"if (Robot::DOMAIN_DOF !== {pm['domain_dof']} || Robot::DOMAIN_CONTROL_HZ !== {pm['domain_control_hz']} || Robot::{pm['domain_enums'][0]['name']} !== {pm['domain_enums'][0]['value']}) exit(6);",
        f"if (Robot::WIRE_TYPE_COUNT !== {pm['wire_type_count']} || Robot::OFFICIAL_RECORD_COUNT !== {pm['official_record_count']} || Robot::ROUTE_COUNT !== {pm['route_count']}) exit(8);",
        'if (Robot::hasOfficialRecord("__wros_nonexistent__") || Robot::hasRoute("/__wros_nonexistent__")) exit(9);',
        *([f"if (!Robot::hasOfficialRecord({c_string_literal(pm['record_names'][0])})) exit(10);"] if pm["record_names"] else []),
        *([f"if (!Robot::hasRoute({c_string_literal(pm['route_endpoints'][0])})) exit(11);"] if pm["route_endpoints"] else []),
        *([f"if (!Robot::hasNativeMethod({_sq(pm['native_methods'][0])}) || Robot::hasNativeMethod('__wros_nonexistent__')) exit(12);"] if pm["native_methods"] else []),
        *([f"if (!Robot::hasNativeGroup({_sq(pm['native_groups'][0])})) exit(13);"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        mc = sub["method_camel"]
        f0 = rec["fields"][0]
        php += [
            f"$sub = new \\UwRosV2\\Platform\\{sp}($client);",
            f"$cmd = \\UwRosV2\\Platform\\{rp}::sample();",
            f"$bad = \\UwRosV2\\Platform\\{rp}::sample(); $bad->{f0['camel']} = {f0['invalid']};",
            "if ($bad->validate() || $bad->encode() !== null) exit(20);",
            f"$br = $sub->{mc}($bad); if ($br[0] !== 22 || $sub->nextSeq !== 1) exit(21);",
            "$w24 = $cmd->encode(); if ($w24 === null || count($w24) !== 24) exit(22);",
            f"$dec = \\UwRosV2\\Platform\\{rp}::decode($w24); if ($dec === null || $dec->{f0['camel']} !== $cmd->{f0['camel']}) exit(23);",
            f"$w24[0] = ($w24[0] ^ 0xff); if (\\UwRosV2\\Platform\\{rp}::decode($w24) !== null) exit(24);",
            f"$or = $sub->{mc}($cmd); if ($or[0] !== 0 || $sub->nextSeq !== 2) exit(25);",
            "$ofb = Robot::decodeFeedbackEnvelope($or[1]);",
            f"if ($ofb === null || $ofb['sequence'] !== 1 || \\UwRosV2\\Platform\\{rp}::decode($ofb['payload']) === null) exit(26);",
        ]
    php += [
        f"$b1 = \\UwRosV2\\Platform\\{r1['name']}::sample(); $b3 = \\UwRosV2\\Platform\\{r3['name']}::sample();",
        "$bw1 = $b1->encode(); $bw3 = $b3->encode(); if ($bw1 === null || $bw3 === null) exit(27);",
        "if (Robot::agpPageCount(48, 24) !== 2) exit(28);",
        "$ap0 = Robot::encodeAgpPage(1, 48, 0, $bw1); $ap1 = Robot::encodeAgpPage(1, 48, 24, $bw3);",
        "if ($ap0 === null || count($ap0) !== 48 || $ap1 === null || count($ap1) !== 48) exit(29);",
        "if (Robot::encodeAgpPage(1, 48, 25, $bw1) !== null) exit(30);",
        "$dp0 = Robot::decodeAgpPage($ap0); $dp1 = Robot::decodeAgpPage($ap1);",
        'if ($dp0 === null || $dp1 === null || $dp0["flags"] !== 1 || $dp0["totalLen"] !== 48 || $dp1["pageOffset"] !== 24) exit(31);',
        f'$d1 = \\UwRosV2\\Platform\\{r1["name"]}::decode($dp0["payload"]); $d3 = \\UwRosV2\\Platform\\{r3["name"]}::decode($dp1["payload"]);',
        f'if ($d1 === null || $d3 === null || $d1->{r1["fields"][0]["camel"]} !== $b1->{r1["fields"][0]["camel"]} || $d3->{r3["fields"][0]["camel"]} !== $b3->{r3["fields"][0]["camel"]}) exit(32);',
        "$ap0[0] = 0x42;",
        "if (Robot::decodeAgpPage($ap0) !== null) exit(33);",
        "if (Robot::MUJOCO_SUBMIT_BYTES !== 288 || Robot::MUJOCO_RESULT_BYTES !== 40) exit(34);",
        "if (!Robot::mujocoAdmitTargetMrad(500) || Robot::mujocoAdmitTargetMrad(2000)) exit(35);",
        "if (Robot::mujocoComputePdMilli(500, 100, 200) !== 780 || Robot::mujocoComputePdMilli(-500, 100, 200) !== -1000) exit(36);",
        "if (Robot::mujocoEncodeDriverSubmit(7, 1000000, 2000) !== null) exit(37);",
        "$mj = Robot::mujocoEncodeDriverSubmit(7, 1000000, 500);",
        "if ($mj === null || count($mj) !== 288 || $mj[262] !== 0xe0 || $mj[263] !== 0x3f) exit(38);",
        "$mjR40 = array_fill(0, 40, 0); $mjR40[8] = 16; $mjR40[16] = 7;",
        "$mjDec = Robot::mujocoDecodeDriverResult($mjR40);",
        "if ($mjDec === null || $mjDec['remote_status'] !== 0 || $mjDec['body_len'] !== 16 || $mjDec['echoed_seq'] !== 7) exit(39);",
        "",
    ]
    out[f"src/examples/{p}/php/main.php"] = "\n".join(php)

    # 5. GNU R (`main.R`)
    r_ex = [
        f'sys.source("uwrosv2/platform/{p}/observation.R", envir = environment())',
        f'sys.source("uwrosv2/platform/{p}/robot.R", envir = environment())',
        "check_obs <- function(frame) {",
        "  expected <- wros_sample_observation()",
        "  actual <- wros_decode_observation(frame)",
        "  stopifnot(!is.null(actual), identical(actual, expected))",
        "  stopifnot(is.null(wros_decode_observation(frame[-length(frame)])))",
        "}",
        "check_obs(wros_sample_frame)",
    ]
    if big is not None:
        r_ex.append(f"check_obs(c({', '.join(f'{b}L' for b in big)}))")
    r_ex += [
        "stopifnot(identical(wros_encode_observation(wros_sample_observation()), as.integer(wros_sample_frame)))",
        "env_b <- wros_encode_command_envelope(42, c(17L, 34L, 51L, 68L))",
        "fb <- wros_decode_feedback_envelope(env_b)",
        "stopifnot(!is.null(fb), fb$sequence == 42, identical(fb$payload, c(17L, 34L, 51L, 68L)))",
        "stopifnot(is.null(wros_decode_feedback_envelope(c(1L, 2L, 3L))))",
        "client <- wros_robot_client()",
        "stopifnot(client$version() == wros_default_version)",
        f"stopifnot(client$profile() == {'wros_default_profile_id' if has_prof else '0L'})",
        f"stopifnot(wros_domain_dof == {pm['domain_dof']}L, wros_domain_control_hz == {pm['domain_control_hz']}L, wros_domain_enums${pm['domain_enums'][0]['name']} == {pm['domain_enums'][0]['value']}L)",
        f"stopifnot(wros_wire_type_count == {pm['wire_type_count']}L, wros_official_record_count == {pm['official_record_count']}L, wros_route_count == {pm['route_count']}L)",
        'stopifnot(!wros_has_official_record("__wros_nonexistent__"), !wros_has_route("/__wros_nonexistent__"))',
        *([f"stopifnot(wros_has_official_record({c_string_literal(pm['record_names'][0])}))"] if pm["record_names"] else []),
        *([f"stopifnot(wros_has_route({c_string_literal(pm['route_endpoints'][0])}))"] if pm["route_endpoints"] else []),
        *([f"stopifnot(wros_has_native_method({_sq(pm['native_methods'][0])}), !wros_has_native_method('__wros_nonexistent__'))"] if pm["native_methods"] else []),
        *([f"stopifnot(wros_has_native_group({_sq(pm['native_groups'][0])}))"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        r_ex += [
            f"sub_{ms} <- {sp}(client)",
            f"cmd_{ms} <- {rp}$sample()",
            f"bad_{ms} <- {rp}$sample(); bad_{ms}${f0['snake']} <- {f0['invalid']}L",
            f"stopifnot(!{rp}$validate(bad_{ms}), is.null({rp}$encode(bad_{ms})))",
            f"br_{ms} <- sub_{ms}${ms}(bad_{ms}); stopifnot(br_{ms}$status == 22L)",
            f"w24_{ms} <- {rp}$encode(cmd_{ms}); stopifnot(!is.null(w24_{ms}), length(w24_{ms}) == 24L)",
            f"dec_{ms} <- {rp}$decode(w24_{ms}); stopifnot(!is.null(dec_{ms}), dec_{ms}${f0['snake']} == cmd_{ms}${f0['snake']})",
            f"w24_{ms}[1] <- as.integer((w24_{ms}[1] + 1L) %% 256L); stopifnot(is.null({rp}$decode(w24_{ms})))",
            f"or_{ms} <- sub_{ms}${ms}(cmd_{ms}); stopifnot(or_{ms}$status == 0L)",
            f"ofb_{ms} <- wros_decode_feedback_envelope(or_{ms}$bytes)",
            f"stopifnot(!is.null(ofb_{ms}), ofb_{ms}$sequence == 1, !is.null({rp}$decode(ofb_{ms}$payload)))",
        ]
    r_ex += [
        f"b1 <- {r1['name']}$sample(); b3 <- {r3['name']}$sample()",
        f"bw1 <- {r1['name']}$encode(b1); bw3 <- {r3['name']}$encode(b3)",
        "stopifnot(wros_agp_page_count(48, 24) == 2L)",
        "ap0 <- wros_agp_encode_page(1, 48, 0, bw1); ap1 <- wros_agp_encode_page(1, 48, 24, bw3)",
        "stopifnot(!is.null(ap0), length(ap0) == 48L, !is.null(ap1), length(ap1) == 48L)",
        "stopifnot(is.null(wros_agp_encode_page(1, 48, 25, bw1)))",
        "dp0 <- wros_agp_decode_page(ap0); dp1 <- wros_agp_decode_page(ap1)",
        "stopifnot(!is.null(dp0), !is.null(dp1), dp0$flags == 1, dp0$total_len == 48, dp1$page_offset == 24)",
        f"d1 <- {r1['name']}$decode(dp0$payload); d3 <- {r3['name']}$decode(dp1$payload)",
        f"stopifnot(!is.null(d1), !is.null(d3), d1${r1['fields'][0]['snake']} == b1${r1['fields'][0]['snake']}, d3${r3['fields'][0]['snake']} == b3${r3['fields'][0]['snake']})",
        "ap0[1] <- 66L",
        "stopifnot(is.null(wros_agp_decode_page(ap0)))",
        "stopifnot(wros_mujoco_submit_bytes == 288L, wros_mujoco_result_bytes == 40L)",
        "stopifnot(wros_mujoco_admit_target_mrad(500L), !wros_mujoco_admit_target_mrad(2000L))",
        "stopifnot(wros_mujoco_compute_pd_milli(500L, 100L, 200L) == 780L, wros_mujoco_compute_pd_milli(-500L, 100L, 200L) == -1000L)",
        "stopifnot(is.null(wros_mujoco_encode_driver_submit(7, 1000000, 2000L)))",
        "mj <- wros_mujoco_encode_driver_submit(7, 1000000, 500L)",
        "stopifnot(!is.null(mj), length(mj) == 288L, mj[263L] == 224L, mj[264L] == 63L)",
        "mj_r40 <- rep(0L, 40L); mj_r40[9L] <- 16L; mj_r40[17L] <- 7L",
        "mj_dec <- wros_mujoco_decode_driver_result(mj_r40)",
        "stopifnot(!is.null(mj_dec), mj_dec$remote_status == 0, mj_dec$body_len == 16, mj_dec$echoed_seq == 7)",
        "",
    ]
    out[f"src/examples/{p}/r/main.R"] = "\n".join(r_ex)

    # 6. Ruby / mruby (`main.rb`)
    rb = [
        f'require_relative "uwrosv2/platform/{p}/observation"',
        f'require_relative "uwrosv2/platform/{p}/robot"',
        "def check_obs(frame)",
        "  expected = UwRosV2PlatformRobot.sample_observation",
        "  actual = UwRosV2PlatformRobot.decode_observation(frame)",
        "  raise 'decode' if actual.nil? || actual != expected",
        "  raise 'trunc' unless UwRosV2PlatformRobot.decode_observation(frame[0...-1]).nil?",
        "end",
        "check_obs(UwRosV2PlatformRobot::SAMPLE_FRAME)",
    ]
    if big is not None:
        rb.append(f"check_obs([{', '.join(str(b) for b in big)}])")
    rb += [
        "raise 'encode' unless UwRosV2PlatformRobot.encode_observation(UwRosV2PlatformRobot.sample_observation) == UwRosV2PlatformRobot::SAMPLE_FRAME",
        "env = UwRosV2PlatformRobot.encode_command_envelope(42, [0x11, 0x22, 0x33, 0x44])",
        "fb = UwRosV2PlatformRobot.decode_feedback_envelope(env)",
        "raise 'env' if fb.nil? || fb[0] != 42 || fb[1] != [0x11, 0x22, 0x33, 0x44]",
        "raise 'short' unless UwRosV2PlatformRobot.decode_feedback_envelope([1, 2, 3]).nil?",
        "client = UwRosV2PlatformRobot::RobotClient.new",
        "raise 'ver' unless client.version == UwRosV2PlatformRobot::DEFAULT_VERSION",
        f"raise 'prof' unless client.profile == {'UwRosV2PlatformRobot::DEFAULT_PROFILE_ID' if has_prof else '0'}",
        f"raise 'dom' unless UwRosV2PlatformRobot::DOMAIN_DOF == {pm['domain_dof']} && UwRosV2PlatformRobot::DOMAIN_CONTROL_HZ == {pm['domain_control_hz']} && UwRosV2PlatformRobot::{pm['domain_enums'][0]['name']} == {pm['domain_enums'][0]['value']}",
        f"raise 'par' unless UwRosV2PlatformRobot::WIRE_TYPE_COUNT == {pm['wire_type_count']} && UwRosV2PlatformRobot::OFFICIAL_RECORD_COUNT == {pm['official_record_count']} && UwRosV2PlatformRobot::ROUTE_COUNT == {pm['route_count']}",
        "raise 'neg' if UwRosV2PlatformRobot.has_official_record?('__wros_nonexistent__') || UwRosV2PlatformRobot.has_route?('/__wros_nonexistent__')",
        *([f"raise 'rec' unless UwRosV2PlatformRobot.has_official_record?({c_string_literal(pm['record_names'][0])})"] if pm["record_names"] else []),
        *([f"raise 'rte' unless UwRosV2PlatformRobot.has_route?({c_string_literal(pm['route_endpoints'][0])})"] if pm["route_endpoints"] else []),
        *([f"raise 'nm' unless UwRosV2PlatformRobot.has_native_method({_sq(pm['native_methods'][0])}) && !UwRosV2PlatformRobot.has_native_method('__wros_nonexistent__')"] if pm["native_methods"] else []),
        *([f"raise 'ng' unless UwRosV2PlatformRobot.has_native_group({_sq(pm['native_groups'][0])})"] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rp = rec["name"]
        sp = sub["class_name"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        rb += [
            f"sub = UwRosV2PlatformRobot::{sp}.new(client)",
            f"cmd = UwRosV2PlatformRobot::{rp}.sample",
            f"bad = UwRosV2PlatformRobot::{rp}.sample; bad.{f0['snake']} = {f0['invalid']}",
            "raise 'bad' if bad.validate? || !bad.encode.nil?",
            f"br = sub.{ms}(bad); raise 'sbad' unless br[0] == 22",
            "w24 = cmd.encode; raise 'enc' if w24.nil? || w24.length != 24",
            f"dec = UwRosV2PlatformRobot::{rp}.decode(w24); raise 'dec' if dec.nil? || dec.{f0['snake']} != cmd.{f0['snake']}",
            f"w24[0] = (w24[0] ^ 0xff); raise 'mag' unless UwRosV2PlatformRobot::{rp}.decode(w24).nil?",
            f"or_res = sub.{ms}(cmd); raise 'sok' unless or_res[0] == 0",
            f"ofb = UwRosV2PlatformRobot.decode_feedback_envelope(or_res[1]); raise 'env' if ofb.nil? || ofb[0] != 1 || UwRosV2PlatformRobot::{rp}.decode(ofb[1]).nil?",
        ]
    rb += [
        f"b1 = UwRosV2PlatformRobot::{r1['name']}.sample; b3 = UwRosV2PlatformRobot::{r3['name']}.sample",
        "bw1 = b1.encode; bw3 = b3.encode; raise 'b48' if bw1.nil? || bw3.nil?",
        "raise 'agp_cnt' unless UwRosV2PlatformRobot.agp_page_count(48, 24) == 2",
        "ap0 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 0, bw1); ap1 = UwRosV2PlatformRobot.agp_encode_page(1, 48, 24, bw3)",
        "raise 'agp_e' if ap0.nil? || ap0.length != 48 || ap1.nil? || ap1.length != 48",
        "raise 'agp_o' unless UwRosV2PlatformRobot.agp_encode_page(1, 48, 25, bw1).nil?",
        "dp0 = UwRosV2PlatformRobot.agp_decode_page(ap0); dp1 = UwRosV2PlatformRobot.agp_decode_page(ap1)",
        "raise 'agp_d' if dp0.nil? || dp1.nil? || dp0[:flags] != 1 || dp0[:total_len] != 48 || dp1[:page_offset] != 24",
        f"d1 = UwRosV2PlatformRobot::{r1['name']}.decode(dp0[:payload]); d3 = UwRosV2PlatformRobot::{r3['name']}.decode(dp1[:payload])",
        f"raise 'agp_p' if d1.nil? || d3.nil? || d1.{r1['fields'][0]['snake']} != b1.{r1['fields'][0]['snake']} || d3.{r3['fields'][0]['snake']} != b3.{r3['fields'][0]['snake']}",
        "ap0[0] = 0x42",
        "raise 'agp_m' unless UwRosV2PlatformRobot.agp_decode_page(ap0).nil?",
        "raise 'mj_meta' unless UwRosV2PlatformRobot::MUJOCO_SUBMIT_BYTES == 288 && UwRosV2PlatformRobot::MUJOCO_RESULT_BYTES == 40",
        "raise 'mj_adm' unless UwRosV2PlatformRobot.mujoco_admit_target_mrad(500) && !UwRosV2PlatformRobot.mujoco_admit_target_mrad(2000)",
        "raise 'mj_pd' unless UwRosV2PlatformRobot.mujoco_compute_pd_milli(500, 100, 200) == 780 && UwRosV2PlatformRobot.mujoco_compute_pd_milli(-500, 100, 200) == -1000",
        "raise 'mj_rej' unless UwRosV2PlatformRobot.mujoco_encode_driver_submit(7, 1000000, 2000).nil?",
        "mj = UwRosV2PlatformRobot.mujoco_encode_driver_submit(7, 1000000, 500)",
        "raise 'mj_enc' if mj.nil? || mj.length != 288 || mj[262] != 0xe0 || mj[263] != 0x3f",
        "mj_r40 = Array.new(40, 0); mj_r40[8] = 16; mj_r40[16] = 7",
        "mj_dec = UwRosV2PlatformRobot.mujoco_decode_driver_result(mj_r40)",
        "raise 'mj_dec' if mj_dec.nil? || mj_dec[:remote_status] != 0 || mj_dec[:body_len] != 16 || mj_dec[:echoed_seq] != 7",
        "",
    ]
    out[f"src/examples/{p}/ruby/main.rb"] = "\n".join(rb)

    # 7. Tcl (`main.tcl`)
    tcl = [
        f"source [file join [file dirname [info script]] uwrosv2 platform {p} observation.tcl]",
        f"source [file join [file dirname [info script]] uwrosv2 platform {p} robot.tcl]",
        "proc check_obs {frame} {",
        "    set expected [::uwrosv2_robot::sample_observation]",
        "    set actual [::uwrosv2_robot::decode_observation $frame]",
        f'    if {{[llength $actual] == 0 || [dict get $actual {first_field}] ne [dict get $expected {first_field}]}} {{ error "decode" }}',
        '    if {[llength [::uwrosv2_robot::decode_observation [lrange $frame 0 end-1]]] != 0} { error "trunc" }',
        "}",
        "check_obs $::uwrosv2_robot::sample_frame",
    ]
    if big is not None:
        tcl.append(f"check_obs [list {' '.join(str(b) for b in big)}]")
    tcl += [
        'set reenc [::uwrosv2_robot::encode_observation [::uwrosv2_robot::sample_observation]]',
        'if {$reenc ne $::uwrosv2_robot::sample_frame} { error "encode" }',
        "set env [::uwrosv2_robot::encode_command_envelope 42 {17 34 51 68}]",
        "set fb [::uwrosv2_robot::decode_feedback_envelope $env]",
        'if {[llength $fb] != 2 || [lindex $fb 0] != 42 || [lindex $fb 1] ne {17 34 51 68}} { error "env" }',
        'if {[llength [::uwrosv2_robot::decode_feedback_envelope {1 2 3}]] != 0} { error "short" }',
        'if {[::uwrosv2_robot::version] != $::uwrosv2_robot::default_version} { error "ver" }',
        f'if {{[::uwrosv2_robot::profile] != {"0" if not has_prof else "$::uwrosv2_robot::default_profile_id"}}} {{ error "prof" }}',
        f'if {{$::uwrosv2_robot::domain_dof != {pm["domain_dof"]} || $::uwrosv2_robot::domain_control_hz != {pm["domain_control_hz"]} || $::uwrosv2_robot::domain_enums({pm["domain_enums"][0]["name"]}) != {pm["domain_enums"][0]["value"]}}} {{ error "dom_meta" }}',
        f'if {{$::uwrosv2_robot::wire_type_count != {pm["wire_type_count"]} || $::uwrosv2_robot::official_record_count != {pm["official_record_count"]} || $::uwrosv2_robot::route_count != {pm["route_count"]}}} {{ error "parity" }}',
        'if {[::uwrosv2_robot::has_official_record "__wros_nonexistent__"] || [::uwrosv2_robot::has_route "/__wros_nonexistent__"]} { error "neg" }',
        *([f'if {{![::uwrosv2_robot::has_official_record {{{pm["record_names"][0]}}}]}} {{ error "rec" }}'] if pm["record_names"] else []),
        *([f'if {{![::uwrosv2_robot::has_route {{{pm["route_endpoints"][0]}}}]}} {{ error "route" }}'] if pm["route_endpoints"] else []),
        *([f'set _wros_nm0 {_tcl(pm["native_methods"][0])}', 'if {![::uwrosv2_robot::has_native_method $_wros_nm0] || [::uwrosv2_robot::has_native_method "__wros_nonexistent__"]} { error "nm" }'] if pm["native_methods"] else []),
        *([f'set _wros_ng0 {_tcl(pm["native_groups"][0])}', 'if {![::uwrosv2_robot::has_native_group $_wros_ng0]} { error "ng" }'] if pm["native_groups"] else []),
    ]
    for sub in (s0, s1, s2, s3):
        rec = rmap[sub["record_name"]]
        rs = rec["snake"]
        ss = sub["snake"]
        ms = sub["method_snake"]
        f0 = rec["fields"][0]
        tcl += [
            f"set cmd [::uwrosv2_robot::{rs}_sample]",
            f"set bad [::uwrosv2_robot::{rs}_sample]; dict set bad {f0['snake']} {f0['invalid']}",
            f'if {{[::uwrosv2_robot::{rs}_validate $bad] || [llength [::uwrosv2_robot::{rs}_encode $bad]] != 0}} {{ error "bad_val" }}',
            f'set br [::uwrosv2_robot::{ss}_{ms} $bad]; if {{[lindex $br 0] != 22}} {{ error "sub_bad" }}',
            f'set w24 [::uwrosv2_robot::{rs}_encode $cmd]; if {{[llength $w24] != 24}} {{ error "cmd_enc" }}',
            f'set dec [::uwrosv2_robot::{rs}_decode $w24]; if {{[llength $dec] == 0 || [dict get $dec {f0["snake"]}] != [dict get $cmd {f0["snake"]}]}} {{ error "cmd_dec" }}',
            f'set bm [lreplace $w24 0 0 [expr {{([lindex $w24 0] ^ 0xff) & 0xff}}]]; if {{[llength [::uwrosv2_robot::{rs}_decode $bm]] != 0}} {{ error "magic24" }}',
            f'set or [::uwrosv2_robot::{ss}_{ms} $cmd]; if {{[lindex $or 0] != 0}} {{ error "sub_ok" }}',
            f'set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {{[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::{rs}_decode [lindex $ofb 1]]] == 0}} {{ error "sub_env" }}',
        ]
    tcl += [
        f"set bw1 [::uwrosv2_robot::{r1['snake']}_encode [::uwrosv2_robot::{r1['snake']}_sample]]",
        f"set bw3 [::uwrosv2_robot::{r3['snake']}_encode [::uwrosv2_robot::{r3['snake']}_sample]]",
        'if {[::uwrosv2_robot::agp_page_count 48 24] != 2} { error "agp cnt" }',
        "set ap0 [::uwrosv2_robot::agp_encode_page 1 48 0 $bw1]",
        "set ap1 [::uwrosv2_robot::agp_encode_page 1 48 24 $bw3]",
        'if {[llength $ap0] != 48 || [llength $ap1] != 48} { error "agp enc" }',
        'if {[llength [::uwrosv2_robot::agp_encode_page 1 48 25 $bw1]] != 0} { error "agp ovf" }',
        "set dp0 [::uwrosv2_robot::agp_decode_page $ap0]; set dp1 [::uwrosv2_robot::agp_decode_page $ap1]",
        'if {[llength $dp0] != 5 || [llength $dp1] != 5 || [lindex $dp0 0] != 1 || [lindex $dp0 1] != 48 || [lindex $dp1 2] != 24} { error "agp dec" }',
        f'set d1 [::uwrosv2_robot::{r1["snake"]}_decode [lindex $dp0 4]]; set d3 [::uwrosv2_robot::{r3["snake"]}_decode [lindex $dp1 4]]',
        f'if {{[llength $d1] == 0 || [llength $d3] == 0}} {{ error "agp pay" }}',
        "set agp_bad [lreplace $ap0 0 0 66]",
        'if {[llength [::uwrosv2_robot::agp_decode_page $agp_bad]] != 0} { error "agp magic" }',
        'if {$::uwrosv2_robot::mujoco_submit_bytes != 288 || $::uwrosv2_robot::mujoco_result_bytes != 40} { error "mj_meta" }',
        'if {![::uwrosv2_robot::mujoco_admit_target_mrad 500] || [::uwrosv2_robot::mujoco_admit_target_mrad 2000]} { error "mj_adm" }',
        'if {[::uwrosv2_robot::mujoco_compute_pd_milli 500 100 200] != 780 || [::uwrosv2_robot::mujoco_compute_pd_milli -500 100 200] != -1000} { error "mj_pd" }',
        'if {[llength [::uwrosv2_robot::mujoco_encode_driver_submit 7 1000000 2000]] != 0} { error "mj_rej" }',
        "set mj [::uwrosv2_robot::mujoco_encode_driver_submit 7 1000000 500]",
        'if {[llength $mj] != 288 || [lindex $mj 262] != 0xe0 || [lindex $mj 263] != 0x3f} { error "mj_enc" }',
        "set mj_r40 {}; for {set _i 0} {$_i < 40} {incr _i} { lappend mj_r40 0 }; lset mj_r40 8 16; lset mj_r40 16 7",
        "set mj_dec [::uwrosv2_robot::mujoco_decode_driver_result $mj_r40]",
        'if {[llength $mj_dec] == 0 || [dict get $mj_dec remote_status] != 0 || [dict get $mj_dec body_len] != 16 || [dict get $mj_dec echoed_seq] != 7} { error "mj_dec" }',
        "",
    ]
    out[f"src/examples/{p}/tcl/main.tcl"] = "\n".join(tcl)


def render_platform_examples(
    record,
    contract: dict,
    root: Path,
) -> tuple[dict[str, str], set[str]]:
    """Emit all 33 examples, Xmake scripts, executable build.py, and English READMEs for one platform."""
    p, ident = record.platform, record.ident
    out: dict[str, str] = {}
    executables: set[str] = set()

    # Non-custom source generation across all languages
    if (p, "c") not in CUSTOM_EXAMPLES and (p, "cpp") not in CUSTOM_EXAMPLES:
        _emit_c_and_cpp_ex(p, ident, record, contract, out)
    else:
        # Handle individually if only one of c/cpp is non-custom
        tmp_c: dict[str, str] = {}
        _emit_c_and_cpp_ex(p, ident, record, contract, tmp_c)
        for lang_k, fname in (("c", "main.c"), ("cpp", "main.cpp")):
            if (p, lang_k) not in CUSTOM_EXAMPLES:
                rel = f"src/examples/{p}/{lang_k}/{fname}"
                out[rel] = tmp_c[rel]

    _emit_objc_and_objcpp_ex(p, ident, contract, out)

    if (p, "rust") not in CUSTOM_EXAMPLES:
        _emit_rust_ex(p, contract, out)
    if (p, "zig") not in CUSTOM_EXAMPLES:
        _emit_zig_ex(p, contract, out)

    _emit_odin_ex(p, contract, out)
    _emit_d_and_nim_ex(p, ident, contract, out)
    _emit_c_bridge_examples(p, record, contract, out)

    for gl in ("go", "tinygo"):
        if (p, gl) not in CUSTOM_EXAMPLES:
            _emit_go_tinygo_ex(p, gl, contract, root, out)

    tmp_jk: dict[str, str] = {}
    _emit_java_and_kotlin_ex(p, ident, contract, tmp_jk)
    if (p, "java") not in CUSTOM_EXAMPLES:
        rel_j = f"src/examples/{p}/java/Main.java"
        out[rel_j] = tmp_jk[rel_j]
    rel_k = f"src/examples/{p}/kotlin/Main.kt"
    out[rel_k] = tmp_jk[rel_k]

    _emit_dotnet_ex(p, contract, out)

    tmp_web: dict[str, str] = {}
    _emit_as_js_ts_ex(p, contract, tmp_web)
    for wlang, fname in (("as", "main.ts"), ("js", "main.mjs"), ("typescript", "main.ts")):
        if (p, wlang) not in CUSTOM_EXAMPLES:
            rel_w = f"src/examples/{p}/{wlang}/{fname}"
            out[rel_w] = tmp_web[rel_w]

    if (p, "py") not in CUSTOM_EXAMPLES:
        _emit_python_ex(p, ident, contract, out)

    if (p, "wat") not in CUSTOM_EXAMPLES:
        out[f"src/examples/{p}/wat/main.wat"] = wat_module(record, example=True, contract=contract)

    _emit_script_examples(p, record, contract, out)

    # Emit normative xmake.lua, executable build.py, and complete English README.md across all 33 languages
    all_langs = (
        "c", "cpp", "objc", "objcpp", "rust", "zig", "odin", "d", "nim",
        "fortran", "pascal", "ada", "moonbit", "swift", "go", "tinygo",
        "java", "kotlin", "csharp", "fsharp", "visual-basic", "as", "js",
        "typescript", "py", "wat", *SCRIPT_LANGUAGES,
    )
    for lang in all_langs:
        ex_rel_dir = f"src/examples/{p}/{lang}"
        is_custom = (p, lang) in CUSTOM_EXAMPLES
        if is_custom:
            existing_xmake = root / ex_rel_dir / "xmake.lua"
            proj = WrosProject.from_xmake_lua(existing_xmake)
        else:
            proj = _make_example_project(p, lang, ident, contract)

        out[f"{ex_rel_dir}/xmake.lua"] = render_xmake_lua(
            proj, description=f"{p} {lang} robot extension & observation example"
        )
        build_rel = f"{ex_rel_dir}/build.py"
        out[build_rel] = render_build_py(
            proj, description=f"{p} {lang} robot extension & observation example"
        )
        executables.add(build_rel)
        out[f"{ex_rel_dir}/README.md"] = _render_readme(p, lang, record, contract, proj, is_custom)

    return out, executables
