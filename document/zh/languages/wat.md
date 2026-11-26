# WebAssembly 文本工程

使用 `--language wat` 安装。复制安装目录中的 `examples/wat`，按照[安装指南](../install-xmake.md)设置环境，然后执行 `xmake build` 和 `xmake test -j1`。工程显式声明导入 `uwvm_ros_v2.abi`，并在 VM 中检查实际返回值。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrwat" main.wat --target wasm32 --core 3.0 \
    --mte --eh --ros-operation abi -o guest.wasm
```

每个 `--ros-operation` 从安装版 ROS 契约中选择一个确切的导入。`--target` 选择导入 ABI 和所选共享内存所有者的位宽。Core 3 的默认导入 ABI 为 `wasm64_adm16`。汇编器编码源码中写出的指令。Core 3 校验默认允许显式编写的 ADM、MTE 和标准 EH。传入 `--no-eh` 可拒绝异常指令与异常标签，`--threads` 可允许共享内存和原子操作。未声明内存的源码会生成无内存模块，也不会插入标签指令。wasm64 目标默认开启 memory64 验证，wasm32 目标默认关闭。使用 `--memory64` 或 `--no-memory64` 可单独设置该特性。每条 WAT 内存声明决定自己的位宽、ADM 与 MTE 标志。例如，wasm64 目标也能汇编无内存模块。MVP 要求 wasm32，并关闭 memory64。

## 受限的 WASI Preview 1 导入

从 `wasi_snapshot_preview1` 导入的每个函数各传一次 `--wasip1-import NAME`。每项选择均须与模块中的一个导入按字段名及签名一一匹配。下表列出 wasm32 的字段名。wasm64 要求 WAT 和命令行中的**每个**字段名都加上 `_wasm64` 后缀，包括 `proc_exit_wasm64` 和 `sched_yield_wasm64`。这是 UWVM 提供的 64 位 Preview 1 扩展。表中的 `P` 在 wasm32 上是 `i32`，在 wasm64 上是 `i64`。即便同一模块含有两种位宽的内存，`P` 也由所选目标决定。

| wasm32 字段 | 参数 | 结果 |
| --- | --- | --- |
| `args_get`、`args_sizes_get`、`environ_get`、`environ_sizes_get` | P, P | i32 |
| `clock_res_get`、`fd_fdstat_get`、`fd_prestat_get` | i32, P | i32 |
| `clock_time_get` | i32, i64, P | i32 |
| `proc_exit` | i32 | 无 |
| `fd_close` | i32 | i32 |
| `fd_prestat_dir_name` | i32, P, P | i32 |
| `fd_read`、`fd_write` | i32, P, P, P | i32 |
| `fd_seek` | i32, i64, i32, P | i32 |
| `fd_pread` | i32, P, P, i64, P | i32 |
| `poll_oneoff` | P, P, P, P | i32 |
| `sched_yield`（要求 `--threads`） | 无 | i32 |

此表列出全部可选项。汇编器拒绝套接字导入、Preview 2/3 和组件模型接口。启动时由 VM 独立授予接口、文件描述符权限、预打开目录和线程执行权限。

将以下 wasm32 guest 保存为 `probe.wat`。它把参数数量与缓冲区大小写入第一块 32 位内存，将返回的 errno 存入第二块 64 位内存，再读出该值。

```wat
(module
  (import "wasi_snapshot_preview1" "args_sizes_get"
    (func $sizes (param i32 i32) (result i32)))
  (memory $primary 1)
  (memory $samples i64 1)
  (func (export "probe") (result i32)
    (i32.store $samples (i64.const 0) (call $sizes (i32.const 0) (i32.const 4)))
    (i32.load $samples (i64.const 0))))
```

```sh
wrwat probe.wat --target wasm32 --memory64 --wasip1-import args_sizes_get --build-receipt -o probe.wasm
```

此 guest 的 Xmake WAT 目标可设置 `set_wros_profile({abi = "wasm32", memory64 = true})` 和 `add_wros_wasip1_imports("args_sizes_get")`。未指定 ABI 和架构时，Xmake 默认使用 `wasm64_adm16`。用 `xmake f -a wasm32`、`xmake f -a wasm64` 或 `xmake f -a wasm64_adm16` 可选择三个发布 ABI。WAT 也接受 `wasm32_admN`（N 从 0 到 31）和 `wasm64_admN`（N 从 0 到 63），十进制后缀不能带前导零。目标中显式指定的 ABI，例如 `set_wros_profile({abi = "wasm32_adm7"})`，优先于 `-a`。两种方式均选择导入 ABI，各块内存继续采用 WAT 声明的类型。

若导入独立的 `wasi.thread-spawn`，请在 wrwat 命令行指定 `--threads --shared-memory MODULE FIELD`。该函数在两种目标上的签名均为 `(param i32) (result i32)`。所选内存必须是有上限的共享内存导入，位宽与目标一致，使用隐式的 64 KiB 页。运行线程还需要调用方导出本地定义的 `wasi_thread_start(i32, i32)`，返回值为空。

`--build-receipt` 生成的回执记录 `target`、ABI 位宽 `address_bits`、实际启用的 `memory64` 特性、按真实索引排列的 `memories` 和按名称排序的精确字段列表 `wasip1_imports`。回执也记录 `shared_memory`、`thread_spawn`、`ros_operations` 以及源码、输出和汇编器的摘要。`-g` 可生成名称和 DWARF 调试信息。源码安装包含可编辑的 `src/compilers/wrwat`、Cargo 锁、依赖源码和重建脚本。

`include/u2rosv2/universal/wat/uwrosv2` 提供 38 个按域划分的模块和汇总文件 `scene.wat`。将需要的导入复制到自己的模块中，VM 即可识别调用方及其线性内存。每个导入的注释都给出操作语义、调用权限、具名参数、记录布局、内存生存期和不同返回状态下的输出行为。专用平台解码模块位于 `include/u2rosv2/platform/<platform>/wat`。位于 `examples/<platform>/wat` 的可运行工程为 `memtag.claim` 和 `memtag.release` 声明带 `(adm 4) (mte)` 的 32 位私有内存。

[构建导入 guest 函数、普通内存与 ADM/MTE 内存的独立工程](../wat-guest-imports.md)
