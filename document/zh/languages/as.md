# AssemblyScript 客体

AssemblyScript 编译器从 `.ts` 源码生成 Core Wasm。应用导出 `_start(): void`，通过 `./uwrosv2/<功能域>` 引入 SDK 接口。编译器在最终 Wasm 中核对每个导入函数的模块名、名称和签名。

## 构建应用

所选 SDK 提交在当前宿主列出 AssemblyScript 时，可以用 `--language as` 安装。将 `UWVM_ROS_SDK_ROOT` 指向安装前缀，再把其中的 `examples/as` 复制到自己的工程目录。在工程中执行下面的命令。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --ros-abi --build-receipt -o guest.wasm
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test -j1
```

默认目标为 `wasm64_adm16`，开启 MTE 和 EH，关闭线程。构建记录包含生成的内存类型、编译器与客体的摘要，以及实际导入。需要 64 位引用和普通内存时，可以显式选择目标。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --target wasm64 --no-mte --ros-abi -o plain.wasm
```

`--target wasm32` 选择 32 位引用。`wasmN_admM` 中的 N 表示指针宽度，M 表示访问该内存时忽略的地址高位数。`--memory64` 可以为 wasm32 引用 ABI 独立启用指令集。当前 AssemblyScript 运行时支持单线程客体。EH 开关控制 Wasm 特性，语言层的 `try/catch` 和 ADM 源码映射尚未支持。

## 平台驱动

需要有界请求和应答缓冲区时，将安装目录的 `examples/<平台>/as` 复制到自己的工程。该示例的 Xmake 配置选择 `wasm32`、普通内存和 `as_driver = true`。也可在工程目录直接编译。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wras.py" main.ts --target wasm32 --no-mte --ros-driver -o guest.wasm
```

驱动暂存区使用一页固定的私有内存。使用源码定义的数据、堆对象或 ADM 内存时，选择通用应用模式。各宿主发行状态以相应提交的安装包和实机或 QEMU 执行结果为准。[安装与 Xmake](../install-xmake.md)
