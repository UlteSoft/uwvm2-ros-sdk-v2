#!/usr/bin/env python3
"""Start the installed D frontend."""

from pathlib import Path
import runpy


sdk = Path(__file__).resolve().parents[1]
runpy.run_path(str(sdk / "libexec/d/wrd.py"), run_name="__main__")
