# 语言支持

在目标宿主运行 `python3 install.py list --commit "$SDK_COMMIT"` 可以查看该版本的语言选择项。用同一个安装器执行 `plan --commit "$SDK_COMMIT" --language ID --platform generic` 可以核对要下载的包。不同提交的目录和宿主支持可能不同。[安装和 Xmake 用法](install-xmake.md)

GNU R 4.5.1 base 有八种 EH 客体，分布在 wasm32、wasm64 和 wasm64 ADM16 三个归档中。CLI 和 Xmake 示例向同一个 RDS 文件先后写入两个值，再读回较短的值。用提交 `32feb498270b320f4ee2af98a59bff64d97b827f` 和 `--language r` 可以复现。[GNU R 项目指南](languages/r.md)

## Linux 宿主验收

AssemblyScript 提交 `918fd820731894a9fd69cb5dd914264a7a878830` 的二进制安装已在 x86_64、i686、AArch64、ARM 软浮点和 ARM 硬浮点通过。五个宿主均断网使用 CLI 和 Xmake 构建了同样的两个应用。应用和补充 ADM 配置共生成十份 Wasm，按名称逐一比较，五个宿主上的摘要完全相同。276 项检查含 20 项预期的编译拒绝，覆盖线程、源码级异常处理、ADM 源码映射，以及关闭 memory64 后请求 64 位引用。[AssemblyScript 安装器](https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/918fd820731894a9fd69cb5dd914264a7a878830/install.py)

Ada 提交 `9337dd1d53bbfb173ccfb071efa9d9a7853dcf62` 的 x86_64 二进制安装在 16 个支持的配置中各编译了两个外部程序。96 次 WROS 执行和普通 Wasm 的 16 次 Wasmtime 对照均通过。Xmake 包裹示例在 INT 和 AOT 中均输出 `parcels=47`。其余四个宿主的 Ada 编译器包仍待验收。[Ada 安装器](https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/9337dd1d53bbfb173ccfb071efa9d9a7853dcf62/install.py)

Common Lisp 的五个宿主都从提交 `2d2299a89f32f7575a0dd658d1b288c6527ffad9` 完成安装。由两个源文件组成的运费项目在 x86_64、i686 和两种 32 位 ARM 宿主上各通过十项 CLI、Xmake 和 INT 检查。39 位 Linux 用户地址空间的 AArch64 宿主通过九项，公开 VM 为普通 wasm64 预留 16 TiB 时失败。[Common Lisp 安装器](https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/2d2299a89f32f7575a0dd658d1b288c6527ffad9/install.py)

在这五份安装中换用本地候选 VM `e88d2ce5f7d3e66765b1fc650ee3e97e7acc4b1b` 后，同一运费项目通过全部 50 项检查。AArch64 内核在默认配置下接受了 256 GiB 的预留。普通 wasm64 运费程序在两个 x86 宿主上也都通过了 AOT。带插桩的 ADM16 程序在 i686 的三种运行时标签模式下均耗尽进程地址空间，采样得到的虚拟内存峰值为 4027 至 4055 MiB。x86_64 的默认开检查 AOT 达到了 600 秒时限。

在提交 `fe9fa48298129466d809fa2b74ac95106ffa3872` 上，五个 Linux 宿主分别运行了 26 个托管、原生及解释语言选择的安装计划。x86_64 和 AArch64 各能解析 22 项，i686、ARM 软浮点及 ARM 硬浮点各能解析 17 项。可选的 95 个宿主与语言组合在已测版本中均有实际安装回执，其余 35 次请求对应未提供的选项。这组数字统计安装器。各编译器、项目和 VM 引擎另有执行结果。[固定提交的安装器](https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/fe9fa48298129466d809fa2b74ac95106ffa3872/install.py)

