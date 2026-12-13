#!/usr/bin/env python3
"""universal_robots typescript robot extension & observation example

Coexists cleanly alongside `xmake.lua` using the SDK's `wros_build.py` driver.
Examples:
    python3 build.py configure --abi wasm64_adm16
    python3 build.py build
    python3 build.py test
    python3 build.py run
    python3 build.py info --json
    python3 build.py clean
"""
from __future__ import annotations

import os
from pathlib import Path
import sys


def _load_wros_build():
    """Locate `tools/xmake/wros_build.py` in `--sdk`, `$UWVM_ROS_SDK_ROOT`, or source tree."""
    candidates: list[Path] = []
    for idx, arg in enumerate(sys.argv[1:]):
        if arg == "--sdk" and idx + 2 < len(sys.argv):
            candidates.append(Path(sys.argv[idx + 2]) / "tools/xmake")
        elif arg.startswith("--sdk="):
            candidates.append(Path(arg.split("=", 1)[1]) / "tools/xmake")
    if env_sdk := os.environ.get("UWVM_ROS_SDK_ROOT"):
        candidates.append(Path(env_sdk) / "tools/xmake")
    here = Path(__file__).resolve()
    for parent in here.parents:
        if (parent / "tools/xmake/wros_build.py").is_file():
            candidates.append(parent / "tools/xmake")
        if (parent / "src/xmake/wros_build.py").is_file():
            candidates.append(parent / "src/xmake")
    for candidate in candidates:
        if (candidate / "wros_build.py").is_file():
            c_str = str(candidate)
            if c_str not in sys.path:
                sys.path.insert(0, c_str)
            import wros_build
            return wros_build
    raise SystemExit("Unable to locate wros_build.py; set UWVM_ROS_SDK_ROOT or pass --sdk PATH")


wros_build = _load_wros_build()


def configure_project() -> wros_build.WrosProject:
    """Declare the WROS project targets, profiles, sources, and VM tests."""
    project = wros_build.WrosProject(
        name="universal_robots-typescript-robot",
        version="2.0.0",
        root=Path(__file__).resolve().parent,
    )

    t = project.target("universal_robots-typescript-robot")
    t.set_kind("binary")
    t.set_language("typescript")
    t.set_platform("universal_robots")
    t.add_operations("universal_robots.version", "universal_robots.profile", "universal_robots.wire.decode", "universal_robots.wire.encode", "universal_robots.feedback.submit", "universal_robots.feedback.take", "universal_robots.command.submit", "universal_robots.command.result")
    t.add_files("main.ts")
    t.set_test_queries("platform-extension", "realtime-clock", "js-runtime")
    t.add_tests("int", "aot")

    return project


def main(argv: list[str] | None = None) -> int:
    """Execute the standard WROS Python build CLI for this project."""
    return wros_build.run_cli(configure_project(), argv)


if __name__ == "__main__":
    raise SystemExit(main())
