# WebAssembly text projects

Install `--language wat`. Copy `examples/wat`, configure the environment in the [installation guide](../install-xmake.md), then run `xmake build` and `xmake test -j1`. The project declares its `uwvm_ros_v2.abi` import explicitly and checks the return value at runtime.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrwat" main.wat --target wasm32 --core 3.0 \
    --mte --eh --ros-operation abi -o guest.wasm
```

`--ros-operation` selects one exact import from the installed ROS contract. `--target` chooses the import ABI and the expected width of a selected shared owner. The Core 3 default import ABI is `wasm64_adm16`. The assembler encodes the instructions written in the source. Core 3 validation admits authored ADM, MTE and standard EH by default. Use `--no-eh` to reject authored exception instructions and tags, or `--threads` to admit shared memory and atomics. A memory-free source stays memory-free and receives no instrumentation. Memory64 validation defaults on for wasm64 targets and off for wasm32 targets. Override it with `--memory64` or `--no-memory64`. Each WAT declaration sets its own width, ADM and MTE flags. For example, a wasm64 target can assemble a memory-free module. The MVP profile requires wasm32 and disables memory64.

## Restricted WASI Preview 1 imports

Pass `--wasip1-import NAME` once for each function imported from `wasi_snapshot_preview1`. Each selection must match exactly one import by field name and signature. Use the field names below on wasm32. On wasm64, append `_wasm64` to **every** field in both the WAT and the command, including `proc_exit_wasm64` and `sched_yield_wasm64`. UWVM provides this 64-bit Preview 1 extension. In the table, `P` is `i32` for wasm32 and `i64` for wasm64. The target determines `P` even in modules with mixed memory widths.

| Field on wasm32 | Parameters | Results |
| --- | --- | --- |
| `args_get`, `args_sizes_get`, `environ_get`, `environ_sizes_get` | P, P | i32 |
| `clock_res_get`, `fd_fdstat_get`, `fd_prestat_get` | i32, P | i32 |
| `clock_time_get` | i32, i64, P | i32 |
| `proc_exit` | i32 | none |
| `fd_close` | i32 | i32 |
| `fd_prestat_dir_name` | i32, P, P | i32 |
| `fd_read`, `fd_write` | i32, P, P, P | i32 |
| `fd_seek` | i32, i64, i32, P | i32 |
| `fd_pread` | i32, P, P, i64, P | i32 |
| `poll_oneoff` | P, P, P, P | i32 |
| `sched_yield` (requires `--threads`) | none | i32 |

This list is exhaustive. The assembler rejects socket imports, Preview 2/3 and Component Model interfaces. The VM grants interfaces, descriptor rights, preopens and thread execution separately at launch.

Save this wasm32 guest as `probe.wat`. It writes argument sizes into its first, 32-bit memory. It stores the returned errno in its second, 64-bit memory and reads it back.

```wat
(module
  (import "wasi_snapshot_preview1" "args_sizes_get"
    (func $sizes (param i32 i32) (result i32)))
  (memory $primary 1)
  (memory $samples i64 1)
  (func (export "probe") (result i32)
    (i32.store $samples (i64.const 0) (call $sizes (i32.const 0) (i32.const 4)))
    (i32.load $samples (i64.const 0))))
```

```sh
wrwat probe.wat --target wasm32 --memory64 --wasip1-import args_sizes_get --build-receipt -o probe.wasm
```

In an Xmake WAT target, use `set_wros_profile({abi = "wasm32", memory64 = true})` and `add_wros_wasip1_imports("args_sizes_get")` for this guest. With no ABI or architecture selected, Xmake uses `wasm64_adm16`. Use `xmake f -a wasm32`, `xmake f -a wasm64` or `xmake f -a wasm64_adm16` to select a release ABI. WAT also accepts `wasm32_admN` for N from 0 to 31 and `wasm64_admN` for N from 0 to 63, in decimal without leading zeroes. An explicit target profile such as `set_wros_profile({abi = "wasm32_adm7"})` takes precedence over `-a`. Both forms select the import ABI. Each memory keeps the type declared in the WAT.

For the separate `wasi.thread-spawn` import, select `--threads --shared-memory MODULE FIELD` on the wrwat command line. Its signature is `(param i32) (result i32)` on both targets. The owner must be a bounded shared memory import of the target width with the implicit 64 KiB page size. A runnable worker exports a locally defined `wasi_thread_start(i32, i32)` with no result.

The `--build-receipt` sidecar records `target`, the ABI `address_bits`, the effective `memory64` feature, `memories` by actual index, and the sorted, exact `wasip1_imports` fields. It also records `shared_memory`, `thread_spawn`, `ros_operations` and the source, output and assembler digests. Use `-g` for names and DWARF information. A source installation includes the editable crate, lockfile, vendored dependencies and rebuild script under `src/compilers/wrwat`.

`include/u2rosv2/universal/wat/uwrosv2` contains 38 domain modules and an aggregate `scene.wat`. Copy each required import into your own module so that the VM sees the calling guest and its memory. The comments beside each import describe the operation, caller authority, named parameters, record layout, memory lifetimes and status-dependent output. For a dedicated platform, the decoder module is under `include/u2rosv2/platform/<platform>/wat`. Its runnable example at `examples/<platform>/wat` declares a 32-bit private memory with `(adm 4) (mte)` for its `memtag.claim` and `memtag.release` instructions.

[Build a multi-memory project with linked guest functions and ADM/MTE owners](../wat-guest-imports.md)
