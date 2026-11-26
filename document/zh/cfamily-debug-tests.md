# C、C++、Objective-C 和 Objective-C++ 的 VM 源码调试、完整快照还原及签名热更新

默认矩阵在十六档 guest 配置上验证四个已安装前端的三项 LLVM AOT 能力，每宿主计划 192 项。Linux x86-64、i686、AArch64、ARM 软浮点及 ARM 硬浮点共计划 960 项。入口从受测 VM 的 ELF 头识别宿主 ABI，同时记录控制器 CPU 架构及可选的模拟器命令。[资格入口](../../src/qualification/cfamily/debug_suite.py) · [源码用例](../../src/qualification/cfamily/debug_fixtures) · [English](../en/cfamily-debug-tests.md)

## 重现一个宿主的测试

使用内存上限 64 GiB、零交换空间、临时目录位于项目卷的断网验收命名空间。将所选语言的安装目录、目标 VM 及其构建收据、经审核的 VM 提交与源码树 JSON、资格入口只读挂载。线程配置还须挂载 WAT 安装目录。宿主需要 Linux Python 3.11 或更新版本及支持 Ed25519 的 `cryptography`。复制入口时保留 `debug_suite.py`、`debug_live.py`、`sysroot_suite.py` 和相邻的 `debug_fixtures/`。单独挂载运行器时，将 `WROS_QUALIFICATION_CC` 设为含有 `rebuild.py` 和 policy 的 `src/compilers/cc` 挂载路径。编译器安装目录可以位于源码检出目录之外。[隔离启动器](../../src/qualification/isolated.py) · [受测 VM 版本](../qualification/runtime-qualification.json)

