# Lua

[简体中文](../../zh/languages/lua.md)

The Lua selection installs Lua 5.4.9 as a Core WebAssembly command for WASIp1. The host driver reads the project's declared source files and embeds their original bytes in the interpreter. The guest parses and executes them with Lua's own VM. Building or running a Lua application requires no guest directory mount.

```sh
python3 install.py --commit "$SDK_COMMIT" --prefix "$PWD/wros" install --language lua --platform generic
```

Set `UWVM_ROS_SDK_ROOT` to the Lua selection directory printed by the installer. Copy its `examples/lua` directory to a writable project location and run the following commands there. The example loads `telemetry.lua` with `require("telemetry")` and prints `Lua sample total: 15`.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --run int --entry main.lua -- main.lua telemetry.lua
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --entry main.lua --project-root . -o samples.wasm -- main.lua telemetry.lua
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

Use `--run aot` for the LLVM engine. For an explicit runtime tag policy, add `--memtag-mode checked`, `unchecked` or `no` to a run. The driver stages that run under the project's `.tmp` directory or a directory you select with `TMPDIR`. A single-file project needs only its filename. The shared interpreter also accepts a source stream on standard input.

```sh
printf 'print(_VERSION, 6 * 7)\n' | "$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --run int -
```

## Project files

Copy `examples/lua/inspect` from the installed Lua prefix to a writable directory. In that directory, run the installed `bin/xmake build` and `bin/xmake test`. The application sorts three alerts, traverses a cyclic Lua table and omits a private field from the output. The library is bundled with the example, so the project builds offline. [inspect.lua v3.1.3](https://github.com/kikito/inspect.lua/tree/691eea1fc6346be131e9749150976010f13e84f7)

Declare the entry and each additional `.lua` file in `add_files` or on the command line. Paths are relative to `--project-root`, which defaults to the sources' common parent directory. Xmake uses the project directory. `require("robot.motor")` can load either `robot/motor.lua` or `robot/motor/init.lua` through `package.path`. `loadfile` and `dofile` can load a declared file by its project path. Lua stack traces and `arg[0]` retain the entry's project-relative filename.

The guest uses the upstream base, coroutine, debug, I/O, math, OS, package, string, table and UTF-8 libraries. Direct filesystem I/O such as `io.open` uses the deployment's WASIp1 permissions. The local example grants no host directory. Preview1 has no shell, native dynamically loaded Lua modules or `tmpnam`. The Lua selection provides no ROS scene bindings.

## Runtime profiles

The default uses `wasm64_adm16`, Core 3.0, standard Wasm EH, MTE instrumentation and unshared memory. The published target names are `wasm32`, `wasm64` and `wasm64_adm16`. All three have `--eh` and `--no-eh` variants with either `--threads` or `--no-threads`. ADM16 has both `--mte` and `--no-mte`. The plain targets use untagged memory. The threaded variant uses bounded shared memory for the WASIp1 threads ABI. Lua coroutines work in the unshared variant.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrlua.py" --target wasm32 --no-eh --no-memory64 --entry main.lua -o plain.wasm -- main.lua telemetry.lua
```

The installed interpreters are in `shared/<triple>/<flavor>/lua.wasm`. A shared interpreter reads standard input by default. A deployment can also supply a guest filename followed by script arguments and preopen a directory containing that file. Packaged applications already contain their declared files.

## Offline rebuild

From the SDK source checkout, use a production WROS C selection containing the matching sysroots. The build checks the Lua source inventory and compiler inputs, then produces reproducible XZ archives and per-member SHA-256 manifests under `wasm32-wasip1/wrlua`, `wasm64-wasip1/wrlua` and `wasm64_adm16-wasip1/wrlua`. The installer verifies and unpacks those archives.

```sh
python3 -B src/runtimes/lua/build_runtime.py --sdk "$C_SDK" --work .tmp/lua-build --output .tmp/lua-packages
```

Use `--single .tmp/lua.wasm` in place of `--output` to rebuild one interpreter. It accepts the same target, threads, EH and MTE switches. EH builds use the SDK's native setjmp implementation. No-EH builds propagate Lua's protected errors and coroutine yields through compiler-generated return checks.
