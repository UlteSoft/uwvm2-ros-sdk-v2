# Python projects with CPython 3.14.8

The CPython source producer builds a Core WASIp1 interpreter and a matching static library. It defaults to `wasm64_adm16`, MTE instrumentation and Wasm EH with threads disabled. The release catalog has four plain wasm32 profiles, four plain wasm64 profiles and eight wasm64 ADM16 profiles. Only the ADM16 profiles allow instrumentation. The Python interpreter runs application code inside the VM.

## Building a user project

The following commands use the SDK revision verified on Linux i686. Run them from a writable project directory. The installer prints the absolute language prefix in its `directory` field.

```sh
revision=850e36db2ed38bd48c832f9298ab5bbb8983925e
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp"
export XMAKE_TMPDIR="$TMPDIR" XMAKE_GLOBALDIR="$TMPDIR/xmake-global"
curl -fL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py &&
  echo 'd445443ca14cacf08fbbe90c79f80500eb09200363c1f18b1525707d906e6a53  install.py' | sha256sum -c - &&
  python3 -IB install.py install --commit "$revision" --language python --platform generic --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
cp -r "$UWVM_ROS_SDK_ROOT/examples/py" example
cd example
"$UWVM_ROS_SDK_ROOT/bin/xmake" f -p wasm-wasip1
"$UWVM_ROS_SDK_ROOT/bin/xmake" build
"$UWVM_ROS_SDK_ROOT/bin/xmake" test
```

The example imports a sibling Python module and calls the SDK's `wr_abi()`. For a single-file script, `wrpy.py --run int myscript.py` uses the installed interpreter directly. The interpreter includes native CPython modules for CSV, Unicode character data, decimal arithmetic, packing, hashing and HMAC. Application imports use the guest's Python standard library.

The distribution stores prebuilt interpreter packages under `bin/packages/wasm32-wasip1/wrpy`, `bin/packages/wasm64-wasip1/wrpy` and `bin/packages/wasm64_adm16-wasip1/wrpy`. Each guest library records its target profile, sysroot closure and build compiler digest. During a project build, the SDK verifies that the guest library was built by the selected host compiler or the compiler recorded for that sysroot.

On Linux i686, SDK `850e36db2ed3` produced identical Wasm through the CLI and Xmake for a meter-settlement application. With VM `d80b603f9921`, INT passed in all three tag modes. AOT passed with `no` and `unchecked`. With `checked`, LLVM reported a buffer allocation failure during that application run.

The installed example above also built on i686. Its default `xmake test` ran both engines. INT printed `CPython 3.14.8 guest: package and ABI verified`. Checked AOT exited with `Buffer allocation failed`, so Xmake reported one of two tests passed.

## Building a profile

Run the producer in a private SDK staging tree containing the reviewed runtime source, the ABI contract and the public Python library. Supply the prefix of an installed WROS C SDK. `--from-source` is a developer build operation. A binary installation expands the prebuilt interpreter, library and generated headers.

```sh
python3 -IB src/runtimes/cpython/build_runtime.py --from-source \
  --sdk "$PYTHON_STAGE" --cc-sdk "$C_SDK" --work "$PWD/.tmp/cpython" \
  --target wasm64_adm16 --mte --eh --no-threads
```

The default interpreter is `shared/wasm64-wasip1/core3.0-eh-mte-adm16/cpython.wasm`. Use `--memtag-mode no`, `unchecked` or `checked` with `--run` to select the runtime tag policy for the same file.

The shared interpreter for each profile is under `shared/<triple>/<profile>/cpython.wasm`. The companion library is under `lib/<triple>/<profile>/cpython3.14/`. A linked project embeds its Python modules and declares its ROS imports. The shared interpreter reads one script from standard input, or reads it from a directory explicitly mounted with `--read-only-dir`.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrpy.py" --run int --memtag-mode checked main.py
"$UWVM_ROS_SDK_ROOT/bin/wrpy.py" --entry main.py -o application.wasm -- main.py samples.py
```

The producer checks the final module's memory layout and the signatures of its WASIp1 imports. Memory64 uses the WROS `_wasm64` Preview1 entry points. Threaded guests import a bounded shared memory. The runner supplies its owner and enables the WASI thread service for programs that request it.

## Earlier SDK revisions (`a524390d`)

The Linux x86-64 SDK installs a WebAssembly CPython interpreter, the target static library and an executable Python project packager named `wrpy.py`. Select `py` or `python` with platform `unitree` or `generic`. The guest compiles and executes Python source using CPython's parser, compiler, object model and import machinery. Host Python runs the SDK tools.

### Install an immutable revision

Start in a new working directory. The commands pin the public Unitree Python candidate used in the external projects below. The installer checks Git blob identities and LFS payload hashes. The selected prefix includes Xmake, uwvm2-ros, the private Wasm C backend and the inputs needed to link projects offline.

```sh
mkdir -p .tmp
export TMPDIR="$PWD/.tmp" TMP="$PWD/.tmp" TEMP="$PWD/.tmp"
export XMAKE_TMPDIR="$TMPDIR" XMAKE_GLOBALDIR="$TMPDIR/xmake-global"
revision=a524390de584d690d773ab0fe09142f0bcb4d4fd
curl -fL --retry 3 "https://raw.githubusercontent.com/UlteSoft/uwvm2-ros-sdk-v2/$revision/install.py" -o install.py
python3 -I -B install.py install --commit "$revision" --language python --platform unitree --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
export PATH="$UWVM_ROS_SDK_ROOT/bin:$PATH"
unset WROS_VM XMAKE_PROGRAM_DIR
```

### Run one file with the shared interpreter

`shared/wasm32-wasip1/core3.0-eh-mte/cpython.wasm` is an executable WASI command. Its initial argument selects a guest script filename. With no script argument or with `-`, the interpreter reads Python source from stdin. The host helper below feeds the file into the same installed Wasm module on each invocation. The project working directory must be writable for the execution snapshot.

```sh
cat > measure.py <<'PY'
import math
import sys

