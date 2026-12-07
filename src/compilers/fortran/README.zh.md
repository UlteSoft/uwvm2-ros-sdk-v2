# Core Wasm Fortran

[English](README.md)

SDK 使用 LLVM 23.1.5 的 Flang、MLIR 和 Flang-RT。Fortran 源码先降级为 LLVM IR，再由 SDK 的 Wasm 后端生成目标代码。IR 适配器校验目标指针和数组描述符的位宽，接入 WASIp1 命令启动代码，并为启用标签的主内存添加插桩。Flang-RT 由同一套 C 工具链构建，支持内存分配、数组规约、格式化 I/O 和时钟接口。[源码记录](upstream.json)

Core 3.0 支持 `wasm32`、`wasm64` 和 `wasm64_adm16`，每种目标均可独立选择线程和异常处理。默认目标 `wasm64_adm16` 启用四位 MTE，可用 `--no-mte` 禁用插桩。线程命令可通过 `--shared-memory-pages MAX` 导入匹配的有界共享内存，并导出 `wasi_thread_start`。用 `--link-object` 连接 C 例程时，所有对象和归档须采用相同的 SDK ABI。

`-msimd128` 和 `-mno-simd128` 选择向量或标量代码生成。`-mbulk-memory-opt` 和 `-mno-bulk-memory-opt` 控制应用的复制和填充是否使用批量指令。线程程序仍保留启动所需的批量内存支持。链接 WASIp1 命令时，关闭任一指令族都需要标量版 C sysroot 和 Flang-RT，传给 `--link-object` 的 C 或 Fortran 对象也要用匹配的选项编译。

编译器也接受 `wasmN_admM`，其中指针位宽为 32 或 64，M 为有效的高位忽略数。`--freestanding` 用于构建无需 C sysroot 或 Flang-RT 的对象和命令。独立命令提供 `bind(c, name="_start")`，并使用自有线性内存。普通命令须选择精确匹配的 sysroot，发行版的 ADM sysroot 面向 `wasm64_adm16`。[独立命令样例](../../qualification/fortran/standalone.f90)

在 SDK 根目录调用 `build_flang.py` 构建 Linux 主机工具，用 `build_runtime.py` 为指定 C sysroot 构建 guest 运行库，再用 `wrf.py` 编译程序。可选参数 `--package-dir` 与 `--host` 生成指定 Linux 主机的可执行文件归档和摘要清单。[构建命令](README.md#build-the-linux-tools-and-guest-runtime)

用 Clang 构建 ARM 软浮点宿主驱动时，会链接 GCC 14.2.0 的 libstdc++ futex 实现，为驱动提供需要的 `std::future` 操作。[ARM 宿主源码和许可证](host-compat/gcc14/upstream.json)

`build_sysroots.py` 使用已安装的 C 工具链和配套 sysroot 构建全部 16 档 Flang-RT。新前缀的 `lib/` 包含按配置归档的静态库、启动对象和构建记录。

二进制安装包含 `bin/wrf.py`、宿主 Flang 和 IR 适配器，以及 16 套预编译
Flang-RT。默认档位为 `wasm64_adm16-nothread-eh-mte`。将安装目录中的
`examples/fortran` 复制到可写的项目目录，设置 `UWVM_ROS_SDK_ROOT` 指向安装前缀，
再在项目目录运行安装所得的 `bin/xmake build` 和 `bin/xmake test`。

```sh
python3 -B src/compilers/fortran/build_sysroots.py --sdk "$SDK" \
  --output "$PWD/.tmp/flang/sysroots" --jobs 4
```

Fortran 源文件按模块依赖顺序传入。`-c` 生成对象，`--static` 生成 Wasm 归档，`-J` 保留模块文件。运行时临时文件使用 guest 的 `TMPDIR` 或 `/scratch`，需要 WASIp1 可写预开目录及随机数权限。Linux 主机包和发布资格仍待验证。[SDK 合成测试样例](../../qualification/fortran/)

当使用线程的 Fortran Xmake 测试导入 `wasi.thread-spawn` 时，测试运行器为每个工作线程
分配至多 64 MiB 存储、128 MiB 生成代码、2,097,152 条 IR 指令和 524,288 个基本块。
慢速宿主可以用 `WROS_TEST_TIMEOUT_SECONDS` 调整执行时限。

派生类型回归用例核对负数组下界、可分配成员的独立拷贝，以及两个对象的释放。
Flang 与 Flang-RT 使用相同的 Wasm32 CFI 描述符和派生类型元数据布局。
[派生类型样例](../../qualification/fortran/derived_type_deep_copy.f90)
