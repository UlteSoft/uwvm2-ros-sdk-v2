# Rust

Linux x86-64 的 Rust 安装包包含 `wrrs`、配套的 Rust 原生编译器、各档预编译 WASIp1 标准库、Wasm 后端和对应的 WASIp1 C 运行库。Rust 绑定独立于 C 头文件。

从所选 SDK 提交下载根 `install.py`，在自己的项目目录用完整提交号安装。

```sh
python3 -I -B install.py install --commit "$revision" --platform generic --language rust --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
"$UWVM_ROS_SDK_ROOT/bin/wrrs" main.rs -o guest.wasm
```

普通 Rust 程序从 `fn main()` 启动，可用 `std`、`core`、`alloc` 和 `uwrosv2`。将安装目录的 `examples/rust/std` 复制到自己的项目目录后，可以运行 `xmake build` 和 `xmake test`。示例为本地 VM 测试声明 Rust 运行时权限和 ROS ABI 查询。

## 编译配置

默认目标是 `wasm64_adm16-wasip1`，开启标准 Wasm EH、MTE 插桩，关闭线程。三个指针 ABI 是 `wasm32`、`wasm64` 和 `wasm64_adm16`。最后一种采用 64 位指针，内存访问忽略地址高 16 位。VM 在这些位内选择四位 MTE 标签字段。使用 `--target`、`--[no-]eh`、`--[no-]threads` 和 `--[no-]mte` 选择档位。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrrs" --target wasm32 --no-eh main.rs -o guest32.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrrs" --target wasm64_adm16 --threads --no-mte main.rs -o threaded.wasm
```

24 格请求包含 16 套可链接标准库。普通 wasm32、wasm64 请求 MTE 的八格会在编译前被拒绝。EH 版使用 Rust panic 展开，关闭 EH 的版本使用 panic abort。线程版会导入带上限的 `env.memory`，线程创建权限由 VM 授予。`--shared-memory-pages` 以 64 KiB 页为单位设置上限。本地 Xmake 测试会生成匹配的内存提供模块。

编译器接受 `--[no-]simd`、`--[no-]bulk-memory` 和 `--[no-]gc`。关闭批量复制和填充后，线程档仍使用 WASIp1 线程初始化所需的被动数据段和初始化指令。Rust 对象使用线性内存。

编译器还接受 `wasm32_admM` 和 `wasm64_admM`，其中 `M` 是小于指针位宽的正整数。MTE 要求至少四个 ADM 位。额外 ABI 可先构建相匹配的 WASIp1 与 Rust 库，再用 `--sysroot` 选择其安装前缀。`wasm32_adm1`、`wasm32_adm4`、`wasm64_adm7` 和 `wasm64_adm23` 可用 `src/qualification/rust/adm.py` 复验编译和 VM 执行。

MTE 通过编译器处理栈对象和静态对象，通过相应档位的 WASIp1 分配器处理堆对象。能证明已经消除的线性内存访问自然无需标签检查。安全封装内部的 `unsafe` 操作保留适用的检查。

启用 MTE 且目标允许批量内存指令时，WASIp1 内存例程使用 Wasm 的批量复制和填充。VM 在传输前校验完整的带标签范围。使用 `--no-bulk-memory` 时，例程先校验范围，再按字传输并逐字节处理尾部，支持非对齐地址。应用可为 `memcpy`、`memmove` 和 `memset` 提供自己的强符号。

含 `clang-rust-memtag` 的 Linux x86-64 Rust 安装包对插桩代码使用已证明的栈生命周期优化，并在寄存器中计算乘积高半部。源临时对象未逃逸且目标在移动前未被使用时，后端可直接初始化最终栈槽。能证明索引有效的短常量表查询可留在 Wasm 局部变量中。只供空汇编屏障使用的切片临时槽也可以留在局部变量中，前提是所有重载都经过该屏障。调试信息继续跟踪指针和长度。仍占用栈内存的对象各自保留标签，并在对应的返回或异常展开路径释放。

Rust SDK 输出带 WASIp1 导入的 Core WebAssembly。WASIp2、WASIp3 和 Component Model 目标在编译时拒绝。文件、时钟、环境变量和线程权限由 VM 策略控制。

带 panic handler 和 `_start` 导出的 `#![no_std]` 程序可使用 `wrrs --reactor`。Xmake 中使用 `set_wros_profile({reactor = true})`。可用 `--library NAME ROOT.rs` 编译本地依赖，用 `--edition` 选择源码版本。上游出处和重建步骤见 Rust 编译器源码。
