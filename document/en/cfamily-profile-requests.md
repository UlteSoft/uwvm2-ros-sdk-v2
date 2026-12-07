# C-family frontend and cross-module qualification

## Native setjmp and longjmp

Core 3.0 EH sysroots ship the WASI `libsetjmp.a` runtime. In plain wasm32, wasm64 and uninstrumented wasm64 ADM16 builds, `wrc`, `wrcc`, `wroc` and `wrocxx` enable ISO C `setjmp` and `longjmp` by default. In a WasmMTE project, pass `--sjlj` on **every compile and the final link**. Xmake applies the same selection with `set_wros_profile({sjlj = true})`. The project can use the normal `<setjmp.h>` or C++ `<csetjmp>` header and the driver links the runtime. An EH-disabled profile rejects this interface.

```sh
wrc --sjlj -O2 -c bridge.c -o bridge.o
wrc --sjlj -O2 -c main.c -o main.o
wrc --sjlj main.o bridge.o -o application.wasm
```

The instrumented EH profile contains an alternate `sjlj/` library directory for its CRT, compiler-rt, C/C++ libraries and, in Objective-C selections, GNUstep. It supplies cleanup for frames that a callback may leave, including `nounwind` C calls and separately compiled function pointers. The same-frame handler keeps live objects' original allocation tags, retires objects in scopes the jump exits, and activates a fresh generation when execution re-enters a previously exited scope. A zero argument to `longjmp` resumes with one. The final build receipt records the choice as `native_sjlj`.

Recompile instrumented project archives with the matching switch. The driver checks every member against its SDK object note, compiler and sysroot. A jump is supported within one thread and linked module while the target function invocation remains active. Raw or third-party Wasm objects need a source rebuild through the SDK. Across independently linked modules and host callbacks there is no shared jump-tag or stack-owner ABI. C++ and Objective-C++ code must also obey their language's lifetime rules, including the C++ restriction on bypassing a nontrivial destructor. A direct `setjmp` in a Wasm catch funclet, unbounded stack storage, an opaque non-local transfer, or a setjmp site with path-dependent lexical liveness can receive a compiler diagnostic. The snapshot covers the ISO C interface and does not restore POSIX signal masks.

This plan uses the per-memory policies introduced in VM `eef687338`. The reviewed runtime target names the candidate for each release. [Runtime target](../qualification/runtime-qualification.json) The counts below describe requested work. A result belongs to its recorded SDK revision, VM commit and tree, executable digest, Linux host ABI and install mode. [中文](../zh/cfamily-profile-requests.md)

| Public target | MTE off | MTE on |
| --- | --- | --- |
| `wasm32` (mem32) | build | reject |
| `wasm64` (mem64) | build | reject |
| `wasm64_adm16` (mem64 with 16 ignored bits) | build | build |

For every table entry, request EH on/off and threads on/off independently. Each of `wrc`, `wrcc`, `wroc` and `wrocxx` receives 24 requests on each Linux host. Each driver must emit 16 linked modules and reject the other eight requests with the ADM requirement diagnostic, exit 1 and an empty output directory apart from captured logs. Across x86_64, i686, aarch64, arm and armhf this gives 480 requests, with 320 expected builds and 160 expected rejections.

For a separate check of the installed defaults, build each language without target or feature switches. The runner verifies the sysroot receipt, decodes the final Wasm and checks for tagged private memory64 with 16 ADM bits, actual MTE instructions and zero thread instructions. The C++, Objective-C and Objective-C++ guests exercise native exception handlers. Each guest checks a compiler-tagged stack buffer. The C++ probe checks the Herbceptions feature macro, and both Objective-C frontends dispatch a real message. The strict C++ suite also runs the installed C++20 typed-error example. A second build passes `--no-eh` and requires zero EH instructions and tags. Supplying the pinned VM runs all eight modules on INT and LLVM AOT.

```sh
python3 -I -B src/qualification/cfamily/default_profile/run.py \
  --sdk-commit "$SDK_COMMIT" --cc-sdk /sdk/c --cxx-sdk /sdk/cpp \
  --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp --decoder /tools/decode-memtag \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json --work .tmp/default-profile
```

