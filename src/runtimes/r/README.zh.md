# GNU R 4.5.1

[English](README.md)

源码包括 CRAN 发行版的求值器、base 库、数学函数和 Unix 平台实现。WASI 版本内嵌 base 包、启动配置和 R 4.5.1 自带的时区数据库。语法解析、正则、序列化和数值例程使用定长栈缓冲或 R 管理的临时区存放变长数据，沿用 R 的保护栈和非局部错误处理。发行记录注明每个修改文件的上游及本地摘要。[上游提交与本地修改](upstream.json) · [发行包原始文件摘要](upstream.sha256)

GNU R 用四份 Fortran 源码构建内置的实数和复数 BLAS。将 `WRF` 指向已安装的 `bin/wrf.py`，将 `SDK_SOURCE` 指向 SDK 源码根目录，在自己的工程目录中构建数值库并链接调用方。

```sh
python3 "$SDK_SOURCE/src/runtimes/r/build_blas.py" --wrf "$WRF" -o libRblas.a
"$WRF" --link-object libRblas.a "$SDK_SOURCE/src/qualification/r/blas.f90" -o blas.wasm
```

默认采用 wasm64 ADM16，开启 MTE 和 Wasm EH，关闭线程。切换 BLAS 配置时，两条命令应使用相同的目标、EH、线程和 MTE 参数。客体核对矩阵乘法、向量负步长、复共轭点积和 BLAS 错误回调。

## 重建 base 解释器

将 `C_SDK` 设为已安装的 C SDK 前缀，该前缀包含 `install/` 和 `share/toolchains/portable`。构建使用同档 C、Fortran sysroot 以及 GNU make、CMake 和 Ninja。在可写的工程目录内执行，临时文件放在工程盘。

```sh
mkdir -p "$PWD/.tmp"
export TMPDIR="$PWD/.tmp"
python3 "$SDK_SOURCE/src/runtimes/r/build_dependencies.py" --sdk "$C_SDK" --work "$PWD/deps"
python3 "$SDK_SOURCE/src/runtimes/r/build_runtime.py" --sdk "$C_SDK" --wrf "$WRF" \
    --dependencies "$PWD/deps" --blas "$PWD/libRblas.a" --work "$PWD/evaluator"
```

`evaluator/R.wasm` 是 Core Wasm 命令。`evaluator/runtime.json` 记录导入表、ABI、编译器、数值与压缩库以及内嵌文件摘要。此构建通过原生 Wasm EH 实现 R 的非局部退出。[依赖版本与许可证](dependencies/sources.json) · [base 解释器校验脚本](../../qualification/r/base.R)

启用线程的 R 客体使用可增长的共享内存。wasm32 声明的上限为 4 GiB，wasm64 和 wasm64 ADM16 为 256 TiB。链接器按映像和栈的实际大小决定初始内存，R 在运行中按需扩容。上游 `memCompress(x, "xz")` 使用 9e 预设，编码器工作区约需 673 MiB。构建收据 `runtime.json` 的 `shared_max_bytes` 记录客体声明的上限。

## 生成二进制发行包

为八个 EH 构型各建一个工作目录。每个构型的 BLAS、依赖库和解释器使用相同的 ABI、线程与 MTE 选项。第一次链接取得已有数据段数，第二次将新增段的准确索引编入读取函数的 `memory.init` 指令，随后为项目保留一个被动数据段。生产脚本核对命令入口、异常标签、内存和 Preview 1 导入，并在 `runtime.json` 中记录源码、编译器、Flang 运行时、BLAS、压缩库及模板映像的摘要。

把八份与对应 `R.wasm` 同目录的收据交给发布程序。

```sh
python3 "$SDK_SOURCE/src/runtimes/r/package_release.py" --output "$SDK_SOURCE/bin/packages" \
    "$PWD"/profiles/*/runtime.json
```

三种 ABI 各自产出 `bin/packages/<target>-wasip1/wrr/release.json` 及以摘要命名的 tar.xz，包内路径为 `shared/<triple>/<flavor>/R.wasm`。安装后的 `wrr.py` 校验模板并将项目相对路径、长度和原始数据写入预留段。客体在私有 WASI 可写目录内释放文件，随后调用 GNU R 自身的启动代码，将入口路径和参数传给解释器。空模板保留原生 R 命令及 stdin 求值入口。[构建和运行用户项目](../../../document/zh/languages/r.md)

## 字节码和非局部跳转

WASIp1 版本在一个小型 C 函数中捕获循环和闭包的跳转目标。字节码分派期间，这个函数始终保留在调用栈上。R 程序可以从内层调用跳到外层循环，也可以在求值惰性参数时返回。这样实现后，LLVM 可以在普通调用前后把分派器的临时变量保留在 Wasm 局部变量中。

用带标准 compiler 包的 GNU R 生成测试文件，再在目标 R 解释器中用 `run` 参数执行同一脚本和文件。它覆盖两层嵌套循环中的动态 break 和 next、惰性参数求值中的返回，以及异常退出时的清理。[测试脚本](../../qualification/r/bytecode_contexts.R)

```sh
mkdir -p .tmp
R --vanilla --slave -f src/qualification/r/bytecode_contexts.R --args write .tmp/contexts.rds
R --vanilla --slave -f src/qualification/r/bytecode_contexts.R --args run .tmp/contexts.rds
```
