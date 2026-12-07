# TypeScript guests

Install `--language typescript` at the desired SDK commit. The installer fetches the precompiled tools for the host, the TypeScript 5.9.3 checker and the matching JavaScript SDK. It installs the strict ES2022 compiler command `wrts.py`. A project builds and runs from its own directory.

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

Give the entry module first, then its project dependencies. Use `--project-root` to preserve nested paths. In Xmake declare files with `add_files`, select the entry with `set_wros_entry` and name ROS imports with `add_wros_operations`. Type checking completes before the guest is written. Imports use the selected platform's declarations and JavaScript implementation. WASI and ROS permissions are granted independently by the host.

The default profile is wasm64 ADM16 with checked-capable MTE, EH and one thread of execution. The 16 precompiled profiles cover ordinary wasm32 and wasm64, ADM16 with and without MTE, and independent EH and thread switches. To build a plain wasm32 guest, use `--target wasm32 --no-mte`. To select a threaded ADM16 guest, use `--threads`. The optional build receipt records the TypeScript inputs, emitted JS modules, actual guest profile and Wasm digest. [Installation and Xmake](../install-xmake.md)
