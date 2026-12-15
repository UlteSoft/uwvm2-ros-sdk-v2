#!/usr/bin/env python3
"""Run the generated C forwarding code against a typed native test double."""
import argparse
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[3]
LANGUAGES = ("ada", "d", "fortran", "moonbit", "pascal", "swift")


def probe(operations):
    # Keep the caller in a separate translation unit. This checks the actual
    # symbol and ABI, including signed-bit patterns passed by the frontends.
    definitions = ["#include <stdint.h>", "static uint32_t calls, selected, expected;"]
    calls = []
    for index, op in enumerate(operations):
        ident = op["name"].replace(".", "_")
        if op["name"] == "abi":
            definitions.append("uint32_t uwrosv2_host_abi(void) { return 0; }")
            continue
        if op["name"] == "capability.close":
            definitions.append("uint32_t uwrosv2_host_capability_close(uint64_t cap) { return 0; }")
            continue
        signature, args, checks = [], [], []
        for i, p in enumerate(op["parameters"]):
            memory = p["name"] == "memory"
            signature.append(f"uint{32 if memory else 64}_t a{i}")
            # Distinct high bits check argument order and truncation.
            value = "selected" if memory else f"UINT64_C(0x{0xfedc000000000001 + i:016x})"
            args.append(value)
            checks.append(f"a{i} == {value}")
        signature = ", ".join(signature)
        definitions.extend([
            f"extern uint32_t uwrosv2_c_{ident}({signature});",
            f"uint32_t uwrosv2_host_{ident}({signature}) {{",
            f"    ++calls; return expected == {index} && {' && '.join(checks)} ? 7u : 99u;",
            "}",
        ])
        buffered = ("uint32_t, const void *, uint64_t, uint64_t *" if op["name"] == "capability.open"
                    else "uint64_t, uint32_t, const void *, uint64_t, void *, uint64_t, uint64_t *")
        definitions.append(f"extern uint32_t uwrosv2_rec_{ident}({buffered});")
        pointers = "selected,0,0,0" if op["name"] == "capability.open" else "0,selected,0,0,0,0,0"
        calls.extend([
            f"expected = {index}; calls = 0;",
            f"if (uwrosv2_c_{ident}({', '.join(args)}) != 7 || calls != 1) return {index + 1};",
            f"if (selected && (uwrosv2_rec_{ident}({pointers}) != 22 || calls != 1)) return {index + 1};",
        ])
    return "\n".join([
        *definitions, "int main(void) {",
        "uint32_t const indices[] = {0,1,UINT32_MAX};",
        "for(unsigned i=0;i<3;++i) { selected = indices[i];",
        *calls, "} return 0; }", "",
    ])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cc", default="cc")
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    out = args.output.resolve()
    out.mkdir(exist_ok=True, parents=True)
    operations = json.loads((ROOT / "src/abi/contract.json").read_bytes())["operations"]
    src = out / "probe.c"
    src.write_text(probe(operations))
    for lang in LANGUAGES:
        bridge = ROOT / "include/u2rosv2/universal" / lang / "uwrosv2_imports.c"
        binary = out / lang
        subprocess.run([args.cc, "-std=c11", "-Wno-attributes", "-O1", src, bridge, "-o", binary],
                       cwd=out, check=True)
        result = subprocess.run([binary], cwd=out, timeout=30)
        if result.returncode:
            i = result.returncode - 1
            name = operations[i]["name"] if 0 <= i < len(operations) else "process"
            raise SystemExit(f"{lang} failed at {name} (code {result.returncode})")
        print(lang, "PASS", flush=True)


if __name__ == "__main__":
    main()
