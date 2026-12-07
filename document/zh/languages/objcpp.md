# Objective-C++

[具名宽度指针、次级内存与导入](../cfamily-linear-memories.md)

`wrocxx` 使用所选 SDK 的 GNUstep 和 WROS 头文件，将 `.mm` 源码编译成 Core Wasm。默认配置为单线程 `wasm64_adm16`，开启 WasmMTE 插桩和标准 Wasm EH。使用 `--target wasm32` 或 `--target wasm64` 选择普通内存。在 ADM16 目标上可分别选择 `--threads`、`--no-mte`、`--no-eh`。启用 EH 时使用 GNUstep libobjc2 和 libc++abi 展开标准 Wasm 异常。同一条命令可编译并链接按各自语言处理的 `.m`、`.mm` 和 `.cc` 翻译单元。先前的执行结果按各自的编译器与 VM 版本记录。[发行配置](../cfamily-release.md) · [GNUstep 验收记录](../../qualification/objc-library-matrix.json)

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrocxx" --platform generic --reactor --export _start main.mm -o scene.wasm
```
