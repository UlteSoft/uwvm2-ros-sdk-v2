#!/usr/bin/env python3
"""Static coverage of indexed universal and platform entry points.

This verifies declarations and delegates. It complements interpreter probes,
compiler checks and the VM integration suites, and never runs a robot driver.
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys

SDK = Path(__file__).resolve().parents[3]
INC = SDK / "include/u2rosv2"
sys.path.insert(0, str(SDK / "src/abi"))
from generate_objc import declaration
from indexed_scripts import record_names
from universal_hl_common import extract_contract_summary

SCRIPTS = {"cl": "call-raw-at", "lua": "call_raw_at", "r": "uwrosv2_call_raw_at",
           "ruby": "call_raw_at", "perl": "call_raw_at", "php": "callRawAt", "tcl": "call_raw_at"}
TYPED = {"ada", "as", "c", "c++", "csharp", "d", "fsharp", "go", "java", "kotlin",
         "moonbit", "nim", "odin", "swift", "typescript", "visual-basic", "zig"}
LANGS = set(SCRIPTS) | TYPED | {"fortran", "pascal", "objc", "objcpp", "rust", "wat", "js", "py"}
WIDE = {"uint64_t", "uint64", "unsigned_64", "i64", "u64", "ulong", "long", "bigint"}
NARROW = {"uint32_t", "uint32", "unsigned_32", "i32", "u32", "uint", "int", "uinteger", "number"}
TYPE = re.compile(r"\b(" + "|".join(sorted(WIDE | NARROW)) + r")\b", re.I)
RECORD = [64, 32, 64, 64, 64, 64, 64]
OPEN = [32, 64, 64, 64]


def camel(s):
    return "".join(part.capitalize() for part in s.split("_"))


def widths(s):
    return [64 if name.lower() in WIDE else 32 for name in TYPE.findall(s)]


def collect(path, platform=False):
    extensions = {".R", ".ads", ".cs", ".d", ".f90", ".fs", ".go", ".h", ".hh", ".hpp",
                  ".inc", ".java", ".kt", ".lisp", ".lua", ".mbt", ".mjs", ".nim", ".odin",
                  ".php", ".pm", ".py", ".rb", ".rs", ".swift", ".tcl", ".ts", ".vb", ".wat", ".zig"}
    files = (f for f in path.rglob("*") if f.suffix in extensions and f.is_file())
    if platform:
        files = (f for f in files if "robot" in f.name.lower() or f.name == "wros_platform.inc")
    return "\n".join(f.read_text(encoding="utf8") for f in files)


def raw_declarations(code):
    result = {}
    # Some backends also generate overloads accepting slices. Require the
    # scalar signature independently of those overloads.
    for match in re.finditer(r'([\w.]+)"?\*?\s*(?:::\s*proc "c"\s*)?\(([^()\n]*)\)', code):
        types = widths(match[2])
        if types in (RECORD, OPEN):
            result.setdefault(match[1].lower(), set()).add(tuple(types))
    return result


def verify(output):
    contract = json.loads((SDK / "src/abi/contract.json").read_bytes())
    platforms = json.loads((SDK / "src/platform/platform_contracts.json").read_bytes())["platforms"]
    ops = [r for r in contract["operations"] if len(r["parameters"]) > 1]
    records = record_names(extract_contract_summary(contract))
    base = INC / "universal"
    failures = []
    counts = {}

    def require(ok, where):
        if not ok:
            failures.append(where)

    require({p.name for p in base.iterdir() if p.is_dir()} == LANGS, "universal language inventory")
    text = {name: collect(base/name) for name in LANGS}
    for lang, fn in SCRIPTS.items():
        require(fn in text[lang], lang + " indexed carrier")
        for op in records + ["capability.open"]:
            require(re.search(r"(?<![\w.])" + re.escape(op) + r"(?![\w.])", text[lang]), f"{lang} {op}")

    signatures = {lang: raw_declarations(text[lang]) for lang in TYPED}
    sys.path.insert(0, str(SDK / "src/compilers/fortran"))
    from wrf import scene_bindings
    scene_bindings(output, contract)
    fort = (output/"wros_scene.f90").read_text()
    require("use wros_scene" in text["fortran"], "Fortran module export")
    for r in ops:
        name, domain = r["name"], r["domain"]
        bits = OPEN if name == "capability.open" else RECORD
        require([int(p["type"][1:]) for p in r["parameters"]] == bits, name + " widths")
        ident = name.replace(".", "_")
        symbols = dict.fromkeys(TYPED, "wr_" + ident)
        for l in ("c", "c++"):
            symbols[l] = "uwrosv2_raw_" + ident
        for l in ("java", "kotlin", "csharp", "fsharp", "visual-basic", "go"):
            symbols[l] = ident.replace("_", "")
        symbols.update(d="uwrosv2_c_" + ident, odin=ident, zig=name)
        for lang, symbol in symbols.items():
            require(tuple(bits) in signatures[lang].get(symbol, ()), f"{lang} {name} signature")
        params = ", ".join(p["name"] for p in r["parameters"])
        require(f"def wr_{ident}({params})" in text["py"], f"py {name}")
        require(f"function wr_{ident}({params})" in text["js"], f"js {name}")
        require(declaration(r)[0] in text["objc"], f"objc {name}")
        require(f"uwrosv2/{domain}.hpp" in text["objcpp"], f"objcpp {name}")
        rust = re.search(r'#\[link_name = "' + re.escape(name) + r'"\]\s+pub fn \w+\(([^)]*)\)', text["rust"])
        require(rust and widths(rust[1]) == bits, f"rust {name}")
        wat = next((l for l in text["wat"].splitlines() if f'"{name}" (func $wr_' in l), "")
        require(widths(wat.partition("(result")[0]) == bits, f"wat {name}")
        fn = fort.partition(f"function wr_{ident}(")[2].partition("end function")[0]
        require([int(b) for b in re.findall(r'c_int(32|64)_t\), value', fn)] == bits, f"fortran {name}")
        pas = "memory: LongWord; alias_addr, size, out_cap: QWord" if bits == OPEN else (
            "cap: QWord; memory: LongWord; req, size, out_addr, capacity, written: QWord")
        require(f"function uwrosv2_c_{ident}({pas}): LongWord" in text["pascal"], f"pascal {name}")
    counts["universal"] = len(ops)

    for platform, p in platforms.items():
        base = INC/"platform"/platform
        ident = p["ident"]
        require({d.name for d in base.iterdir() if d.is_dir()} >= LANGS, platform + " language inventory")
        client = {l: collect(base/l, True) for l in LANGS - set(SCRIPTS)}
        require(f"uwrosv2/{ident}/robot.h" in client["objc"], platform + " objc")
        require(f"uwrosv2/{ident}/robot.hpp" in client["objcpp"], platform + " objcpp")
        require("callRawAt(opName: string, key: bigint, memory: number" in client["typescript"], platform + " typescript")
        require("function callRawAt(" in client["js"], platform + " js")
        require("def call_raw_at(" in client["py"], platform + " py")
        io = [n for n in p["host_imports"] if n not in ("version", "profile")]
        counts[platform] = len(io)
        for op in io:
            key = {p["encode_fn"]: "encode", p["decode_fn"]: "decode"}.get(op, op.replace(".", "_"))
            method = key + ("_wire" if key in ("encode", "decode") else "")
            for lang in ("ada", "pascal", "moonbit", "fortran", "swift"):
                require(f"wros_plat_{key}_at(" in client[lang].replace(" (", "("), f"{platform} {lang} {op}")
            for lang in ("c", "c++", "rust"):
                require(method + "_at(" in client[lang], f"{platform} {lang} {op}")
            for lang in ("as", "nim", "csharp", "fsharp", "visual-basic", "java", "kotlin", "go"):
                require("raw" + camel(key).lower() + "(" in client[lang].lower().replace("*(", "("),
                        f"{platform} {lang} {op}")
            for lang, symbol in (("d", f"uwrosv2_d_plat_{ident}_{key}("), ("odin", "host_" + key),
                                 ("zig", f'@"{op}"('), ("wat", f'"{op}" (func'),
                                 ("py", repr(ident + "." + op)), ("js", json.dumps(ident + "." + op))):
                require(symbol in client[lang], f"{platform} {lang} {op}")
    if failures:
        raise SystemExit(f"{len(failures)} mismatches:\n" + "\n".join(failures))
    result = dict(languages=sorted(LANGS), counts=counts)
    (output/"surfaces.json").write_text(json.dumps(result, indent=2)+"\n")
    print(len(LANGS), "language surfaces,", len(ops), "universal,", sum(counts.values())-len(ops), "platform imports")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    verify(args.output)
