"""Export the full name inventory used by the platform extractor.

These names can include types, messages and aliases. They are useful for
qualification planning and do not establish that a binding implements a call.
"""

from __future__ import annotations

import argparse
from hashlib import sha256
import json
from pathlib import Path

from extract_platform_contracts import extract_official_api


def abb_index(labels, root=None):
    """Preserve the numbered lookup table while excluding initializer and nested-name artifacts."""
    if root is None:
        root = Path(__file__).resolve().parent / "abb"
    proof = json.loads((root / "declarations.json").read_bytes())
    headers = root / "upstream"
    actual = {
        path.relative_to(headers).as_posix(): sha256(path.read_bytes()).hexdigest()
        for path in headers.rglob("*") if path.suffix in (".h", ".proto")
    }
    if actual != proof["headers"] or set(proof["labels"]) != set(labels):
        raise ValueError("ABB declaration index is stale. Rebuild it against the pinned headers.")
    extra = proof["additional_declarations"]
    if proof["labels"].keys() & extra.keys() or any(
        not rows or any(name != row[2].split("::")[-1] + "::" + row[3] for row in rows)
        for name, rows in extra.items()
    ):
        raise ValueError("ABB supplementary declarations do not match the indexed names")
    return proof


def abb_members(labels, root=None):
    """Compatibility view for consumers of the fixed wire-name list."""
    return abb_index(labels, root)["labels"]


def inventory(contracts: Path) -> dict:
    raw = contracts.read_bytes()
    platforms = json.loads(raw)["platforms"]
    records = {}
    lookups = {}
    additional = {}
    for platform, entry in platforms.items():
        names = []
        official = entry["official_api"]
        extracted = extract_official_api(
            platform,
            entry["wire_types"],
            entry["observation"],
            entry["routes_summary"],
            official["rt_operations"],
            inventory=names,
        )
        embedded = [x["name"] for x in names if x["embedded"]]
        if (
            embedded != official["native_methods"]
            or extracted["native_methods"] != embedded
            or extracted["native_method_count"] != official["native_method_count"]
            or len(names) != len({x["name"] for x in names})
        ):
            raise ValueError(f"native catalog mismatch for {platform}")
        if platform == "abb":
            index = abb_index(x["name"] for x in names)
            declarations = index["labels"]
            additional[platform] = index["additional_declarations"]
            for entry in names:
                detail = declarations[entry["name"]]
                entry["declaration"] = detail
                entry["declared_method"] = detail["kind"] in ("public_member", "header")
        # The signed contract contains a historical preview, not a callable index.
        # Preserve its byte representation and keep discovery independent of route IDs.
        eligible = []
        for item in names:
            item["contract_preview"] = item["embedded"]
            item["embedded"] = item.get("declared_method", True)
            if item["embedded"]:
                eligible.append(item["name"])
        if platform == "abb":
            # Include only methods of the public RWSClient class. Operators and
            # unqualified nested declarations remain candidates, not new selectors.
            eligible.extend(
                name for name, declarations in sorted(additional[platform].items())
                if all(d[2] == "abb::rws::RWSClient" for d in declarations)
            )
        if len(set(eligible)) != len(eligible):
            raise ValueError(f"duplicate native lookup in {platform}")
        lookups[platform] = eligible
        records[platform] = names
    return {
        "contracts": sha256(raw).hexdigest(),
        "platforms": records,
        "additional_declarations": additional,
        "lookups": lookups,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    data = inventory(Path(__file__).with_name("platform_contracts.json"))
    args.out.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")


if __name__ == "__main__":
    main()
