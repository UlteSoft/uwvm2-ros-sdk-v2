"""Generate callable Python raw bindings from the VM registration and wire contracts."""
import json
from pathlib import Path
import sys
from textwrap import wrap

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from language_contract import authority, domains, memory_contract, parameters, result_text
from universal_hl_common import domain_member_name

DEST = HERE.parents[1] / "include/u2rosv2/universal/py/uwrosv2"


def binding(row):
    name = row["name"]
    params = row["parameters"]
    formal = ", ".join(p["name"] for p in params)
    args = parameters(row)
    docs = [row["contract"].strip(), authority(row), memory_contract(row)]
    for p in params:
        docs.append(f"{p['name']} ({p['type']}, unsigned bit pattern). {args[p['name']]}")
    docs.append("Returns an i32 as a Python int. " + result_text(row))
    body = "\n\n".join("\n".join(wrap(p, 92, break_long_words=False, break_on_hyphens=False)) for p in docs)
    signature = f"def wr_{name.replace('.', '_')}({formal}):"
    call = ", " + formal if formal else ""
    guard = ""
    if any(p["name"] == "memory" for p in params):
        guard = "".join(
            f"    if type({p['name']}) is not int or not 0 <= {p['name']} < 1 << {p['type'][1:]}: return 22\n"
            for p in params
        )
    raw_fn = (signature + '\n    """' + body.replace("\n", "\n    ").replace("    \n", "\n") +
              '"""\n' + guard + f"    return raw({name!r}{call})\n")
    dom = row["domain"]
    member = domain_member_name(dom, name)
    if name == "abi":
        rec = f"def abi_version():\n    return raw('abi')\n"
    elif name == "capability.close":
        rec = f"def close_record(handle):\n    return raw('capability.close', int(handle))\n"
    elif name == "capability.open":
        rec = (
            "def open_record(alias, *, memory=0):\n"
            "    if type(memory) is not int or memory != 0: return 22, 0\n"
            "    raw_alias = alias.encode('utf-8') if isinstance(alias, str) else bytes(alias)\n"
            "    a_buf = Buffer(raw_alias if raw_alias else 1)\n"
            "    h_buf = Buffer(8)\n"
            "    st = raw('capability.open', int(memory), a_buf.address, len(raw_alias), h_buf.address)\n"
            "    return st, (h_buf.word(0) if st == 0 else 0)\n"
        )
    else:
        rec = (
            f"def {member}_record(cap, req=b'', *, capacity=512, memory=0):\n"
            "    if type(memory) is not int or memory != 0: return 22, b'', 0\n"
            "    s_bytes = bytes(req) if req is not None else b''\n"
            "    s_buf = Buffer(s_bytes if len(s_bytes) > 0 else 1)\n"
            "    d_cap = max(0, int(capacity))\n"
            "    d_buf = Buffer(d_cap if d_cap > 0 else 1)\n"
            "    w_buf = Buffer(8)\n"
            f"    st = raw({name!r}, int(cap), int(memory), s_buf.address, len(s_bytes), d_buf.address, d_cap, w_buf.address)\n"
            "    got = w_buf.word(0)\n"
            "    return st, (bytes(d_buf.view[:min(got, d_cap)]) if st == 0 else b''), got\n"
        )
    return raw_fn + "\n\n" + rec


def render_python_files(contract) -> dict[Path, str]:
    files: dict[Path, str] = {}
    prefix = Path("include/u2rosv2/universal/py/uwrosv2")
    for domain, rows in domains(contract).items():
        module = domain.replace("-", "_")
        if not module.isidentifier():
            raise ValueError("unexpected Python domain " + module)
        header = f'"""Raw and Buffer-safe {domain} bindings for {contract["module"]}."""\nfrom _uwros_runtime import raw\nfrom .memory import Buffer\n'
        files[prefix / (module + ".py")] = header + "\n\n" + "\n\n".join(binding(row) for row in rows)
    statuses = "\n".join(f"{name.upper()} = {value}" for name, value in contract["statuses"].items())
    files[prefix / "status.py"] = '"""Carrier status numbers returned by uwvm_ros_v2."""\n' + statuses + "\n"
    return files


def main():
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    root = HERE.parents[1]
    contract = json.loads((HERE / "contract.json").read_bytes())
    files = render_python_files(contract)
    changed = []
    for rel, content in files.items():
        target = root / rel
        if target.is_file() and target.read_text() == content:
            continue
        changed.append(str(rel))
        if not args.check:
            target.write_text(content)
    if args.check and changed:
        parser.exit(1, "Python binding drift:\n" + "\n".join(changed) + "\n")


if __name__ == "__main__":
    main()
