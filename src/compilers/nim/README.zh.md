# WROS Nim 编译器

[English](README.md)

`wrnim.py` 使用固定版本的 Nim 2.2.4 C 前端和已安装的 WROS C 编译器。每个应用从源码编译 Nim 标准库和 ARC 运行时。所选 WASIp1 sysroot 提供启动代码、编译器内建函数、libc 和分配器。[上游版本与修改](upstream.json)

执行 `python3 install.py --language nim --platform generic` 安装通用编译器。安装器返回 Nim 和匹配的 C 工具链前缀。在用户工程中用完整路径执行安装所得的 `bin/wrnim.py app.nim -o app.wasm`。

默认配置为 wasm64 ADM16、开启 MTE、开启原生 Wasm 异常。可选 `--target wasm32`、`--target wasm64` 或 `--target wasm64_adm16`。这三个目标中，MTE 依赖 ADM16。开启 `--eh` 时，Nim 异常使用 LLVM 原生 Wasm setjmp 和 longjmp ABI。关闭时，Nim 用 goto 传播异常。

`--threads` 启用 Nim 线程并链接 WASIp1 线程版 sysroot。通过 `--shared-memory-pages` 选择导入的 `env.memory` 时，在 VM 中预加载声明匹配的内存提供模块。[WROS 线性内存契约](../../../document/zh/cfamily-linear-memories.md)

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
