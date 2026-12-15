"""Render standalone Core WebAssembly text for a real, bounded platform reader."""
from pathlib import Path
import struct

from domain_sdk_emitters import domain_sample_bytes
from model import PACK
from official_parity import parity_context

COMMON = Path(__file__).with_name("wat_reader.inc")


def project(record):
    lines = [
        "  (func $obs_project (param $p i32) (param $length i32) (param $wanted i32) (param $index i32)",
        "    (result i32 i64)",
        "    (local $size i64) (local $pos i64) (local $cdr i32) (local $big i32) (local $tail i64)",
        "    (local $saved i64) (local $v i64) (local $hit i32) (local $bits i64) (local $found i32)",
        "    (local.set $size (i64.extend_i32_u (local.get $length)))",
        "    (block $bad",
    ]
    if record.mode in (1, 3):
        condition = "(i32.const 1)" if record.mode == 1 else "(i32.ne (local.get $length) (i32.const 32))"
        lines.extend([
            f"      (local.set $cdr {condition})",
            "      (if (local.get $cdr) (then",
            "        (br_if $bad (i32.lt_u (local.get $length) (i32.const 4)))",
            "        (br_if $bad (i32.load8_u (local.get $p)))",
            "        (br_if $bad (i32.gt_u (i32.load8_u offset=1 (local.get $p)) (i32.const 1)))",
            "        (br_if $bad (i32.load8_u offset=2 (local.get $p)))",
            "        (local.set $tail (i64.load8_u offset=3 (local.get $p)))",
            "        (br_if $bad (i64.gt_u (local.get $tail) (i64.const 3)))",
            "        (local.set $big (i32.eqz (i32.load8_u offset=1 (local.get $p))))",
            "        (local.set $size (i64.sub (local.get $size) (i64.const 4)))",
            "        (local.set $p (i32.add (local.get $p) (i32.const 4)))))",
        ])
    if record.mode == 2:
        lines += [
            "      (br_if $bad (i32.lt_u (local.get $length) (i32.const 8)))",
            "      (br_if $bad (i64.ne (call $obs_word (local.get $p) (i64.const 0) (i32.const 8) (i32.const 1))",
            "                          (i64.const 0x4abec52f17edd11f)))",
            "      (local.set $big (i32.const 1))",
            "      (local.set $p (i32.add (local.get $p) (i32.const 8)))",
            "      (local.set $size (i64.sub (local.get $size) (i64.const 8)))",
        ]
    for j, f in enumerate(record.fields):
        lines += [
            f"      ;; {f.name}",
            "      (call $obs_field (local.get $p) (local.get $size) (local.get $pos)",
            f"        (i32.const {f.width}) (i32.const {f.repeat}) (i32.const {f.kind}) (local.get $saved)",
            f"        (local.get $cdr) (local.get $big) (i32.eq (local.get $wanted) (i32.const {j})) (local.get $index))",
            "      (local.set $hit) (local.set $v) (local.set $saved) (local.set $pos)",
            "      (br_if $bad (i64.lt_s (local.get $pos) (i64.const 0)))",
            "      (if (local.get $hit) (then (local.set $found (local.get $hit)) (local.set $bits (local.get $v))))",
        ]
    lines += [
        "      (br_if $bad (i32.eqz (local.get $found)))",
        "      (br_if $bad (i64.ne (i64.sub (local.get $size) (local.get $pos)) (local.get $tail)))",
        "      (if (i64.ne (local.get $tail) (i64.const 0)) (then",
        "        (br_if $bad (i64.ne (local.get $tail) (i64.and (i64.sub (i64.const 0) (local.get $pos)) (i64.const 3))))))",
        "      (return (i32.add (local.get $found) (i32.sub (local.get $length) (i32.wrap_i64 (local.get $size)))) (local.get $bits)))",
        "    (i32.const 0) (i64.const 0))",
    ]
    return "\n".join(lines)


