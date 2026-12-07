# 使用 QuickJS 构建 JavaScript 客体

选择 `js` 或 `javascript` 安装 QuickJS 2026-06-04。二进制安装会下载 16 档预编译解释器和配套的 C 工具链。项目选择 ROS 导入时会用到这套工具链。将 `WROS_SDK_COMMIT` 设为要安装的 SDK 完整公开提交号。

```sh
mkdir -p js-work && cd js-work
curl -fL "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$WROS_SDK_COMMIT/install.py" -o install.py
python3 install.py install --commit "$WROS_SDK_COMMIT" --language js --platform generic \
  --prefix "$PWD/sdk" > install.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("install.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
mkdir app && cd app
printf '%s\n' 'console.log("wros-js", 7n * 6n)' > main.mjs
wrjs.py main.mjs -o app.wasm
wrjs.py main.mjs --run int
```

将安装包中的 Xmake 示例复制到项目目录即可构建。这个示例会调用真实的 ROS ABI 版本接口。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/js" scene && cd scene
xmake f -c
xmake build
xmake test -j1
```

默认 ABI 是 `wasm64_adm16`，开启 EH 和 MTE，关闭线程。使用 `--target wasm32` 或 `--target wasm64` 选择普通内存。每种 ABI 都能分别开关 EH 和线程，ADM16 也可用 `--no-mte` 关闭插桩。用 `--run` 运行同一份带插桩程序时，`--memtag-mode` 可选 `no`、`unchecked` 和 `checked`。线程档支持在 `SharedArrayBuffer` 的类型化数组上调用 QuickJS 的 `Atomics`。

`wrjs.py` 将 UTF-8 模块写入 Wasm 被动数据段。用 `--module sub/math.mjs=src/math.mjs` 可添加最多 127 个项目依赖，应用按 ES 模块相对路径导入。在 Xmake 中用 `add_files` 指定文件，用 `set_wros_entry` 选择入口。客体支持 `console.log` 和 `print`，模块加载器从随应用打包的文件解析依赖。

调用 ROS 时，从 `uwrosv2/capability` 等分域模块导入函数，通过 `--ros-operation abi` 或 `add_wros_operations("abi")` 逐项声明。在项目链接时，SDK 使用匹配的预编译 QuickJS 静态库，并按真实契约核对导入签名。运行时由宿主分别授权。i64 操作数使用 JavaScript 的 `bigint`。通过 `uwrosv2/memory` 取得地址后，在使用期间保留对应的 `ArrayBuffer`。安装指定平台后可从 `examples/<platform>/js` 复制该平台的解码示例。[安装和 Xmake](../install-xmake.md)
