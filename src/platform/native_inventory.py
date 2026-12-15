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


def inventory(contracts: Path) -> dict:
    raw = contracts.read_bytes()
    platforms = json.loads(raw)["platforms"]
    records = {}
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
        records[platform] = names
    return {"contracts": sha256(raw).hexdigest(), "platforms": records}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    data = inventory(Path(__file__).with_name("platform_contracts.json"))
    args.out.write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")


if __name__ == "__main__":
    main()
