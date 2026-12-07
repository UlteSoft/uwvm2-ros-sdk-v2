# WROS Nim 编译器

[English](README.md)

`wrnim.py` 使用固定版本的 Nim 2.2.4 C 前端和已安装的 WROS C 编译器。每个应用从源码编译 Nim 标准库和 ARC 运行时。所选 WASIp1 sysroot 提供启动代码、编译器内建函数、libc 和分配器。[上游版本与修改](upstream.json)

执行 `python3 install.py install --language nim --platform generic` 安装通用编译器。安装器返回 Nim 和匹配的 C 工具链前缀。在用户工程中用完整路径执行安装所得的 `bin/wrnim.py app.nim -o app.wasm`。

二进制安装提供 Xmake 适配和 `examples/nim` 工程。将示例复制到安装目录之外，设置
`UWVM_ROS_SDK_ROOT` 为 Nim 安装前缀后，在新工程中运行该前缀下的
`bin/xmake build` 和 `bin/xmake test`。测试会分别用 VM INT 和 AOT 运行程序。

`libnim_runtime.a` 提供 WASIp1 启动代码。每个宿主用自己的 C 编译器构建 16 档启动库，
可重定位目标记录该工具链的资格信息，`nim-runtime.json` 记录 C sysroot 和归档摘要。
用 `build_sysroots.py` 可以重建
这一组库。Nim 标准库仍在应用构建时编译。

默认配置为 wasm64 ADM16、开启 MTE、开启原生 Wasm 异常。随包提供的 WASIp1 sysroot 覆盖 `wasm32`、`wasm64` 和 `wasm64_adm16`。开启 `--eh` 时，Nim 异常使用 LLVM 原生 Wasm setjmp 和 longjmp ABI。关闭时，Nim 用 goto 传播异常。

`--threads` 启用 Nim 线程并链接 WASIp1 线程版 sysroot。通过 `--shared-memory-pages` 选择导入的 `env.memory` 时，在 VM 中预加载声明匹配的内存提供模块。[WROS 线性内存契约](../../../document/zh/cfamily-linear-memories.md)

在 WASIp1 构建中，`std/sysrand` 通过对应 wasi-libc 的 `getentropy` 调用 VM 的 `random_get`。使用时需要开放该接口并授予 VM 的 `random` 能力。`std/os.FilePermission` 可用于表示归档中的文件权限元数据。

自定义目标使用 `--target wasmN_admM`。指针宽度 `N` 为 32 或 64，且 `0 < M < N`。当 ADM 位数至少为 4 时，默认开启 MTE 插桩，可用 `--no-mte` 关闭。通过 `--sysroots` 提供与目标完全匹配的 WASIp1 sysroot 构建记录，或使用 `--freestanding`。后者要求用 `{.exportc: "_start".}` 导出一个无参数、无返回值的 Nim 过程，只链接 Nim 生成的对象和用目标 ABI 编译的 SDK 标量内存函数。这种模式没有 WASIp1 导入、libc 和自动执行的 `NimMain`。线性地址范围必须能容纳映像和栈。

```sh
bin/wrnim.py --freestanding --target wasm32_adm4 --no-eh adm_pointer.nim -o probe.wasm
```

用官方 Nim 2.2.4 引导编译器和宿主 Clang 构建定制前端。交叉构建时，使用已配置对应 Linux ABI 的 Clang 启动器。

```sh
python3 src/compilers/nim/build_host.py --nim /path/to/nim-2.2.4/bin/nim \
  --cc /path/to/clang --host linux-x86_64 --work .tmp/nim-host
```

本地使用时，将 `wrnim-lower` 置于工具链 `bin/`，将上游 `lib/` 和 SDK Nim 的 `runtime/` 分别放入工具链根目录。通过 `--c-sdk` 指向已安装的 C 语言选项。

```sh
python3 /path/to/wrnim.py --nim-toolchain /path/to/nim-toolchain \
  --c-sdk /path/to/c/binary app.nim -o app.wasm
```
