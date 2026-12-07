# Odin

The Linux binary selection provides the modified Odin frontend, its WROS LLVM IR helper and the Odin standard collections. The compiler and helper are built for each of x86-64, i686, AArch64, ARM soft-float and ARM hard-float. The installer downloads the host-specific ELF dependencies from Debian and installs the matching WROS C selection for code generation, wasi-libc and linking.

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

Copy the example to a new project directory. It allocates a dynamic array, passes a slice to a local package and prints `Odin sample total: 15`.

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/odin" ./odin-sample
cd odin-sample
"$UWVM_ROS_SDK_ROOT/bin/wrodin.py" -o samples.wasm -- .
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

Use a regular `package main` with a `main :: proc()` procedure. A directory builds the whole Odin package with its local imports. A single file builds with Odin’s `-file` semantics. You can also list every sibling `.odin` file in one package or add a named collection with `--collection sensors=/path/to/sensors`. The driver accepts `-c -o package.o` for a relocatable object.

The default ABI is `wasm64_adm16` with 64-bit pointers, WasmMTE and Core 3.0 exception handling enabled. Commands are single-threaded. `--target wasm32` and `--target wasm64` select ordinary memory. The 64-bit targets use UWVM’s 64-bit Preview1 imports. `--target wasm64_adm16 --no-mte` keeps the pointer ABI and uses untagged memory. `--no-eh` selects the matching C sysroot. Odin has no language-level throw/catch. Odin’s default allocator and the OS heap use the selected wasi-libc allocator.

The example’s `odin-runtime` query grants the WASI calls used for arguments, random bytes and console output. It runs without a preopened directory. Use `import "wros:ros"` for the SDK’s generated ROS bindings and select the corresponding host interfaces for the program.

## Freestanding pointer layouts

A freestanding Odin package exports `_start` as `proc "c" ()`. The installed storage example passes a stack array to a function that reads global weights. Its entry checks that the result is 69. Its Xmake project enables freestanding compilation and limits linear memory to eight Wasm pages. [Example source](../../../src/examples/odin/freestanding/storage.odin) · [Xmake project](../../../src/examples/odin/freestanding/xmake.lua)

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/odin/freestanding" ./odin-storage
cd odin-storage
"$UWVM_ROS_SDK_ROOT/bin/wrodin.py" --freestanding --target wasm64_adm8 --mte --max-memory-pages 8 -o storage.wasm -- storage.odin
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -y -a wasm64_adm8
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

WasmMTE needs at least four ignored bits. x86-64 qualification also exercised `wasm32_adm4` with MTE and `wasm32_adm1` without MTE. Hosted programs require a published wasi-libc sysroot for their selected ABI.
