# 用 mruby 运行 Ruby

[English](../../en/languages/ruby.md)

Ruby 工具链提供 mruby 4.0.0 的 Core WebAssembly 3.0 WASIp1 命令。Python 驱动把工程声明的 Ruby 源文件嵌入解释器。运行时，客户机中的 mruby 解析器和字节码编译器编译源文件，由 mruby 虚拟机执行。生成的应用无需挂载宿主目录。[mruby 4.0.0 上游发行记录](https://github.com/mruby/mruby/releases/tag/4.0.0)

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language ruby --platform generic
```

将 `UWVM_ROS_SDK_ROOT` 设为安装器输出的 Ruby 工具链目录。把其中的 `examples/ruby` 复制到可写位置，在副本目录中运行以下命令。

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --run int .
"$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --entry main.rb --project-root . -o orders.wasm -- main.rb lib/order_book.rb
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

订单示例从 `lib/order_book.rb` 加载类，用 Hash 汇总数量，捕获数量无效的异常，然后按商品名排序输出。

```text
rejected: units must be positive
orders: rice=5, tea=5; total=10
```

## 工程文件

可直接运行单个 `.rb` 文件。指定目录时，默认入口为该目录的 `main.rb`，驱动会递归收集其中的 `.rb` 文件。显式列举多个文件时，用 `--entry` 指定入口，用 `--project-root` 指定工程根目录。缺省根目录为所有源文件的公共父目录。Xmake 工程用 `set_wros_entry` 指定入口，用 `add_files` 声明文件。

`require "lib/order_book"` 从工程根目录解析路径，`require_relative "order_book"` 从调用该方法的 Ruby 源文件目录解析路径。这两个方法接受字符串，可省略 `.rb` 后缀。`__FILE__` 和调用栈会保留文件名。重复加载已成功导入的文件返回 `false`，加载失败后可以重试。直接启动共享解释器时，它从标准输入读取 Ruby 源码。

```sh
printf 'puts [2, 4, 6].map { |n| n * n }.join(", ")\n' | "$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --run int -
```

`--run aot` 选择 LLVM 引擎。运行时可加 `--memtag-mode checked`、`unchecked` 或 `no` 指定标签策略。驱动在工程的 `.tmp` 目录或 `TMPDIR` 指定的位置创建临时文件。

## Ruby 实现范围

这个配置包含 mruby 核心、BigInt、UTF-8 字符串，以及 Array、Hash、String、Numeric、Fiber、Enumerator、Enumerable 和 `sprintf` 的上游扩展。命令提供 `ARGV`、`$0`、`print`、`puts` 和 `p`。工程加载器使用构建时提供的 Ruby 源文件。使用 CRuby 原生扩展、RubyGems、Bundler、`File`、套接字或子进程的应用需要移植。使用其他 mrbgem 的功能需要另行构建解释器。

## 客户机配置与离线重建

默认目标 `wasm64_adm16` 启用 MTE 和 Wasm EH，使用单线程 WASIp1 ABI。普通指针配置可选 `--target wasm32` 或 `--target wasm64`。ADM16 配合 `--no-mte` 可关闭标签。每种地址配置都有单线程和线程 ABI，也可分别选择启用或关闭 Wasm EH。线程 ABI 提供共享 Wasm 内存。此发行版的 Ruby 代码可用 Fiber 进行协作调度，无法通过 `Thread.new` 创建宿主线程。两种 EH 配置均保留 Ruby 的 `raise`、`rescue` 和 `ensure`。

安装器校验并解包预编译的解释器到 `shared/<triple>/<flavor>/mruby.wasm`。离线重建需要带相应 sysroot 的正式 WROS C SDK、Python、宿主 Ruby 与 Rake、宿主 C 编译器和归档工具。在 SDK 源码仓执行以下命令。

```sh
python3 -B src/runtimes/mruby/build_runtime.py --sdk "$C_SDK" --work .tmp/mruby-build --output .tmp/ruby-packages
python3 -B src/runtimes/mruby/build_runtime.py --sdk "$C_SDK" --work .tmp/mruby-build --single .tmp/mruby.wasm
```

生产器校验锁定的 mruby 源码，为宿主构建上游 `mrbc` 并嵌入可移植的核心库字节码。目标 C 编译器为各个客户机配置构建解析器、代码生成器和虚拟机。三个指针 ABI 各自的发行归档都附有编译器、sysroot 和客户机模块的散列记录。`--single` 接受与驱动相同的目标、线程、EH 和 MTE 开关。
