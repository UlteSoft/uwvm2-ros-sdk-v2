"""Adapt GNU make's implicit Fortran object names to the installed WROS Fortran driver."""
import json
import os
from pathlib import Path
import sys


def main():
    wrf, *profile = json.loads(os.environ["WROS_R_FC"])
    args = sys.argv[1:]
    source_forms = {".f", ".for", ".f77", ".f90", ".f95", ".f03", ".f08"}
    sources = [Path(a) for a in args if Path(a).suffix.lower() in source_forms and not a.startswith("-")]
    if not sources:
        return 1
    if "-o" not in args:
        dest = sources[0].stem + ".o" if "-c" in args else "a.out"
        args += ["-o", dest]
    os.execv(wrf, [wrf, *profile, *args])


if __name__ == "__main__":
    sys.exit(main())
