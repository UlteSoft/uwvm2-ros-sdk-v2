# Tcl

[简体中文](../../zh/languages/tcl.md)

The Tcl selection installs Tcl 8.6.18 as a Core Wasm command. The interpreter, TclOO, Tcl modules, encodings, message catalogs and time zone database travel with the application. The host command embeds the project's declared files. The guest executes the original Tcl scripts.

## Build a project

Download the root `install.py` for the SDK commit and run it with Python 3. Set `UWVM_ROS_SDK_ROOT` to the Tcl selection directory printed by the installer. Run the example from a writable directory outside that installation.

```sh
python3 install.py install --commit "$SDK_COMMIT" --language tcl --platform generic --prefix "$PWD/sdk"
cp -R "$UWVM_ROS_SDK_ROOT/examples/tcl" telemetry
cd telemetry
"$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --entry main.tcl --project-root . -o telemetry.wasm -- main.tcl telemetry.tcl
"$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --run int --entry main.tcl -- main.tcl telemetry.tcl
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The example prints `4 24`. A single script needs only its filename. For a multi-file application, pass the entry and each source or asset. The example resolves its sibling with `[file join [file dirname [info script]] telemetry.tcl]`. Use the same pattern for binary assets, then read them with an `rb` channel. The project resides under `wrtcl:/app` and the installed script library under `wrtcl:/lib`. Both volumes are read-only. Access to host files and temporary files follows the deployment's Preview1 directory capabilities. The example grants no host directory.

```sh
printf 'puts [expr {6 * 7}]\n' | "$UWVM_ROS_SDK_ROOT/bin/wrtcl.py" --run int -
```

Declare non-script assets explicitly in Xmake. For a script that reads `worker/datum.txt`, use `add_files("worker/datum.txt", {rule = "uwrosv2.source"})` alongside the Tcl scripts.

## Memory and threads

The default is `wasm64_adm16` with MTE instrumentation, standard Wasm EH and an unshared memory. Choose `wasm32`, `wasm64` or `wasm64_adm16` with `--target`. Both EH settings and both thread settings have separate interpreters. ADM16 additionally supports `--no-mte`. For an instrumented application, `--memtag-mode no|unchecked|checked` selects the VM policy when running. The images live under `shared/<triple>/<flavor>/tclsh.wasm`.

Threaded builds include Tcl Thread 2.8.13. Scripts load it with `package require Thread`. Each worker has a separate Tcl interpreter. Use `thread::send` for interpreter evaluation or the extension's shared variable commands for data exchange. The deployment must grant WASIp1 thread creation. Native TCP sockets, subprocesses and dynamic native Tcl extensions are unavailable in this guest.

## Rebuild an interpreter

From the SDK source checkout, provide a matching installed production C SDK. The builder verifies the Tcl and Thread source indices and writes the guest and its producer receipt. A threaded no-EH build also requires the SDK's modified Binaryen `wasm-opt` supplied with `--wasm-opt`.

```sh
python3 -IB src/runtimes/tcl/build_runtime.py --sdk "$C_SDK" --target wasm64_adm16 --eh --mte --no-threads \
    --work .tmp/tcl-build --output .tmp/tcl-default/tclsh.wasm --receipt .tmp/tcl-default/production.json
```

Rebuild all sixteen supported profiles in separate output directories and pass their receipts to `src/runtimes/tcl/package_release.py --output bin/packages` to create the three guest ABI archives. The release packager verifies the interpreter bytes, guest memory type, library segment, source revisions and compiler receipts.

Threaded no-EH builds compile a private static libc for thread exit. Use `src/compilers/cc/wasi-libc` and `src/compilers/cc/policy/scalar_memory.c` from the same checkout when building and packaging. Each ABI's `release.json` records their SHA-256 digests in `thread_libc_sources` and the resulting archive digest in the corresponding member's `thread_libc_sha256`.
