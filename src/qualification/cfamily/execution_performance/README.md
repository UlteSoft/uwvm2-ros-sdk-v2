# C-family execution matrix

Use `matrix.py --full-matrix` for the execution-only five-host matrix. It times ordinary wasm32/64, pure ADM16 and both check settings on the same tagged module, covers scalar and bulk lowering, and resumes per engine cell. [Commands and evidence format](PAIRED.md) · [中文](PAIRED.zh.md)

## Per-profile compatibility mode

The runner builds one pinned library workload with each installed C, C++, Objective-C or Objective-C++ frontend. Its plan has 640 cells across five Linux host ABIs. Each host and language runs the 16 release profiles with SIMD on and off. The four memory configurations are plain wasm32, plain wasm64, untagged wasm64_adm16 and tagged wasm64_adm16. Each has private and threaded variants with EH on and off. `--list` prints one JSON object per planned cell. Execution collects the cells for one host per invocation. [Acceptance criteria](../../../../document/en/qualification.md#c-family-execution-comparisons)

## Run one cell

Use a checkout containing both `src/qualification/cfamily` and `src/qualification/objc`. Run Python 3.11 or later outside the installed generic binary SDK. Set `C_SDK` to its installed C selection, `VM` to the WROS executable, `DECODER` to the qualification instruction decoder and `WASMTIME` to the 42.0.1 release CLI. The C API adapter build is described below. Run release measurements inside the qualification environment and keep its isolation receipt with the results.

```sh
suite="$PWD/src/qualification/cfamily/execution_performance"
scratch="$PWD/.tmp/execution"
mkdir -p "$scratch/tmp"
export TMPDIR="$scratch/tmp"
python3 -I -B "$suite/matrix.py" --list > "$scratch/plan.jsonl"
python3 -I -B "$suite/matrix.py" \
    --host linux-x86_64 --language c --cc-sdk "$C_SDK" \
    --profile wasm32-wasip1-core3.0-noeh-nomte --simd on \
    --vm "$VM" --decoder "$DECODER" \
    --wasmtime-host "$CAPI_HOST" --wasmtime-cli "$WASMTIME" \
    --work "$scratch/lz4-wasm32"
```

The VM must match a build or installed host-tools receipt. `--vm-receipt FILE` selects its location. `--vm-target FILE` selects the intended revision using the fields `vm_commit` and `vm_tree`. The default target is the SDK's reviewed runtime qualification pin. Build the decoder from its locked Cargo manifest with the qualified vendored dependencies. [Decoder source](../decoder) · [VM identity and shared-memory policy](../sysroot_suite.py)

A complete host run uses all four installations. Set `CXX_SDK`, `OBJC_SDK` and `OBJCPP_SDK` to their respective installed roots. The same command runs inside an AArch64 system-QEMU guest using `--environment system-qemu` and that guest's VM and reference ELFs.

```sh
python3 -I -B "$suite/matrix.py" \
    --cc-sdk "$C_SDK" --cxx-sdk "$CXX_SDK" \
    --objc-sdk "$OBJC_SDK" --objcpp-sdk "$OBJCPP_SDK" \
    --vm "$VM" --decoder "$DECODER" --wasmtime-host "$CAPI_HOST" \
    --wasmtime-cli "$WASMTIME" \
    --work "$scratch/full-host"
```

The runner infers the host from the VM's ELF header. Use `--adm-bits 0` for plain Wasmtime comparisons, or `--adm-bits 16 --mte off|on` to select an ADM16 layout. Other selectors include `--width 32|64` and `--eh`, `--threads` and `--simd` with `on|off`. Each run takes an empty work directory under the checkout's `.tmp` by default. Compiler temporaries, caches, captures and generated Wasm stay within the run. `--cpu N` chooses the logical CPU. `--samples N` sets an even number of rounds, with ten by default. `--isolation-receipt FILE` records the external isolation receipt's hash.

`--correctness-only` and `--environment user-qemu` build the full workload with its benchmark clock reads and elapsed-time output omitted. All required engines execute the same resulting Wasm. The build receipt identifies this variant. An ADM16-only selection needs the WROS VM, decoder and selected SDKs.

## Workloads and expected output

- C compresses and decompresses sixteen deterministic 16 KiB blocks with LZ4 v1.10.0, checks the round trip, then hashes the decoded bytes. The timed loop processes 8 MiB of input. [LZ4 source pin](../external-libraries.json) · [Guest](lz4.c)
- Select `--workload cjson` to compile the complete cJSON v1.7.18 library with the installed C frontend. The guest cycles through four documents 8,192 times in total. Each iteration parses a document, checks the integer, decimal, Boolean, array and string fields, updates the checksum and deletes the parse tree. The independent oracle expects `49b500bc9ef42325`. [cJSON source pin](../external-libraries.json) · [Guest](cjson.c)
- C++ uses the existing fast_float v8.0.2 parser fixture on 262,144 strings. Its fixed batch fits the 128-page shared memory in both guest ABIs. The host computes the expected bits from the same decimal inputs with Python's binary64 conversion. [Source pin](../external-libraries.json) · [Guest](workloads.cpp)
- Objective-C runs the existing GCC Object client, then times 65,536 dispatches through GCC 15.2.0's `class` and `isEqual:` methods on two live objects. [Source pin](../../objc/upstreams.json) · [Client](../../objc/clients/gcc-object.m) · [Guest](gcc-object.m)
- Objective-C++ runs the Chromium 143 swizzler client, then times 4,096 scoped swaps, calls to the original implementation and restored dispatches. The independent oracle sums the two original scores and the replacement score. [Source pin](../../objc/upstreams.json) · [Client](../../objc/clients/chromium-swizzler.mm) · [Guest](chromium-swizzler.mm)

Each cell records the installed selection, frontend, sysroot closure, upstream commits, source hashes, exact build arguments, SDK sidecar, actual imports and linked-opcode counts. A threaded profile uses an owner with the same bounds, width, ADM bits, tag mode and page geometry as the guest's shared `env.memory`. The workload runs on one guest thread. An EH or SIMD setting records which operations the compiler may use. The opcode counts show what appeared in the linked module. Dedicated feature probes exercise exception paths and alternative vector and bulk-memory lowering. [ISA qualification](../../../../document/en/cfamily-optional-instructions.md)

To reproduce the private ADM16 cJSON workload with the selected VM's production AOT strategy, run the following cell. The released workload enables SIMD and EH. The default four-workload matrix uses the balanced AOT strategy. The inputs receipt records the selected strategy, and the timed tagged cell also builds the matching uninstrumented control.

```sh
python3 -I -B "$suite/matrix.py" --workload cjson --cc-sdk "$C_SDK" \
    --host linux-x86_64 --profile wasm64-wasip1-core3.0-eh-mte-adm16 --simd on \
    --vm "$VM" --decoder "$DECODER" --aot-policy vm-default \
    --work "$scratch/cjson-adm16"
```

## Reference engines

Build the timed C API adapter from the official Wasmtime 42.0.1 C API archive for the machine that will execute it. `CAPI` points to the extracted archive. The adapter reuses the existing permissions, shared-memory implementation and host clock. It selects native Cranelift explicitly and reports the target on stderr. The runner also recognizes the exact static x86_64 host in the prior C++ receipt. A conventional unverified C API build can supply correctness observations. [C API pin and archive verification](../wasmtime_reference/README.md) · [Published x86_64 host identity](../../../../document/qualification/cfamily-cpp-wasmtime-execution.json)

```sh
c++ -std=c++17 -O2 -I"$CAPI/include" "$suite/native-wasmtime-host.cpp" \
    "$CAPI/lib/libwasmtime.a" -ldl -lpthread -lm -o "$scratch/qualification-host"
export CAPI_HOST="$scratch/qualification-host"
```

Plain wasm32 and wasm64 require both WROS engines and at least one successful Wasmtime execution of that same Wasm. The stock CLI supplies the reference for private wasm32 when available. The C API adapter can run private or shared guests at both widths, subject to the actual imports. It supplies the shared `env.memory` and binds SDK `_wasm64` interfaces. A real `wasi.thread-spawn` import exceeds its coverage. The runner records CLI and C API results separately and skips the CLI for SDK wasm64 or shared-memory guests. Missing executables, mismatched ELFs, unsupported imports and execution failures have individual receipts. A 32-bit Pulley run can supply a functional result. Native timing requires a verified Cranelift backend on the VM's host.

The identified i686 Pulley32 adapter supports private guests for correctness and rejects the shared-memory threads configuration. The runner recognizes that exact binary or the explicit pre-execution Wasmtime diagnostic. A cross-host replay can check an i686 producer's identical Wasm and owner separately. Native i686 Wasmtime timing remains unavailable.

Untagged and tagged ADM16 require WROS INT and LLVM AOT, each checked against the numerical oracle. Stock Wasmtime supports plain memory declarations. The archived WAVM mt-2 sources and results document the historical packed-v1 comparison. [Historical WAVM source and build](../wavm_reference/UPSTREAM.md)

## Read the evidence

Every engine must return the independently expected item count and checksum plus a valid tag witness. A tagged memory retains a nonzero witness with ordinary access checks both on and off. Each invocation rechecks the Wasm and shared-owner digests. Timed runs read the guest's monotonic clock around the workload and check the output again. The C API host also corroborates the guest interval in its clock log. Compilation, instantiation, startup and host output validation fall outside the reported interval. The cJSON guest starts its interval immediately before its first parse.

`inputs.json` identifies the inputs, engines and execution mode. Each cell has its Wasm, compiler and decoder output, raw stdout and stderr, and `result.json`. `results.jsonl` contains all cells. `summary.json` groups correctness and timing statuses under plain wasm32, plain wasm64, ADM16 without MTE and ADM16 with MTE. Each native Wasmtime comparison runs INT, AOT and that reference once per round on one logical CPU. It reports INT / Wasmtime and AOT / Wasmtime from those intervals.

For tagged ADM16, `int-mte` and `aot-mte` each run three variants per round. The checked and unchecked variants use the identical tagged Wasm. The uninstrumented control is built by the same installed SDK with matching ADM16 ABI, workload, EH, threads and SIMD. Its build receipt and Wasm hash appear in `no_mte_control`. Every round records its launch order, individual guest intervals and three ratios. Consecutive rounds reverse the order, and successive pairs rotate the first variant.

| Paired ratio | Cost measured |
| --- | --- |
| `checked_over_no_mte` | Full software MTE relative to the uninstrumented ADM16 build |
| `checked_over_disabled` | Ordinary access checks on the same tagged Wasm |
| `disabled_over_no_mte` | Instrumentation and tag operations that remain with ordinary checks off |

The report includes quartiles and range. Each ratio's median must be at most 1.5 on each WROS engine. An untagged ADM16 cell completes on its two numerical checks and supplies the baseline when its tagged counterpart is timed. Exit 0 means the requested functional checks and applicable timings passed. Exit 1 indicates a failure or exceeded target. Exit 77 identifies a plain-memory selection still missing its required Wasmtime result or native timing. A correctness-only pass has `correctness_status=pass`, `timing_status=not-requested` and zero timing samples.
