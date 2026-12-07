# Zig 0.16.0

[English](README.md)

`wrzig` 使用 Zig 官方语义分析器、SDK 的 LLVM 后端及对应的 WASIp1 sysroot，把 Zig 项目编译为 Core Wasm 命令。默认 ABI 为 `wasm64_adm16`，开启 MTE 插桩与 Wasm EH，关闭线程。

## 安装和运行

从所选 SDK 提交下载根目录的 `install.py`，将完整提交号赋给 `SDK_COMMIT`。安装器会打印 Zig 安装目录，将其赋给 `UWVM_ROS_SDK_ROOT`。

```sh
python3 install.py install --commit "$SDK_COMMIT" --language zig --platform generic --prefix "$PWD/sdk"
cp -R "$UWVM_ROS_SDK_ROOT/examples/zig" scene
cd scene
"$UWVM_ROS_SDK_ROOT/bin/wrzig" --run int --query abi -o scene.wasm main.zig
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

WASIp1 项目的入口为 `pub fn main()`。用 `@import("uwrosv2")` 导入通用 SDK。第三方 Zig 包可通过 `--module clap=vendor/clap/clap.zig` 提供给 `@import("clap")`。在 Xmake 目标内写 `add_wros_zig_module("clap", "vendor/clap/clap.zig")`。目标列出多个 Zig 文件时，用 `set_wros_entry("main.zig")` 指定入口。

## 客体配置

带标准库的目标包括 `wasm32`、`wasm64`、`wasm64_adm16`。通过 `--[no-]threads` 和 `--[no-]eh` 选择线程和异常处理。ADM16 支持开启或关闭插桩，普通 ABI 使用 `--no-mte`。对已插桩的程序，使用 `--run aot --memtag-mode no|unchecked|checked` 选择运行时标签策略。Xmake 的写法为 `set_wros_profile({abi = "wasm64_adm16", threads = true, eh = true, mte = true, runtime_memtag = "checked"})`。

客体线程使用 WASIp1 pthreads 和共享 libc 分配器，每个线程有独立栈和 TLS。Zig 默认每个工作线程申请 16 MiB 栈，因此宿主工具默认给共享内存设置 128 MiB 上限，供四个工作线程及主程序使用。使用 `--shared-memory-pages` 可以按 64 KiB 页调整。上限过小时，创建线程会失败。

独立环境程序导出 `_start() void`。通过 `--freestanding --target wasm32_adm4` 等参数选择 `wasmN_admM`。忽略位数必须小于指针位宽，MTE 至少需要四个忽略位。Xmake 的 profile 接受 `freestanding = true`。

## 编译器源码

可编辑源码基于 Zig 0.16.0 提交 `24fdd5b7a4c1c8b5deb5b56756b9dbc8e08c86a8`。原生前端生成 LLVM bitcode，SDK 适配器记录客体的 ADM 位数并为 WROS LLVM 后端添加 MTE 存储属性。Zig 标准库适配了 WASIp1 libc 的分配器、时钟句柄和 pthreads。安装器校验官方源码包，并逐个验证标准库文件修改前后的摘要。[官方发行说明](https://ziglang.org/download/0.16.0/release-notes.html) · [源码、修改记录与许可证](upstream.json)

使用本目录的 `rebuild.py frontend --help` 和 `rebuild.py marker --help` 查看两项宿主产物的构建参数。前端构建需要官方 Zig 引导程序和 Linux 宿主目标。交叉构建适配器时，使用对应宿主的 WROS LLVM 构建目录及当时使用的 Linux 开发 sysroot。`package_release.py` 检查 ELF 宿主 ABI 并记录包和解包文件的 SHA-256。发行包生产与用户安装分开执行。