Run the following on a selected host using installed generic SDK prefixes. The Wasmtime adapter is the reviewed 42.0.1 C API host, built separately for the execution environment. Each accepted plain module and, for threads, its exact shared-memory owner must run unchanged on INT, LLVM AOT and Wasmtime. All three must produce the expected bytes and successful exit. The ADM fixture sets ignored metadata, writes through the pointer and reads in reverse order. Tagged builds also set, read and clear an allocation tag. INT and AOT must match the independently computed bytes. Wasmtime lacks these extensions. The tagged fixture uses the software backend. A missing reference or failed backend leaves execution open. [Wasmtime adapter](../../src/qualification/cfamily/wasmtime_reference/README.md)

```sh
python3 -I -B src/qualification/cfamily/profile_requests.py \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json \
  --host /tools/qualification-host --host-sha256 "$WASMTIME_ADAPTER_SHA256" \
  --work .tmp/profile-requests
```

For compilation alone, supply `--build-only` and omit the VM and Wasmtime options. The runner records each selection's origin mode and hashes the frontend, module, sysroot receipt, Objective-C runtime closure when applicable and captured streams. A public binary install has a separate receipt from a fresh bootstrap at the advertised GitHub commit. Its process trace must show that the installer fetched and verified the binaries without running a compiler, linker or guest build. Guest compilations begin after installation. Source rebuilds and their guest runs retain their own receipts.

The linked request fixture has the following Preview1 function imports. Each returns an `i32` errno. Here `p` is `i32` on wasm32 and `i64` on both wasm64 targets. On wasm64 each function name takes the `_wasm64` suffix, including `sched_yield_wasm64`.

| Frontend and profile | Required function imports |
| --- | --- |
| All | `fd_write(i32, p, p, p)` |
| Objective-C and Objective-C++, additionally | `clock_time_get(i32, i64, p)` |
| Threaded Objective-C and Objective-C++, additionally | `poll_oneoff(p, p, p, p)`, `sched_yield()` |

The fixture writes its 32-byte answer to descriptor 1. INT, AOT and the C API adapter enable its write interface with `stdout.write` alone. They bind the other exact interfaces in the deny state, which returns `ENOTCAPABLE` if called. Threaded profiles import their typed shared `env.memory` from the owner. The fixture has no host thread-spawn import. The Wasmtime receipt records the actual callbacks separately from the linked imports. An allowed monotonic clock read and a denied poll have distinct semantics in the adapter. Enabled timer polling lies outside its coverage. The adapter supplies the SDK's 64-bit bindings and shared owner explicitly. Stock CLI support is a separate comparison. Execution inputs record the VM and adapter ELF architectures, binary hashes and runner machine.

## Typed memories and module boundaries

The typed suite compiles independent provider and consumer modules in each selected language. A plain 32-bit C coordinator calls their exported functions with the exact Wasm numeric signatures. Primary targets may differ at the two ends. Different profiles use separate primary owners, including profiles that differ only in EH. Identical profiles pin disjoint static and stack regions in their common primary. Secondary imports bind the provider's mem32, mem64, untagged ADM16 and tagged ADM16 exports at reordered local indices. The coordinator checks byte exchange, preservation and masking of metadata, explicit tag operations, memory growth and cast traps. It tests access to a common primary owner when both profiles agree. The frontend controls cover owner typing, constant indices, memory-zero ABI, missing definitions and explicit MTE on an untagged owner. The SDK checks exact linked provider types and digests. VM controls exercise Core limit subtyping, wrong memory layouts and wrong numeric function signatures.

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp \
  --wrwat /sdk/wat/bin/wrwat --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json \
  --work .tmp/typed-memory
