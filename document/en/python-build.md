# Build and Test Guests with Xmake or Pure Python

[中文](../zh/python-build.md) · [Installer and Xmake guide](install-xmake.md)

Every SDK installation stages **both** the Xmake rule set ([`tools/xmake/ros.lua`](../../src/xmake/ros.lua)) and the standalone pure-Python build framework ([`tools/xmake/wros_build.py`](../../src/xmake/wros_build.py)) for all 33 languages and 37 platforms (`generic` plus 36 robot platforms). Every example shipped under `examples/` includes both `xmake.lua` and `build.py`, plus an English `README.md`.

Python builds share the exact same profile validation, ABI resolution (`wasm64_adm16` + MTE + EH + Core 3.0 defaults), compiler drivers (`tools/xmake/build_guest.py`), and VM test harness (`tools/xmake/run_guest.py`) as Xmake, while placing outputs under `build/py/<abi>/<mode>/` so Xmake and Python artifacts coexist cleanly without overwriting one another.

---

## 1. Official Xmake `set_wros_*()` DSL Reference

Include `$UWVM_ROS_SDK_ROOT/tools/xmake/ros.lua` at the top of `xmake.lua` and configure each `binary` target using explicit `set_*` / `add_*` statements (Xmake 2.8+):

```lua
-- Sample C++ guest project using granular Xmake controls
set_xmakever("2.8.0")
set_project("controller")
set_version("2.0.0")
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))

target("controller")
    set_kind("binary")
    set_wros_language("cpp")
    set_wros_platform("generic")
    set_wros_core("3.0")
    set_wros_abi("wasm64_adm16")
    set_wros_memory64(true)
    set_wros_mte(true)
    set_wros_eh(true)
    set_wros_threads(false)
    set_wros_std("c++20")
    set_wros_herbceptions(true)
    add_files("controller.cpp")
    set_wros_test_queries("abi")
    add_wros_tests("int", "aot")
target_end()
```

### Granular `set_wros_*()` and `add_wros_*()` Controls

