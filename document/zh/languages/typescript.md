# TypeScript 客体

使用 `--language typescript` 安装指定提交。安装器下载宿主的预编译工具、TypeScript 5.9.3 检查器和配套 JavaScript SDK。安装得到的 `wrts.py` 在严格模式下检查 ES2022 项目，用户可从自己的项目目录构建和运行。

```sh
python3 install.py install --commit "$WROS_SDK_COMMIT" --language typescript \
  --platform generic --prefix "$PWD/sdk" > install.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("install.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
cp -R "$UWVM_ROS_SDK_ROOT/examples/typescript" ts-app && cd ts-app
wrts.py main.ts filter.ts --ros-operation abi --build-receipt -o app.wasm
xmake f -c
xmake build
xmake test -j1
```

直接构建时先传入口文件，再传项目依赖，用 `--project-root` 指定多层目录的共同根。Xmake 用 `add_files` 声明源码，`set_wros_entry` 选择入口，`add_wros_operations` 声明 ROS 导入。工具先完成类型检查，再生成 Wasm。平台接口的声明和 JavaScript 实现来自同一安装选择。宿主分别授予 WASI 和 ROS 权限。

默认 ABI 是 wasm64 ADM16，开启 MTE 和 EH，关闭线程。16 档预编译解释器覆盖普通 wasm32、普通 wasm64、ADM16 插桩开关和独立的 EH、线程开关。普通 wasm32 可用 `--target wasm32 --no-mte`；带线程的 ADM16 可用 `--threads`。可选构建收据记录 TypeScript 输入、生成的 JS 模块、客体配置及 Wasm 摘要。[安装与 Xmake](../install-xmake.md)
