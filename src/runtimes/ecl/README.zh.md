# WASIp1 上的 Embeddable Common Lisp

[English](README.md)

此移植将 ECL 26.5.5 求值器、CLOS、GMP 和随附的保守式垃圾收集器构建成 Core Wasm 命令。上游 Git 提交为 `74780fa2cd2874889793a657d55b557488d3e346`。清单逐文件记录上游 Git blob 和移植后源码的摘要。[源码清单](upstream.json) · [许可证](upstream/LICENSE)

ECL 在指针大小的 Lisp 对象字中直接保存定长整数和字符，它们的高位也是数据。在 ADM 内存上，盒装值的相等比较和 EQ 哈希会保留完整数值，堆对象则按 ADM 地址比较身份。用于交叉构建的原生 Lisp 编译器把这两种语义写入客体 CLOS 和标准库的 C 代码。构建时会把跨调用存活的 Wasm 局部值放到栈上，供收集器扫描。扫描横跨多个分配标签的区域时，收集器使用每个槽自己的标签访问该槽，保留槽内引用的全部位。

## 构建解释器

将 `C_SDK` 指向已安装的 WROS C 二进制 SDK，`WASM_OPT` 指向在构建宿主上生成的 WROS Binaryen 工具。原生引导需要 C 编译器、GNU Make、shell 和 GMP 开发头文件。在 SDK 源码根目录运行下列命令，使用可写的项目磁盘。每次构建都在新目录中生成解释器和 `producer.json`。

```sh
python3 -IB src/runtimes/ecl/build_runtime.py \
  --sdk "$C_SDK" --wasm-opt "$WASM_OPT" \
  --target wasm64_adm16 --mte --work "$PWD/.tmp/ecl-build" \
  --output "$PWD/.tmp/ecl-adm16-release"
```

构建器也接受 `--target wasm32`、`--target wasm64` 和 `--target wasm64_adm16 --no-mte`。这些配置使用 Wasm EH 和单线程 ECL 运行时。可用 `--host-prefix` 复用从本目录源码构建的原生 Lisp 编译器。构建器校验源码树、ADM 下生成的 CLOS 身份比较代码、内存声明、WASIp1 导入及命令入口。[Binaryen 构建说明](../../compilers/binaryen/README.zh.md)
