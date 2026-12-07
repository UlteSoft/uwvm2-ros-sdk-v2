# 用于 WASI 的 Mono

[English](README.md)

本目录的原生源码取自 .NET Runtime v10.0.15，完整 Git 提交为 `a3788b71495457354b64ca8040b6ded5ff6ca4f9`。包括 Mono AOT 编译器与运行时源码、SGen 垃圾收集器、Mono 专用 CoreLib 源码、WASI 平台代码和共用原生头文件。索引逐文件记录所选上游 Git blob。[上游发行版](https://github.com/dotnet/runtime/tree/a3788b71495457354b64ca8040b6ded5ff6ca4f9) · [源码及许可证](upstream.json) · [文件索引](upstream.git-blobs)

在 WASI 上，SGen 使用 wasi-libc 排序，限制收集器持有堆锁期间的临时存储。Mono 也按固定的软件分配粒度，在编译时确定 Wasm 卡表所需的临时空间。

Preview 1 标量和数组用例使用固定版本的 Mono LLVM AOT 入口。数组由 SGen 分配。场景用例通过 C SDK 调用 `uwvm_ros_v2.abi`，导入签名为 `() -> i32`。[验收源码](../../qualification/dotnet/preview1)

构建器用 .NET SDK 前端、ILLink 和 Mono LLVM AOT 将 C#、F#、Visual Basic 程序链接成 WASIp1 命令。运行时把客体参数交给托管入口。wasm32 和 wasm64 构建都使用单线程 EH 版 C sysroot。五宿主安装包和托管异常对原生 Wasm EH 的支持仍在验收。

安装器从 Debian 下载宿主编译器所需的 ICU 72.1，按 SHA-256 校验下载包和解压的每个共享库。离线构建时，Roslyn、F# 和 ILLink 从安装目录加载这些库。64 位 Wasm 客体采用其 Mono 运行库构建记录中声明的全球化模式。

构建需使用 x86-64 或 AArch64 的 .NET SDK 10.0.404、10.0.15 官方 Mono WASI 和交叉 AOT 包，以及 ILLink 10.0.15。Mono 生成 LLVM 位码，由 WROS 后端优化。在项目目录中使用已安装的 WROS C sysroot 构建。

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_wasip1.py" \
  --c-sdk "$C_SDK" --dotnet-sdk "$DOTNET_SDK" \
  --illink "$ILLINK_DLL" --target wasm32 \
  -o app.wasm Program.cs
```

默认客体为 wasm64_adm16，开启 MTE 和 EH，使用单线程。构建时需要下文中相匹配的原生静态库、AOT 交叉编译器和 64 位 CoreLib。使用 `--no-mte` 可链接无插桩的 ADM16 档。

F# 源码使用 `--language fsharp`，Visual Basic 源码使用 `--language visual-basic`。前端默认为 C#。用 `--reference` 加入托管库和它的依赖，可重复指定。各语言验收程序使用固定版本 Mono 包中的 `System.Text.Json`。[验收源码](../../qualification/dotnet/preview1)

## Mono 原生库

源码构建脚本按所选指针宽度编译 SGen、解释器、icall 库和 C++ Wasm 异常桥。它依据来源清单校验上游源码包及每个本地修改文件。请使用已安装的 WROS C++ SDK，并将 CMake 和 Ninja 放入 PATH。

```sh
mkdir -p .tmp
curl --fail --location --output .tmp/dotnet-runtime.tar.gz \
  https://codeload.github.com/dotnet/runtime/tar.gz/a3788b71495457354b64ca8040b6ded5ff6ca4f9
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_native_runtime.py" \
  --cxx-sdk "$CXX_SDK" --source-archive .tmp/dotnet-runtime.tar.gz \
  --target wasm64 --jobs 4 --output .tmp/mono-wasm64
```

原生构建输出十五个静态库，包含 WASIp1 平台层和压缩库。wasm64 命令还需要按对应布局构建的 AOT 交叉编译器，以及使用 64 位指针构建的 WASIp1 托管库。构建器直接检查 CoreLib IL 中的指针宽度。ADM16 构建使用 `--target wasm64_adm16` 及对应的静态库。可在两次构建中都加 `--mte` 试用插桩配置。Mono 将无法证明静态入口帧所有权的局部分配交给已插桩的解释器执行。

## Mono AOT 交叉编译器

使用 `upstream.json` 中固定版本的 Linux x86_64 Mono LLVM 开发包。CMake 和布局测量分别使用宿主 Clang 19 和 libclang 19。构建器从源码编译交叉编译器，并在可执行文件旁记录实测的 wasm64 布局。

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_cross_compiler.py" \
  --source-archive .tmp/dotnet-runtime.tar.gz --cxx-sdk "$CXX_SDK" \
  --llvm-sdk "$MONO_LLVM_SDK" --cc "$CLANG19" --cxx "$CLANGXX19" \
  --libclang "$LIBCLANG19" --libclang-headers "$CLANG19_HEADERS" \
  --jobs 4 --output .tmp/mono-cross
```

`--extracted-llvm` 可复用已解开的开发包，脚本会按固定版本的原始包逐文件校验。命令构建时，`MONO_LLVM_LIB` 指向宿主开发包中提供 `libc++.so.1` 和 `libc++abi.so.1` 的 `tools/linux-x64/lib` 目录。

为验收构建编译器时可传入 `--keep-debug-symbols`。构建器保存 `mono-aot-cross.dbg`，并在 `compiler.json` 中记录符号文件和编译器的 SHA-256。将宿主机器地址定位到 Mono 源码时，请使用同一次构建的符号文件。

## wasm64 托管 CoreLib

使用同一份固定提交源码包，以及 `upstream.json` 中记录的 NuGet 包。按记录的相对路径将包装入 `NUGET_ARCHIVES`。构建器在项目临时目录还原依赖，在 MSBuild 进程内运行固定版本的 ILLink 任务，并检查输出中的 `System.IntPtr.Size` 返回 8。`WASI_LIBRARIES` 指向固定 Mono WASI 运行时包中的 `lib/net10.0` 目录。

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_managed_corelib.py" \
  --source-archive .tmp/dotnet-runtime.tar.gz --nuget-cache "$NUGET_ARCHIVES" \
  --dotnet-sdk "$DOTNET_SDK" --illink "$ILLINK_TASKS_DLL" \
  --wasi-libraries "$WASI_LIBRARIES" --output .tmp/mono-wasm64-managed
```

使用这三项产物构建 wasm64 命令。

```sh
python3 -IB "$WROS_SOURCE/src/runtimes/dotnet/build_wasip1.py" \
  --target wasm64 --native-runtime .tmp/mono-wasm64 \
  --managed-runtime .tmp/mono-wasm64-managed \
  --mono-aot-compiler .tmp/mono-cross/mono-aot-cross --mono-aot-libraries "$MONO_LLVM_LIB" \
  --c-sdk "$C_SDK" --dotnet-sdk "$DOTNET_SDK" \
  --illink "$ILLINK_DLL" -o app.wasm Program.cs
```

## 重建二进制发行包

源码仓中的下载脚本可取得固定提交的运行时源码压缩包、Mono LLVM SDK、五个官方程序构建输入，以及重建 CoreLib 的 42 个 NuGet 包。脚本在提供文件前校验 SHA-256，可复用已有安装缓存。

```sh
python3 -IB src/runtimes/dotnet/fetch_sources.py --output .tmp/dotnet-inputs \
  --cache "$PWD/wros/.cache/sha256"
```

执行前文的源码构建命令时，`--source-archive` 使用 `.tmp/dotnet-inputs/runtime.tar.gz`，`--llvm-sdk` 使用 `.tmp/dotnet-inputs/mono-llvm-sdk.nupkg`，`--nuget-cache` 使用 `.tmp/dotnet-inputs/nuget`。分别以 `--target wasm64 --no-mte`、`--target wasm64_adm16 --no-mte` 和 `--target wasm64_adm16 --mte` 构建三份原生库。已安装的 `share/toolchains/dotnet` 目录下含 `sdk` 和 `illink/tools/net`。

```sh
python3 -IB src/runtimes/dotnet/package_release.py \
  --plain64 .tmp/mono-wasm64 --adm16 .tmp/mono-adm16 --mte .tmp/mono-adm16-mte \
  --cross .tmp/mono-cross --managed .tmp/mono-wasm64-managed \
  --cross-pack .tmp/dotnet-inputs/official/Microsoft.NETCore.App.Runtime.AOT.linux-x64.Cross.wasi-wasm.nupkg \
  --output .tmp/dotnet-packages
```

打包工具先核对源码修改和构建收据，再写出宿主 ELF 包和两份客体归档。JSON 清单包含压缩包及客户机各成员的 SHA-256 与大小。在 `bin/packages/` 中，`wasm64-wasip1/wrdotnet` 提供三个 64 位配置共用的 CoreLib、普通 wasm64 的 15 个静态库和构建记录。`wasm64_adm16-wasip1/wrdotnet` 分别提供开启和关闭 MTE 插桩时的 15 个 ADM16 静态库及其构建记录。安装器为 64 位 .NET 工具链核验这两份归档。程序安装器从锁定版本的微软发行物取得原版 32 位 Mono、托管程序集、SDK 前端、WebAssembly 构建任务和链接器，整个安装过程只校验和解包。

## 构建 AArch64 宿主安装包

AArch64 安装器选择微软的 Linux Arm64 .NET SDK 和 WASI 交叉编译包，再安装 WROS 的 wasm64 Mono 编译器。三个语言前端与 x86-64 使用相同的客体库。宿主发行包与生产工具的摘要见 [official-aarch64.json](official-aarch64.json)。

在 Linux x86-64 交叉构建该 ELF 时，将 Arm64 的 Mono LLVM 开发包传给 `build_cross_compiler.py`，使用 `--host linux-aarch64`、`--host-toolchain` 指定的 AArch64 Linux CMake 工具链和 `--llvm-binutils` 指定的 LLVM 二进制工具与 LLD 目录。布局探测使用构建主机的 libclang 测量 wasm64 客体。打包时将 `--host linux-aarch64` 和相应的微软 NuGet 交叉编译包传给 `package_release.py`。

## 为 ARM 硬浮点宿主构建

微软发布了 Linux ARM 硬浮点 .NET SDK 和 Mono LLVM 工具包。10.0.15 的 WASI AOT 包提供 Linux x64 和 Arm64 版本。ARM 硬浮点宿主需要从固定的 Mono 源码构建两种客体位宽的编译器。SDK 安装器解包两份预编译的 ELF32 EABI 硬浮点程序。32 位客体使用微软的 wasm32 运行库。64 位客体使用重新构建的 CoreLib 和对应 wasm64 或 wasm64_adm16 的原生库。[宿主发行物、摘要及许可证](official-armhf.json)

使用 `build_cross_compiler.py --host linux-armhf` 和固定的 ARM Mono LLVM 开发包，分别指定 `--target wasm32` 和 `--target wasm64`。生产脚本会核对两种客体的指针和对象大小。将两份产物分别通过 `--cross-wasm32` 和 `--cross` 传给 `package_release.py --host linux-armhf`，通过 `--wasm32-sysroot` 传入普通 wasm32 EH 档 C 库的 `sysroots.json`，通过 `--cross-pack` 传入微软 ARM Mono LLVM **Tools** NuGet。安装器从这份较小的工具包提取两个宿主 C++ 运行库及许可证，并校验两个库与构建编译器时所用的版本一致。

在 Linux 交叉构建机上，将 `ROOTFS_DIR` 设为 Debian armhf 开发 sysroot，传入 `--host-toolchain src/runtimes/dotnet/armhf-toolchain.cmake`，并用 `--llvm-binutils` 指定构建机的 LLVM 工具和 LLD。该 CMake 文件为 C、C++ 和汇编设置硬浮点目标三元组。

执行 `python3 -IB src/runtimes/dotnet/prepare_armhf_sysroot.py --cache .tmp/cache --output .tmp/armhf-sysroot`，可从固定的 Debian 12 软件包组装头文件和库。设置 `ROOTFS_DIR="$PWD/.tmp/armhf-sysroot"` 后构建。生产和打包脚本均检查 ELF 中导入的符号版本，拒绝依赖高于 glibc 2.36 的编译器。[Debian 软件包及 SHA-256 摘要](armhf-sysroot.json)