def accessors(record):
    lines = []
    stores = {1: "i64.store8", 2: "i64.store16", 4: "i64.store32", 8: "i64.store"}
    for r in record.readings:
        ip = " (param $index i32)" if r.indexed else ""
        lines += [f'  (func $read_{r.name} (export "read_{r.name}") (param $p i32) (param $size i32){ip} (param $out i32) (result i32)',
                  "    (local $ok i32) (local $bits i64)"]
        idx = "(local.get $index)" if r.indexed else "(i32.const 0)"
        if r.step != 1:
            limit = ((1 << 32) - 1 - r.base) // r.step
            lines += [f"    (if (i32.gt_u (local.get $index) (i32.const {limit})) (then (return (i32.const 0))))"]
            idx = f"(i32.add (i32.mul (local.get $index) (i32.const {r.step})) (i32.const {r.base}))"
        lines += [f"    (call $obs_project (local.get $p) (local.get $size) (i32.const {r.number}) {idx})",
                  "    (local.set $bits) (local.set $ok)",
                  f"    (if (local.get $ok) (then ({stores[r.field.width]} (local.get $out) (local.get $bits))))",
                  "    (i32.ne (local.get $ok) (i32.const 0)))", ""]
    return "\n".join(lines)


def recode(record):
    """Validate all projected fields before modifying the destination."""
    lines = [
        '  (func $recode_observation (export "recode_observation")',
        '    (param $src i32) (param $n i32) (param $dst i32) (param $cap i32)',
        '    (param $reading i32) (param $bits i64) (result i32)',
        '    (local $at i32) (local $hit i32) (local $width i32) (local $big i32)',
        '    (local $limit i64) (local $k i32)',
        '    (local.set $limit (i64.shl (i64.extend_i32_u (memory.size)) (i64.const 16)))',
        '    (block $bad',
        '      (br_if $bad (i32.gt_u (local.get $n) (local.get $cap)))',
        '      (br_if $bad (i32.lt_s (local.get $reading) (i32.const -1)))',
        f'      (br_if $bad (i32.ge_s (local.get $reading) (i32.const {len(record.readings)})))',
    ]
    for name in ("src", "dst"):
        lines.append(f'      (br_if $bad (i64.gt_u (i64.add (i64.extend_i32_u (local.get ${name})) (i64.extend_i32_u (local.get $n))) (local.get $limit)))')
    for i, r in enumerate(record.readings):
        idx = r.example_index * r.step + r.base if r.indexed else 0
        lines += [
            f'      (call $obs_project (local.get $src) (local.get $n) (i32.const {r.number}) (i32.const {idx}))',
            '      (drop) (local.set $hit)',
            '      (br_if $bad (i32.eqz (local.get $hit)))',
            f'      (if (i32.eq (local.get $reading) (i32.const {i})) (then',
            '        (local.set $at (i32.sub (local.get $hit) (i32.const 1)))',
            f'        (local.set $width (i32.const {r.field.width}))',
        ]
        if r.field.width < 8:
            limit = 1 if r.field.type == "bool" else (1 << (8 * r.field.width)) - 1
            lines.append(f'        (br_if $bad (i64.gt_u (local.get $bits) (i64.const {limit})))')
        lines.append('      ))')
    if record.mode == 2:
        lines.append('      (local.set $big (i32.const 1))')
    elif record.mode in (1, 3):
        guard = "(i32.const 1)" if record.mode == 1 else "(i32.ne (local.get $n) (i32.const 32))"
        lines.append(f'      (if {guard} (then (local.set $big (i32.eqz (i32.load8_u offset=1 (local.get $src))))))')
    lines += [
        '      (memory.copy (local.get $dst) (local.get $src) (local.get $n))',
        '      (if (local.get $width) (then',
        '        (loop $write',
        '          (i64.store8 (i32.add (i32.add (local.get $dst) (local.get $at))',
        '            (select (i32.sub (i32.sub (local.get $width) (i32.const 1)) (local.get $k))',
        '                    (local.get $k) (local.get $big))) (local.get $bits))',
        '          (local.set $bits (i64.shr_u (local.get $bits) (i64.const 8)))',
        '          (local.set $k (i32.add (local.get $k) (i32.const 1)))',
        '          (br_if $write (i32.lt_u (local.get $k) (local.get $width))))))',
        '      (return (local.get $n)))',
        '    (i32.const 0))',
    ]
    return "\n".join(lines)


