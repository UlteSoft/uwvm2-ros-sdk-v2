# C-family frontend and cross-module qualification

This plan uses the per-memory policies introduced in VM `eef687338`. The reviewed runtime target names the candidate for each release. [Runtime target](../qualification/runtime-qualification.json) The counts below describe requested work. A result belongs to its recorded SDK revision, VM commit and tree, executable digest, Linux host ABI and install mode. [中文](../zh/cfamily-profile-requests.md)

| Public target | MTE off | MTE on |
| --- | --- | --- |
| `wasm32` (mem32) | build | reject |
| `wasm64` (mem64) | build | reject |
| `wasm64_adm16` (mem64 with 16 ignored bits) | build | build |

For every table entry, request EH on/off and threads on/off independently. Each of `wrc`, `wrcc`, `wroc` and `wrocxx` receives 24 requests on each Linux host. Each driver must emit 16 linked modules and reject the other eight requests with the ADM requirement diagnostic, exit 1 and an empty output directory apart from captured logs. Across x86_64, i686, aarch64, arm and armhf this gives 480 requests, with 320 expected builds and 160 expected rejections.

For a separate check of the installed defaults, build each language without target or feature switches. The runner verifies the sysroot receipt, decodes the final Wasm and checks for tagged private memory64 with 16 ADM bits, actual MTE instructions, zero EH instructions and zero thread instructions. Each guest checks a compiler-tagged stack buffer. The C++ probe checks the Herbceptions feature macro, and both Objective-C frontends dispatch a real message. The strict C++ suite also runs the installed C++20 typed-error example. A second build passes `--eh` and exercises native exception handlers in C++, Objective-C and Objective-C++. Supplying the pinned VM runs all eight modules on INT and LLVM AOT.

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

The typed suite compiles independent provider and consumer modules in each selected language. A plain 32-bit C coordinator calls their exported functions with the exact Wasm numeric signatures. Primary targets may differ at the two ends. Different primary layouts use separate owners. Secondary imports bind the provider's mem32, mem64, untagged ADM16 and tagged ADM16 exports at reordered local indices. The coordinator checks byte exchange, preservation and masking of metadata, explicit tag operations, memory growth and cast traps. It tests access to a common primary owner when both profiles agree. The frontend controls cover owner typing, constant indices, memory-zero ABI, missing definitions and explicit MTE on an untagged owner. The SDK checks exact linked provider types and digests. VM controls exercise Core limit subtyping, wrong memory layouts and wrong numeric function signatures.

```sh
python3 -I -B src/qualification/cfamily/typed_memory_abi/run.py \
  --cc-sdk /sdk/c --cxx-sdk /sdk/cpp --objc-sdk /sdk/objc --objcpp-sdk /sdk/objcpp \
  --wrwat /sdk/wat/bin/wrwat --vm /tools/uwvm2-ros --vm-receipt /tools/receipt.json \
  --work .tmp/typed-memory
```

The default plan has 64 diagnostic rows, 256 same-language module pairs and two mixed C/C++ pairs per host. Each same-language pair uses matching EH and threads settings. These pairs are additional to the 24 frontend requests. The exchange modules include a tagged secondary memory, even when the primary is plain. `parser.adm` and `parser.memtag` admit its declaration. Turning off `runtime.memtag-checks` disables ordinary comparisons in the accessing module while preserving masking, bounds, explicit tag operations and the allocation state. LLVM translation policy applies to AOT. Interpreter settings use the separate `runtime.interpreter.*` keys. [VM module policies](https://github.com/UlteSoft/uwvm2-ros/blob/eef6873385a82fffe5b0f050300592b91737cdf1/documents/command-line/wasm-module-policy.md)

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