- 该提交的五个宿主均缺 AssemblyScript、Ada、Common Lisp 和 Haskell。三个 32 位宿主还缺 C#、F#、Visual Basic、MoonBit 和 Swift。
- Perl 提交 `1c8317d38f5eb32bf83105429119f2ff56ee74c1` 提供 11 份解释器映像。五个宿主分别安装 SDK，用包含上游 `mro.pm`、`Text::Wrap`、C3 方法解析和异常恢复的外部项目验收。三个单线程、无插桩、无 EH 档分别通过了命令行和 Xmake 的 INT 测试，同一档在五个宿主生成的 Wasm 字节相同。[Perl 安装器](https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/1c8317d38f5eb32bf83105429119f2ff56ee74c1/install.py)
- AArch64 Kotlin 提交 `fa33209642e6528ce1659e95c58c4d596493b6a1` 从 CLI 和 Xmake 分别编译 kotlinx.serialization 项目。六次 INT 均返回原生结果 1999000。六次 AOT 均达到默认 600 秒时限。两个产物的核心区段逐字节相同，调试路径不同。[Kotlin 指南](languages/kotlin.md)
- x86_64 上的 Tcllib 2.0 `inifile` 项目在六次 INT/AOT 运行中，标准输出和退出状态都匹配原生 Tcl。每次 VM 还为标准描述符查询发出八条权限警告。使用相同内置库和输出操作、没有打开 INI 的对照程序也产生相同警告。[Tcl 指南](languages/tcl.md)

i686 Perl 在完整系统客体中使用 i386 的 Python 和 VM。精简 Linux 系统需要 `libatomic.so.1` 才能启动发行版 VM。补齐发行版的这个库后，CLI 和 Xmake 的六次 INT 运行均与原生 Perl 一致。[Perl 指南](languages/perl.md)

AArch64 用提交 `74ce1eb1827fd39f619d40b125326c9479210262` 的 CLI 和 Xmake 分别编译 NuGet.Versioning 7.0.3 项目。F# 和 Visual Basic 各自的两份 Wasm 逐字节相同。两个程序在 INT 三种标签模式和 `xmake run` 下均与原生 .NET 输出一致。F# 提交 `00771e5f18982801eebcce09956b2093c03d8a0d` 还通过了两路构建共用一个初始空 HOME 的首次 MSBuild Generate 验证。[F# 指南](languages/fsharp.md) · [Visual Basic 指南](languages/visual-basic.md)

提交 `1c8317d38f5eb32bf83105429119f2ff56ee74c1` 的 `bin/packages/wasm64_adm16-wasip1` 有 16 个归档。解包所得的 57 份解释器映像都声明了 ADM16 主内存。逐条解码在全部 28 份插桩映像中找到标签指令，另外 29 份无插桩映像对应的指令数为零。八种解释器中的 QuickJS 也运行 TypeScript 的输出。Mono 为 C#、F# 和 Visual Basic 提供链接库。13 种需要现场编译的语言各有一份 ADM16/MTE 应用，按完整 Wasm 摘要匹配到了执行回执。GNU R 缺四种无 EH 的 ADM16 档，Perl 缺三种。[解释器核验工具](../../src/qualification/interpreters/profiles.py)

## 核对已安装的解释器映像

在可写的项目目录运行下列命令，将 WROS 版 Binaryen 的可执行文件和包含 `selection.json` 的语言安装目录作为参数传入。可以同时核对多个安装目录。

```sh
python3 -IB "$WROS_SRC/src/qualification/interpreters/profiles.py" \
    --wasm-opt "$WROS_BINARYEN/wasm-opt" "$LUA_SDK" "$PYTHON_SDK"
```

校验程序逐份比对安装摘要，验证 Core Wasm 入口、内存声明和 Preview1 导入，并解码函数里的指令。校验程序对原文件核验摘要。解码时保留可执行段的全部字节，移除可能让 Binaryen 重新开启特性的 `target_features` 自定义段，再按档位验证线程与异常。报告列出异常 Tag 的数量和各异常指令的数量，no-EH 档要求二者均为零。MTE 档必须有实际的标签操作。QuickJS、CPython、Lua、PHP、mruby 和 Tcl 各提供 16 档，GNU R 提供 8 个 EH 档。提交 `fe9fa4829812` 的 Perl 安装包提供 8 个 EH 档和 3 个单线程无 EH 档。报告列出每个安装目录的 SDK 提交。应用在 INT、AOT 和 Wasmtime 上的结果见各自的执行回执。

加入 `--require-full` 可要求安装包提供全部 16 档。以 Common Lisp 提交 `2d2299a89f32f7575a0dd658d1b288c6527ffad9` 为例，随包提供的 4 份解释器映像全部通过核验。加上 `--require-full` 后，命令退出码为 1，`missing_from_full_matrix` 列出缺少的 12 档。Lua 提交 `de92ea601b566848c33054d838689772654f21eb` 提供全部 16 档，命令退出码为 0。

