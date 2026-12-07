"""Bind the unused Preview1 entropy import under an explicit deny policy."""

import argparse
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("shared_adapter", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    source = args.shared_adapter.read_text()
    anchor = '    {"poll_oneoff", Operation::denied, "pppp"},\n'
    if source.count(anchor) != 1 or '{"random_get",' in source:
        parser.error("the shared reference adapter has an unexpected import list")
    random_import = '    {"random_get", Operation::denied, "pp"},\n'
    args.output.write_text(source.replace(anchor, random_import + anchor))


if __name__ == "__main__":
    main()
