# Go

选择安装 Go 即可取得两个编译后端。`wrgo` 默认使用 Go 1.24.2。`wrgo --tinygo` 选择 TinyGo 前端。

```sh
python3 install.py install --language go --platform generic --prefix "$PWD/sdk"
```

将 `UWVM_ROS_SDK_ROOT` 设置为安装器输出的 `directory`。在含有自己 `go.mod` 和 `main` 包的项目目录中可以直接编译，也可以复制安装附带的示例。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go . -o hello.wasm
cp -r "$UWVM_ROS_SDK_ROOT/examples/go" go-example
cd go-example
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

默认使用 Core 3.0 和 `wasm64_adm16`，开启 MTE 和 Wasm EH，关闭线程。预编译标准库覆盖 `wasm32`、`wasm64` 和 `wasm64_adm16` 的 EH 开关组合。ADM16 同时提供开启和关闭 MTE 的档位。`--no-mte` 保留所选 ADM 位数。当前 Go 客体运行时为单线程。

用 `--simd` 或 `--no-simd` 控制 SIMD，用 `--bulk-memory` 或 `--no-bulk-memory` 控制复制和填充指令。标准 Go 为每种组合提供匹配的预编译标准库。打开 SIMD 后，标准 Go 的字节序列相等比较会使用向量指令。两个后端默认开启批量内存，TinyGo 默认开启 SIMD。

TinyGo 接受 `--[no-]reference-types` 和 `--[no-]wasm-gc` 来配置 LLVM 目标特性。标准 Go 和 TinyGo 的垃圾回收都在线性内存内运行，VM 可以独立控制 Core Wasm 的提案开关。

通过 `--target wasm32_admM` 或 `--target wasm64_admM` 可选其他 ADM ABI。忽略位数必须小于内存索引位宽。MTE 插桩要求至少四个 ADM 位。链接器验证初始内存能否容纳在剩余地址位中。对于自定义 ABI，Go 编译器在构建应用时用已安装的固定版本源码生成匹配的标准包。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go --target wasm32_adm4 . -o adm4.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --go --target wasm64_adm8 --no-mte . -o adm8.wasm
```

两种线性内存宽度下，标准 Go 的 `int`、`uintptr` 和 Go 指针均为 64 位。类型化外部指针和 Preview1 记录随所选内存索引位宽变化。用 `wrgo --print-target` 查看这两种位宽。MTE 档位对堆分配和动态 goroutine 栈着色。`defer` 和 `recover` 沿用 Go 语义。EH 档位的最终未处理 panic 抛出 Wasm 异常。

安装时选择平台绑定和对应示例。[ABB ROS 1](../../../include/u2rosv2/platform/abb/go/README.md) · [Franka ROS 2](../../../include/u2rosv2/platform/franka/go/README.md)

参阅 [Go 源码构建](../../../src/compilers/go/README.md) 和 [TinyGo 指南](tinygo.md)。
