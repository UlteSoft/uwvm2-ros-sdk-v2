# C 系前端与跨模块资格验收

## 原生 setjmp 与 longjmp

Core 3.0 的 EH sysroot 提供 WASI 上游的 `libsetjmp.a`。在普通 wasm32、wasm64 和关闭插桩的 wasm64 ADM16 下，`wrc`、`wrcc`、`wroc`、`wrocxx` 默认支持 ISO C 的 `setjmp` 和 `longjmp`。WasmMTE 项目需要在**每次编译和最终链接**时加 `--sjlj`。Xmake 项目可以一次设置 `set_wros_profile({sjlj = true})`。业务源码直接使用 `<setjmp.h>` 或 C++ 的 `<csetjmp>`，驱动自动链接运行库。关闭 EH 的配置会拒绝此接口。

```sh
wrc --sjlj -O2 -c bridge.c -o bridge.o
wrc --sjlj -O2 -c main.c -o main.o
wrc --sjlj main.o bridge.o -o application.wasm
```

带插桩的 EH 配置在同一档内提供 `sjlj/` 运行库目录，覆盖 CRT、compiler-rt、C/C++ 库以及 Objective-C 选择中的 GNUstep。其调用帧能在回调触发的跳转中释放栈对象，普通 C 的 `nounwind` 调用和独立编译的函数指针也适用。恢复到同一帧时，仍在作用域内的对象保留原分配标签，跳出的作用域会释放其中的对象，重新进入已退出的作用域时会启用新一代标签。`longjmp` 的第二个参数为零时，`setjmp` 恢复为一。最终构建收据以 `native_sjlj` 记录所选模式。

项目内带插桩的静态库需要以同一开关重编。驱动逐个核对归档成员的 SDK 对象注记、编译器和 sysroot。跳转支持同线程、同一已链接模块中仍然活跃的目标函数调用。对于原始或第三方 Wasm 对象，请通过 SDK 从源码重建。独立链接的模块与宿主回调之间没有共享的跳转标签和栈归属 ABI。C++、Objective-C++ 还需遵守源码的对象生命周期规则，包括 C++ 对跳过非平凡析构函数的限定。对在 Wasm catch 处理块中直接调用 `setjmp`、无界栈分配、无法判断控制流的非局部跳转，以及同一保存位置的词法生命周期随路径变化等情形，编译器可给出具体诊断。此处支持 ISO C 接口，POSIX 信号掩码保存和恢复不在其中。

本验收计划使用 VM `eef687338` 引入的逐内存策略，每次发行的候选提交和源码树以运行目标记录为准。[运行目标](../qualification/runtime-qualification.json) 下列数量均为计划数。每份实测结果单列 SDK 提交、VM 提交与源码树、可执行文件摘要、Linux 宿主 ABI 和安装模式。[English](../en/cfamily-profile-requests.md)

| 公开目标 | 关闭 MTE | 开启 MTE |
| --- | --- | --- |
| `wasm32`（mem32） | 构建 | 拒绝 |
| `wasm64`（mem64） | 构建 | 拒绝 |
| `wasm64_adm16`（忽略 16 个高位的 mem64） | 构建 | 构建 |

表中每格分别组合 EH 开关与线程开关。在每种 Linux 宿主上，`wrc`、`wrcc`、`wroc`、`wrocxx` 各接收 24 个请求。每个驱动应链接 16 个模块。另外 8 格必须给出 MTE 需要 ADM 的诊断，以 1 退出，输出目录内只允许捕获的日志。在 x86_64、i686、aarch64、arm 和 armhf 上合计 480 个请求，预期 320 次构建、160 次拒绝。

可单独用四种已安装语言验证默认值。第一轮编译省略目标和特性开关，核对 sysroot 收据并解码最终 Wasm，检查私有 memory64、16 个 ADM 位、MTE 指令以及线程指令计数为零。C++、Objective-C 和 Objective-C++ 程序执行原生异常处理。每个程序检查编译器生成的栈缓冲区标签。C++ 用例检查 Herbceptions 特性宏，两个 Objective-C 前端均执行真实消息派发。严格 C++ 验收另会运行随包的 C++20 类型化错误示例。第二轮传入 `--no-eh`，检查 EH 指令和异常标签计数均为零。提供固定的 VM 即可让 INT 与 LLVM AOT 分别运行这八个模块。

```sh
python3 -I -B src/qualification/cfamily/default_profile/run.py \
  --sdk-commit "$SDK_COMMIT" --cc-sdk /sdk/c --cxx-sdk /sdk/cpp \
  --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp --decoder /tools/decode-memtag \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json --work .tmp/default-profile
```

