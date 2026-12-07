# C 系列执行性能矩阵

使用 `matrix.py --full-matrix` 运行五宿主纯执行耗时矩阵。它测量普通 wasm32/64、纯 ADM16 及同一带桩模块的检查开关，覆盖标量与批量操作，可逐引擎断点续跑。[运行命令与证据格式](PAIRED.zh.md) · [English](PAIRED.md)

## 按配置运行的兼容模式

每个宿主使用安装所得的 C、C++、Objective-C、Objective-C++ 编译器分别构建开源库。每种语言在 16 个发行 profile 上分别开关 SIMD，共 32 格。普通 wasm32、普通 wasm64、关闭及开启 MTE 的 wasm64_adm16 各有独立的线程与 EH 组合。五个 Linux 宿主合计 640 格。运行器在每格先核对 INT、LLVM AOT 和可用参考引擎的计算结果，再计时。[验收规范](../../../../document/zh/qualification.md) · [English](README.md)

## 运行

在隔离验收环境中使用 Python 3.11 或更新版本。下列命令从 SDK 源码根目录运行。`C_SDK` 等变量指向分别安装四种语言所得的前缀。`VM` 是本机 WROS VM，`DECODER` 用于读取实际 Wasm 指令。`CAPI_HOST` 和 `WASMTIME` 分别指向 Wasmtime C API 驱动和官方 Wasmtime 42.0.1 命令。单独选择一种语言时，只需提供该语言的前缀。

```sh
suite="$PWD/src/qualification/cfamily/execution_performance"
scratch="$PWD/.tmp/cfamily-execution"
mkdir -p "$scratch/tmp"
export TMPDIR="$scratch/tmp"
python3 -I -B "$suite/matrix.py" --list > "$scratch/plan.jsonl"
python3 -I -B "$suite/matrix.py" \
  --cc-sdk "$C_SDK" --cxx-sdk "$CXX_SDK" \
  --objc-sdk "$OBJC_SDK" --objcpp-sdk "$OBJCPP_SDK" \
  --vm "$VM" --decoder "$DECODER" --wasmtime-host "$CAPI_HOST" \
  --wasmtime-cli "$WASMTIME" \
  --work "$scratch/full-host"
```

