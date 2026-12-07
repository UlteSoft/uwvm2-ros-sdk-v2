# Odin

Linux 二进制安装项提供修改后的 Odin 前端、WROS LLVM IR 辅助程序和 Odin 标准包。x86_64、i686、AArch64、ARM 软浮点和 ARM 硬浮点各有独立的宿主可执行文件。安装器从 Debian 下载对应架构的 ELF 依赖，使用配套的 WROS C 安装项进行 Wasm 代码生成、链接并提供 wasi-libc。

```sh
set -e
SDK_COMMIT=192d02ec5d0eec2648e27e2d4d4dfadef88a6626
mkdir -p .tmp
export TMPDIR="$PWD/.tmp"
if ! curl -fsSL --retry 2 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$SDK_COMMIT/install.py" -o install.py
then
    curl -fsSL --retry 2 -H 'Accept: application/vnd.github+json' \
        'https://api.github.com/repos/UlteSoft/uwvm2-ros-sdk-v2/git/blobs/b75923d083c5a5628a23425e0964a42b7d938b59' -o .tmp/installer-blob.json
    python3 -IB -c 'import base64, json, pathlib; blob = json.loads(pathlib.Path(".tmp/installer-blob.json").read_bytes()); pathlib.Path("install.py").write_bytes(base64.b64decode(blob["content"]))'
fi
echo 'd445443ca14cacf08fbbe90c79f80500eb09200363c1f18b1525707d906e6a53  install.py' | sha256sum -c -
python3 -IB install.py install --commit "$SDK_COMMIT" --language odin --platform generic --prefix "$PWD/wros" > selection.json
UWVM_ROS_SDK_ROOT=$(python3 -IB -c 'import json; print(json.load(open("selection.json"))["directory"])')
export UWVM_ROS_SDK_ROOT
```

将示例复制到新项目目录。程序分配动态数组，将切片传给项目内另一个包，输出 `Odin sample total: 15`。

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/odin" ./odin-sample
cd odin-sample
"$UWVM_ROS_SDK_ROOT/bin/wrodin.py" -o samples.wasm -- .
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

用户项目按 Odin 的标准结构声明 `package main` 和 `main :: proc()`。传目录会编译整个包和它的本地依赖。传单个文件会使用 Odin 的 `-file` 语义。也可以列出包目录内全部直接子级 `.odin` 文件，或者用 `--collection sensors=/path/to/sensors` 添加命名集合。`-c -o package.o` 生成可重定位目标文件。

默认 ABI 为 `wasm64_adm16`，使用 64 位指针，开启 WasmMTE 和 Core 3.0 异常处理，采用单线程。`--target wasm32` 和 `--target wasm64` 选择普通内存。两个 64 位目标均使用 UWVM 的 64 位 Preview1 接口。`--target wasm64_adm16 --no-mte` 保留指针 ABI 并关闭内存标签。`--no-eh` 选择配套的无异常处理 C sysroot。Odin 语言本身没有 throw/catch 语法。Odin 默认分配器和 OS 堆使用所选 wasi-libc 的分配器。

示例使用 `odin-runtime` 查询，按实际导入授权参数、随机字节和控制台输出，无需预开宿主目录。程序可通过 `import "wros:ros"` 引入 SDK 生成的 ROS 声明，并按使用情况选择对应的宿主接口。

## 独立运行的 ADM 程序

独立程序通过 `proc "c" ()` 导出 `_start`。安装包中的 storage 示例将栈上数组传给读取全局权重的函数，在入口检查计算结果为 69。配套 Xmake 项目启用独立编译，并将线性内存上限设为八个 Wasm 页。[示例源码](../../../src/examples/odin/freestanding/storage.odin) · [Xmake 项目](../../../src/examples/odin/freestanding/xmake.lua)

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/odin/freestanding" ./odin-storage
cd odin-storage
"$UWVM_ROS_SDK_ROOT/bin/wrodin.py" --freestanding --target wasm64_adm8 --mte --max-memory-pages 8 -o storage.wasm -- storage.odin
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y -a wasm64_adm8
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

WasmMTE 至少需要四个被忽略的地址位。x86_64 验收还覆盖了开启 MTE 的 `wasm32_adm4` 和关闭 MTE 的 `wasm32_adm1`。需要 wasi-libc 的宿主环境程序使用已发布该 ABI 的 sysroot。
