# Common Lisp

[English](../../en/languages/cl.md)

选择语言 `common-lisp`（也可写 `cl` 或 `ecl`）和平台 `generic` 安装 ECL 26.5.5。将 SDK 发行版的完整 Git 提交号赋给 `SDK_COMMIT`。安装器下载压缩包，校验归档和各个解释器后安装打包工具、Xmake 和 VM。

```sh
set -e
: "${SDK_COMMIT:?请将 SDK_COMMIT 设为发行版的完整提交号}"
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
curl -fsSL "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
python3 -IB install.py install --commit "$SDK_COMMIT" --language common-lisp --platform generic --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')"
cp -R "$UWVM_ROS_SDK_ROOT/examples/cl" readings-project
cd readings-project
python3 -IB "$UWVM_ROS_SDK_ROOT/bin/wrcl.py" --entry main.lisp --project-root . -o readings.wasm main.lisp lib/readings.lisp
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

示例加载第二个 Lisp 文件，校验计算结果，输出 `samples=4 weighted=105`。在 `add_files` 中声明程序需要的文件，即可在运行时按相对路径读取。每次执行会在项目盘创建独立的 WASIp1 工作目录。

默认客体使用 wasm64、ADM16、MTE、原生 Wasm EH 和单线程。另外三种构建通过 `--target wasm32`、`--target wasm64` 或 `--target wasm64_adm16 --no-mte` 选择。带插桩的客体可通过 `--run int|aot --memtag-mode no|unchecked|checked` 切换运行时策略。[源码和构建方法](../../../src/runtimes/ecl/README.zh.md)

在可写的项目目录执行下列命令可核验已安装的解释器。将 `WROS_SRC` 设为包含核验工具的 SDK 源码目录，将 `WASM_OPT` 设为支持 ADM/MTE 的 Binaryen 可执行文件。该安装包提供 4 个单线程 EH 档，报告会列出缺少的 12 档。

```sh
python3 -IB "$WROS_SRC/src/qualification/interpreters/profiles.py" \
    --wasm-opt "$WASM_OPT" --require-full "$UWVM_ROS_SDK_ROOT"
```