| Xmake Directive | Equivalent Python `WrosTarget` Method | Purpose |
| :--- | :--- | :--- |
| `set_wros_language(lang)` | `t.set_language(lang)` | Guest language (`c`, `cpp`, `rust`, `zig`, `go`, `py`, ...) |
| `set_wros_platform(plat)` | `t.set_platform(plat)` | Installed platform contract (`generic` or 36 robot IDs) |
| `set_wros_abi(abi)` | `t.set_abi(abi)` | Linear memory ABI (`wasm64_adm16`, `wasm64`, `wasm32`, ...) |
| `set_wros_core(core)` | `t.set_core(core)` | WebAssembly baseline (`"3.0"` or `"mvp"`) |
| `set_wros_memory64(bool)` | `t.set_memory64(bool)` | Enable/disable VM Memory64 feature |
| `set_wros_mte(bool)` | `t.set_mte(bool)` | Enable/disable WasmMTE stack/heap tagging |
| `set_wros_eh(bool)` | `t.set_eh(bool)` | Enable/disable native Wasm EH |
| `set_wros_threads(bool)` | `t.set_threads(bool)` | Enable/disable WASIp1 threads and shared memory |
| `set_wros_runtime_memtag(mode)` | `t.set_runtime_memtag(mode)` | Runtime policy (`"no"`, `"unchecked"`, `"checked"`) |
| `set_wros_std(std)` | `t.set_std(std)` | C/C++/ObjC/ObjC++ language standard (`c17`, `c++20`, ...) |
| `set_wros_herbceptions(bool)` | `t.set_herbceptions(bool)` | C++ Herbceptions lowering toggle |
| `set_wros_sjlj(bool)` | `t.set_sjlj(bool)` | Native C/C++ `setjmp`/`longjmp` EH lowering |
| `set_wros_max_memory_pages(n)` | `t.set_max_memory_pages(n)` | Maximum 64 KiB Wasm memory page bound |
| `set_wros_reactor(bool)` | `t.set_reactor(bool)` | Rust `no_std` reactor entry mode |
| `set_wros_as_driver(bool)` | `t.set_as_driver(bool)` | Bounded AssemblyScript `--ros-driver` mode |
| `set_wros_freestanding(bool)` | `t.set_freestanding(bool)` | Freestanding entry (Zig, Odin, D `-betterC`) |
| `set_wros_betterc(bool)` | `t.set_betterc(bool)` | D `-betterC` compilation without druntime |
| `set_wros_entry(file)` | `t.set_entry(file)` | Entry source for scripts, Zig, or Ada |
| `set_wros_main_class(cls)` | `t.set_main_class(cls)` | JVM main class name for Java/Kotlin |
| `set_wros_swift_package(name)` | `t.set_swift_package(name)` | Embedded Swift package name |
| `add_wros_operations(...)` | `t.add_operations(...)` | Explicit scene/platform imports (WAT/AS/JS/TS/Py) |
| `add_wros_wasip1_imports(...)` | `t.add_wasip1_imports(...)` | Explicit WASIp1 Preview 1 imports (WAT) |
| `add_wros_exports(...)` | `t.add_exports(...)` | Extra C-family linker exports |
| `add_wros_classpaths(...)` | `t.add_classpaths(...)` | Extra `.jar` or class dirs (Java/Kotlin) |
| `add_wros_references(...)` | `t.add_references(...)` | Managed `.dll` assemblies (C#/F#/VB) |
| `add_wros_zig_module(n, f)` | `t.add_zig_module(n, f)` | Auxiliary Zig module mapping |
| `set_wros_test_queries(...)` | `t.set_test_queries(...)` | Replace VM test capability queries |
| `add_wros_test_queries(...)` | `t.add_test_queries(...)` | Append VM test capability queries |
| `add_wros_tests("int", "aot")` | `t.add_tests("int", "aot")` | Register VM interpreter and LLVM AOT test suites |

> Note: When omitting `set_wros_abi(...)`, Xmake automatically picks the SDK's default architecture (`wasm64_adm16` on instrumented SDKs, `wasm32` on Rust `--mode bindings`) and honors `xmake f -a <abi>`. Table syntax `set_wros_profile({...})` remains supported for backward compatibility.

---

## 2. Normative Python Build Script (`build.py`)

Each project provides a PEP 8 compliant executable `build.py` alongside `xmake.lua`:

```python
#!/usr/bin/env python3
"""Normative Python build script for `controller`."""
from __future__ import annotations

import os
from pathlib import Path
import sys


def _load_wros_build():
    sdk = os.environ.get("UWVM_ROS_SDK_ROOT")
    if sdk:
        sys.path.insert(0, str(Path(sdk) / "tools/xmake"))
    import wros_build
    return wros_build


wros_build = _load_wros_build()


def configure_project() -> wros_build.WrosProject:
    """Declare target configuration, profile flags, sources, and VM tests."""
    project = wros_build.WrosProject(
        name="controller",
        version="2.0.0",
        root=Path(__file__).resolve().parent,
    )

    t = project.target("controller")
    t.set_kind("binary")
    t.set_language("cpp")
    t.set_platform("generic")
    t.set_core("3.0")
    t.set_abi("wasm64_adm16")
    t.set_memory64(True)
    t.set_mte(True)
    t.set_eh(True)
    t.set_threads(False)
    t.set_std("c++20")
    t.set_herbceptions(True)
    t.add_files("controller.cpp")
    t.set_test_queries("abi")
    t.add_tests("int", "aot")
    return project


def main(argv: list[str] | None = None) -> int:
    return wros_build.run_cli(configure_project(), argv)


if __name__ == "__main__":
    raise SystemExit(main())
```

---

## 3. Common Python CLI Commands

After setting `UWVM_ROS_SDK_ROOT` (and optional `WROS_VM`):

```sh
# Persist default configure overrides under build/py/config.json (optional)
python3 build.py configure --abi wasm64_adm16

# Build WebAssembly binary -> build/py/wasm64_adm16/release/<target>.wasm
python3 build.py build

# Build and execute both VM engines (interpreter + LLVM AOT)
python3 build.py test

# Run only one VM engine or override runtime WasmMTE mode
python3 build.py test --engine int --memtag-mode checked
python3 build.py run --engine aot

# Inspect resolved profile, source closure, and output path as JSON
python3 build.py info --json

# Remove Python build outputs (use --all to also wipe Xmake build/ outputs)
python3 build.py clean
```

### Direct SDK Driver Without Copying `build.py`

You can also invoke `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py` directly on any directory containing `build.py`, `wros_project.json`, or `xmake.lua`:

```sh
python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" test -C /path/to/guest
python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" build -C /path/to/guest --abi wasm32 --no-mte --no-eh
```
