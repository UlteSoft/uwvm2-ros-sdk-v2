# WROS 解释器构建使用的 Binaryen

PHP 和 ECL 运行时都使用本目录下可编辑的 Binaryen version_133 源码。上游完整提交为 `fba5005a132d85d578be5bd010e0487ed8e2ce3e`。清单记录了入选上游文件的摘要、本地修改和新增文件。[改动与许可证](UPSTREAM.json) · [上游文件摘要](upstream.sha256)

二进制读写保留每个定义或导入内存的 ADM 位数和 WasmMTE 标志。中间表示为全部 24 条 WasmMTE 指令记录内存索引，操作数使用目标内存的地址类型。验证器核对掩码宽度、标签所需的至少四位、声明容量和操作数类型。Asyncify 转换保留访问检查、标签状态变化以及它们的执行顺序。

PHP 用 Asyncify 暂停和恢复线性内存中的 C 栈。在 ADM 上，转换会减少需要保存的局部变量并简化控制流，保留对原始基址取掩码后再加访存偏移的顺序。启用 EH 和标签清理时，构建工具先转换中间捕获区，再生成 Core 异常处理指令。安装所得 PHP 命令直接使用预编译 Wasm 解释器。

访问内存时，ADM 先屏蔽指针的扩展位，再加上访存指令的立即数偏移。优化器只有在常量加法保持扩展位不变时才把偏移合并到常量指针中。基址为变量时，优化器保留地址上的加法。解释器链接内存导入时会核对地址宽度、屏蔽位数和 MTE 标志。显式指定 ADM 位数为零的内存可以匹配普通内存。

只要已注册的实例仍可供后续模块导入，脚本运行器就保留定义该实例的模块及其外部接口。匿名模块也遵循此规则。

ECL 使用 `--spill-pointers` 把跨函数调用仍存活的 Wasm 局部值保存在栈上，供保守式垃圾收集器扫描。该转换根据线性栈所在内存的地址宽度选择栈指针类型、分配栈帧的减法及返回时的加法，并核对栈指针全局变量的类型。在 memory64 上保留完整 i64 地址，在 memory32 上使用 i32。[ECL 构建说明](../../runtimes/ecl/README.zh.md)

在项目磁盘中使用 CMake、Ninja、C++20 编译器及 LLD 构建工具，并验证线格式、地址折叠和跨模块内存导入。

```sh
cmake -S src/compilers/binaryen/upstream -B .tmp/binaryen -G Ninja \
  -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTS=OFF -DBUILD_SHARED_LIBS=OFF -DBUILD_LLVM_DWARF=ON
cmake --build .tmp/binaryen --target wasm-opt wasm-shell
python3 -IB src/qualification/php/binaryen_memory.py \
  --wasm-opt "$PWD/.tmp/binaryen/bin/wasm-opt" \
  --wasm-shell "$PWD/.tmp/binaryen/bin/wasm-shell" --work "$PWD/.tmp/binaryen-fixtures"
```

[English](README.md)
