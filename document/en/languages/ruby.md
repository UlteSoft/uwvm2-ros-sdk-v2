# Ruby with mruby

[简体中文](../../zh/languages/ruby.md)

The Ruby selection runs mruby 4.0.0 as a Core WebAssembly 3.0 WASIp1 command. The Python driver embeds the declared Ruby sources into the interpreter. The guest compiles those sources with mruby's parser and bytecode compiler, then executes them with its VM. The resulting application can run without mounting a host directory. [Upstream mruby 4.0.0](https://github.com/mruby/mruby/releases/tag/4.0.0)

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language ruby --platform generic
```

Set `UWVM_ROS_SDK_ROOT` to the Ruby selection directory printed by the installer. Copy its `examples/ruby` directory to a writable location and run these commands from the copy.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --run int .
"$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --entry main.rb --project-root . -o orders.wasm -- main.rb lib/order_book.rb
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The order book loads a class from `lib/order_book.rb`, groups quantities in a Hash, handles an invalid quantity and prints its sorted summary.

```text
rejected: units must be positive
orders: rice=5, tea=5; total=10
```

## Project files

A single `.rb` file can run directly. A project directory defaults to its `main.rb` and includes its `.rb` files recursively. For an explicit file list, use `--entry` to select the main program and `--project-root` to set its root. The default root is the files' common parent directory. In Xmake, declare the entry with `set_wros_entry` and the project files with `add_files`.

Use `require "lib/order_book"` for a project-root path or `require_relative "order_book"` for a file next to the calling Ruby source. Both accept a String with an optional `.rb` suffix. The loader retains each file's name for `__FILE__` and stack traces. A successful repeat import returns `false`. A failed import can be retried. Bare interpreters read Ruby source from standard input.

```sh
printf 'puts [2, 4, 6].map { |n| n * n }.join(", ")\n' | "$UWVM_ROS_SDK_ROOT/bin/wrruby.py" --run int -
```

Use `--run aot` for the LLVM engine. Add `--memtag-mode checked`, `unchecked` or `no` to choose the runtime tag policy for that invocation. The driver stages runs under the project's `.tmp` directory or the location specified in `TMPDIR`.

## Ruby implementation

This build includes the mruby core, BigInt, UTF-8 strings and upstream extensions for Array, Hash, String, Numeric, Fiber, Enumerator, Enumerable and `sprintf`. The command provides `ARGV`, `$0`, `print`, `puts` and `p`. Its project loader resolves Ruby source supplied at build time. Applications that depend on CRuby's native extensions, RubyGems, Bundler, `File`, sockets or a subprocess API need changes. Features provided by other mrbgems require a separately built interpreter.

## Guest profiles and offline rebuild

The default target is `wasm64_adm16` with MTE, Wasm EH and a single-threaded WASIp1 ABI. Choose `--target wasm32` or `--target wasm64` for ordinary pointers. `--no-mte` selects ADM16 without tags. Each address profile has thread-capable and single-threaded WASIp1 variants, with or without Wasm EH. The thread-capable ABI supplies shared Wasm memory. Ruby code can schedule cooperative Fibers. This build omits Ruby's `Thread` class, including `Thread.new`. Ruby `raise`, `rescue` and `ensure` work on both EH variants.

Installation checks and extracts prebuilt interpreters into `shared/<triple>/<flavor>/mruby.wasm`. For a source rebuild, use a production WROS C SDK with the corresponding sysroots, Python, host Ruby and Rake, a host C compiler and an archiver. From the SDK source checkout, run the producer offline.

```sh
python3 -B src/runtimes/mruby/build_runtime.py --sdk "$C_SDK" --work .tmp/mruby-build --output .tmp/ruby-packages
python3 -B src/runtimes/mruby/build_runtime.py --sdk "$C_SDK" --work .tmp/mruby-build --single .tmp/mruby.wasm
```

The producer checks the pinned mruby source files, builds upstream `mrbc` for the host, and embeds the portable core-library bytecode. The target C compiler builds the parser, code generator and VM for each guest profile. The producer records the compiler, sysroot and guest hashes with each of the three guest ABI archives. `--single` accepts the same target, thread, EH and MTE switches as the driver.
