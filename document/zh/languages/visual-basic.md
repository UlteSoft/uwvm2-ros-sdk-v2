# Visual Basic

[English](../../en/languages/visual-basic.md)

Visual Basic 工具链通过 .NET SDK 10.0.404、ILLink 与 Mono 10.0.15 生成 Core WebAssembly WASIp1 命令。安装器支持 Linux x86-64 和 AArch64 主机上的 generic 平台，同时安装同版本 C 工具链供最终链接使用。Roslyn 使用固定版本引用包中的 Microsoft.VisualBasic.Core。在模块或类内声明程序入口。

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language visual-basic --platform generic
```

将 `UWVM_ROS_SDK_ROOT` 设为安装器输出的 Visual Basic 工具链目录，把其中的 `examples/visual-basic` 复制到可写的项目目录，在该目录中执行以下命令。示例输出 `Visual Basic sample total: 15`。Xmake 会用解释器和 LLVM 两种引擎运行生成的程序。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrvb.py" -o samples.wasm -- Program.vb
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

在 `--` 后列出源文件。项目需要其他托管程序集时，逐个传入 `--reference path/to/Assembly.dll`，或在 Xmake 中声明 `add_wros_references("path/to/Assembly.dll")`。已安装的 SDK 提供引用程序集、Mono 运行时及程序构建所需的工具，用户项目可以离线编译。

默认的 `wasm64_adm16` 命令使用 Core 3.0、标准 Wasm EH、非共享内存和 MTE。使用 `--target wasm64_adm16 --no-mte` 选择无 MTE 的 ADM16。`--target wasm64` 选择普通 64 位指针。`--target wasm32` 选择微软的原版 32 位运行时。64 位配置使用 UWVM 的 WASIp1 memory64 扩展。本地运行测试时使用 `dotnet-runtime` 查询。[运行时源码与重建命令](../../../src/runtimes/dotnet/README.zh.md)
