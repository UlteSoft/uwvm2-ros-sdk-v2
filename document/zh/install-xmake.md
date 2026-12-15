# 安装 SDK 并构建 Wasm 程序

[English](../en/install-xmake.md)

`list`、`plan` 和 `install` 使用同一 `--prefix` 和完整 `--commit` 即可复用已核验的下载。引导器从 GitHub 取得提交及目录树后，将 Git 元数据和第二阶段安装脚本保存在前缀的 `.cache/git-metadata/` 中。下次调用会在新建的 Git 仓库中核验对象包、提交和脚本。第二阶段按提交树中的 Git 对象 ID 校验所选 JSON 清单，复用前缀的 `.cache/git-manifests/`。所选发行包使用独立的 SHA-256 缓存。

宿主需要 Python 3.11 或更高版本和 Git。当前安装器按语言和 Linux 用户态选择预建包，校验并展开编译工具、sysroot 及开发接口，将 Xmake 和 uwvm2-ros 放在所选前缀下。若宿主的 VM 发行资产仍待登记，`plan` 和 `install` 都会报告缺件。下文固定到较早提交的例子使用各自版本当时的安装器。[当前快速入门](../../README.zh.md#从当前-main-安装) · [宿主工具](host-tools.md)

## 客体运行时发行包

`bin/packages/` 按客体指针 ABI 存放修改过的 WASIp1 运行时。`wasm32-wasip1` 和 `wasm64-wasip1` 存放普通线性内存版本。`wasm64_adm16-wasip1` 存放访问内存时屏蔽地址高 16 位的 64 位版本。默认客体采用 ADM16，开启 MTE 插桩和 Wasm EH，关闭线程。

解释器发行包同时提供带插桩和不带插桩的 ADM16 客体。带插桩的同一份 Wasm 可以按 `no`、`unchecked` 或 `checked` 运行，三种模式均保留 ADM16 内存声明。例如，`wrlua.py --run int --memtag-mode no main.lua` 使用带插桩的默认客体，运行时关闭标签操作。构建时显式选择 `--target wasm64_adm16 --no-mte` 则使用不带插桩的解释器。安装目录中的 `shared/<triple>/<flavor>` 和 `lib/<triple>/<flavor>` 标出实际使用的配置。

以下命令在 Linux 的新工程目录中安装固定版 Lua，并构建一次 `main.wasm`。最后一条命令在运行时关闭标签操作。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
rev=16e6b6dc87589784035809b38d7741c662f08532
curl -fsSL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$rev/install.py" -o install.py
python3 -IB install.py install --commit "$rev" --platform generic --language lua --mode binary --prefix "$PWD/sdk" > selection.json
sdk=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
printf '%s\n' 'print("ADM16", 6 * 7)' > main.lua
python3 -IB "$sdk/bin/wrlua.py" -o main.wasm main.lua
python3 -IB "$sdk/tools/xmake/run_guest.py" "$PWD/main.wasm" --workdir "$TMPDIR" \
  --engine int --core 3.0 --query lua-runtime --memory64 --adm --mte --eh --no-threads --memtag-mode no
```

程序输出 `ADM16` 和 `42`。对同一文件再执行最后一条命令，改用 `--memtag-mode unchecked` 会维护标签并跳过访问检查，改用 `--memtag-mode checked` 会维护标签并检查访问。将 `--engine int` 改为 `--engine aot` 可用 LLVM AOT 运行同一模块。

## 确认 Linux 宿主 ABI

固定下列提交，在一个新目录里执行。输出中的 `host` 是当前 Python 用户态对应的原生工具包，`host_selections` 列出该提交为此宿主登记的语言。

```sh
hostrev=084c206553f46cbe1f421e9c2f9ef5855f128c08
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
curl -fsSL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$hostrev/install.py" -o install.py
python3 -I -B install.py list --commit "$hostrev" --prefix "$PWD/sdk"
```

两套 Cortex-A15 QEMU 系统都报告 `armv7l` 和 `AT_HWCAP=4176086`。armel Python 的 ELF 标志为 `0x05000200`，安装器选中 `linux-arm`。armhf Python 的标志为 `0x05000400`，选中 `linux-armhf`。安装器还核对已知动态加载器，并按进程实际可用的 VFP、NEON 等指令特性检查包的要求。此提交在五个宿主通过 `list`，其中 x86_64 有可安装的语言记录。[五宿主实测](../qualification/linux-host-abi-084c2065.json) · [Arm ELF 规范](https://github.com/ARM-software/abi-aa/blob/main/aaelf32/aaelf32.rst)

## 在五种 Linux 宿主上构建 ABB WAT 示例

此候选在原生 x86_64、i686 和 QEMU System 的 AArch64、ARM 软浮点、ARM 硬浮点用户态完成了 GitHub 安装。复制示例到安装目录之外，断网后即可用随包工具构建并分别用解释器和 AOT 引擎测试。两套 32 位 ARM 测试均启用 Cortex-A15 的 VFPv3、D32 和 NEON。软浮点系统关闭 VFP 后，安装器会因 Xmake 的指令要求而拒绝安装。[五宿主验收与四个重建摘要](../qualification/abb-wat-five-hosts-c5053769.json)

```sh
mkdir -p abb-wat-check && cd abb-wat-check
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp" XMAKE_TMPDIR="$PWD/.tmp"
export XMAKE_GLOBALDIR="$TMPDIR/xmake-global" XMAKE_CONFIGDIR="$TMPDIR/xmake-config"
rev=c5053769afe1f08d38dbd6ca835ef98abd1df11e
curl -fsSL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$rev/install.py" -o install.py
python3 -I -B install.py install --commit "$rev" --language wat --platform abb --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -I -B -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
unset WROS_VM
cp -R "$UWVM_ROS_SDK_ROOT/examples/abb/wat" my-project
cd my-project
xmake build
xmake test -j1
```

## 在自己的工程中运行

以下命令分别固定根安装器和 SDK 的提交。根安装器下载所选 SDK 提交的 `install/install.py`。输出的 JSON 给出完整 SDK 提交号和安装目录的绝对路径。

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
export TMP="$TMPDIR" TEMP="$TMPDIR" XMAKE_TMPDIR="$TMPDIR"
bootstrap=35160a793faaca9ea7de9d6820687288b5373a78
revision=36c098e85098d7ccc26562972af32f47aafe7560
curl -fsSL --retry 3 --retry-all-errors "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$bootstrap/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --platform generic --language wat --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export WROS_VM="$(command -v uwvm2-ros)"
cp -R "$UWVM_ROS_SDK_ROOT/examples/wat" my-guest
cd my-guest
xmake build
xmake test -j1
xmake run
```

若 VM 位于其他目录，将 `WROS_VM` 设为该可执行文件的绝对路径。`xmake build` 把 Core Wasm 模块放在工程的 `build` 目录。两个测试分别启动 VM 解释器和 LLVM 引擎，运行 guest 自己定义的 `_start`，并传播 trap 与失败退出码。WAT 示例查询宿主 ABI 并校验带符号的单位转换。装好 SDK 后，上述工程构建和运行可离线完成。

## 选择提交、语言和平台

回到含有 `install.py` 和 `selection.json` 的目录，用 `python3 install.py list --commit "$revision"` 列出所选版本的安装选项。`--commit` 接受完整的 40 位小写 Git 提交号。需要固定启动器本身时，也将原始下载地址中的 `main` 改成同一提交号。`plan` 会先列出该选择将获取的仓库文件和原生程序的安装位置。

```sh
REV="$(python3 -c 'import json; print(json.load(open("selection.json"))["commit"])')"
python3 install.py plan --commit "$REV" --platform unitree --language cpp --prefix "$PWD/sdk"
python3 install.py install --commit "$REV" --platform unitree --language cpp --prefix "$PWD/sdk"
```

- `c` 安装原生 `bin/wrc`、C 头文件和 16 档 WASIp1 sysroot。
- `cpp` 安装原生 `bin/wrcc`、独立的 C++ 头文件和 16 档 WASIp1 sysroot。
- `wat` 安装支持 WasmMTE 的原生 Core Wasm 汇编器 `bin/wrwat`。
- `objc`、`objcpp` 安装 `bin/wroc`、`bin/wrocxx` 和 generic GNUstep 头文件与库。
- `rust --mode bindings --no-mte` 安装实验性的 `no_std` Rust crate 与示例。适配层调用上游 `rustc`，目标为 `wasm32-unknown-unknown`，使用 `panic=abort`，关闭 MTE 和 EH。预先执行 `rustup target add wasm32-unknown-unknown` 安装目标，可用 `WROS_RUSTC` 指向指定的本机编译器。[Rust 官方目标文档](https://doc.rust-lang.org/rustc/platform-support/wasm32-unknown-unknown.html)

`generic` 安装通用场景 ABI。`unitree` 额外提供 Go2 低层状态只读契约与 `examples/unitree/<language>`。示例在 guest 内存中解码一份录制的驱动返回值。采集实时遥测需要部署方提供匹配的驱动及能力授权。安装后的平台手册位于 `platform/<platform>/README.zh.md`。[固定版本的 Unitree 提供方契约](https://github.com/UlteSoft/wasmros-deployer/blob/69e5e1be8fe3d669af962e5f63c147959ec45ad7/tests/support/unitree_low_state_contract.txt)

采用逐内存 ADM 的版本在五种 Linux ABI 上提供 C、C++、Objective-C、Objective-C++ 和 WAT，Objective-C 系列使用 generic 平台。Linux x86-64 上，`--language rust` 安装原生 `wrrs` 和预编译 WASIp1 标准库。`--language rust --mode bindings --no-mte` 可安装配合外部编译器使用的 Rust 绑定。将完整提交号传给 `install.py list --commit REV` 可查看当前宿主在该版本支持的安装选项。

厂商绑定放在 `include/u2rosv2/platform`，通用接口放在 `include/u2rosv2/universal`。

使用 `install.py list` 中的其他平台 ID，即可安装对应的只读 guest 解码库和 `examples/<platform>/<language>` 用户工程。例如，`--platform agilex` 读取 Scout 电池管理消息，`--platform fourier` 读取 Aurora 仿真器的 LCM 反馈。各平台手册标明输入范围、编码方式、已提供的字段及固定版本的上游定义。示例在离线环境中使用按定义构造的数据。

安装器按 Git 对象确认所选提交中的文件，并按长度和 SHA-256 核验 LFS 内容。C 系编译器清单与 VM 发行锁均来自同一 SDK 提交。SDK 构建的原生编译工具包采用单成员 USTAR `.tar.xz`，压缩包和解压后的 ELF 各有独立摘要。解包会核对成员名、权限、长度和 ELF 架构。所有所选文件完成后才发布到所选目录。x86-64 使用 `<prefix>/<commit>/<platform>/<language>/<mode>`，其他 Linux 宿主在提交号后增加 ABI 目录。重复安装会检查现有文件。安装目录中的 `selection.json` 保留路径、长度、权限和 SHA-256。

C 系语言的 Xmake 适配默认选用 `wasm64_adm16`。可用 `xmake f -a wasm32`、`xmake f -a wasm64`、细粒度 `set_wros_*()`（如 `set_wros_abi("wasm64_adm16")` / `set_wros_mte(false)`）或 `set_wros_profile({abi = "wasm64_adm16", mte = false})` 选择其他配置。[C 系语言发行配置与依赖锁](cfamily-release.md) · [Xmake 与 Python 构建参考](python-build.md)

## 使用 Python 构建与测试（无需 Xmake）

每次安装均随包提供纯 Python 构建驱动 `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`，并在所有示例工程中附带可执行 `build.py`。无需安装或调用 Xmake，即可直接使用 Python 3.11+ 完成配置、编译、`int` + `aot` 测试与运行：

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/wat" my-guest
cd my-guest
python3 build.py build
python3 build.py test
python3 build.py run
python3 build.py info --json
```

也可直接针对含 `build.py`、`wros_project.json` 或 `xmake.lua` 的任意工程目录执行 `wros_build.py`：

```sh
python3 -I -B "$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py" test -C my-guest --engine both
```

Python 构建产物存放在 `build/py/<abi>/<mode>/`，与 Xmake 的 `build/wasm-wasip1/...` 互不冲突。[完整 Xmake DSL 与 Python 构建指南](python-build.md)

## 从源码重建编译器

使用当前根安装器并固定同一 SDK 提交。独立命令 `rebuild` 可重建四种 C 系前端和 WAT，`plan --mode source` 可预览重建输入。重建时获取所选编译器的可编辑源码，并构建其可执行程序。Linux x86-64 上的 WAT 源码安装默认从所选 SDK 提交下载 Rust 1.98.0 官方编译器、Cargo、宿主标准库及锁定的 Cargo 工程。构建前按照 `src/compilers/wrwat/bootstrap.json` 逐一核验压缩包及所选成员的摘要。安装器记录本地生成的可执行文件摘要。

```sh
python3 install.py rebuild --commit "$REV" --platform franka --language wat --prefix "$PWD/sdk"
```

首次下载需要 Python 3.11 或更高版本、Git、可访问 GitHub 的 HTTPS 连接和可信 CA 证书。下载完成后即可断网构建。宿主需要 GNU/Linux x86-64、位于 `/usr/bin:/bin` 的可用 `cc` 链接驱动、glibc 的开发库及启动文件、libgcc、zlib 和 GNU `/usr/bin/strip`。Rust 编译器及配套 LLVM 库、GNU 风格 LLD 和 Cargo 均随选定压缩包提供。日后离线重建时，使用新输出路径执行 `python3 -I -B "$UWVM_ROS_SDK_ROOT/src/compilers/wrwat/rebuild.py" --output "$PWD/wrwat"`。已有匹配的官方工具链时，可以在重建时指定 `--rust-bin /path/to/rust/bin`。使用该参数安装时将跳过三个引导包。[Rust 1.98.0 官方宿主发行清单](https://static.rust-lang.org/dist/2026-08-20/channel-rust-1.98.0.toml)

C/C++ 源码构建需要 CMake 3.26 或更高版本、Ninja，以及包含 `bin/clang`、`bin/clang++`、`bin/ld.lld` 的宿主 LLVM。重建命令从仓内源码构建一次原生编译器、链接器和归档工具，再分别构建 16 档 WASIp1 sysroot。`--jobs` 控制 C/C++ 重建的并行度。

```sh
python3 install.py rebuild --commit "$REV" --platform generic --language cpp \
    --bootstrap /path/to/host-llvm --jobs 4 --prefix "$PWD/sdk"
```

发布维护者可在源码仓库中只重建一个 guest 目标。工具链前缀需要 `bin/{clang,clang++,wasm-ld,llvm-ar,llvm-ranlib,llvm-nm,llvm-config}` 和 `lib/clang/23/include`。脚本在编译前校验已发布的 Clang、LLD、归档器及资源头文件的摘要，目标构建清单还会记录源码摘要、辅助工具摘要和所选 ABI。

```sh
python3 -I -B src/compilers/cc/rebuild.py --toolchain /path/to/producer \
    --target wasm64_adm16 --core 3.0 --eh --mte --no-threads --language cpp \
    --work "$PWD/.tmp/target-build" --prefix "$PWD/.tmp/target-release" --jobs 4
```

发布 wasm64 二进制包时，将生成的 `include/sysroot/c/`、`include/sysroot/c++/` 中的文件合并到仓库同名目录。每份共用头文件都须与使用它的各档构建收据一致。复制 `lib/wasm64-wasip1/<flavor>/` 的链接文件，以及 `share/toolchains/portable/sysroots/wasm64-wasip1/<flavor>/` 中的 `sysroots.json` 和 `clang-resource-headers.tar.xz`。将生成的库条目同步到本机和交叉构建宿主的发布清单。

## 配置 Xmake 目标

工程引入已安装的 `tools/xmake/ros.lua`，声明 `binary` 目标、语言和源文件，提供 guest 自己定义的 `_start`。C/C++ 目标可以包含多个翻译单元，支持 `add_includedirs`、`add_defines` 和 `add_wros_exports`。Rust 输入一个 crate 根文件。WAT 输入一个文本模块，用 `add_wros_operations` 指定确切的 ROS 导入，用 `add_wros_wasip1_imports` 指定确切的 Preview 1 字段。`set_wros_test_queries("abi")` 在本地测试中授予只读 ABI 查询，省略它时测试 VM 保持默认权限。[WAT 导入名称与签名](languages/wat.md)

C 系列 SDK 将 WASIp1 头文件安装在 `include/sysroot/c/`，将 libc++ 与 Herbceptions 头文件安装在 `include/sysroot/c++/`。Objective-C 系列另有 `include/sysroot/objc/` 下的 GNUstep 头文件。例如，`<stdio.h>` 对应 `include/sysroot/c/stdio.h`，`<vector>` 对应 `include/sysroot/c++/vector`。

安装器按所选配置的构建收据核验每份头文件，再将其硬链接到 Clang 自动搜索的多架构 sysroot。安装器根据 MTE 设置从 `c/config/mte/` 或 `c/config/nomte/` 选择 `wasi/version.h`，根据线程模型从 `c++/config/threads/` 或 `c++/config/single/` 选择 libc++ 的 `__config_site`。启用 EH 的配置同时提供 libunwind 头文件。静态库和启动对象位于 `lib/<triple>/<flavor>/`，构建收据与 Clang 内建资源头文件归档位于 `share/toolchains/portable/sysroots/<triple>/<flavor>/`。

C 系列目标可用 `add_links("wasi-emulated-mman")` 从所选 sysroot 链接可选静态库。直接使用编译器构建同一工程时可传 `-lwasi-emulated-mman`。

```lua
includes(path.join(os.getenv("UWVM_ROS_SDK_ROOT"), "tools/xmake/ros.lua"))
target("controller")
    set_kind("binary")
    set_language("cpp")
    set_ros_platform("generic")
    set_wros_profile({abi = "wasm64_adm16", core = "3.0", memory64 = true,
                      mte = true, eh = true, threads = false, std = "c++20"})
    add_files("controller.cpp")
    set_wros_test_queries("abi")
    add_wros_tests("int", "aot")
target_end()
```

C 系列默认 Core 3.0 和 `wasm64_adm16`，开启 MTE 插桩和标准 Wasm EH，关闭线程。设置 `eh = false` 可关闭原生异常。C++ 驱动独立开启 Herbceptions。需要普通主内存时，选 `wasm32` 或 `wasm64` 并关闭 MTE。WAT 用各条内存声明确定实际类型。

wasm32 目标在 VM 开启或关闭 memory64 时都使用 32 位 C/C++ 指针及 32 位主线性内存。wasm64 目标使用 64 位指针、`size_t` 和主线性内存地址，当前 LLVM 后端要求允许 `--memory64`，会拒绝 `--target wasm64 --no-memory64`。此目标使用 UWVM 的 Preview 1 扩展，模块名为 `wasi_snapshot_preview1`，导入名带有 `_wasm64` 后缀。运行程序需要 VM 实现该扩展并授予程序实际请求的导入。

## 独立安装语言绑定

已有编译器或运行库时可显式请求 `--mode bindings`。先用 `list` 查看该版本的 `binding_languages` 与 `robot_state_bindings`。安装器按选定语言收集通用接口、平台接口、共享读取函数及可用的样例。源码模式不解析宿主编译器二进制包，按原命令请求的二进制安装也不会自动降级。

```sh
python3 install.py plan --commit "$SDK_COMMIT" --platform boston_dynamics --language go --mode bindings
python3 install.py install --commit "$SDK_COMMIT" --platform robot_state --language rust --mode bindings
```

通用接口、36 个常规平台和 robot_state 都提供 32 种语言的源码选择。robot_state 的 5 种直接客户端和 27 种桥接客户端均提供[只读 Guest 会话](../../platform/robot_state/GUEST.zh.md)。主机预编译工具、客体库和运行时需要分开核对。

可在工作树中用 `python3 src/qualification/installer/portable_bindings.py --work "$PRIVATE_DISK"` 离线检查五种宿主配置。该命令使用本地源码，逐个构造安装目录并复核再次安装的文件清单。它不下载发布制品，也不推断设备兼容性。

## 构建主机与部署主机分开选择

在具有对应预编译编译器的 Linux 构建机上运行。固定含此功能的 SDK 提交。下面的例子用构建机的 Rust 工具链生成 Wasm，在 Linux armhf 运行。目标 ELF 的期望摘要由审核人独立提供。

```sh
python3 install.py install --commit "$SDK_COMMIT" --prefix "$PREFIX" \
  --platform robot_state --language rust --deployment-host linux-armhf \
  --deployment-vm "$APPROVED_VM" --deployment-sha256 "$APPROVED_VM_SHA256"
```

返回的 build_host、compiler、deployment_host 和 deployment_vm 分别标明两个 ABI 和安装目录。deployment_vm 只含目标 VM 及依赖，安装过程中不会执行目标 VM。未指定本地 ELF 时按提交选择固定的 VM。已知缺失的平台扩展会在安装时被拒绝。部署前仍须在目标环境核对导入表、重新签名并批准对应的清单与权限。

省略 --deployment-host 时保留原本的主机选择规则。指定部署目标不会生成能在该目标上运行的本机编译器。某些 Guest 需要额外的运行时或链接步骤，返回的 bindings 目录提供平台源码，具体步骤见语言会话说明。
