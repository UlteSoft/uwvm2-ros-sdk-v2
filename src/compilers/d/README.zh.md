# WASIp1 的 D 前端和运行时

[English](README.md)

`wrd` 使用 LDC 1.43.0 的 DMD 前端编译 D，再由 SDK 的 Clang 和 LLD 生成并链接客体。应用入口为 `int main()` 或 `void main()`。运行时静态库针对各个配置的 C sysroot 构建。发行清单记录上游 LDC 发行版、Phobos 提交和宿主下载的哈希。[发行输入](release.json) · [上游 LDC 发行版](https://github.com/ldc-developers/ldc/releases/tag/v1.43.0)

- `wasm32`、`wasm64` 和 `wasm64_adm16` 的八个 Core 3.0 串行配置均构建 druntime 和 Phobos。默认目标为 ADM16，启用 EH 和 MTE。`--no-eh` 保留正常退出作用域的清理逻辑，抛出异常会终止程序。`--druntime-only` 只链接 druntime。
- 当前源码中的 MTE 运行时为每个 GC 对象分配逻辑标签，并避开左右相邻分配的标签。编译器还会对可寻址的栈对象和全局对象插桩。收集器改动正在等待发行包验收。[D 收集器](wasip1_gc.c)
- 串行 BetterC 入口为 `extern(C) uint wros_main()`，返回非零值时触发 Wasm trap。线程版 BetterC 由 WASIp1 线程 CRT 启动，`wros_main` 的结果成为进程退出状态。通过 `--threads --shared-memory-pages MAX` 选用有界共享内存。[BetterC 入口](betterc/entry.c) · [线程样例](qualification/betterc_threads.d)
- druntime 和 Phobos 当前支持串行客体。使用 `--betterc` 构建 WASIp1 线程命令，或使用 `-c` 生成线程目标文件。[上游 WASI 限制](https://github.com/ldc-developers/ldc/releases/tag/v1.43.0)
- `-c` 接受通用 `wasmN_admM` ABI，直接生成可重定位对象。目标缺少配套 sysroot 或显式指定 `--freestanding` 时，BetterC 直接链接客体，无需 libc 或 compiler-rt。当前发布的 ADM sysroot 面向 `wasm64_adm16`。

## 构建 D-YAML 示例

安装目录的 `examples/d/yaml` 包含 D-YAML 解析器和 tinyendian 依赖的源码。在 SDK 以外的可写目录中，将 `UWVM_ROS_SDK_ROOT` 指向 D 安装回执中的 `directory`，然后运行以下命令。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/d/yaml" readings-yaml
cd readings-yaml
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -v
```

每个引擎每批解析 12 遍包含 24 条记录的 YAML 文档，校验记录序号、标量字段和坐标。成功时，每个引擎均输出六行含 `dyaml value=15984` 的结果。`ns` 是客体内测得的单批用时。复制出的项目含有 `upstreams.json`，记录了上游源码提交及归档摘要。

## 安装及验证

已提供 `wrd/d.json` 的宿主可运行 GitHub 的 `install.py`，传入
`install --language d --platform generic --mode binary`。安装器展开固定版本的 LDC、
WROS 降级工具和 D 静态库。把安装后的 `examples/d` 复制到项目目录，
将 `UWVM_ROS_SDK_ROOT` 指向回执里的 `directory`，用安装的 `xmake` 执行 `build` 和 `test`。
在较慢的宿主或模拟器上，可以通过 `WROS_TEST_TIMEOUT_SECONDS` 调整每次客体执行的时限，默认 600 秒。

安装器核对运行时静态库和模块源码是否来自同一组输入。启用 MTE 时，
druntime 使用链接器符号中的地址部分计算模块注册表和 GC 全局扫描区的长度。
[链接器段边界](upstream/runtime/druntime/src/rt/sections_wasm.d)

安装器优先采用宿主 `wrd/d.json` 中列出的 `ldc2`。x86-64 和 AArch64 前端静态链接。i686、ARM 软浮点和 ARM 硬浮点前端分别使用对应 ABI 的 Debian 加载器与依赖库。安装器校验下载包及解出的可执行文件。[宿主依赖清单](debian-host.json)

## 重建 WASIp1 TLS 编译器

`upstream/` 保存可编辑的 LDC 1.43.0 发行源码。构建线程版客体时，驱动传入
`--wros-wasi-threads`，让每个工作线程获得独立的 local-exec TLS。
在 SDK 源码目录运行以下命令，变量均取绝对路径。ARM 软浮点使用交叉 GDC 14.2.0
和 gdmd。其余四个宿主使用解开的上游 x86-64 LDC 1.43.0 归档 `LDC_BOOTSTRAP`。
各个命令分别在自己的构建目录生成 `bin/ldc2`。
[源码提交和修改摘要](upstream.json)

```sh
python3 -IB src/compilers/d/build_frontend.py --build-dir .tmp/d-ldc-x64 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$LLVM22_CONFIG" --linker "$ELF_LLD"
python3 -IB src/compilers/d/build_i686_frontend.py --build-dir .tmp/d-ldc-i686 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$I686_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$I686_LINUX_SYSROOT" --host-lib "$I686_LDC_LIBS"
python3 -IB src/compilers/d/build_aarch64_frontend.py --build-dir .tmp/d-ldc-aarch64 \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$ARM64_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$ARM64_LINUX_SYSROOT" --target-runtime "$ARM64_LDC_LIBS" \
  --target-libdir "$ARM64_STATIC_LIBS" --qemu "$QEMU_AARCH64"
python3 -IB src/compilers/d/build_armhf_frontend.py --build-dir .tmp/d-ldc-armhf \
  --bootstrap "$LDC_BOOTSTRAP" --llvm-config "$ARMHF_LLVM_CONFIG" --linker "$ELF_LLD" \
  --sysroot "$ARMHF_LINUX_SYSROOT" --host-lib "$ARMHF_LDC_LIBS" --qemu "$QEMU_ARM"
python3 -IB src/compilers/d/build_armel_frontend.py --build-dir .tmp/d-ldc-armel \
  --gdmd "$ARMEL_GDMD" --llvm-config "$ARMEL_LLVM_CONFIG" --llvm-lib "$ARMEL_LLVM_LIB" \
  --sysroot "$ARMEL_LINUX_SYSROOT" --linker "$ELF_LLD" --host-lib "$ARMEL_LDC_LIBS" --qemu "$QEMU_ARM"
```

x86-64 产物静态链接 LLVM 22.1.8 和引导编译器的 D 运行库。i686 构建使用的
`I686_LLVM_CONFIG` 应返回 i386 LLVM 21.1.8 开发头文件和库的路径。
`I686_LINUX_SYSROOT` 需包含 C++ 交叉工具链。`I686_LDC_LIBS` 指向 D 安装目录的
`share/toolchains/d/host-lib`，其中包含对应的加载器及依赖库。

构建 AArch64 前端时，将清单固定的 Debian 开发包解到同一目录，把目标架构的
`llvm-config` 放在其中的 `usr/lib/llvm-21/bin`。`ARM64_LLVM_CONFIG` 指向
执行 `"$QEMU_AARCH64" -L "$ARM64_LINUX_SYSROOT" "$ARM64_LLVM_PREFIX/bin/llvm-config" "$@"`
的包装脚本。其 `--libdir` 必须指向 AArch64 LLVM 21.1.8 静态库。
`ARM64_STATIC_LIBS` 指向解包后的 `usr/lib/aarch64-linux-gnu`。
Linux sysroot 需包含 AArch64 C++ 工具链。`ARM64_LDC_LIBS` 指向官方
AArch64 LDC 1.43.0 归档的 `lib` 目录。生成的 ELF 静态链接 D 运行库和 LLVM。
[Debian 包摘要](../../../bin/packages/linux-aarch64/wrd/d.json) · [LDC 发行包摘要](release.json)

armhf 的构建脚本先用同一版 LDC 源码构建硬浮点宿主的 druntime 和 Phobos。
每个 D 模块独立编译，确保运行库归档中的模块元数据可以逐字节重建。
其中 C 异常展开代码使用与目标 libgcc 配套的 ARM EHABI 头文件。`ARMHF_LINUX_SYSROOT`
指向解包后的 Debian armhf C++ sysroot，`ARMHF_LDC_LIBS` 指向包含固定版本加载器和动态库的目录。
`ARMHF_LLVM_CONFIG` 应返回 `arm-unknown-linux-gnueabihf` 和解包后的 LLVM 路径。
交叉构建时，用 `qemu-arm -L "$ARMHF_LOADER_ROOT" -E LD_LIBRARY_PATH="$ARMHF_LDC_LIBS"`
执行目标的 `llvm-config`，加载器根目录提供 `lib/ld-linux-armhf.so.3`。
脚本检查生成的 ELF 硬浮点 ABI，并用该加载器查询前端的 WASIp1 TLS 选项。[目标包版本与摘要](../../../bin/packages/linux-armhf/wrd/d.json)

ARM 软浮点需要在 `gdmd` 所在目录放置名为 `gdc` 的交叉编译器。
`ARMEL_LLVM_LIB` 指向目标 LLVM 21.1.8 的共享库目录。`ARMEL_LLVM_CONFIG` 脚本通过
`qemu-arm -L "$ARMEL_LINUX_SYSROOT" -E LD_LIBRARY_PATH="$ARMEL_LDC_LIBS"`
调用目标的 `usr/lib/llvm-21/bin/llvm-config`。保留解包后的目录层次，以便
`llvm-config` 定位 LLVM 安装前缀。构建脚本检查 ARMv5TE 软浮点 ELF，
再用目标 `ld-linux.so.3` 加载前端并核对 WASIp1 TLS 选项。[目标包版本与摘要](../../../bin/packages/linux-arm/wrd/d.json)

## 验收

带标签的 D 收集器按照所链接的 WASIp1 页大小增长内存，内存池地址按 druntime 的 4 KiB 页对齐。分配只用到部分空闲内存池时，剩余页留在空闲链表中。验收程序先写入内存池，回收后将其分给两个同时存活的范围，检查两者都已清零，且各自保留随后写入的数据。它还把小对象和大对象的内部地址传给 `GC.addrOf` 和 `GC.query`，将返回的完整指针与原对象指针比较。[收集器源码](wasip1_gc.c)，[D 验收程序](qualification/guest.d)

验收程序让三个独立分配的对象跨越两次垃圾回收和一次异常处理，再分配一批对象后，逐个检查原对象的值。关闭 MTE 时检查 zlib ABI 并使用 Phobos 输出。启用 MTE 时输出栈、全局对象和垃圾回收内存池的逻辑标签。BetterC 样例另外检查 `wasm32_adm4` 与 `wasm64_adm8` 的标签。[D 样例](qualification/guest.d) · [BetterC 样例](qualification/betterc.d) · [复验脚本](qualification/replay.py)

复验脚本使用安装好的 `bin/wrd.py`、预编译静态库和 Xmake 使用的 VM 启动器。同一份插桩 Wasm 分别运行三种 MTE 模式。客体用 Wasm 指令读取逻辑标签。脚本检查 `no` 模式下三个对象的标签均为零，并检查 `unchecked` 和 `checked` 模式下各标签均在 1 至 15 之间。

将 `D_SDK` 设为安装器返回的 D 二进制安装目录。

```sh
mkdir -p .tmp/d-qualification
python3 -IB "$D_SDK/src/compilers/d/qualification/replay.py" --sdk "$D_SDK" --workdir .tmp/d-qualification
```

BetterC 线程样例启动并等待两个工作线程，分别检查两个线程和主线程的 TLS 值以及共享原子累加结果。
脚本核对实际 Wasm 的共享内存上限和线程创建导入，再将四种 ABI 与插桩组合分别在 EH
开关和 INT、AOT 两个引擎下执行。追加 `--case threads-adm16-mte-eh` 可单独复验默认 ABI 的线程配置。

从安装目录复制 `examples/d/threads`，按 D-YAML 示例设置 `UWVM_ROS_SDK_ROOT`，
用安装的 Xmake 执行 `xmake build` 和 `xmake test -v`。两个工作线程分别计算一批数据的和，
主线程等待两者退出后输出 `D workers: 36`。该目标设置了 `betterc = true`、
`threads = true` 和 `max_memory_pages = 128`。串行 BetterC 还可用
`freestanding = true` 构建无运行库的可执行文件。

使用私有带标签内存的单线程 EH 客体会通过 LLVM 的生命周期分析延迟栈标签的分配。该分析需要证明栈对象地址的每次使用都在其有效期内，包括异常清理路径。运行库收据记录了构建 druntime 和 Phobos 时使用的代码生成选项。

### 重建带标签的 Phobos 静态库

可编辑 LDC 源码中的 Wasm 指针栈回存逻辑按源 IR 顺序遍历可能的 GC 根。当根的生命周期结束时，也按确定的后继顺序拆分基本块。原先按地址遍历会使两次净室构建的 Phobos 使用不同的局部变量编号。GC 根的收集、易失写入和生命周期仍遵循上游算法。

生成私有单线程 ADM16 EH 静态库时，使用基于 LLVM 22.1.8 构建的 LDC 1.43.0 前端、安装所得的 D IR 适配器和匹配的 WROS LLVM 23 后端。按上文 x86-64 构建命令生成 `ldc2`，放入生产工具链的 `bin`，再运行 `build_runtime.py`。档位记录写入三个可执行文件的摘要。所得客体库可由各 SDK 宿主使用。
