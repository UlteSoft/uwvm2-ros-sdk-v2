# TinyGo

安装 Go 后，在 Go 模块目录中运行 `wrgo --tinygo`。同一安装前缀提供标准 Go 后端、TinyGo 0.38.0 前端和 WROS LLVM 后端。[安装和示例](go.md)

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --tinygo . -o hello.wasm
```

TinyGo 在 wasm32 上使用 32 位 Go 字长，在 wasm64 上使用 64 位 Go 字长。默认的 `wasm64_adm16` 启用 MTE 和 EH。TinyGo 运行时使用单线程内存和保守垃圾回收。EH 档位允许最终未处理的 panic 抛出 Wasm 异常。

预编译发行提供 `wasm32`、`wasm64` 和 `wasm64_adm16` 的底层支持库。要使用其他 `wasm32_admM` 或 `wasm64_admM` 目标，先用 WROS C 源码构建工具生成匹配的 WASIp1 libc 和 compiler-rt，然后用 TinyGo 的 `build_runtime.py` 构建匹配的支持库。将包含 `libc.a`、`libclang_rt.builtins.a` 和 `libtinygo_runtime.a` 的档位目录传给 `--sysroot`。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrgo" --tinygo --target wasm64_adm8 --no-mte \
    --sysroot "$PWD/wasm64-adm8-sysroot" . -o hello.wasm
```

将安装后的 `examples/tinygo` 复制到外部目录即可运行 Xmake 构建和测试。[TinyGo 源码构建](../../../src/compilers/tinygo/README.md)