在目标宿主使用已安装的 generic SDK。Wasmtime 对照端是单独构建并固定 SHA-256 的 42.0.1 C API 程序。普通内存的每个 Wasm 及线程档配套的共享内存提供者，由 INT、LLVM AOT 和 Wasmtime 执行相同字节，核对退出码和预期输出。ADM 用例设置被忽略的高位，通过指针写入并倒序读取。带标签的用例还设置、读取、清除分配标签。两种 WROS 引擎分别与独立计算的字节核对。Wasmtime 缺少这些扩展。标签用例使用软件后端，缺少对照端或执行失败的格保留待验。[Wasmtime 对照端](../../src/qualification/cfamily/wasmtime_reference/README.md)

```sh
python3 -I -B src/qualification/cfamily/profile_requests.py \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json \
  --host /tools/qualification-host --host-sha256 "$WASMTIME_ADAPTER_SHA256" \
  --work .tmp/profile-requests
```

只验编译时传入 `--build-only`，可省略 VM 和 Wasmtime 参数。每格记录安装模式、前端、Wasm、sysroot 收据、适用的 Objective-C 运行库和输出流摘要。公开二进制安装另以公布的 GitHub 提交在空环境执行 bootstrap，保留安装收据与进程跟踪，核对下载和验证过程，确认安装阶段没有启动编译器、链接器或 guest 构建。安装结束后再编译用户项目。源码重建和后续运行各自保留收据。

请求用例链接后的 Preview1 函数导入如下，返回值均为 `i32` errno。表中 `p` 在 wasm32 上为 `i32`，在两种 wasm64 目标上为 `i64`。wasm64 的函数名都带 `_wasm64` 后缀，包括 `sched_yield_wasm64`。

| 前端和配置 | 必须导入的函数 |
| --- | --- |
| 全部 | `fd_write(i32, p, p, p)` |
| Objective-C、Objective-C++ 另需 | `clock_time_get(i32, i64, p)` |
| 开启线程的 Objective-C、Objective-C++ 另需 | `poll_oneoff(p, p, p, p)`、`sched_yield()` |

用例向描述符 1 写出 32 字节结果。INT、AOT 和 C API 对照端均只授予 `stdout.write`。其余列出的函数按准确签名绑定为 deny，调用时返回 `ENOTCAPABLE`。线程配置从提供者导入类型匹配的共享 `env.memory`；此用例没有创建宿主线程的导入。Wasmtime 收据另列实际回调，可与链接时的声明核对。对照端可以执行获准的单调时钟读取并拒绝轮询，尚未实现启用定时器轮询的语义。对照端显式提供 SDK 的 64 位接口和共享内存，stock CLI 的支持情况另行统计。执行输入记录 VM 和对照端的 ELF 架构、二进制摘要及运行器的机器架构。

## 内存类型与模块边界

类型专项用每种前端分别编译提供端和消费端。普通 32 位 C 协调模块按实际 Wasm 数值签名调用两端。两端可以使用不同主 ABI。配置只要不同，即使仅 EH 不同，也分别使用独立的主内存所有者。配置一致时，两端在同一主内存中固定互不重叠的静态区和栈区。提供者导出 mem32、mem64、无标签 ADM16、有标签 ADM16 四个次内存，消费端以不同本地索引导入。协调模块核对跨模块读写、元数据保留与掩码、显式标签操作、内存增长和指针转换陷阱，并在主内存类型相同的组合中核对共享所有者。前端诊断覆盖所有者类型、常量索引、零号内存 ABI、缺失定义及对无标签所有者使用显式 MTE。SDK 核对最终导入类型和提供者摘要。VM 验证 Core 内存上下限的子类型关系，并拒绝错误的内存布局和函数数值签名。

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp \
  --wrwat /sdk/wat/bin/wrwat --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json \
  --work .tmp/typed-memory
