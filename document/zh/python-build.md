# 使用 Xmake 或纯 Python 构建与测试 Wasm 客体

[English](../en/python-build.md) · [安装与 Xmake 手册](install-xmake.md)

每次 SDK 安装都会面向全部 33 种语言和 37 个平台（`generic` 及 36 个机器人平台）同时部署 **Xmake 规则集**（[`tools/xmake/ros.lua`](../../src/xmake/ros.lua)）与 **独立纯 Python 构建框架**（[`tools/xmake/wros_build.py`](../../src/xmake/wros_build.py)）。`examples/` 下的所有工程均同时提供 `xmake.lua`、`build.py` 与英文 `README.md`。

Python 构建流程与 Xmake 共享完全一致的配置校验、ABI 推导（默认 `wasm64_adm16` + MTE + EH + Core 3.0）、编译器前端调用（`tools/xmake/build_guest.py`）和 VM 执行校验（`tools/xmake/run_guest.py`），并将产物独立存放在 `build/py/<abi>/<mode>/`，避免与 Xmake 的 `build/wasm-wasip1/...` 互相覆盖。

---

## 1. 官方 Xmake 细粒度 `set_wros_*()` 接口说明

在 `xmake.lua` 中引入 `$UWVM_ROS_SDK_ROOT/tools/xmake/ros.lua`，按官方 `set_*` / `add_*` 规范声明目标配置：

```lua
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

省略 `set_wros_abi(...)` 时，Xmake 会自动沿用当前 SDK 的默认架构（带 ADM16 发行包为 `wasm64_adm16`，`rust --mode bindings` 为 `wasm32`），也可通过 `xmake f -a <abi>` 切换。原有的 `set_wros_profile({...})` 字典写法继续完全兼容。

---

## 2. 规范化 Python 构建脚本（`build.py`）

每个示例工程均附带符合 PEP 8 与类型注解规范的可执行 `build.py`：

```sh
# 持久化配置覆盖到 build/py/config.json（可选）
python3 build.py configure --abi wasm64_adm16

# 构建 Core WebAssembly 模块 -> build/py/wasm64_adm16/release/<target>.wasm
python3 build.py build

# 编译并用 uwvm2-ros 同时测试解释器（int）与 LLVM AOT（aot）
python3 build.py test

# 指定单一引擎或运行时 WasmMTE 策略
python3 build.py test --engine int --memtag-mode checked
python3 build.py run --engine aot

# 输出解析后的构建元数据 JSON
python3 build.py info --json

# 清理 Python 构建产物（传 --all 可同时清理 build/）
python3 build.py clean
```

也可直接用 SDK 安装目录中的 `wros_build.py` 构建/测试任意含 `build.py`、`wros_project.json` 或 `xmake.lua` 的工程：

```sh
python3 "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" test -C /path/to/guest
```
