# WASIp1 上的 PHP 8.4.13

运行时包含上游 PHP 解析器、Zend 引擎、SPL、JSON、日期、哈希、PCRE 和 Fiber。上游完整提交为 `8bcf8ae1b31de9b8d832115d5a24fe1e5f0b500a`。构建前会核验所选源码及每个本地改动的摘要。[上游信息、许可证与改动](upstream.json) · [原始源码摘要](upstream.sha256)

构建器使用已安装的 WROS 编译器生成 Zend 和保留可恢复调用点的专用 wasi-libc。Binaryen 转换 Fiber 调用，并在启用 EH 的配置下输出标准 Wasm 异常处理。在带标签内存中，Fiber 将堆分配区的所有权转交给栈帧，编译器按帧管理标签。暂停保留各帧的标签。Fiber 结束时先从这些帧正常返回，再将存储区交还给堆分配器。

开启栈标签时，内置的 PCRE2 编译器为每次分支调用保留独立栈帧。遇到有多个备选分支的正则表达式，嵌套分组便能拿到当前分支长度变量的指针和标签。Composer 验收用这类表达式解析版本约束，并与原生 PHP 返回的版本逐项比对。

解释器可以读取标准输入，也能读取随应用封装的文件。项目文件保存在 Wasm 被动数据段内，PHP 通过只读流打开文件。包含文件时保留文件名，`require_once` 使用规范化的项目路径。

```sh
python3 -IB src/runtimes/php/build_runtime.py --cc-sdk "$WROS_C_SDK" \
  --wasm-opt "$PWD/.tmp/binaryen/bin/wasm-opt" --work "$PWD/.tmp/php-default" --jobs 6
```

[PHP 用户指南](../../../document/zh/languages/php.md) · [English](README.md)