class Series(list):
    def magnitude(self):
        return math.sqrt(sum(value ** 2 for value in self))

assert sys.version_info[:3] == (3, 14, 8)
print(Series([3, 4]).magnitude())
PY
wrpy.py --run int measure.py
wrpy.py --run aot measure.py
```

The local stdin runner explicitly enables args, console reads and writes, console metadata, clocks and process exit. It installs an empty environment and zero directory preopens. Its exact Preview1 allow and deny entries are derived from the module's imports. Starting a script by guest pathname has a known failure at this revision. With synchronous MTE and a read-only directory preopen, a one-line print script exited with status 120. In a diagnostic run with runtime tagging disabled, the script could read a file. Importing a sibling module still failed during directory enumeration. Use the packaged project below for multiple files. [Revision evidence](../../qualification/unitree-a524390d.json)

### Package a project outside the SDK

```sh
cp -R "$UWVM_ROS_SDK_ROOT/examples/unitree/py" my-unitree
cd my-unitree
wrpy.py --entry main.py --project-root "$PWD" --ros-operation abi --ros-operation capability.open main.py vectors.py -o direct.wasm
xmake build
xmake test -j1
```

Declare each source with `add_files`, the entry with `set_wros_entry`, and each ROS import with `add_wros_operations`. The packager stores source bytes and their package paths in the linked command. The guest compiles each application module on import. Include a parent package's `__init__.py` for dotted application imports. The generic example uses `collections.Counter`, a generator and a second Python file. The Unitree example exercises permission denial and checks Go2 and HG samples against four Fast-CDR fixtures. The independent `prove.py` entry starts both copies of the shared interpreter and tests an external Xmake project.

```sh
python3 -I -B "$UWVM_ROS_SDK_ROOT/examples/unitree/py/prove.py" --sdk "$UWVM_ROS_SDK_ROOT" --work "$TMPDIR"
```

### Runtime and ABI

At that revision, the default target had one unshared wasm32 memory, Core 3.0, standard exception handling and packed WasmMTE. The `--memory64` and `--no-memory64` options select the VM grammar for this memory32 command. Memory64 output, shared threads, other core baselines, alternate optimization profiles, and EH- or MTE-disabled variants are outside this release. The public source rebuilt offline. The rebuilt and downloaded interpreters both ran a stdin script under INT and AOT. The two interpreters and static libraries had different hashes. Guest Python exceptions ran successfully. The modules also validate with native Wasm EH disabled.

The standard library consists of the pinned release's selected pure-Python modules, CPython's bootstrap and built-in extensions, and the statically chosen extensions in the source recipe, including `math`, `_struct`, `array`, `_json` and `_random`. Imports requiring an unavailable native extension fail in the guest. Native wheels, subprocesses and dynamically loaded host libraries are outside this build. The isolated configuration ignores host environment variables and user site packages.

Each of the 163 registered ROS imports has a function in its domain under `include/u2rosv2/universal/py/uwrosv2`. For example, `uwrosv2.capability.wr_capability_open(memory, offset, size, output)` takes the identical four integer operands as the core import. Its docstring covers the checked alias, buffer lifetime, grant, status and handle-slot semantics. Allocate a `uwrosv2.Buffer` to obtain a pinned writable view and its tagged guest address. Keep the buffer alive across all host access. The single-memory profile cannot satisfy the shared, unexported memory contract for module exchange operations. Selecting an import links that function into the module. Authority is supplied by the deployment. The shared standalone command carries no ROS imports.

The Unitree selection includes the pinned `unitree_api.msg`, `unitree_go.msg` and `unitree_hg.msg` classes. Each supports `Message.from_cdr(payload)` and `message.to_cdr("little")` or `message.to_cdr("big")`. The 43 schemas include nested records, fixed arrays, sequences and UTF-8 strings. The codec supports plain XCDRv1 with zero encapsulation options and an explicit byte limit, initially 4 MiB. It rejects other representations, truncation and trailing bytes. Python float conversions can normalize signaling NaN payloads. The fixtures cover the 1,180-byte Go2 and 2,092-byte HG LowState messages in both byte orders. The bundled adapter processes message bytes locally. Device access requires a separately authorized provider. [Unitree ROS 2 v0.3.0 message definitions](https://github.com/unitreerobotics/unitree_ros2/tree/66ae09858245ac3d2231c0cc209e36a88f8d7d03/cyclonedds_ws/src/unitree)

### Rebuild the interpreter

To rebuild the pinned historical release, use `install.py rebuild --jobs 2` with the matching root installer, SDK revision, selection and prefix. The SDK selects the editable 3.14.8 tree, builds a native freezer from that release, then compiles the Wasm target with the packaged compiler and WASI sysroot. A Linux host C toolchain with libc development headers, GNU Make and the CPython configure utilities is required. The source installation writes its own archive, generated headers and shared command. Local MTE allocator and WASI clock changes are recorded with their upstream hashes.

The binary selection publishes `lib/wasm32-wasip1/cpython3.14/libpython3.14.a`. Its producer receipt retains the original compiler and closure hashes. The separate shared-command receipt records the SDK linker inputs, import types and final module hash for this release. The two producer identities can be inspected independently. [Source inventory](../../../src/runtimes/cpython/upstream.json)
