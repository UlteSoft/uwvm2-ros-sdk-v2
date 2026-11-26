# 从 Wasm 模块导入函数和内存

在独立工程目录中使用已安装的 `wrwat` 分别汇编各模块，先构建提供方。汇编调用方时，wrwat 读取提供方已经链接的二进制文件。运行时，VM 以同一 `app.<id>` 名称加载该文件。任何能生成受支持 Core Wasm 模块的工具链都可以构建提供方。

将以下提供方保存为 `pool.wat`。它导出一块普通 memory32、一块无标签的 ADM memory64、一块带标签的 memory64 和一个函数。

```wat
(module
  (memory (export "samples") 1 2)
  (memory (export "masked") i64 1 3 (adm 9))
  (memory (export "tags") i64 1 2 (adm 4) (mte))
  (func (export "next") (param i32) (result i32)
    (i32.add (local.get 0) (i32.const 1))))
```

将调用方保存为 `reader.wat`。其第一个本地定义的函数读写导入的内存并调用提供方。标签指令通过内存名称选择实际所有者，使用该所有者的标签布局。

```wat
(module
  (import "app.pool" "next" (func $next (param i32) (result i32)))
  (import "app.pool" "samples" (memory $samples 1 2))
  (import "app.pool" "masked" (memory $masked i64 1 3 (adm 9)))
  (import "app.pool" "tags" (memory $tags i64 1 2 (adm 4) (mte)))
  (func (export "_start")
    (i32.store8 $samples (i32.const 0) (i32.const 41))
    (if (i32.ne (call $next (i32.load8_u $samples (i32.const 0))) (i32.const 42))
      (then unreachable))
    (i32.store8 $masked (i64.const 0x8000000000000000) (i32.const 7))
    (if (i32.ne (i32.load8_u $masked (i64.const 0)) (i32.const 7))
      (then unreachable))
    (if (i64.ne (memtag.extract $tags (memtag.insert $tags (i64.const 0) (i64.const 3)))
                (i64.const 3))
      (then unreachable))))
```

将 SDK 的 `bin` 加入 `PATH`，然后汇编并运行。

```sh
wrwat pool.wat --target wasm32 --memory64 -o pool.wasm
wrwat reader.wat --target wasm32 --memory64 -o reader.wasm --build-receipt \
  --guest-import app.pool pool.wasm next \
  --memory-import 0 app.pool samples pool.wasm \
  --memory-import 1 app.pool masked pool.wasm \
  --memory-import 2 app.pool tags pool.wasm
uwvm2-ros --wasm-policy-global parser.baseline wasm3 --wasm-policy-global parser.memory64 on \
  --wasm-preload-library pool.wasm app.pool --wasm-set-start-func 0 --run reader.wasm
```

每个 `--guest-import MODULE PEER.wasm FUNCTIONS` 按名称选择函数导出。可用逗号分隔多个名称，或重复指定选项。汇编器分别验证 Core 模块，并跨模块比较完整 Wasm 函数类型，包括多个返回值和带类型的引用。提供方必须在本模块中定义所选函数，调用方必须实际导入该函数。

每个 `--memory-import INDEX MODULE FIELD PEER.wasm` 按最终 Wasm 内存索引选择一项内存导入。内存索引从零开始，导入的函数使用独立的索引空间。提供方必须在本模块中定义并导出对应内存。位宽、忽略地址位数、MTE 标志、共享属性、页大小、最小页数和可选的最大页数都须一致。显式 64 KiB 页与默认页大小等价。为每个导入的内存索引重复传入选项，也可以把同一个导出绑定到两个索引。同一别名对应一个提供方文件。`app.` 后的应用标识以小写 ASCII 字母起始，可包含小写字母、数字、下划线和连字符，最长 63 个字符。

Core 3 的默认目标为 `wasm64_adm16`。两种目标均可带 `_admN` 后缀，要求 0 ≤ N < 位宽。本例的 `--target wasm32` 选择 32 位导入 ABI，`--memory64` 允许模块声明两块 64 位内存。每条 WAT 内存声明决定实际位宽、ADM 忽略位数和 MTE 标志。带标签的内存至少需要四个忽略位。请对所选内存使用 `memtag.extract`、`memtag.insert`、`memtag.tagbits` 和 `memtag.startbit` 获取或操作其实际标签布局。使用共享内存时传入 `--threads`，显式指定页大小时传入 `--custom-page-sizes`。

`reader.wasm.wros-wat.json` 的 `address_bits` 记录目标 ABI 位宽，`memory64` 记录实际特性开关。回执也记录汇编结果摘要、`memories` 中全部导入及本地定义内存的实际声明、每个所选提供方的 SHA-256、导入函数签名以及各导入索引的内存类型。部署时按此摘要绑定提供方。guest 导入可与 `--ros-operation`、`--wasip1-import` 同时使用。导入 `wasi.thread-spawn` 的调用方在两种目标上均使用签名 `(param i32) (result i32)`，并通过 `--threads --shared-memory MODULE FIELD` 选择有上限的共享内存所有者。VM 按模块检查原生导入权限。

[WebAssembly 文本工程](languages/wat.md) · [English](../en/wat-guest-imports.md)
