"""Verify the Odin source subset against the pinned release's git ls-tree -rz listing."""
import hashlib
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent


def verify():
    manifest = json.loads((HERE / "upstream.json").read_bytes())
    source = HERE / "upstream"
    changed = manifest["upstream_changed"]
    rows = []
    found = set()
    for entry in sorted(source.rglob("*"), key=lambda p: p.relative_to(source).as_posix()):
        name = entry.relative_to(source).as_posix()
        if entry.is_symlink():
            raise ValueError(f"unexpected symlink in Odin source: {name}")
        if entry.is_dir():
            continue
        data = entry.read_bytes()
        mode = "100755" if entry.stat().st_mode & 0o111 else "100644"
        if name in changed:
            if hashlib.sha256(data).hexdigest() != changed[name]["ported_sha256"]:
                raise ValueError(f"modified Odin source differs from the port manifest: {name}")
            blob = changed[name]["upstream_git_blob"]
            found.add(name)
        else:
            blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
        rows.append(f"{mode} blob {blob}\t{name}\0".encode())
    if (len(rows) != manifest["git_files"] or found != changed.keys()
            or hashlib.sha256(b"".join(rows)).hexdigest() != manifest["upstream_ls_tree_sha256"]):
        raise ValueError("Odin source paths, modes or contents differ from the pinned Git tree")
    return manifest


if __name__ == "__main__":
    result = verify()
    print(f'{result["tag"]} {result["commit"]} ({result["git_files"]} files)')
