# WASIp1 Free Pascal

[English](README.md)

`wrpascal` 使用 [upstream.json](upstream.json) 锁定的 Free Pascal 3.3.1 源码。SDK 默认的 `wasm64_adm16` 与 MTE 需要完成 Pascal 后端移植。当前验证用 `--target wasm32` 显式选择普通内存，启用 EH，关闭线程。`--no-eh` 和 `--threads` 选择对应的 RTL。普通串行客体已在 WROS INT、AOT 和 Wasmtime 上运行。

`--target wasm32_admN` 使用 SDK 的 `wasm-ld` 声明地址掩码内存，读取和写入时忽略地址的高 `N` 位。Pascal 指针及 `PtrUInt` 仍为 32 位。链接时，程序的栈、堆和静态数据必须能放入剩余的地址范围。可通过 `--wasm-ld` 指定同一套 SDK 的链接器。

```sh
wrpascal --target wasm32_adm4 --no-mte --no-eh -oadm4.wasm src/compilers/pascal/qualification/masking.pas
wrpascal --target wasm32_adm8 --no-mte --eh -dWROS_ADM8 -oadm8.wasm src/compilers/pascal/qualification/masking.pas
```

两种掩码宽度均验证了通过含高位扩展的指针读写同一个记录。线程客体在 Wasmtime 上启动了 WASIp1 工作线程，WROS 执行仍待通过。wasm64 目标和 MTE 插桩尚待移植。[构建步骤与上游来源](README.md#build-and-qualify)
