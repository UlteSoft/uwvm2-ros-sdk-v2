# GNU R 项目

[English](../../en/languages/r.md)

在 generic 平台安装 GNU R 4.5.1 的 base 解释器。安装内容包括八种客体映像、项目打包器、Xmake 和宿主 VM。安装器校验下载包与解包后的 Wasm 文件摘要。以下命令固定使用五种 Linux 宿主均已匿名安装的提交。最后一条命令同时运行 INT 和 AOT。在 ARM 宿主上，可在示例项目内用 `"$UWVM_ROS_SDK_ROOT/bin/xmake" test readings/int` 单独运行已验收的解释器用例。

```sh
set -e
SDK_COMMIT=6f71005e5632cddf5b436b33fce5ac532bc1435a
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
if ! curl -fsSL --retry 2 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
then
    curl -fsSL --retry 2 -H 'Accept: application/vnd.github.raw+json' \
        'https://api.github.com/repos/UlteSoft/uwvm2-ros-sdk-v2/git/blobs/b75923d083c5a5628a23425e0964a42b7d938b59' -o .tmp/install.blob
    python3 -IB - <<'PY'
import base64
import json
from pathlib import Path

data = Path(".tmp/install.blob").read_bytes()
if data.lstrip().startswith(b"{"):
    data = base64.b64decode(json.loads(data)["content"])
Path("install.py").write_bytes(data)
PY
fi
echo 'd445443ca14cacf08fbbe90c79f80500eb09200363c1f18b1525707d906e6a53  install.py' | sha256sum -c -
python3 -IB install.py install --commit "$SDK_COMMIT" --language r --platform generic --prefix "$PWD/sdk" > selection.json
UWVM_ROS_SDK_ROOT=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
export UWVM_ROS_SDK_ROOT
cp -R "$UWVM_ROS_SDK_ROOT/examples/r" readings-project
cd readings-project
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

示例从二进制文件读取四个采样值，通过另一个 R 脚本计算加权和。它向同一个 RDS 文件写入更短的值，再检查文件长度和读回的内容。两种 Xmake 测试都应输出 `samples=4 weighted=528`。自己的项目可以在安装前缀外引用已安装的 `tools/xmake/ros.lua`，用 `set_language("r")` 选择 R、用 `set_wros_entry` 选择入口，用 `add_files` 声明脚本及静态数据。可以用 `set_runargs` 或 `xmake run` 给程序传参。

x86_64、i686、AArch64、ARM 软浮点和 ARM 硬浮点均在安装前缀外使用 CLI 和 Xmake 构建了示例，五种宿主生成的 Wasm 逐字节相同。五种宿主的 Xmake INT 均在断网环境返回预期结果，两个 x86 宿主的 Xmake AOT 也通过。三个 ARM 宿主使用系统 QEMU。每次安装均从空 Git 元数据缓存开始，并复用已通过 SHA-256 校验的发行包。

五宿主矩阵使用提交 `32feb498270b320f4ee2af98a59bff64d97b827f`。五台宿主各通过 27 项 INT 检查。x86_64 和 i686 的 CLI 与 Xmake 均通过 AOT 的三种 MTE 运行模式。AArch64、ARM 软浮点和 ARM 硬浮点在系统 QEMU 中运行相同 AOT 项目时，18 次执行均达到默认的 600 秒时限。

另一组 CLI 验收在 x86_64 和 i686 上逐一运行了八种 EH 映像，覆盖共享内存和插桩客体的三种 MTE 运行模式。两个宿主各有 24 项输出与原生 GNU R 逐字节相同，其中各有 18 项新执行，另外 6 项复用了同一安装提交与同一参数的记录。

## 打包与运行

```sh
WRR="$UWVM_ROS_SDK_ROOT/bin/wrr.py"
"$WRR" --entry main.R --project-root . -o readings.wasm -- main.R lib/calibration.R data/samples.bin
"$WRR" --run int --entry main.R -- main.R lib/calibration.R data/samples.bin --args "trial 1" --verbose
printf '%s\n' 'cat(6L * 7L, commandArgs(TRUE), "\n")' | "$WRR" --run int - --args first
```

传入单个目录会递归打包其中的普通文件，跳过 `.git`、`.tmp`、`.xmake`、`build` 和指定的输出文件。也可逐一列出脚本与任意格式的数据。默认入口为 `main.R` 或项目中唯一的 R 脚本；多脚本项目可显式指定任意已声明的 `.R` 或 `.r` 文件。客体使用相对于项目根目录的 UTF-8 路径。文件名各路径分量上限为 255 字节，完整相对路径上限为 4,000 字节，最终命令上限为 128 MiB。打包器拒绝符号链接、重复输入及项目根目录之外的文件。

输出映像包含 GNU R、启动文件、时区数据库、脚本和数据。客体在私有目录内释放项目，并从项目根目录开始运行。`file.exists`、`sys.source`、`readBin`、`tempfile`、`saveRDS` 等函数使用 R 自身的文件操作。`--args` 后的参数供 `commandArgs(trailingOnly = TRUE)` 读取，保留空字符串及以连字符开头的参数。用 `--run int -` 或 `--run aot -` 时，R 直接读取客体标准输入中的程序文本。

SDK 运行器在可写项目的 `.tmp` 下为每次执行新建私有目录，只把其中的 scratch 目录挂载为客体的 `/scratch`；运行结束时清理目录。授予的目录权限包括创建、读取、写入、枚举和清理。将单个 Wasm 复制到另一个可写目录后，可以单独运行。

```sh
python3 -IB "$UWVM_ROS_SDK_ROOT/tools/xmake/run_guest.py" readings.wasm \
    --engine int --core 3.0 --memory64 --adm --mte --eh --no-threads --query r-runtime \
    --r-arg="trial 2"
```

部署到其他 WASI 环境时，预打开私有的可写 `/scratch` 目录，或把 `TMPDIR` 指向其他以绝对路径预打开的私有目录。客体可执行文件名之后的参数会传给内嵌脚本。迁移时只需携带生成的 Wasm 文件。

## 配置与 R 包

默认配置为 Core 3.0、wasm64 ADM16、MTE 和原生 Wasm EH，关闭线程。发行包提供 wasm32、wasm64 及 wasm64 ADM16 三种 ABI，每种均有单线程和共享内存版本。ADM16 另有关闭 MTE 的版本。通过 `--target`、`--threads` 或 `--no-threads` 以及 `--mte` 或 `--no-mte` 选择构型。打包器的运行模式接受 `--memtag-mode no`、`unchecked` 和 `checked`。GNU R 的非局部退出通过原生异常处理实现，解释器要求启用 EH。

在 SDK 提交 `2228c88d7342406e8d176ce8f24731402efc16fc` 中，R 的共享内存模板缺少 WASIp1 线程入口。当前生产脚本在链接时保留 `wasi_thread_start(i32, i32)`，并从内存提供模块导入共享的 `env.memory`。替换发行包前仍须重建模板，并在 VM 中实际创建和运行线程。

安装的 R 包是 **base**，包括求值器、base 函数、PCRE2、序列化、压缩、内置 BLAS 和时区支持。`stats`、`utils`、`methods`、`compiler` 等标准配套包需要单独构建客体版本。[运行时源码与构建方法](../../../src/runtimes/r/README.zh.md) · [上游发行来源与修改摘要](../../../src/runtimes/r/upstream.json)
