# Tcl

[English](../../en/languages/tcl.md)

安装 Tcl 选项后可以把自己的 Tcl 项目打包成 Core Wasm 命令。客体内含 Tcl 8.6.18 解释器、TclOO、Tcl 模块、字符编码、消息目录和时区数据库。宿主命令把声明的文件写入 Wasm，运行时由客体解释器执行原始脚本。

## 从项目目录构建

从所选 SDK 提交下载根目录的 `install.py`，用 Python 3 执行。将 `UWVM_ROS_SDK_ROOT` 设为安装器输出的 Tcl 安装目录，在安装目录外的可写目录运行示例。

```sh
python3 install.py install --commit "$SDK_COMMIT" --language tcl --platform generic --prefix "$PWD/sdk"
cp -R "$UWVM_ROS_SDK_ROOT/examples/tcl" telemetry
cd telemetry
"$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --entry main.tcl --project-root . -o telemetry.wasm -- main.tcl telemetry.tcl
"$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --run int --entry main.tcl -- main.tcl telemetry.tcl
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

示例输出 `4 24`。单文件项目可直接传入脚本。多文件项目需指定入口并列出源码和资源。示例用 `[file join [file dirname [info script]] telemetry.tcl]` 取得同目录文件，二进制资源可用相同方式定位并以 `rb` 打开。项目位于只读卷 `wrtcl:/app`，脚本库位于只读卷 `wrtcl:/lib`。访问宿主文件和创建临时文件需要部署环境授予对应的 Preview1 目录权限。示例仅使用内嵌文件。

```sh
printf 'puts [expr {6 * 7}]\n' | "$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --run int -
```

在 Xmake 里单独声明脚本要读取的资源。例如，程序读取 `worker/datum.txt` 时，在 Tcl 脚本的声明旁加入 `add_files("worker/datum.txt", {rule = "uwrosv2.source"})`。

## 内存和线程

默认配置为 `wasm64_adm16`、开启 MTE 插桩与标准 Wasm EH、关闭线程。`--target` 可选 `wasm32`、`wasm64` 或 `wasm64_adm16`。每种目标各有 EH 开关与线程开关的独立解释器，ADM16 另可用 `--no-mte` 关闭插桩。运行已插桩程序时，`--memtag-mode no|unchecked|checked` 选择运行时的标签策略。程序位于安装目录的 `shared/<triple>/<flavor>/tclsh.wasm`。

线程档包含 Tcl Thread 2.8.13。脚本通过 `package require Thread` 加载。在各自独立的解释器之间，可以使用 `thread::send` 执行代码，也可以通过扩展的共享变量交换数据。部署环境需要授予 WASIp1 创建线程的权限。客体无法使用原生 TCP socket、子进程或原生动态 Tcl 扩展。

## 从源码重建解释器

在 SDK 源码目录内指定已安装的生产版 C SDK。构建器校验 Tcl 与 Thread 的源码索引，并输出客体及构建记录。开启线程且关闭 EH 时，还须用 `--wasm-opt` 指定 SDK 修改版 Binaryen 的可执行文件。

```sh
python3 -IB src/runtimes/tcl/build_runtime.py --sdk "$C_SDK" --target wasm64_adm16 --eh --mte --no-threads \
    --work .tmp/tcl-build --output .tmp/tcl-default/tclsh.wasm --receipt .tmp/tcl-default/production.json
```

将十六个有效配置各自构建到不同目录，把生成的构建记录传给 `src/runtimes/tcl/package_release.py --output bin/packages` 即可为三个指针 ABI 分别生成发行压缩包。打包程序会核验解释器字节、内存类型、脚本库数据段、源码版本和编译器记录。

开启线程并关闭 EH 的配置会为线程退出单独编译静态 libc。构建和打包都使用同一检出中的 `src/compilers/cc/wasi-libc` 与 `src/compilers/cc/policy/scalar_memory.c`。每个 ABI 的 `release.json` 在 `thread_libc_sources` 中记录这两份源码的 SHA-256，在相应成员的 `thread_libc_sha256` 中记录编译所得静态库的 SHA-256。
