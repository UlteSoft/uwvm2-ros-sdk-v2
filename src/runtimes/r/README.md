# GNU R 4.5.1

[简体中文](README.zh.md)

The source tree contains the evaluator, base library, math routines and Unix port from the CRAN release. The WASI port embeds the base package, startup profiles and the timezone database shipped with R 4.5.1. The parser, regular expression engine, serializer and numerical routines use fixed stack buffers or R-managed scratch space for variable-size data. R's existing protection stack and nonlocal error handling govern the lifetime of these buffers. The release record identifies each changed upstream file. [Upstream identity and local changes](upstream.json) · [Original source digests](upstream.sha256)

GNU R builds its internal real and complex BLAS from four Fortran translation units. To build that numerical library and a separate calling application, set `WRF` to the installed `bin/wrf.py` and `SDK_SOURCE` to this SDK's source root. Run the following in a writable project directory.

```sh
python3 "$SDK_SOURCE/src/runtimes/r/build_blas.py" --wrf "$WRF" -o libRblas.a
"$WRF" --link-object libRblas.a "$SDK_SOURCE/src/qualification/r/blas.f90" -o blas.wasm
```

The default is wasm64 ADM16 with MTE and Wasm EH, with threads disabled. Apply the same target, EH, thread and MTE options to both commands to select a different BLAS profile. The guest checks matrix multiplication, negative vector stride, complex conjugation and the BLAS error callback.

## Rebuild the base interpreter

Set `C_SDK` to the installed C prefix containing `install/` and `share/toolchains/portable`. The producer uses the C and Fortran sysroots for the same profile, GNU make, CMake and Ninja. Run it in a writable project directory with a project-local `TMPDIR`.

```sh
mkdir -p "$PWD/.tmp"
export TMPDIR="$PWD/.tmp"
python3 "$SDK_SOURCE/src/runtimes/r/build_dependencies.py" --sdk "$C_SDK" --work "$PWD/deps"
python3 "$SDK_SOURCE/src/runtimes/r/build_runtime.py" --sdk "$C_SDK" --wrf "$WRF" \
    --dependencies "$PWD/deps" --blas "$PWD/libRblas.a" --work "$PWD/evaluator"
```

`evaluator/R.wasm` is a Core Wasm command. `evaluator/runtime.json` records its imports, ABI, compiler, numerical and compression libraries, and embedded file digests. This producer uses native Wasm EH for R's nonlocal exits. [Dependency releases and licenses](dependencies/sources.json) · [Base interpreter checks](../../qualification/r/base.R)

Threaded R commands declare a growable shared memory. Its maximum is 4 GiB for wasm32 and 256 TiB for wasm64 and wasm64 ADM16. The linker sizes the initial memory from the image and stack. R grows the heap on demand, including for `memCompress(x, "xz")`, whose upstream preset 9e needs about 673 MiB of encoder workspace. The producer records the declared maximum in `runtime.json` as `shared_max_bytes`.

## Create the binary release

Use a separate work directory for each of the eight EH builds. Reuse the same profile flags for the BLAS, dependency and interpreter producers. The interpreter links twice. The first link counts existing data segments, the second compiles that index into the project reader's `memory.init`. The producer reserves one additional passive segment at that index and checks the command entry, EH tag, owned memory and Preview 1 imports. Each `runtime.json` binds the template to the source digests, compiler, Flang runtime, BLAS and compression libraries.

Pass the eight producer receipts to the publisher. Each receipt must reside beside its corresponding `R.wasm`.

```sh
python3 "$SDK_SOURCE/src/runtimes/r/package_release.py" --output "$SDK_SOURCE/bin/packages" \
    "$PWD"/profiles/*/runtime.json
```

The publisher writes one `release.json` and one content-addressed tar.xz per guest ABI under `bin/packages/<target>-wasip1/wrr/`. Archives place each interpreter at `shared/<triple>/<flavor>/R.wasm`. An installed `wrr.py` verifies the selected template and replaces its empty segment with length-delimited, relative project filenames and opaque bytes. The guest creates its application directory inside the writable WASI scratch preopen and calls the ordinary GNU R startup with the literal entry pathname and arguments. An empty segment retains the original R command, including the stdin evaluator. [Build and run a user project](../../../document/en/languages/r.md)

## Bytecode and nonlocal control flow

The WASIp1 build captures loop and closure jump buffers in a small C function that stays on the stack while the bytecode dispatcher runs. Bytecode calls can still target an outer loop or return through a lazy argument. Keeping the captures outside the opcode switch lets LLVM keep the dispatcher’s temporary values in Wasm locals across ordinary calls.

To generate the regression fixture, use GNU R with its standard compiler package. Then execute the same script with `run` and the saved file under the target R interpreter. The fixture exercises two nested loop contexts, dynamic break and next, a return during promise evaluation and cleanup after exceptions. [Regression script](../../qualification/r/bytecode_contexts.R)

```sh
mkdir -p .tmp
R --vanilla --slave -f src/qualification/r/bytecode_contexts.R --args write .tmp/contexts.rds
R --vanilla --slave -f src/qualification/r/bytecode_contexts.R --args run .tmp/contexts.rds
```
