# WROS SDK v2

[English](README.md)

WROS SDK v2 把用户工程编译为在 uwvm2-ros 中运行的 Core Wasm。安装器按固定的 SDK 提交、Linux 用户态 ABI、语言和平台选择所需文件。[语言进度](document/zh/language-coverage.md) · [平台进度](platform/README.zh.md) · [ROS 多内存调用](document/zh/ros-memory.md)

## 从当前 main 安装

在空工程目录准备 Python 3.11 或更高版本、Git 和 curl。两级安装器使用同一个 SDK 提交。`plan` 解析所选宿主的预建依赖，`install` 下载、校验并按 SDK 布局放置文件。缺少发行资产时，这两个命令都会报告缺件，安装目录只在全部文件就绪后发布。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp"
revision=$(git ls-remote --exit-code https://github.com/UlteSoft/uwvm2-ros-sdk-v2.git refs/heads/main | cut -f1)
curl -fsSL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py
python3 -I -B install.py plan --commit "$revision" --platform generic --language c --prefix "$PWD/sdk"
python3 -I -B install.py install --commit "$revision" --platform generic --language c --prefix "$PWD/sdk" > selection.json
```

将已安装的 C 示例复制到自己的工程目录。示例包含公开的 scene 头文件并检查 ABI 版本。Xmake 构建该 Wasm，并分别用解释器和 LLVM AOT 运行。

```sh
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
export XMAKE_TMPDIR="$TMPDIR" XMAKE_GLOBALDIR="$TMPDIR/xmake-global" XMAKE_CONFIGDIR="$TMPDIR/xmake-config"
cp -R "$UWVM_ROS_SDK_ROOT/examples/c" my-guest
cd my-guest
wrc main.c --reactor --export _start -o direct.wasm
xmake build
xmake test -j1
```

采用逐内存 ADM 的版本在五种 Linux ABI 上提供 C、C++、Objective-C、Objective-C++ 和 WAT，四个 C 系驱动默认选择 `wasm64_adm16`，开启 MTE 插桩和标准 Wasm EH，关闭线程。使用 `--no-eh` 可选用关闭异常处理的 sysroot。Objective-C 系列使用 generic 平台。Linux x86-64 上，`--language rust` 安装 `wrrs` 和 16 套 WASIp1 标准库。Rust 默认目标为 `wasm64_adm16-wasip1`，开启 MTE 和 EH，关闭线程。`--language rust --mode bindings --no-mte` 可安装配合外部编译器使用的 Rust 绑定。将完整提交号传给 `install.py list --commit REV` 可查看当前宿主在该版本支持的安装选项。[Rust 手册](document/zh/languages/rust.md)

Lua、mruby、Tcl、PHP、QuickJS、CPython 和 GNU R base 的客体包均提供 wasm32、wasm64 和 wasm64 ADM16 三个归档。默认客体采用 64 位 ADM16 内存，启用 MTE 插桩和 Wasm EH，关闭线程。GNU R 可以打包多文件脚本和数据、接收命令行参数，也可以从标准输入执行脚本。[安装并运行 R 项目](document/zh/languages/r.md) · [用三种 MTE 模式运行 Lua](document/zh/install-xmake.md#客体运行时发行包)

所选 SDK 提交固定 VM、其源码树和各宿主的发行资产。源码构建使用独立命令 `rebuild`。[宿主工具](document/zh/host-tools.md) · [源码重建说明](document/zh/install-xmake.md#从源码重建编译器)

## 二进制发行规则

`bin/` 只收录带有 WROS 源码改动的构建产物。每个产物在 `src/` 记录上游提交、本地改动和重建输入。未修改的工具、库和 bootstrap 组件使用固定版本的官方安装地址，校验摘要后放入安装缓存。当前运行矩阵按 VM 源码提交和宿主 ELF 摘要重新验收。[宿主依赖](document/zh/host-tools.md) · [当前运行验收](document/qualification/runtime-qualification.json)

## 重现早期 Franka 安装

以下固定提交用于复现早期 SDK。当前发布的运行验收以新记录中的 VM 源码提交与实际可执行文件摘要为准。

在新工程目录准备 Python 3.11 以上、Git 和 curl。Linux x86-64 宿主需要 glibc 2.38 以上，以及系统的 libgcc、libatomic 运行库。下例通过公共 C 接口读取 Franka Elbow 消息的五组双元素字段。两项 Xmake 测试分别使用安装所得的解释器和 LLVM AOT 引擎运行实际生成的 Wasm。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp" XMAKE_TMPDIR="$PWD/.tmp"
export XMAKE_GLOBALDIR="$TMPDIR/xmake-global" XMAKE_CONFIGDIR="$TMPDIR/xmake-config"
revision=1259ec5215d7296118c1d4bdd4f1e739839adc2e
curl -fL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --platform franka --language c --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
unset WROS_VM XMAKE_PROGRAM_DIR
cp -R "$UWVM_ROS_SDK_ROOT/examples/franka/c" my-guest
cd my-guest
wrc main.c --reactor --export _start -g -o direct.wasm
xmake build
xmake test -j1
```

验收从空 HOME、空缓存开始，安装后在独立的断网 namespace 运行外部工程。父、子 cgroup 均限定 64 GiB、零 swap。执行记录核对了安装前缀中实际启动的 Xmake 和 uwvm2-ros。[验收记录](document/qualification/franka-1259ec52.json) · [宿主工具源码和构建依赖](document/zh/host-tools.md)

同一个提交也可选择 `--platform abb`，语言分别为 `c`、`cpp`、`rust`。从各自的安装前缀复制 `examples/abb/c/ros1`、`examples/abb/cpp/ros1` 或 `examples/abb/rust/ros1`，运行相同的 Xmake 命令。三种编译器均生成了实际 Wasm，并在两个引擎上通过独立 genpy 生成的 140 个报文用例。Rust 宿主需要 glibc 2.39 以上，以及提供 GLIBCXX_3.4.32 的 libstdc++。[独立 ABI 和工程结果](document/qualification/abb-1259ec52.json)

## 用标准 Go 或 TinyGo 构建 ABB ROS 1 工程

从自己的空目录开始。默认选项使用标准 Go。将下面的 `language=go` 改为 `language=tinygo` 即可用 TinyGo 在另一个目录执行同一套步骤。例程调用 VM 场景 ABI，编解码 RAPID 查询以及含 Header 的 EGM 状态数组。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp" XMAKE_TMPDIR="$PWD/.tmp"
export XMAKE_GLOBALDIR="$TMPDIR/xmake-global" XMAKE_CONFIGDIR="$TMPDIR/xmake-config"
revision=a5863c63842081570e8541fc037b43fcc52506fd
language=go
curl -fL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --language "$language" --platform abb --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
unset WROS_VM XMAKE_PROGRAM_DIR
cp -R "$UWVM_ROS_SDK_ROOT/examples/abb/$language" abb-guest
cd abb-guest
case "$language" in
    go) wrgo . -o direct.wasm ;;
    tinygo) wrtg . -o direct.wasm ;;