def fixture_calls(record, data):
    lines = []
    for i in range(0, len(data), 8):
        chunk = data[i:i + 8]
        if len(chunk) == 8:
            lines.append(f"    (i64.store offset={i} (local.get $p) (i64.const 0x{int.from_bytes(chunk, 'little'):016x}))")
        else:
            for j, byte in enumerate(chunk):
                lines.append(f"    (i32.store8 offset={i+j} (local.get $p) (i32.const {byte}))")
    for r in record.readings:
        width = r.field.width
        raw = int.from_bytes(struct.pack("<" + PACK[r.field.type], r.sample), "little")
        load = "i64.load" + {8: "", 4: "32_u", 2: "16_u", 1: "8_u"}[width]
        index = " (i32.const 1)" if r.indexed else ""
        args = f"(local.get $p) (i32.const {len(data)}){index} (local.get $out)"
        short = f"(local.get $p) (i32.const {len(data)-1}){index} (local.get $out)"
        lines += [f"    (if (i32.eqz (call $read_{r.name} {args})) (then unreachable))",
                  f"    (if (i64.ne ({load} (local.get $out)) (i64.const 0x{raw:x})) (then unreachable))",
                  f"    (if (call $read_{r.name} {short}) (then unreachable))"]
        if r.indexed:
            lines += [f"    (if (call $read_{r.name} (local.get $p) (i32.const {len(data)}) (i32.const -1) (local.get $out)) (then unreachable))"]
    return lines


def private_memory(limits, *, example):
    attributes = " (adm 4) (mte)" if example else ""
    return f'  (memory $private (export "memory") {limits}{attributes})'


