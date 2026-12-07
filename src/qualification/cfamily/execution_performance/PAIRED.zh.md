# C 系列执行耗时配对矩阵

每种 Linux VM ABI 分别运行一次。C 负载包括 LZ4 和 cJSON，C++ 使用 fast_float，Objective-C 使用 GCC libobjc，Objective-C++ 使用 Chromium。每个负载覆盖 16 个可用的 Core 3.0 配置，并分别打开、关闭 SIMD 和批量复制/填充。每种语言还向安装的前端实际提交 8 个不合法的普通内存 MTE 请求。只有诊断符合预期，且没有生成 Wasm 或编译收据，才记录为特性拒绝。拒绝项没有运行时间。

每个宿主默认有 160 个计时格（5 个负载 × EH 开关 × 线程开关 × SIMD 开关 × 批量操作开关 × 2 个引擎），另有 32 个前端拒绝项。五个宿主共 960 格。每个计时格运行普通 wasm32 及四个 wasm64 状态。线程配置使用共享内存 owner。五个负载的计算区间都在单个客体线程内执行。解码器核对最终模块，确认关闭 SIMD 或标量复制/填充时没有对应的禁用指令。标量配置仍需其他批量指令或段时，收据列出这些要求，否则 VM 也关闭批量内存解析。

```sh
suite="$PWD/src/qualification/cfamily/execution_performance"
scratch="$PWD/.tmp/execution"
mkdir -p "$scratch"
python3 -I -B "$suite/matrix.py" --full-matrix --list > "$scratch/plan.jsonl"

run_matrix() {
  python3 -I -B "$suite/matrix.py" --full-matrix --host "$HOST" --environment "$ENVIRONMENT" \
    --cc-sdk "$C_SDK" --cxx-sdk "$CXX_SDK" --objc-sdk "$OBJC_SDK" --objcpp-sdk "$OBJCPP_SDK" \
    --vm "$VM" --vm-target "$VM_TARGET" --vm-receipt "$VM_RECEIPT" --decoder "$DECODER" \
    --wasmtime-host "$CAPI_HOST" --wasmtime-host-sha256 "$CAPI_SHA256" \
    --isolation-receipt "$ENVELOPE" --work "$scratch/$HOST" "$@"
}
run_matrix
# 中断后使用同样的参数、路径、固定版本与环境
run_matrix --resume
```

`HOST` 取 linux-x86_64、linux-i686、linux-aarch64、linux-arm 或 linux-armhf。路径变量分别指向安装的 SDK、受核对的 VM 版本、ELF 构建收据、当前解码器、Wasmtime C API 驱动和外层隔离收据。请在离线资格环境中运行，内外两层各限内存 64 GiB、交换空间为零，以项目磁盘保存临时文件，固定到独占逻辑 CPU。使用官方 CLI 时，每次调用均传 `--wasmtime-cli "$WASMTIME"`。单独测量 cJSON 的一个配置可在另一个目录传入 `--workload cjson --width 64 --eh on --threads off --simd off --bulk on --engine aot`。默认每个状态预热一次（不进入统计），再做十轮配对；可用 `--warmups`、`--samples` 更改。

原生运行设 `ENVIRONMENT=native`。在已启动的系统 QEMU 客体内设 `ENVIRONMENT=system-qemu`，使用该客体对应的 VM 和参考 ELF。外层收据应保留 QEMU 的版本、机器、加速器、CPU 型号、vCPU 绑定与物理宿主身份。用户态 QEMU 设 `ENVIRONMENT=user-qemu` 并传 `--qemu "$QEMU_USER" --qemu-arg=-L --qemu-arg="$TARGET_SYSROOT"`。生产 SDK 应能在控制器上运行，引擎和参考端均由指定的 QEMU 执行。上述两种环境都报告模拟运行的耗时，物理芯片的速度须另行实机测量。

`--frozen-production DIR --frozen-side candidate|official` 可使用独立的 Objective-C/Objective-C++ 生产证据。运行器复核报告、安装 SDK 版本、配置、Wasm、编译收据及 owner 的摘要，支持 `production/LANG/PROFILE/simd-on|off/bulk-on|off` 和已有的不含 bulk 后缀记录。候选编译器缺少特定 bulk 配置时记录待补；官方配置可用安装的驱动补编。产物收据保留编译器身份。不同宿主可以执行同一份冻结 Wasm。

## 读数与复核

计时只覆盖客体单调时钟之间的负载代码。编译、实例化、进程启动与输出验证均在区间外，测量时关闭性能分析。每次执行复核项数、独立校验和和标签见证；C API 还核对宿主时钟日志。普通访存检查开关的两次调用使用相同的带标签 Wasm 和 owner，命令行只允许对应的策略值不同。

每个 INT 或 LLVM AOT 格均给出五个状态的绝对纳秒、参考引擎后端和以下同轮比值。

| 字段 | 分子 / 分母 |
| --- | --- |
| `adm16_over_plain64` | 纯 ADM16 / 普通 wasm64 |
| `checks_off_over_adm16` | 带桩关闭检查 / 纯 ADM16 |
| `checks_off_over_plain64` | 带桩关闭检查 / 普通 wasm64 |
| `checks_on_over_adm16` | 带桩开启检查 / 纯 ADM16 |
| `checks_on_over_plain64` | 带桩开启检查 / 普通 wasm64 |
| `checks_on_over_checks_off` | 带桩开启检查 / 同一 Wasm 关闭检查 |

报告含样本数、中位数、四分位数、范围与基于顺序统计量的中位数区间；在各轮独立的假设下给出实际可达到的二项覆盖率。每两轮反转执行顺序，后续轮对轮换起点。默认只报告前三种基准的实际比值。传 `--parity-tolerance 0.05` 可标明三项中位比值是否位于 [0.95,1.05]。运行时间顺序发生反转时保留实测结果。开启检查相对纯 ADM16、相对普通 wasm64 的两个独立目标均默认为 1.30，可用 `--overhead-target` 调整。

Wasmtime 只在相同的普通 Wasm 和 owner 上作对照，标明 Cranelift 实际目标或 Pulley32，以及是否经 QEMU 执行。官方 CLI 可测私有内存的 wasm32。C API 可支持两种位宽及共享内存，并注明不支持的导入、线程配置及缺失的参考端。有效 WROS 计时会独立保留。

`inputs.json` 记录固定输入版本、摘要、CPU、隔离环境、计划和选项。每个 `builds/GROUP/MODE/artifact.json` 记录产物、owner、配置、可选指令与编译证据。每个 `cells/timing/GROUP/ENGINE/result.json` 汇总比值、绝对时间和原始记录摘要。相应的 `attempt-N/pairs.jsonl` 保存每轮顺序、命令、实际纳秒、见证及比值。每格完成后持久化。恢复时核对输入和原始样本摘要，中断格在新目录重试。相同输入可用 `--resume --retry-failed` 重试待补或失败的格。输入、策略、二进制、源码或隔离有变化时应新开证据目录。`summary.json` 和 `results.jsonl` 原子更新。退出码 1 表示运行、构建或证据失败，或开销超过目标；77 表示待补结果或缺参考端；0 表示所选测量和适用目标全部通过。
