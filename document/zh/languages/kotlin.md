# Kotlin

[English](../../en/languages/kotlin.md)

Kotlin 选项从官方发行版安装 JetBrains Kotlin/JVM 2.2.21，并安装同一 SDK 提交的 Java 选项。WROS TeaVM C 后端将 JVM 字节码转换为 C，随后用 WASIp1 sysroot 链接 Core Wasm 模块。安装器在解包前核对归档的大小和 SHA-256。[上游编译器](https://github.com/JetBrains/kotlin/releases/tag/v2.2.21)

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language kotlin --platform generic
```

把安装结果中的 Kotlin 目录用作 `KOTLIN_SDK`。包名为 `example` 的 `src/example/Main.kt` 中，顶层 `main` 的 JVM 类名为 `example.MainKt`。每个额外的 JVM 库 JAR 分别通过 `--class-path` 指定。

```sh
"$KOTLIN_SDK/bin/wrkt.py" --main-class example.MainKt -o app.wasm src/example/Main.kt
```

默认客体使用 wasm64 ADM16、EH 和 MTE，单线程执行。可选的串行 ABI 为 `wasm32`、`wasm64` 和 `wasm64_adm16`。使用 `--no-eh` 或 `--no-mte` 选择对应的构建配置。Kotlin 程序可以直接调用 Java 的 scene 绑定。

将安装目录下的 `examples/kotlin` 复制到可写项目目录后运行 Xmake 示例。

```sh
export UWVM_ROS_SDK_ROOT="$KOTLIN_SDK"
xmake build
xmake test
```

在 Xmake 目标中用 `add_wros_classpaths("deps/library.jar", "build/classes")` 添加 JVM 依赖。路径相对于声明目标的 `xmake.lua`。使用 `System.nanoTime()` 的测试可以声明 `set_wros_test_queries("java-runtime", "monotonic-clock")`。读取日历时间的程序可另选 `realtime-clock`。

需要为 TeaVM 生成的 C 代码保留调试信息时，请传入 `-g`。应用的默认发行构建省略这部分行号表，临时生成目录也随之从应用的 DWARF 中消失。

在 32 位 ARM Linux 上，Kotlin 编译器、javac 和 javap 共用 SDK 为 TeaVM 设置的宿主 JVM 堆大小策略。这项设置在 armel、armhf 编译时生效，Wasm 的内存声明仍由客体 ABI 决定。
