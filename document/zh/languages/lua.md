# Lua

[English](../../en/languages/lua.md)

Lua 安装项提供以 WASIp1 Core WebAssembly 命令运行的 Lua 5.4.9。宿主驱动读取项目声明的源文件，将原始内容嵌入解释器。来宾里的 Lua 解析器和虚拟机负责执行这些代码。构建和运行项目都无需挂载宿主目录。

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language lua --platform generic
```

将 `UWVM_ROS_SDK_ROOT` 设为安装器输出的 Lua 安装目录，将其中的 `examples/lua` 复制到可写的项目目录，然后在该目录运行下列命令。示例通过 `require("telemetry")` 加载 `telemetry.lua`，输出 `Lua sample total: 15`。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --run int --entry main.lua -- main.lua telemetry.lua
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --entry main.lua --project-root . -o samples.wasm -- main.lua telemetry.lua
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

用 `--run aot` 选择 LLVM 引擎。运行时可加 `--memtag-mode checked`、`unchecked` 或 `no` 指定标签检查策略。驱动在项目的 `.tmp` 目录中暂存执行文件，也可用 `TMPDIR` 另选工作目录。单文件项目只需提供文件名。共享解释器也可以从标准输入读取 Lua 源码。

```sh
printf 'print(_VERSION, 6 * 7)\n' | "$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --run int -
```

## 项目文件

将 Lua 安装前缀里的 `examples/lua/inspect` 复制到可写目录。在该目录用安装所得的 `bin/xmake build` 和 `bin/xmake test` 构建并运行。程序先对三条告警排序，再遍历含循环引用的 Lua 表，并从输出中移除私有字段。示例自带所用的库，支持断网构建。[inspect.lua v3.1.3](https://github.com/kikito/inspect.lua/tree/691eea1fc6346be131e9749150976010f13e84f7)

在 `add_files` 或命令行中声明入口和所有附加的 `.lua` 文件。驱动使用相对于 `--project-root` 的路径，默认根目录为所有源文件的最近公共父目录。Xmake 使用项目目录。`require("robot.motor")` 通过 `package.path` 查找 `robot/motor.lua` 或 `robot/motor/init.lua`。`loadfile` 和 `dofile` 支持按项目路径加载已声明的文件。Lua 调用栈和 `arg[0]` 都保留入口的项目相对路径。

来宾提供上游的基础库、协程库、调试库、I/O、数学、OS、包、字符串、表和 UTF-8 库。`io.open` 等直接文件系统调用使用部署时授予的 WASIp1 权限，本地示例无需宿主目录权限。Preview1 没有宿主 shell、可动态加载的原生 Lua 模块或 `tmpnam`。该安装项目前不含 ROS 场景绑定。

## 运行配置

默认配置为 `wasm64_adm16`、Core 3.0、标准 Wasm EH、MTE 插桩和非共享内存。发行包提供 `wasm32`、`wasm64` 和 `wasm64_adm16`。三种目标都可以组合 `--eh`、`--no-eh` 和 `--threads`、`--no-threads`。ADM16 还可以选择 `--mte` 或 `--no-mte`。普通目标使用无标签内存。线程档使用带上限的 WASIp1 线程共享内存。Lua 协程也能在非共享档中运行。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --target wasm32 --no-eh --no-memory64 --entry main.lua -o plain.wasm -- main.lua telemetry.lua
```

安装后的解释器位于 `shared/<triple>/<flavor>/lua.wasm`。共享解释器默认读取标准输入。部署时也可预打开目录，并通过来宾参数传入脚本路径和参数。项目打包生成的 Wasm 已包含其声明的源文件。

## 离线重建

在 SDK 源码仓中，使用带有匹配 sysroot 的正式 WROS C 安装目录。构建脚本校验 Lua 源码清单和编译器输入，在 `wasm32-wasip1/wrlua`、`wasm64-wasip1/wrlua` 和 `wasm64_adm16-wasip1/wrlua` 下生成可复现的 XZ 归档及逐文件 SHA-256 清单。安装器校验并解包这些文件。

```sh
python3 -B src/runtimes/lua/build_runtime.py --sdk "$C_SDK" --work .tmp/lua-build --output .tmp/lua-packages
```

将 `--output` 换为 `--single .tmp/lua.wasm` 可只重建一个解释器，并指定目标、线程、EH 和 MTE。EH 档使用 SDK 的原生 setjmp。无 EH 档利用编译器生成的返回检查传递 Lua 错误与协程挂起状态。