def domain_fixture_calls(contract):
    pm = parity_context(contract)
    r0 = pm["domain_records"][0]
    raw = domain_sample_bytes(r0)
    lines = [f"    ;; Phase 1-5 domain record validation: {r0['name']} ({pm['domain_dof']} DOF @ {pm['domain_control_hz']} Hz)"]
    for chunk_i in range(3):
        chunk = raw[chunk_i * 8:(chunk_i + 1) * 8]
        lines.append(
            f"    (i64.store offset={chunk_i * 8} (local.get $dom) (i64.const 0x{int.from_bytes(chunk, 'little'):016x}))"
        )
    lines.append(f"    (if (i32.ne (i32.load (local.get $dom)) (i32.const {r0['magic']})) (then unreachable))")
    for idx, f in enumerate(r0["fields"]):
        off = 4 + idx * 4
        lines += [
            f"    (if (i32.lt_s (i32.load offset={off} (local.get $dom)) (i32.const {f['min']})) (then unreachable))",
            f"    (if (i32.gt_s (i32.load offset={off} (local.get $dom)) (i32.const {f['max']})) (then unreachable))",
        ]
    lines += [
        "    (i32.store (local.get $dom) (i32.xor (i32.load (local.get $dom)) (i32.const -1)))",
        f"    (if (i32.eq (i32.load (local.get $dom)) (i32.const {r0['magic']})) (then unreachable))",
    ]
    mjm = pm["mujoco_sim"]
    tmpl = bytes(pm["mujoco_template_288"])
    reject_st = int(mjm.get("range_reject_status", 13))
    lines.append(f"    ;; Phase 6: MuJoCo 3.9.0 288B submit + PD control + 40B result validation ({mjm.get('model', '')})")
    for i in range(36):
        w = int.from_bytes(tmpl[i * 8 : (i + 1) * 8], "little")
        lines.append(f"    (i64.store offset={i * 8} (local.get $dom) (i64.const 0x{w:016x}))")
    lines += [
        "    (i64.store offset=0 (local.get $dom) (i64.const 7))",
        "    (i64.store offset=8 (local.get $dom) (i64.const 1000000))",
        "    (i64.store offset=32 (local.get $dom) (i64.const 7))",
        "    (f64.store offset=256 (local.get $dom) (f64.div (f64.convert_i32_s (i32.const 500)) (f64.const 1000.0)))",
        "    (i64.store offset=280 (local.get $dom) (i64.const 1000000))",
        "    (if (i64.ne (i64.load offset=0 (local.get $dom)) (i64.const 7)) (then unreachable))",
        "    (if (i64.ne (i64.load offset=8 (local.get $dom)) (i64.const 1000000)) (then unreachable))",
        "    (if (i64.ne (i64.load offset=32 (local.get $dom)) (i64.const 7)) (then unreachable))",
        "    (if (i64.ne (i64.load offset=280 (local.get $dom)) (i64.const 1000000)) (then unreachable))",
        "    (if (i32.ne (i32.load8_u offset=262 (local.get $dom)) (i32.const 224)) (then unreachable))",
        "    (if (i32.ne (i32.load8_u offset=263 (local.get $dom)) (i32.const 63)) (then unreachable))",
        "    (if (i64.ne (i64.div_s (i64.sub (i64.mul (i64.const 2000) (i64.sub (i64.const 500) (i64.const 100))) (i64.mul (i64.const 100) (i64.const 200))) (i64.const 1000)) (i64.const 780)) (then unreachable))",
        f"    (i64.store offset=288 (local.get $dom) (i64.const {reject_st}))",
        "    (i64.store offset=296 (local.get $dom) (i64.const 24))",
        "    (i64.store offset=304 (local.get $dom) (i64.const 7))",
        f"    (if (i64.ne (i64.load offset=288 (local.get $dom)) (i64.const {reject_st})) (then unreachable))",
        "    (if (i64.ne (i64.load offset=296 (local.get $dom)) (i64.const 24)) (then unreachable))",
        "    (if (i64.ne (i64.load offset=304 (local.get $dom)) (i64.const 7)) (then unreachable))",
    ]
    return lines


def wat_module(record, *, example, contract=None):
    lines = [f";; Observation codec for {record.spec['type']}.", "(module", private_memory("1", example=example),
             COMMON.read_text().rstrip(), project(record), accessors(record)]
    if not example:
        lines.append(recode(record))
    if example:
        data = record.example()
        out_offset = (len(data) + 15) & ~15
        dom_offset = ((out_offset + 16) + 15) & ~15
        has_dom = contract is not None
        length = dom_offset + (352 if has_dom else 0)
        dom_local = " (local $dom i32)" if has_dom else ""
        lines += ['  (func (export "_start")', f"    (local $p i32) (local $out i32){dom_local}",
                  f"    (local.set $p (memtag.claim $private (i32.const 256) (i32.const {length})))",
                  f"    (local.set $out (i32.add (local.get $p) (i32.const {out_offset})))"]
        if has_dom:
            lines.append(f"    (local.set $dom (i32.add (local.get $p) (i32.const {dom_offset})))")
        lines.extend(fixture_calls(record, data))
        if record.mode in (1, 3):
            lines.extend(fixture_calls(record, record.example(big_cdr=True)))
        if record.mode == 3:
            lines.extend(fixture_calls(record, data[4:]))
        if has_dom:
            lines.extend(domain_fixture_calls(contract))
        lines.append(f"    (drop (memtag.release $private (local.get $p) (i32.const {length}))))")
    return "\n".join([*lines, ")", ""])