esac
xmake build
xmake test -j1
```

安装命令固定到已验证标准 Go 断网重建的版本。TinyGo 在此版本也能运行随包示例。TinyGo 从源码和二进制安装运行 140 个报文向量的结果记录在前一版本。[标准 Go 重建与完整示例](document/qualification/abb-a5863c63.json) · [两种工具链的报文结果](document/qualification/abb-28466433.json)

## Unitree Python 和 Franka Go 工具链

Unitree Python 手册给出了 CPython 3.14.8 的固定提交安装命令。默认和显式二进制选择都已用随包的 Wasm 解释器，在 INT 和 LLVM AOT 中运行外部 Python 程序。Franka Go 手册另有标准 Go、TinyGo 分别实测的冻结版本和独立构建命令。[Unitree Python](document/zh/languages/py.md) · [Franka Go 与 TinyGo](include/u2rosv2/platform/franka/go/README.zh.md) · [各版本验收记录](document/zh/qualification.md)

## 较早的 ABB C++ 候选

准备 Linux x86-64、Python 3.11 以上、Git 和 Xmake。运行 Wasm 时需要将支持 INT 与 LLVM AOT 的 uwvm2-ros 放入 PATH。在自己的工程目录执行以下命令。

以下命令只下载根安装器，选择 ABB 的 C++ 候选版本，然后在独立工程中编译 ROS 1 服务与系统状态示例。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
export TMP="$TMPDIR" TEMP="$TMPDIR" XMAKE_TMPDIR="$TMPDIR"
revision=947c3067ff00cd48f3a58de9abbecec4710df69a
curl -fL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --language cpp --platform abb --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export WROS_VM="$(command -v uwvm2-ros)"
cp -R "$UWVM_ROS_SDK_ROOT/examples/abb/cpp/ros1" my-guest
cd my-guest
"$UWVM_ROS_SDK_ROOT/bin/wrcc" main.cpp --reactor --export _start -g -o direct.wasm
xmake build
xmake test -j1
```

选择 `--language c` 安装 C 头文件和 wrc，选择 `--language wat` 安装汇编器。该历史版本曾为两种指针宽度提供单线程 WasmMTE 库。当前发行档位见 [C 系发行说明](document/zh/cfamily-release.md)。

通用绑定位于 `include/u2rosv2/universal/<language>`。36 个专用平台的公共绑定在 `include/u2rosv2/platform/<platform>` 下，均有 C、C++、Rust、AssemblyScript、JavaScript、TypeScript 和 WAT 接口。ABB、Franka 和 Unitree 另有标准 Go 与 TinyGo 共用的 Go 模块。各平台实现的消息和字段见各自手册。选择 `generic` 可单独安装通用 ABI。C++ 的目录名为 `c++`，安装器语言 ID 为 `cpp`。[公共绑定](include/u2rosv2/) · [平台手册](platform/README.zh.md)

