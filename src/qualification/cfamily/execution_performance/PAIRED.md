# Paired execution qualification

Run one invocation per Linux VM ABI. The full plan uses LZ4 and cJSON (C), fast_float (C++), GCC libobjc (Objective-C) and Chromium (Objective-C++). Each workload uses the 16 accepted Core 3.0 guest profiles, with SIMD on/off and bulk copy/fill on/off. The installed driver also receives the eight invalid plain-memory MTE requests per language. A rejection must match its diagnostic and emit no Wasm or build receipt. Rejections have no runtime or samples.

The default per-host plan has 160 timing cells (5 workloads × 2 EH × 2 threads × 2 SIMD × 2 bulk × 2 engines) and 32 frontend rejections. The five-host plan has 960 entries. Each timing cell executes plain wasm32 and four wasm64 variants. Threads select a shared memory owner. These five workloads measure a single guest worker. Disabled SIMD and copy/fill are checked in the linked module. Scalar copy/fill disables the VM bulk parser when the decoder finds no other mandatory bulk features. The build record lists any required instructions or sections.

```sh
suite="$PWD/src/qualification/cfamily/execution_performance"
scratch="$PWD/.tmp/execution"
mkdir -p "$scratch"
python3 -I -B "$suite/matrix.py" --full-matrix --list > "$scratch/plan.jsonl"

# Run in the qualification namespace on each host. HOST is linux-x86_64,
# linux-i686, linux-aarch64, linux-arm or linux-armhf. Change the environment
# to system-qemu inside a booted guest. Use its VM and reference executables.
run_matrix() {
  python3 -I -B "$suite/matrix.py" --full-matrix --host "$HOST" --environment "$ENVIRONMENT" \
    --cc-sdk "$C_SDK" --cxx-sdk "$CXX_SDK" --objc-sdk "$OBJC_SDK" --objcpp-sdk "$OBJCPP_SDK" \
    --vm "$VM" --vm-target "$VM_TARGET" --vm-receipt "$VM_RECEIPT" --decoder "$DECODER" \
    --wasmtime-host "$CAPI_HOST" --wasmtime-host-sha256 "$CAPI_SHA256" \
    --isolation-receipt "$ENVELOPE" --work "$scratch/$HOST" "$@"
}
run_matrix
# After interruption, pass exactly the original options plus --resume.
run_matrix --resume
```

Set the path variables to the installed frontend roots, reviewed VM target JSON, ELF build receipt, current qualification decoder, reference adapter and outer isolation receipt. Use the offline launcher with nested 64 GiB memory and zero swap, an isolated logical CPU, and a writable project-backed scratch directory. For stock CLI comparisons include `--wasmtime-cli "$WASMTIME"` on every invocation. Missing references remain visible while WROS measurements continue. To run a single family first, add e.g. `--workload cjson --width 64 --eh on --threads off --simd off --bulk on --engine aot` and choose a separate work directory. Ten paired rounds and one excluded warmup per variant are the defaults. Both are configurable with `--samples` and `--warmups`.

For QEMU user mode, select the target VM ELF, target reference ELF, and a producer SDK runnable by the controller. Set `ENVIRONMENT=user-qemu` and pass `--qemu "$QEMU_USER" --qemu-arg=-L --qemu-arg="$TARGET_SYSROOT"`. This prefixes every timed engine and reference probe with the emulator. With system QEMU, the controller runs inside the matching guest. Preserve the outer launcher's emulator version, CPU model, vCPU pinning, accelerator, and host identity in `$ENVELOPE`. Both QEMU modes describe elapsed time under the recorded emulator. Native silicon speed requires a separate native-machine run.

`--frozen-production DIR --frozen-side candidate|official` accepts the independent Objective-C/Objective-C++ production report. It binds the report, installed SDK revision, profile, linked guest, input receipt and owner by digest. It reads bulk-specific records at `production/LANG/PROFILE/simd-on|off/bulk-on|off` or the existing single-bulk records. Missing candidate bulk variants remain open. The official selection can build additional variants with the installed SDK. Each artifact identifies its producer. Cross-host timing uses the same frozen Wasm when supplied.

## Evidence

Every timed invocation validates the independent item count, checksum and tag witness. Absolute times come from the guest monotonic clock around the workload. WROS profiling, compilation, linking, instantiation, output validation and process startup contribute no benchmark interval. The C API adapter also verifies the interval against its clock log. An excluded initial process per variant warms the execution path. The same tagged Wasm and owner run with ordinary access checks on and off. The runner verifies that the two command lines differ only in that policy value.

`inputs.json` identifies the plan, sources, public SDK, VM, decoder, Wasmtime, QEMU, CPU, environment and options. `builds/GROUP/MODE/artifact.json` identifies each guest, owner, profile, optional lowering and measured opcodes. `cells/timing/GROUP/ENGINE/result.json` reports absolute times, backend-qualified references, raw-sample digest and same-round ratios. Within `attempt-N/pairs.jsonl`, each row records order, exact commands, raw guest nanoseconds, checksum, tag evidence and ratios. Adjacent rounds reverse order and successive pairs rotate their start. Each of INT and LLVM AOT gets the following independent comparisons.

| Numerator | Denominator | Result field |
| --- | --- | --- |
| Pure ADM16 | Plain wasm64 | `adm16_over_plain64` |
| Tagged, checks off | Pure ADM16 | `checks_off_over_adm16` |
| Tagged, checks off | Plain wasm64 | `checks_off_over_plain64` |
| Tagged, checks on | Pure ADM16 | `checks_on_over_adm16` |
| Tagged, checks on | Plain wasm64 | `checks_on_over_plain64` |
| Tagged, checks on | Same Wasm, checks off | `checks_on_over_checks_off` |

Times and ratios give n, median, quartiles, range and a two-sided order-statistic median interval with its attainable binomial coverage (assuming independent rounds). To quantify the expected near-equality of the three baselines, `--parity-tolerance 0.05` flags median ratios in [0.95, 1.05]. By default the report shows all three estimates without an equivalence threshold. A reversed ordering is reported as observed. The default 1.30 overhead target applies to checks-on divided by each of pure ADM16 and ordinary wasm64 separately. Set it with `--overhead-target`.

Plain Wasmtime measurements use the identical guest and owner. The reference receipt labels the exact Cranelift target or Pulley32, separately from native/system-QEMU/user-QEMU execution. The stock CLI supports private plain wasm32. The C API can support both widths and shared memory. Unsupported imports and shared-memory backend limitations remain explicit. An open reference cannot erase the guest intervals for a valid WROS cell.

Progress is saved after each engine cell and rejected request. `--resume` checks the input fingerprint and raw sample digests before reusing completed cells. An interrupted cell restarts in a fresh attempt directory. Add `--retry-failed` to retry recorded open or failed cells with identical inputs. Changed commands, binaries, input sources, policies or isolation require a new run directory. `results.jsonl` and `summary.json` are refreshed atomically. Exit 1 indicates an execution/build/evidence failure or an exceeded overhead target. Exit 77 indicates pending requirements or missing same-Wasm references. Exit 0 means all requested measurements and applicable targets passed.