```

The default plan retains the original 64 frontend diagnostic rows, 256 detailed typed exchange pairs with matching EH and threads, and two C/C++ shared-struct pairs per host. It adds 1,024 industrial pairs and one independent sharedness control. With `--suite exchange`, the detailed pointer and limit checks also accept every ordered pair of the 16 release profiles. Each consumer declares secondary sharedness from its supplier. These pairs are additional to the 24 frontend requests. The exchange modules include a tagged secondary memory, even when the primary is plain. `parser.adm` and `parser.memtag` admit its declaration. Turning off `runtime.memtag-checks` disables ordinary comparisons in the accessing module while preserving masking, bounds, explicit tag operations and the allocation state. LLVM translation policy applies to AOT. Interpreter settings use the separate `runtime.interpreter.*` keys. [VM module policies](https://github.com/UlteSoft/uwvm2-ros/blob/eef6873385a82fffe5b0f050300592b91737cdf1/documents/command-line/wasm-module-policy.md)

### LZ4 between independent profiles and languages

The industrial suite builds the pinned upstream LZ4 1.10.0 encoder and decoder inside separate WASI reactors. Each uses its own storage owner for memory zero, including when both profiles are identical. A third instance provides two buffers. Its tagged shared ADM16 memory64 holds the compressed bytes, a 64-bit typed pointer, the length and the seed. Its unshared memory32 holds the decoder's acknowledgement and checksum. The two endpoints import these exports at opposite local indices. The encoder passes a pointer with nonzero address metadata. The decoder checks ordinary element arithmetic, decompresses into its own native buffer, checks every byte and returns the memory32 acknowledgement pointer. The encoder compares that response against the coordinator's independent checksum for two inputs. Both Objective-C dialects dispatch a class method. Both C++ dialects compile a function template. [Codec fixture](../../src/qualification/cfamily/typed_memory_abi/industrial.c)

`--language` and `--profile` select the reader. Their `--peer-language` and `--peer-profile` counterparts select the writer. The default pairs each language with itself, giving 4 × 16 × 16 = 1,024 ordered pairs per host and install mode. Repeating all four peer languages requests 16 × 16 × 16 = 4,096 pairs. `--list-plan` prints counts without an installed SDK. The following single cell uses a C wasm32 no-EH, no-threads writer and an Objective-C++ tagged wasm64 ADM16 EH and threads reader.

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py --suite industrial \
  --language objcpp --peer-language c \
  --profile wasm64-wasip1-threads-core3.0-eh-mte-adm16 \
  --peer-profile wasm32-wasip1-core3.0-noeh-nomte \
  --cc-sdk /sdk/c --objcpp-sdk /sdk/objcpp --wrwat /sdk/wat/bin/wrwat \
  --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json --work .tmp/lz4-c-to-objcpp
```

For this pair the installed compilers receive `wrc --target wasm32 --core 3.0 --std c17 --no-eh --no-threads --no-mte -O2` and `wrocxx --target wasm64_adm16 --core 3.0 --std c++20 --eh --threads --mte -O2`. The runner compiles one object per role/language/profile, then links it with `--wasi-reactor --build-receipt` and three explicit `--memory-import` bindings. Each small WAT coordinator binds the actual two reactor files via `--guest-import` and initializes both once. The runner checks the linked memory types, fixed-width function signatures, provider digests and local export indices. VM parser policies follow each module's declared memories and its own EH ABI. An unthreaded endpoint that imports the shared payload needs the threads parser feature for that declaration. The exchange runs on one thread.

One control per invocation changes only the payload shared flag, then only the reply shared flag. Each substitution requires the SDK's final-link diagnostic and a VM import type mismatch on each selected engine. The positive pairs, deliberate rejections, compile-only results and failures have separate outcomes. `components.json` contains per-endpoint compile and link commands. Each pair has a result with its pinned providers and engine logs, and `summary.json` groups outcomes by suite.

### Shared pointer and length in C and C++

The publisher stores a pointer to a live four-element array and its length in a shared struct. It preserves the array's allocation tag and sets the other ADM bits. The reader loads both fields, checks positive, negative, zero and one-past differences within that array, reads its first and last elements, and forwards the pointer and length. The publisher checks the full returned representation and the allocation tag before reading the last element. The two compilers exchange roles. [Fixture](../../src/qualification/cfamily/typed_memory_abi/shared_slice.c)

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py --suite shared-struct \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --wrwat /sdk/wat/bin/wrwat \
  --vm /sdk/c/bin/uwvm2-ros --work .tmp/shared-struct
```

Both guests bind the same shared ADM16+MTE owner. The publisher uses it as memory zero. The reader is compiled with `--no-mte` and explicitly imports the tagged owner as memory one. Each linked pair runs on INT and LLVM AOT twice, with the reader's ordinary tag checks on and off. The publisher checks tags in every run. Add `--language c` or `--language cpp` to select the reader. The complete run expects eight successful invocations in `summary.json`.

## Libraries and diagnostics

The request fixture and typed suite are diagnostics. For library evidence, build pinned upstream sources such as cJSON, LZ4, libc++, GCC libobjc and the Chromium Objective-C++ swizzler, then execute the linked clients and check their results. Record missing dependencies, rejected EH source and unavailable independent engines separately. Tag-fault, optional ISA, thread-spawn and timing probes have their own criteria. [C/C++ library suites](cfamily-sysroot-tests.md) · [Objective-C library suite](../../src/qualification/objc/README.md) · [Tag faults](cfamily-memtag-tests.md)
