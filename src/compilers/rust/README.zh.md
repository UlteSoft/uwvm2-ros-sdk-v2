# WROS Rust 编译器与 WASIp1 标准库

[English](README.md)

上游为 Rust 1.98.0，完整提交号 `88d9e12ae178fab0fb5cc050a94da85685d449ea`。可编辑的 Rust 编译器、LLVM 22 前端桥接、引导程序和标准库源码都在 `upstream`。发行版、引导工具链和许可证见 [UPSTREAM.json](UPSTREAM.json)。

`wrrs` 按程序入口和档位选择编译方式。Rust 编译器生成带 Rust 类型、panic 策略、地址掩码与插桩标记的 LLVM IR。SDK 修改版 LLVM 23 将这些 IR 编成 Core Wasm 目标文件，LLD 链接对应的 WASIp1 运行库。发布的 `.rlib` 已包含 Rust 元数据和对应档位的 Wasm 目标代码。

WASIp1 移植保留 Preview 1 的标量参数宽度。指针和长度参数采用客体 ABI 的位宽，64 位导入使用 WROS VM 注册的 `_wasm64` 名称。线程版按相应 C 运行库的 pthread 布局构建。

通过重复指定 `--secondary-memory` 定义模块本地附加内存。WASIp1、Rust 切片和线程堆仍使用主内存。声明格式、显式地址接口和示例见[选择 ROS 内存](../../../document/zh/ros-memory.md)。

## 可选 Wasm 指令

使用 `--no-simd` 选择标量路径。`--no-bulk-memory` 关闭应用中
`memory.copy` 和 `memory.fill` 的指令生成。线程版保留共享内存
初始化所需的 bulk-memory 指令。

使用 `--no-reference-types --no-eh` 生成兼容单表的编码，此时
默认关闭 Wasm GC。显式开启 `--gc` 需要引用类型。用已发行运行库
生成这种兼容编码时，链接器采用紧凑重定位并去除 DWARF。需要
`-g` 的构建可保留默认的引用类型设置。

## 在 Linux x86-64 重建

需要 Python 3.12 以上、原生 C/C++ 编译器、CMake、Ninja 和 GNU binutils。引导工具来自官方 Rust 1.97.1，摘要固定在 `upstream/src/stage0`。直接执行底层重建脚本前，先准备匹配的 SDK LLVM 和 C 运行库。源码安装器会准备这些输入。

```sh
python3 -I -B install.py rebuild --commit "$revision" --platform generic --language rust --prefix "$PWD/sdk"
```

开发时可用已构建的 Rust 编译器、SDK Clang、LLD、llvm-ar 和各档 WASIp1 C 运行库重建标准库。引导目录包含官方宿主 Rust 编译器和 Cargo。标准库编译在离线模式使用仓内依赖，逐档生成归档和校验记录。

```sh
python3 -I -B src/compilers/rust/build_sysroots.py \
    --sdk "$prefix" --rust-bin "$bootstrap_bin" \
    --work "$PWD/.tmp/rust-build" --output "$PWD/.tmp/rust-release" --matrix
```

重建时使用相同的编译器和 C 运行库。二进制安装器校验归档与其中各库的摘要后解包，应用编译直接链接已安装的预编译标准库。

要添加额外档位，先在前缀中准备匹配的 WASIp1 C 运行库，再用同一目标和开关构建单套 Rust sysroot。下面使用保留七个高位并开启 MTE 的 64 位 WASIp1 ABI。

```sh
python3 -I -B src/compilers/rust/build_sysroots.py --sdk "$prefix" --rust-bin "$bootstrap_bin" \
    --work "$PWD/.tmp/rust-build" --output "$prefix" --target wasm64_adm7 --mte --no-eh
python3 -I -B src/compilers/rust/bundle.py --sdk "$prefix" --target wasm64_adm7 --mte --no-eh
"$prefix/bin/wrrs" --sysroot "$prefix" --target wasm64_adm7 --mte --no-eh main.rs -o guest.wasm
```
