# WROS Embedded Swift

[English](README.md)

`wrswift.py` 将 Embedded Swift 6.4.3 编译为 LLVM IR，再用已安装的 WROS C sysroot 链接 Core Wasm 程序。默认使用 `wasm64_adm16` ABI，开启 EH 和 MTE，关闭线程。[上游发行记录](upstream.json)固定了已验收的宿主工具包。

Linux x86-64 和 AArch64 的 generic 二进制选择使用固定的官方 Swift 工具包和 WROS IR 预处理器，并安装匹配的 WROS C sysroot。开发时可为驱动显式指定工具路径。自行解包时保留上游的 `swiftc` 名称。用 `--c-source` 将导出的 Swift 函数链接到 C 源文件。

安装器校验官方压缩包，读取其中的目录和链接，再把编译器和 Embedded Swift 资源直接写入所选前缀。已经验证过的同摘要压缩包可从下载缓存复用。

使用 `--package-name Collections` 保留 Swift 的包级访问控制，使用 `-DCOLLECTIONS_SINGLE_MODULE` 选择上游库的单模块构建分支。Xmake 中对应 `set_wros_swift_package("Collections")` 和 `add_defines("COLLECTIONS_SINGLE_MODULE")`，两项都传给安装所得的 Swift 编译器。

```sh
python3 -IB src/compilers/swift/wrswift.py \
  --sdk "$C_SDK" --swiftc "$SWIFT_BIN/swiftc" \
  --ir-preparer "$IR_PREPARER" \
  --c-source src/qualification/swift/embedded/main.c \
  src/qualification/swift/embedded/Checksum.swift -o checksum.wasm
```

`--target wasm32` 和 `--target wasm64` 选择普通内存。`--no-mte` 关闭 ADM16 档的插桩。示例用 `--threads --shared-memory-pages 256` 选择 WASIp1 工作线程及其有界导入内存。`--no-eh` 选择对应的 WASIp1 库档位。

`--freestanding --target wasmN_admM` 支持自定义 ADM 位数。程序自有线性内存，导出签名为 `() -> ()` 的 `_start`，并使用 SDK 的标量内存例程。产物的导入表须为空。启用 MTE 至少需要四个 ADM 位。[独立程序源码](../../qualification/swift/standalone)

安装后的 Xmake 示例用 WROS INT 和 AOT 校验指针宽度、堆分配和计算结果。线程档从 WASIp1 pthread 执行 Swift 代码。

```sh
export UWVM_ROS_SDK_ROOT="$SWIFT_SDK"
cp -a "$SWIFT_SDK/examples/swift" ./swift-checksum
cd swift-checksum
"$SWIFT_SDK/bin/xmake" build
"$SWIFT_SDK/bin/xmake" test
```

当前驱动使用 Embedded Swift 和共享的 WROS WASIp1 sysroot。完整 Swift 标准库和三个 32 位 Linux 宿主仍待移植。