`--work` 需要空目录。运行器从 VM 的 ELF 识别宿主，用资格记录核对 VM 的提交、源码树和二进制摘要。`--vm-receipt` 与 `--vm-target` 可用于指定已冻结的候选。验收时传入外层启动器生成的 `--isolation-receipt`。ARM 宿主在系统 QEMU 内执行，传入 `--environment system-qemu`。用户态 QEMU 仅记录功能结果。用 `--cpu` 固定逻辑核，默认每格比较采集十对样本。`--language`、`--profile`、`--width`、`--eh`、`--threads`、`--simd` 和 `--mte` 可缩小范围。[解码器源码](../decoder) · [C API 驱动构建说明](README.md#reference-engines)

`--adm-bits 0` 选择普通内存，`--adm-bits 16 --mte off|on` 选择相应的 ADM16 配置。使用 `--correctness-only` 或 `--environment user-qemu` 时，所有所需引擎执行同一份完整负载，编译收据标明省略了性能时钟读取与耗时输出。只选 ADM16 时提供 WROS VM、解码器及相应 SDK 即可。

## 负载与参考引擎

- C 用 LZ4 v1.10.0 压缩、解压十六组 16 KiB 数据，核对还原内容和校验和。计时区间共处理 8 MiB。[负载](lz4.c)
- 选择 `--workload cjson` 可用安装所得的 C 编译器构建完整的 cJSON v1.7.18。客体循环处理四种 JSON 文档，共解析 8,192 次。每次都核对整数、小数、布尔、数组和字符串字段，累加校验和并释放解析树。独立预期值为 `49b500bc9ef42325`。[上游版本](../external-libraries.json) · [负载](cjson.c)
- C++ 用 fast_float v8.0.2 解析 262,144 个字符串，按独立生成的双精度结果校验。[负载](workloads.cpp)
- Objective-C 用 GCC 15.2.0 的两个存活对象执行 65,536 组方法分派。[负载](gcc-object.m)
- Objective-C++ 用 Chromium 143 的作用域方法替换执行 4,096 轮，核对替换、调用原实现和恢复后的结果。[负载](chromium-swizzler.mm)

下列命令用所选 VM 的默认 AOT 策略重建原 cJSON 私有 ADM16 负载，开启 SIMD 和 EH。默认四项矩阵使用 balanced 策略。`inputs.json` 记录所选策略。带标签格计时时还会编译匹配的无插桩对照。

```sh
python3 -I -B "$suite/matrix.py" --workload cjson --cc-sdk "$C_SDK" \
    --host linux-x86_64 --profile wasm64-wasip1-core3.0-eh-mte-adm16 --simd on \
    --vm "$VM" --decoder "$DECODER" --aot-policy vm-default \
    --work "$scratch/cjson-adm16"
```

普通 wasm32、wasm64 要求 INT、AOT 和至少一个可用的 Wasmtime 接口在同一份 Wasm 上通过数值核对。官方 CLI 可执行私有内存 wasm32。C API 驱动支持两种宽度、SDK 的 `_wasm64` 接口和共享 `env.memory`，实际导入 `wasi.thread-spawn` 时记录为不支持。两种接口分别记录。运行器跳过不适用的官方 CLI，并记录缺失程序、ELF 不符、导入不支持或实际执行错误。32 位 Pulley 可提供功能结果，原生性能比要求实际使用本宿主的 Cranelift 后端。

已识别的 i686 Pulley32 驱动可验证私有内存客体，开启共享内存线程时会拒绝该配置。运行器按该驱动的精确二进制摘要或 Wasmtime 进入客体前的明确诊断识别此限制。其他宿主可单独重放 i686 生成的同一份 Wasm 和 owner 以补充功能证据，i686 原生 Wasmtime 计时仍不可用。

两种 ADM16 均只要求 WROS INT 和 LLVM AOT 与独立数值预期相符，分别统计。packed-v1 WAVM-mt 的源码及既有结果保留为历史记录。线程配置下四种负载均在一个 guest 线程内执行。[历史 WAVM 参考端](../wavm_reference/UPSTREAM.zh-CN.md) · [可选指令专项](../../../../document/zh/cfamily-optional-instructions.md)

## 读结果

各引擎都须返回预期的项数、校验和及有效的标签见证。带标签的内存在开启或关闭普通访存检查时都须返回非零见证。每次运行重新核对 Wasm 和共享 owner 的摘要。客体用单调时钟测量计算区间，cJSON 从第一次解析前开始计时。C API 还要用宿主时钟日志核对该区间。`inputs.json` 记录输入、引擎身份、运行模式。每格 `result.json` 记录编译参数、Wasm 摘要、指令统计、导入、各引擎正确性及配对结果。`results.jsonl` 汇集各格，`summary.json` 按四种内存配置分别统计正确性和计时状态。普通内存的每轮在同一逻辑核上各运行一次 INT、AOT 和一个原生 Wasmtime 参考端，用该轮记录计算 INT／Wasmtime 和 AOT／Wasmtime。

对带 MTE 的 ADM16，`int-mte` 与 `aot-mte` 各自每轮运行三次。同一份带标签 Wasm 分别开启、关闭普通访存检查，无插桩对照使用同一安装所得的 SDK、相同 ADM16 ABI、负载、EH、线程和 SIMD。`no_mte_control` 记录无插桩产物的编译收据和 Wasm 摘要。每轮记录每次执行的顺序和耗时，并用同轮数据计算三项比值。相邻两轮反转顺序，后续轮对轮换起始项。

| 配对耗时比 | 所测开销 |
| --- | --- |
| `checked_over_no_mte` | 开启软件 MTE 相对同 ADM16 无插桩负载的总开销 |
| `checked_over_disabled` | 同一带标签 Wasm 普通访存检查的开销 |
| `disabled_over_no_mte` | 关闭普通访存检查后仍保留的插桩和显式标签操作 |

报告给出中位数、四分位数与范围，INT 和 AOT 各自三项中位数均须不超过 1.5 倍。无 MTE 的 ADM16 格在两个引擎通过数值核对后完成，并在相应的带 MTE 格计时中提供基准。退出码 0 表示所请求的正确性和适用计时均通过，1 表示失败或超标，77 表示普通内存仍缺所需的 Wasmtime 对照或原生计时。单独正确性通过时记录 `correctness_status=pass`、`timing_status=not-requested`，样本数为零。
