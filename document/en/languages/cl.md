# Common Lisp

[简体中文](../../zh/languages/cl.md)

Select `common-lisp` (also `cl` or `ecl`) and platform `generic` to install ECL 26.5.5. Supply the full Git SHA of the SDK release in `SDK_COMMIT`. The binary installer verifies the compressed archive and each interpreter, then installs the packager, Xmake and the VM.

```sh
set -e
: "${SDK_COMMIT:?Set SDK_COMMIT to the full release commit}"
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

The example loads a second Lisp file, checks its result and prints `samples=4 weighted=105`. List each required file in `add_files`; ECL can use its relative pathname at run time. The command executes in a fresh WASIp1 directory on the project disk.

The default guest uses wasm64, ADM16, MTE, native Wasm EH and one thread. Use `--target wasm32`, `--target wasm64` or `--target wasm64_adm16 --no-mte` for the other three interpreter builds. For an instrumented guest, `--run int|aot --memtag-mode no|unchecked|checked` selects the runtime policy. [Source and build recipe](../../../src/runtimes/ecl/README.md)

To audit the installed images, run the following command from a writable project directory. Set `WROS_SRC` to the SDK source tree containing the verifier and `WASM_OPT` to the ADM/MTE-aware Binaryen executable. The report names all twelve missing profiles. This installation supplies the four single-threaded EH profiles.

```sh
python3 -IB "$WROS_SRC/src/qualification/interpreters/profiles.py" \
    --wasm-opt "$WASM_OPT" --require-full "$UWVM_ROS_SDK_ROOT"
```