```

每个宿主默认保留原有的 64 个前端诊断行、256 个两端 EH 和线程模式相同的详细类型交换组合，以及两个 C/C++ 共享结构体组合，另增 1,024 个工业负载组合和一个独立的共享属性对照。选择 `--suite exchange` 后，详细的指针与内存上下限用例也可选择任意两个发行配置。读取方按提供者的实际类型声明次内存的共享属性。模块对另计于各驱动的 24 项请求。交换用例含有带标签次内存，即便主 ABI 为普通内存，`parser.adm` 与 `parser.memtag` 仍须准许其声明。访问模块的 `runtime.memtag-checks off` 关闭普通比较，地址掩码、边界检查、显式标签操作和分配标签状态仍有效。LLVM 翻译策略作用于 AOT，解释器使用独立的 `runtime.interpreter.*` 配置。[VM 模块策略](https://github.com/UlteSoft/uwvm2-ros/blob/eef6873385a82fffe5b0f050300592b91737cdf1/documents/command-line/wasm-module-policy.zh.md)

### 在不同配置和语言间使用 LZ4

工业负载使用固定的上游 LZ4 1.10.0 源码，分别将压缩端和解压端编译为 WASI reactor。即使两端使用同一配置，各自的零号内存仍属于不同的所有者实例。第三个实例提供两个缓冲区。共享且带标签的 ADM16 memory64 存放压缩数据、64 位类型化指针、长度和种子，不共享的 memory32 存放确认消息和校验和。两端导入这两块内存的本地索引次序相反。写入方传递含非零地址元数据的指针，读取方检查普通元素指针运算，将数据解压到自己的本机 ABI 缓冲区，逐字节验证并返回指向确认消息的 memory32 指针。写入方对两组输入分别核对协调模块独立计算的校验和。两个 Objective-C 方言均实际派发类方法，两个 C++ 方言均编译函数模板。[压缩与解压用例](../../src/qualification/cfamily/typed_memory_abi/industrial.c)

`--language` 和 `--profile` 选择读取方，`--peer-language` 和 `--peer-profile` 选择写入方。默认每种语言与本语言组合，在每个宿主和安装模式下共 4 × 16 × 16 = 1,024 个有向组合。重复指定全部四个写入方语言可覆盖 16 × 16 × 16 = 4,096 个组合。无需安装 SDK 即可用 `--list-plan` 打印计划数量。下面的单组合用例中，写入方为关闭 EH、线程及 MTE 的 wasm32 C，读取方为启用 EH、线程及 MTE 的 wasm64 ADM16 Objective-C++。

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py --suite industrial \
  --language objcpp --peer-language c \
  --profile wasm64-wasip1-threads-core3.0-eh-mte-adm16 \
  --peer-profile wasm32-wasip1-core3.0-noeh-nomte \
  --cc-sdk /sdk/c --objcpp-sdk /sdk/objcpp --wrwat /sdk/wat/bin/wrwat \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json --work .tmp/lz4-c-to-objcpp
```

本例使用的编译选项为 `wrc --target wasm32 --core 3.0 --std c17 --no-eh --no-threads --no-mte -O2` 和 `wrocxx --target wasm64_adm16 --core 3.0 --std c++20 --eh --threads --mte -O2`。每个角色、语言与配置组合只编译一个对象，再用 `--wasi-reactor --build-receipt` 和三个显式 `--memory-import` 参数链接。每个小型 WAT 协调模块通过 `--guest-import` 绑定实际的两个 reactor 字节文件，分别初始化一次。验收程序核对最终内存类型、定宽参数与返回类型、提供者摘要和本地导出索引。VM 按各模块声明的内存及其自身 EH ABI 配置解析策略。关闭线程的端点若显式导入共享缓冲区，仍需开启该模块对共享声明的解析；本交换在单个线程上执行。

每次调用另做一个独立对照，依次只翻转压缩区、确认区的共享属性。每次替换都必须得到 SDK 最终链接诊断和各选中引擎的 VM 导入类型不匹配诊断。正向交换、预期拒绝、仅编译和失败分别计数。`components.json` 记录每个端点的编译与链接命令，每个组合保留其提供者摘要和引擎日志，`summary.json` 按专项汇总。

### C/C++ 共享指针与长度

发布方将一个仍在生命周期内的四元素数组的指针和长度写入共享结构体。指针保留数组的分配标签，其余 ADM 位均置一。读取方加载这两个字段，核对同一数组内的正差、负差、零差和尾后指针差，读取首尾元素，再将指针与长度传回。发布方核对返回指针的全部 64 位和分配标签，再次读取末元素。C 与 C++ 编译器各担任一次发布方和读取方。[用例源码](../../src/qualification/cfamily/typed_memory_abi/shared_slice.c)

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py --suite shared-struct \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --wrwat /sdk/wat/bin/wrwat \
  --vm /sdk/c/bin/uwvm2-ros --work .tmp/shared-struct
```

两端均绑定同一块 ADM16+MTE 共享内存。发布方将其用作零号内存。读取方以 `--no-mte` 编译，并显式按有标签的内存类型将其导入为一号内存。每个模块对分别在 INT 和 LLVM AOT 上各运行两次，读取方的普通标签比较一次开启、一次关闭。发布方在所有运行中均开启检查。可用 `--language c` 或 `--language cpp` 选择读取方，完整运行预期在 `summary.json` 中记录八次成功执行。

## 开源负载与诊断

请求用例和类型专项属于诊断。开源库验收应编译固定上游版本的 cJSON、LZ4、libc++、GCC libobjc、Chromium Objective-C++ 方法替换组件等源码，链接客户端并核对实际运行结果。缺依赖、关闭 EH 后拒绝源码和外部引擎不可用分别计数。标签故障、可选指令、真实线程创建和性能各有独立判据。[C/C++ 库验收](cfamily-sysroot-tests.md) · [Objective-C 库验收](../../src/qualification/objc/README.zh.md) · [标签故障](cfamily-memtag-tests.md)
