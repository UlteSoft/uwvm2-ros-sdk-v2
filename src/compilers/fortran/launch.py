#!/usr/bin/env python3
"""Launch the Fortran compiler installed in the selected SDK prefix."""

import os
from pathlib import Path
import sys


def main():
    prefix = Path(__file__).resolve().parent.parent
    driver = prefix / "src/compilers/fortran/wrf.py"
    os.execv(sys.executable, [sys.executable, "-B", str(driver), *sys.argv[1:]])


if __name__ == "__main__":
    main()