另提供含三个上游 VM 文件的目录，保留它们在源码树中的相对路径。入口按 VM 提交 `454a19a3c8c1ea388472d44589a126554067ef8b` 的 SHA-256 校验协议辅助实现，并通过审核版本、构建收据及可执行文件摘要确认实际受测 VM。[调试传输](https://github.com/UlteSoft/uwvm2-ros/blob/454a19a3c8c1ea388472d44589a126554067ef8b/test/0018.debugger/run_dump_launch_policy.py) · [快照解码](https://github.com/UlteSoft/uwvm2-ros/blob/454a19a3c8c1ea388472d44589a126554067ef8b/tools/debug/snapshot.py) · [签名协议](https://github.com/UlteSoft/uwvm2-ros/blob/454a19a3c8c1ea388472d44589a126554067ef8b/test/0017.runtime/run_signed_update_boundaries.py)

以下路径均为命名空间内路径。五宿主采用同一个 `--round-id`，每次运行选择新的结果目录。

```sh
python3 -I -B /work/qa/cfamily/debug_suite.py \
  --cc-sdk /work/sdk/c --cxx-sdk /work/sdk/cpp \
  --objc-sdk /work/sdk/objc --objcpp-sdk /work/sdk/objcpp --wrwat /work/sdk/wat/bin/wrwat \
  --vm /work/host/uwvm2-ros --vm-receipt /work/host/receipt.json \
  --vm-target /work/pins/runtime-qualification.json --vm-support /work/vm-support \
  --work /work/results --round-id cfamily-acceptance-01 --jobs 2
```

x86-64 首轮可追加 `--profile wasm32-wasip1-core3.0-noeh-nomte`。可用 `--language c|cpp|objc|objcpp` 和 `--capability source-debug|full-dump-restore|signed-hot-update` 选择前端与能力。单独检查 INT 调试拒绝时，显式提供 `--engine int` 及一个配置、一种语言和一项能力。跨架构运行时，`--runner-json FILE` 读取 JSON 字符串数组作为目标 ELF 的命令前缀。运行方式须支持受测 VM 对其直接父进程通道的身份验证。

## 收据和结论

每个已安装前端使用 `-O0 -g` 和选定指针 ABI、线程、MTE、EH 组合将本语言的源码编译两次。C 和 C++ 核对两代前端构建收据。Objective-C 和 Objective-C++ 核对每个目标文件的构建注记、前端摘要、GNUstep 运行库收据和 guest 配置，再用同一前端链接通过核验的目标文件。入口记录编译、链接实参及最终模块摘要。四种语言都要从最终 Wasm 读取 DWARF 段、导出索引及函数实现索引。线程配置使用安装所得 WAT 前端生成带上限的共享内存提供模块，并核对其位宽、ADM 位数、标签模式和页大小与导入声明一致。

启用线程时，Objective-C 和 Objective-C++ 用例链接已安装的 WASIp1 命令启动代码。两代模块都须导出 wasi-libc 的 `wasi_thread_start` 并导入 `wasi.thread-spawn`。`main` 创建一个 pthread，由子线程把输入值 40 写入主线程的局部变量。主线程在 `pthread_join` 返回后将该值传给类方法，并检查结果等于 42。启用 MTE 时，这一过程经过 wasi-libc 的托管 TLS 分配和回收路径。C/C++ 用例及单线程的 Objective-C 和 Objective-C++ 用例使用 `--reactor` 并自行提供 `_start`。

- **源码调试**在执行加法的真实源码行停住，读取 `local == 40`，源码单步到同一文件的下一条标记语句，读取 `local == 42`，再续跑到正常退出。两个 Objective-C 前端的断点都设在消息派发实际调用的类方法内，Objective-C++ 方法还通过 C++ 模板读取初值。结果记录退出证据来自调试器终止回复，还是已确认续跑后通过原进程取得的退出状态。
- **完整还原**停在实际 Wasm 入口，改写四个 guest 内存字节，保存完整快照并验证其中的原始 guest 模块，再用另一个值覆盖内存。还原后须在新的停止标识下回到原先的 Wasm 位置、读回保存的四字节并正常续跑退出。结果记录 Wasm 状态的大小和完整性。没有导入 Preview1 函数的 guest 在还原测试中关闭其未使用的 Preview1 环境。`--restore-timeout` 以秒为单位设置首次还原请求及后续 pending 应答共享的总时限，默认 900 秒，以便 VM 重新编译可续跑的本机代码。快照保存在隔离结果目录中。[VM 快照契约](https://github.com/UlteSoft/uwvm2-ros/blob/454a19a3c8c1ea388472d44589a126554067ef8b/documents/runtime/unified-snapshot.md)
- **签名热更新**独立启动调试权限为 `none` 的 VM，使用认证更新流和宿主内存中的一次性 Ed25519 密钥签署启动、准备及提交。要求同一进程、同一通道、同一 nonce 上两次调用 `value()`，在世代 1 得到 17，在世代 2 得到 29。收据包含实际安装的代码摘要以及准备和 READY 阶段的测量值。[VM 生产更新契约](https://github.com/UlteSoft/uwvm2-ros/blob/454a19a3c8c1ea388472d44589a126554067ef8b/documents/runtime/production-update.md)

`inputs.json` 记录安装选择、工具摘要、测试轮次、VM 收据和命名空间标识。`build.json` 将两代 Wasm 绑定到源码、编译器及 sysroot。在每个配置、语言及引擎目录下，每项能力有独立的 `result.json`。`results.jsonl` 汇集各项观测，`summary.json` 分别统计正向能力和预期拒绝。VM 日志、原始会话和快照保存在隔离输出卷中。

私有线程会话的源码调试和完整还原探针将首条 Wasm 指令处的停止状态记入 `thread_entry_stop`。经认证的 VM 须先返回正数停止标识、线程标识及其 Wasm 位置，后续明确的能力拒绝才记为 `unsupported`。私有线程 VM 若在启动时报告终止状态，结果记为 `failed`。

`pass` 表示正向能力通过。单独点选的 INT DBG 负向断言同时要求有效认证描述符、VM 的解释器拒绝诊断以及退出码 126，满足条件时记为 `expected-rejection`。调试器若应答请求，负向断言失败。`unsupported` 记录 VM 明确返回且能识别的限制。`restore-declined` 记录已明确拒绝还原，且原停止标识和改写后的内存值均已核实。`failed` 表示出现意外结果。`build-blocked` 表示构建未能产出可运行输入。后四种结果均使入口返回非零状态。只有 `pass` 计入正向能力。

### x86-64 上 Objective-C MTE 的签名热更新拒绝记录

在 `wasm32-wasip1-noeh-mte/objc` 配置下，已安装的 `wroc` 使用 `--reactor --export _start --export value` 链接了两代模块。两份 Wasm 在文件偏移 553 处都有字节 `08 01 02`，即编号为 8 的 Core start 节，其指定的启动函数是索引 2 的 `__wasm_memtag_init_globals`。导出的 `_start` 函数索引为 218。第一代的 SHA-256 为 `89fca1523d9c5c6aa61bd571a4f169448f26799b74bdebbc216915a0e8cce90b`，第二代为 `e22c0c8affe2c69e13059b6bbbd01256d28581e932837ab0fc07ed21b2b261cb`。[Objective-C 前端](languages/objc.md) · [SDK 链接器](../../src/compilers/cc/llvm-project/lld/wasm/Writer.cpp)

x86-64 候选 VM `d5524f35c565` 报告 `production update profile requires a single owned module without a start section`，在应答首个 UUP1 状态请求前以 126 退出。原始运行记录了 EOF。启动模块和 VM 诊断共同确认该版本的签名热更新为 `unsupported`。[受测版本的 VM 契约](https://github.com/UlteSoft/uwvm2-ros/blob/d5524f35c565c60e4c2d92d9328afc8314c5803f/documents/runtime/production-update.md#supported-changes-and-execution-boundary)

### 私有静态指针重定位的验收

签名探针检查两代链接产物中的完整 Start 函数体、私有内存声明、静态分配区间和活动数据中的每一个原始指针。两代使用相同的初始化器。若 VM 拒绝满足这些条件的启动，测试记为失败。若预加载模块或可执行的通用 Start 得到状态应答，测试也记为失败。通过要求同一进程实际签名切换，业务值依次为 17 和 29。结果中的 `checked_relocation_start` 记录函数索引、函数体 SHA-256、地址宽度及重定位条数。

已安装的 SDK `432cb13c90d9e29edf44f8278f120a05551b084a` 在 i686 和 x86-64 上均生成下列 `wasm64-wasip1-core3.0-eh-mte-adm16` 私有模块。每个模块的初始化器均为 18,057 字节，包含 785 条指针重定位。可按 SHA-256 复核输入。

| 语言 | 第一代 | 第二代 |
|---|---|---|
| Objective-C | `817bf13ce6dd98bf996da6b210b2bdab388ff5f7a0d5e40093404ec0eb78cc8b` | `73900a1a6faa7a17ed807a5834df41834a93c0b940a271d561c8e4eabb935cc0` |
| Objective-C++ | `d86a52d0a040310d5c55b0f11af17879d943e9a3574baffd62641f50d5ec74c6` | `1c59040d3293ce5c88069ede036a717b299a44663f7d2651eda0438cf87b6774` |