核验 TypeScript 时传入 TypeScript 自己的安装目录。工具沿用 `wrts` 查找相邻 JavaScript 安装目录的路径，核对提交、宿主和平台后解码其中的 QuickJS 映像。JSON 报告列出两份安装清单各自的摘要。

## 历史语言清单

v1 提交 `466ec1647ae8577bc2c16bd4f8df8162636817f4` 有 29 个选择 ID，其中包含一个 C 互操作桥。下面的源码位置除标为 v1 的条目外，均指旧 v2 基线 `476799fc80b1ebeea82721a82d658dee75fce9a6`。每项分别记录新 SDK 实际进度，完整发布资格另行验收。[按冻结提交保存的验收证据](qualification.md)

[ABB 安装与运行实测记录](../qualification/abb-36c098e8.json)

- **AssemblyScript** (`as`). 163 项原始导入核对通过，38 个分域入口已编译。ABB 的安装和位置示例在另行提供 Node.js 22.22.3 后通过 INT/AOT，该项宿主依赖在早期公开候选 `36c098e8` 中需要另行提供。候选 `947c3067` 已随包提供固定版本的 Node 可执行文件。
- **C** (`c`). wrc 已真实链接 wasm32 和 wasm64，均运行过 INT/AOT。其他配置待验。 `language/c`
- **C FFI bridge** (`c_ffi_bridge`). v1 的 Swift、Haskell、Nim、D 和 Odin 绑定通过 C ABI 调用原始 Wasm 导入。v2 的 QuickJS 使用自己的 C 适配层。ABB 的进程记录确认构建 JavaScript 客体时启动了随包的私有 C 编译器。桥按使用方作为依赖验证，每种使用语言单独编译、运行，语言数量单独统计。旧桥位于 `v1: src/platform/ros/c_ffi_bridge/shim.c`。[QuickJS 适配层](../../src/compilers/js/entry.c) · [ABB 实测](../qualification/abb-28466433.json)
- **C++** (`cpp`). wrcc 已实际编译 C++98 至 C++26；标准、所有权和两种 ABI 各自有运行记录。 `language/cpp`
- **C#** (`csharp`). x86_64 上的公开安装 `1717dca15a156055df2baf74fd6b149a7c2294d4` 编译了使用 System.Text.Json 的订单项目。INT 和 AOT 在三种 MTE 模式下均返回正确的订单汇总。单独运行默认 Xmake AOT 达到 600 秒时限。 [项目指南](languages/csharp.md)
- **D**（`d`）。x86_64 和 i686 从提交 `342d108c5b1d424d75bea6e0ce234b1626fa97c9` 匿名安装后，都在本机编译了 D-YAML。两个宿主的 INT 和 AOT 都在三种 MTE 模式下返回 15984。带 druntime 的发行库有八个单线程配置。另一次使用重建 druntime 的 x86_64 AOT 配对测量中，开标签检查时的客体用时约为关闭运行时 MTE 的 13.85 倍。[编译器、运行时和 D-YAML 示例](../../src/compilers/d/README.zh.md)
- **Fortran** (`fortran`). 五种 Linux 宿主均有 Flang 二进制安装回执，覆盖多个提交。MINPACK 项目已在 INT 和 AOT 上运行。部分 ARM AOT 用例失败或只在延长时限后完成。 [项目指南](../../src/compilers/fortran/README.zh.md)
- **F#** (`fsharp`). x86_64 安装 `7b4c67af796896b3485ec6327b94adc469be64fe` 后，CLI 和 Xmake 分别编译了订单程序。两份 34,886,275 字节的 Wasm 逐字节相同。INT 的三种 MTE 模式均返回预期的订单汇总。 [项目指南](languages/fsharp.md)
- **Go** (`go`). Unitree 的默认、显式二进制和源码安装均用 `wrgo` 构建了独立 Go 工程，INT/AOT 均通过。标准 Go 的四个宿主工具逐字节一致。 [Unitree](../qualification/unitree-b92c100d.json)
- **Haskell** (`haskell`). 已用普通 wasm32 ABI 运行 GHC containers 工程。默认 ADM16/MTE 的 GHC 公开工具链仍待提供。
- **Java** (`java`). x86_64、i686、AArch64、ARM 软浮点和 ARM 硬浮点均用 `fa33209642e6528ce1659e95c58c4d596493b6a1` 的 OpenJDK 21、修改过的 TeaVM 和 Xmake 编译了 minimal-json。默认 ADM16/EH/MTE 客体在五宿主、两引擎和三种 MTE 运行模式的全部 30 项中返回参考结果。 [项目指南](languages/java.md)
- **JavaScript** (`js`). 从 GitHub 安装的 QuickJS 前端已在断网工程编译 ABB 位置示例，并通过 INT/AOT。产物仅导入 Preview 1 时钟。
- **Kotlin** (`kotlin`). ARM 硬浮点使用 `fa33209642e6` 的公开工具链，CLI 和 Xmake 分别编译了使用 kotlinx.serialization 的工程。两次 INT 均返回 1999000，两次冷 AOT 均达到 600 秒时限。 [项目指南](languages/kotlin.md)
- **Lua** (`lua`). 五种 Linux 宿主均有公开二进制安装回执。x86_64 的 Lua 5.4.9 在 INT 与 AOT 的三种 MTE 模式下运行 inspect.lua 3.1.3，六次输出均与原生 Lua 一致。 [项目指南](languages/lua.md)
- **MoonBit** (`moonbit`). x86_64 与 AArch64 均有公开安装回执。Core JSON 工程已编译 16 档，生成的客体在五种宿主上运行。 [项目指南](../../src/compilers/moonbit/README.zh.md)
- **Nim** (`nim`). x86_64 公开安装 `4a48d7a2a2fd79d70bba7e6267b99c7b511340c8` 编出了全部 16 档。Zippy、Checksums 和 std/json 在 24 次 INT、24 次 AOT 及普通 ABI 的 8 次 Wasmtime 运行中均返回预期结果。Xmake 示例的两引擎三种 MTE 模式也通过。 [项目指南](../../src/compilers/nim/README.zh.md)
- **Objective-C** (`objectc`). 已有 LLVM 23.1.5 的 GNUstep 驱动与 nil 消息返回值处理代码，以及合入 Wasm 移植的 libobjc2 v2.3 和 robin-map v1.4.0。实际安装和编译运行 Objective-C 用户工程待验收。[Objective-C 源码](../../src/compilers/objc/README.zh.md)
- **Odin**（`odin`）。五种 Linux 宿主均已安装原生工具链。x86_64、i686 在 `4669f02af4ac8d941608f80b7da04ff1c61fd7ae`，AArch64 在 `3ff5d9f634ebce687e3a387abac0306dbf990b81`，分别用 CLI 和 Xmake 编译了 xxHash。三个宿主的 INT、AOT 均在三种 MTE 模式下返回参考值。ARM 软浮点和硬浮点的 `4669f02a` 前端在生成 LLVM IR 之前退出。带运行时的 Odin 线程接口仍待适配。[安装和构建](languages/odin.md)
- **Pascal** (`pascal`). 三种 ARM 宿主分别用 Xmake 在本机编译了 Pascal 随包示例的全部 16 档，INT 与 AOT 都返回预期结果，共 96 项。 [项目指南](../../src/compilers/pascal/README.zh.md)
- **Perl**（`perl`）。五种 Linux 宿主均从 `fe9fa48298129466d809fa2b74ac95106ffa3872` 安装了 Perl 5.42.0 的 11 个模板。在 `43d6bfe2bd5c` 上，五种宿主使用 CLI 和 Xmake 运行了两个 ithreads 项目，140 次 INT 运行的共享汇总值和返回值均匹配原生 Perl。采用新限额的 x86-64 AOT 在 checked 模式运行共享锁项目时达到 600 秒时限。[安装与构建](languages/perl.md)
- **PHP** (`php`). 五宿主均安装了带 Zend PHP 的二进制 SDK。x86_64 上的发行解释器通过 INT 检查，所测负载的冷 AOT 超过 600 秒时限。 [项目指南](languages/php.md)
- **Python** (`py`). i686 与三种 ARM 宿主均用 `850e36db2ed38bd48c832f9298ab5bbb8983925e` 的 CLI 和 Xmake 分别编译了电表结算程序，八份 Wasm 的 SHA-256 相同。i686 的三种 INT 模式及 AOT 的 no、unchecked 输出均与原生 Python 相同。checked AOT 在 LLVM 分配缓冲区时退出。 [项目指南](languages/py.md)
- **R**（`r`）。五个 Linux 宿主各通过外部 GNU R base 项目的 27 项 INT 检查。x86_64 和 i686 的 CLI 与 Xmake 都通过 AOT 三档。AArch64、ARM 软浮点和 ARM 硬浮点在系统 QEMU 中进行的相应 18 项 AOT 执行均达到 600 秒时限。[安装并运行项目](languages/r.md)
- **Rust** (`rs`). ABB 公开候选 ba811556362cf721bda0a27b8469e6da73d436aa 已默认安装原生 wrrs。其 wasm32、wasm64 guest 各匹配全部 163 个导入，并已在 INT 和 LLVM AOT 运行。较早的 947c3067 使用独立安装的 rustc 验证了 140 个 ROS 1 报文向量。[公开候选的原生发行包](https://github.com/UlteSoft/uwvm2-ros-sdk-v2/tree/ba811556362cf721bda0a27b8469e6da73d436aa/bin/packages/linux-x86_64)
- **Ruby** (`ruby`). 三种 ARM 宿主用 `1717dca15a15` 的公开 mruby SDK，分别通过 CLI 和 Xmake 构建了 PQueue 账单项目。18 次 INT 均与原生 CRuby 输出一致，并发批次的 18 次冷 AOT 均达到 600 秒时限。 [项目指南](languages/ruby.md)
- **Swift** (`swift`). x86_64 和 AArch64 均已安装公开提交 `b4a40583caff` 的工具链。AArch64 用 Xmake 编译了校验和工程的 16 种配置，每种配置下 INT 和 AOT 均返回 11904。 [项目指南](../../src/compilers/swift/README.zh.md)
- **Tcl** (`tcl`). 五宿主均安装了 `d5af8a86d1cfc00edda2baea72c6c0def9203cf3` 的 Tcl 8.6.18。外部 Tcllib 项目比对 16 行转换结果。x86_64 上的运行时还通过 INT 和 AOT 各三种 MTE 模式。 [项目指南](languages/tcl.md)
- **TinyGo** (`tinygo`). Unitree 的默认和显式二进制安装分别通过独立工程、Xmake 及 INT/AOT。TinyGo 0.38.0 使用专用前端、运行时和 32 位 Go 字长。它与标准 Go 共享语言计数，前端重建及厂商验收单独记录。 [Unitree](../qualification/unitree-b92c100d.json)
- **TypeScript** (`typescript`). ABB 位置示例在另行提供 Node.js 22.22.3 后通过 INT/AOT，该项宿主依赖在早期公开候选 `36c098e8` 中需要另行提供。候选 `947c3067` 已随包提供固定版本的 Node 可执行文件。
- **Visual Basic .NET** (`visual-basic`). x86_64 公开编译器已编译使用 System.Text.Json 的订单负载。INT 的三个模式和 AOT 的 no、unchecked 均通过。checked AOT 达到 600 秒时限。 [项目指南](languages/visual-basic.md)
- **WAT** (`wat`). 保留 WAT 汇编语言和独立的 `wrwat` 汇编器。历史冻结提交已验证源码重建、逐字节比对、Core Wasm、实际线程和 INT/AOT。Franka 从二进制和源码安装得到相同的汇编器，两种安装均在外部工程通过 Xmake 和双引擎。[Franka WAT](../qualification/franka-17ff81a1.json) `language/wat`
- **Zig** (`zig`). 五个 Linux 宿主均已安装 `888459c67035cb51f14e97335f22128a3a3a2b60` 的二进制 SDK。验收覆盖安装后的工程和 zig-clap，部分运行失败或超过 600 秒。 [项目指南](../../src/compilers/zig/README.zh.md)

## 补充语言的源码依据

旧版 29 个选择项扣除互操作桥、合并两种 Go 工具链后，得到 26 种高级语言和 WAT。为推进超过 30 种独立语言的目标，从 300 包样本中选择了 Common Lisp、Ada、Tcl 和 Perl 作为补充候选。`cl_transforms_stamped` 含 Lisp 的 ROS 消息转换方法，Ada 样本提供 ROS 时间类型的生成绑定，VRPN 含 Tcl 应用脚本和用 Perl 写的宿主 RPC 生成器。Tcl 和 Perl 已提供公开的二进制 SDK。Ada 和 Common Lisp 的安装器与已实测宿主见上文。[固定提交、用途及源码摘要](../../src/qualification/corpus/additional-language-inputs.json)