## 安装标准 Go 或 TinyGo

使用 ABB ROS 1 时，在含 ABB Go 模块的版本选择 `--platform abb` 和 `--language go` 或 `--language tinygo`。英文指南给出独立 guest 工程的完整构建命令，示例交换 RAPID 服务请求并读取 EGM 通道状态。[ABB Go 安装与分域接口](include/u2rosv2/platform/abb/go/README.md)

使用 Unitree 时，在新工程目录运行公开提交 `b92c100dcb2586846797eb40ddb357764b1cd26e`。标准 Go 和 TinyGo 的手册分别提供了完整的根安装器、直接编译和 Xmake 命令。两个安装选项自带 Xmake 和 VM。 [wrgo](document/zh/languages/go.md) · [wrtg](document/zh/languages/tinygo.md) · [Unitree](document/qualification/unitree-b92c100d.json)

Python 选择提供 `wrpy.py`、CPython 3.14.8 的共享 Wasm 命令及目标静态库。Unitree 另外提供 43 个 ROS 消息类及其 plain XCDR1 编解码。安装后的解释器在两种引擎均运行了外部脚本和打包后的 Unitree 工程，默认 MTE 下按来宾路径执行脚本失败。[Python 与 Unitree 工程](document/zh/languages/py.md)

## 审阅中的编译器

标准 Go 1.24.2 的 `wrgo` 与 TinyGo 0.38.0 的 `wrtg` 共享通用 Go 包和所选的 ABB、Franka 或 Unitree 消息包。两套工具链分别提供构建命令和 guest 运行用例。在当前 32 位 Wasm 线性内存目标上，两者的 Go 指针宽度分别为 64 位和 32 位。项目按语言统计时 Go 计一次。WAT 通过独立汇编器 `wrwat` 验收。C 互操作桥按使用它的语言项目验证。[标准 Go](document/zh/languages/go.md) · [TinyGo](document/zh/languages/tinygo.md) · [旧版选择项核对](document/zh/language-coverage.md)

基于 Rust 1.98.0 的原生 `wrrs` 源码可在审阅树中查看。可下载发行包和支持的目标组合按冻结提交登记。[Rust 上游与本地修改](src/compilers/rust/README.zh.md) · [各版本实际验收结果](document/zh/qualification.md)

## 源码和证据

- [安装与 Xmake 手册](document/zh/install-xmake.md)
- [37 个平台选择及只读接口](platform/README.zh.md)
- [编译器源码和构建入口](src/compilers/)
- [可链接 Wasm 库](lib/)
- [C 公共头](include/u2rosv2/universal/c/uwrosv2/scene.h)、[C++ 入口](include/u2rosv2/universal/c++/uwrosv2/scene.hpp)、[Rust crate](include/u2rosv2/universal/rust/uwrosv2/Cargo.toml)
- [VM 契约](src/abi/contract.json)及[三语导入与授权验收记录](document/qualification/bindings.json)
- [300 个 ROS 移植样本及源码摘要](src/qualification/corpus/selection.json)
- [按提交区分的验收结果](document/zh/qualification.md)
- [普通 wasm32、普通 wasm64 和两种 ADM16 的 C 系执行验收矩阵](src/qualification/cfamily/execution_performance/README.zh.md)
- [语言选择与移植进度](document/zh/language-coverage.md)

### 机器人具名服务和厂商协议

`include/u2rosv2/platform/shared/service_bindings.py` 从固定版本目录生成具名调用。默认的 `CombinedCatalog()` 保留已有的 1,708 个选择器。Leju 的两个缺失类型仅在 `CombinedCatalog(allow_leju_compat=True)` 中启用对应兼容布局。它们使用额外的选择器，严格模式继续报告缺失依赖。设置与否不会改变已有编号。

应用应为每个调用方建立独立的 `PreparedCalls.for_caller()` 实例，使用该实例准备请求并绑定其调度回调。复用的部分仅为目录和编号索引。请求槽在传输前消费，超时或发送失败后需要重新准备。选择器表示消息类型，调用方授权仍由站点控制。

厂商二进制入口接受已编码的 `payload` 字节。需要具名字段时，向 `CombinedCatalog(codecs=...)` 提供以 `(platform, name)` 为键、以 `(encode_request, decode_response)` 为值的映射。编码函数接收字段字典并返回字节，解码函数接收响应字节。此前依赖隐式 JSON 的调用方需要显式注册与对端协议匹配的编码器。具名入口本身只完成本地调度，不自动生成厂商的传输协议。

36 个扩展的安装清单包含生成器和两个固定版本目录。以 C++ 的 ABB 包为例，在已安装包的根目录执行以下命令。生成文件需要放在提供 `wros_dispatch(selector, slot)` 的客户端编译单元中。`service.inc.json` 给出符号和方法的对应关系。

```sh
python3 -B include/u2rosv2/platform/shared/service_bindings.py --platform abb --language cpp --out service.inc
```
