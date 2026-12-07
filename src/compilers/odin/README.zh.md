# 构建 WROS Odin 工具链

仓内的前端、基础运行库和核心包来自 Odin 正式发行版 `dev-2026-11a`，提交为 `9a6991685ddf663956d9836602eb421e141fc443`。来源清单为每个修改文件记录上游 Git 对象和修改前后的摘要。WROS 移植增加使用 64 位指针的 `wasi_wasm64`，更新标准 WASI 运行时，并将堆分配接入所选 wasi-libc。Odin 生成 LLVM 20 IR，再由 LLVM 23 辅助程序处理存储标签、运行时类型信息和 Preview1 导入。[Odin 正式发行版](https://github.com/odin-lang/Odin/releases/tag/dev-2026-11a)

按原生发行清单中的源码提交取出 SDK。该版本包含 Odin 和 WROS LLVM 源码。构建需要 C++ 编译器、LLVM 20.1.8 开发文件，以及带静态 IR 读取器、分析库和位码写入器的 WROS LLVM 23.1.5。IR 读取器需要支持 WROS 指针地址空间范围。MTE 构建先完成标量优化，再在栈数组生命周期已经开始的调用点构造切片参数，随后生成 Wasm 栈标签。使用 LLVM 构建目录时，传入其 llvm-config 及配套源码的头文件目录。

```sh
git clone https://github.com/UlteSoft/uwvm2-ros-sdk-v2.git wros-sdk
cd wros-sdk
git checkout --detach "$SOURCE_REVISION"
python3 -IB src/compilers/odin/verify_source.py
mkdir -p .tmp/odin
python3 -IB src/compilers/odin/build_host.py --host linux-x86_64 \
  --cxx clang++-20 --llvm20-config "$LLVM20_CONFIG" --llvm23-config "$WROS_LLVM_CONFIG" \
  --llvm23-include "$PWD/src/compilers/cc/llvm-project/llvm/include" \
  --frontend-link shared --output "$PWD/.tmp/odin/toolchain"
python3 -IB src/compilers/odin/package_release.py --toolchain "$PWD/.tmp/odin/toolchain" \
  --source-revision "$SOURCE_REVISION" --output "$PWD/.tmp/odin/packages"
```

交叉构建时，在构建机上运行 llvm-config，并用 `--llvm20-target-prefix` 和 `--llvm23-target-prefix` 指定两个目标 LLVM 目录。两个目录都从 `include/` 提供目标头文件，从 `lib/` 提供目标库。构建机 llvm-config 所属 LLVM 的版本、组件和可选系统依赖须与目标构建一致。传给 `--cxx` 的编译器启动命令负责选择目标 ABI 和 sysroot。打包器逐个核对 ELF 的宿主 ABI，再将两个归档写入该宿主的 `wrodin/` 目录。

发行包生产程序核对源码和可执行文件摘要，为修改过的 `odin` 和 `wros-odin-prepare-ir` 分别生成可复建的 tar.xz。公开安装器从所选 SDK 提交读取标准包源码，从 13 个 Debian 正式发行包中直接解出动态加载器和运行库。`host-libraries.json` 记录同一批归档的 URL、大小、摘要，以及实际 ELF 的路径和摘要。最终链接器和客户机 sysroot 来自配套 C 选项。[用户手册](../../../document/zh/languages/odin.md) · [宿主依赖清单](host-libraries.json)

开发时可以在 SDK 源码目录显式传入工具链。WASIp1 模式使用 C 选项中完整的 portable 工具链和对应配置。无宿主模式可通过 `--freestanding` 选择，需要显式导出 `_start`，最终模块不含导入。

```sh
python3 -IB src/compilers/odin/wrodin.py --sdk "$PWD" \
  --odin-toolchain "$PWD/.tmp/odin/toolchain" --toolchain "$C_SDK/share/toolchains/portable" \
  -o "$PWD/.tmp/odin/samples.wasm" -- src/examples/odin
```
