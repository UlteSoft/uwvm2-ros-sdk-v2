# JavaScript with QuickJS

Select `js` or `javascript` to install QuickJS 2026-06-04. The binary installation downloads a prebuilt interpreter for each of the 16 guest profiles and the matching C toolchain for project-specific ROS imports. Set `WROS_SDK_COMMIT` to the full published SDK commit you want to install.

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

Use the installed Xmake example to build a project that imports the real ROS ABI version.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/js" scene && cd scene
xmake f -c
xmake build
xmake test -j1
```

The default is `wasm64_adm16` with EH and MTE enabled and threads disabled. Use `--target wasm32` or `--target wasm64` for ordinary memories. Each target has EH and thread switches. ADM16 also supports `--no-mte`. To run the same instrumented image with different VM tag policies, select `--memtag-mode no`, `unchecked` or `checked` with `--run`. Threaded interpreters expose QuickJS `Atomics` on typed arrays backed by a `SharedArrayBuffer`.

`wrjs.py` embeds UTF-8 modules in a passive data segment. An application may supply up to 127 extra modules with `--module sub/math.mjs=src/math.mjs`. Import them with normal ES module paths. In Xmake use `add_files` and `set_wros_entry`. The guest can call `console.log` and `print`. Its module loader resolves the files packaged in the application.

For ROS calls, import a domain such as `uwrosv2/capability` and select the individual functions with `--ros-operation abi` or `add_wros_operations("abi")`. The project link uses the matched prebuilt QuickJS archive and checks the emitted function signatures against the SDK contract. The host grants access to the resulting imports separately. An i64 operand is a JavaScript `bigint`. Keep the backing `ArrayBuffer` alive when passing an address obtained through `uwrosv2/memory`. A platform installation also supplies its own decoder and project under `examples/<platform>/js`. [Installation and Xmake](../install-xmake.md)
