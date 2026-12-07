# Ada on WASIp1

The GNAT LLVM frontend compiles Ada packages and standalone Ada main procedures. The default ABI uses 64-bit pointers, sixteen ADM bits, four-bit MTE, Wasm EH and private memory. On a Linux x86_64 host the SDK installer verifies the official AdaWebPack compiler and binder, the WROS tools, and the precompiled Ada and C sysroots.

Build the installed standalone example from your project directory. The binder initializes the Shipments package before Manifest receives its first parcel.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/ada-standalone" manifest
cd manifest
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --main manifest.adb shipments.adb -o manifest.wasm
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y
"$UWVM_ROS_SDK_ROOT/bin/xmake" build manifest
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The example prints `parcels=47`. In a multi-unit Xmake target, list the source files with `add_files` and name the main procedure's source with `set_wros_entry`. A foreign C main uses `--c-main main.c` and runs the Ada binder's initialization and finalization. The example in `examples/ada` passes sixteen-byte parcel labels from C to GNAT's string hash.

Use `-c` for a single object and `--ali` for its GNAT library information. A freestanding reactor accepts pure packages with no elaboration code and explicit C exports. Add external Ada source directories using `-I`.

```sh
cd ..
cp -R "$UWVM_ROS_SDK_ROOT/examples/ada" parcel-labels
cd parcel-labels
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --c-main main.c parcel_keys.adb -o labels.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrada.py" --target wasm32_adm4 --reactor \
  --export parcel_label_hash --export parcel_address_bits parcel_keys.adb -o labels-core.wasm
```

The sixteen hosted profiles cover plain wasm32, plain wasm64, wasm64_adm16, and instrumented wasm64_adm16 with the thread and EH switches. The installed runtime archives are under `lib/ada`. GNAT reads its unit specifications and generic bodies from `include/sysroot/ada`. Object and freestanding builds also support other valid ADM widths. MTE instrumentation requires at least four masked bits. GNAT sets integer, pointer and word widths before Ada semantic analysis. Its `Long_Long_Float` is binary64. At C boundaries use a matching double precision type. WASI C long double uses binary128.

The AdaWebPack runtime supports local exception handlers and synchronous programs. Ada tasking and propagation of Ada exceptions across stack frames require a different runtime. The shared-memory and Wasm EH switches select the command ABI. The pinned upstream source and licenses are recorded in `src/runtimes/ada/upstream.json`.

For a source rebuild, use the SDK's LLVM 23.1.5 development tree with `src/compilers/ada/build_host.py`. Package the resulting `wros-ada-scoped-storage` with `src/compilers/package_native.py`. For each hosted profile run `src/runtimes/ada/build_runtime.py` with the official GNAT directory, the installed C SDK, and the two WROS IR tools. `src/runtimes/ada/stage_release.py` verifies the sixteen archives and collects the GNAT binding files for each pointer width. The producer sets the timestamps used in GNAT binding data and uses relative unit names so the build directory can change.
