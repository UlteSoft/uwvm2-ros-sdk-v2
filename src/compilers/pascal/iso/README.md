# Standard Pascal for WROS

`wrpascaliso.py` translates a Pascal program through p2c 2.02.1 and uses the
WROS C compiler to produce a Core Wasm command. The default is
`wasm64_adm16-nothread-eh-mte`. `--target`, `--threads`, `--eh`, and `--mte`
change the selected profile. Each command links the runtime archive compiled
against that exact C sysroot.

Install with `python3 install.py install --language pascal --platform generic`.
Run the installed `bin/wrpascaliso.py app.pas -o app.wasm` from a project directory.
For Xmake, set `UWVM_ROS_SDK_ROOT` to the Pascal installation prefix. Copy
`examples/pascal` into a separate directory and run the prefix's
`bin/xmake build` and `bin/xmake test` there. The profile can be selected with
`set_wros_profile`.

The package uses p2c 2.02.1 with explicit wasm32 and wasm64 C data layouts.
`upstream.json` records the source. The SDK's `build_host.py` builds the
translator with a native toolchain or a cross compiler for its Linux host.
The runtime builder produces all 16 release profiles in one prefix. Hosts with
matching C sysroot receipts can share the same Wasm runtime archive. An
explicit `--target` selects one runtime profile from the supplied C SDK.

```sh
python3 -B wrpascaliso.py --sdk "$C_SDK" --build-sysroots -o "$PASCAL_RUNTIME"
python3 -B wrpascaliso.py --sdk "$C_SDK" --runtime-root "$PASCAL_RUNTIME" \
    --p2c "$P2C" --p2c-home "$P2C_HOME" app.pas -o app.wasm
```

This frontend supports the Pascal dialects handled by p2c. Free Pascal units,
Object Pascal projects, and language-level threads have separate requirements.
For no-EH builds the upstream `FAKE_TRY` mode leaves runtime escapes with
process-exit behavior. The edited runtime files and license accompany this
compiler source.
