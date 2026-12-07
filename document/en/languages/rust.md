# Rust

The Linux x86-64 Rust selection installs `wrrs`, the matching native Rust compiler, and prebuilt WASIp1 standard libraries. It also installs the SDK's Wasm backend and the exact WASIp1 C runtime for each profile. Rust bindings are independent of the C headers.

Download the root `install.py` from the selected SDK revision. From your project directory, run the installer with that revision's full Git commit.

```sh
python3 -I -B install.py install --commit "$revision" --platform generic --language rust --prefix "$PWD/sdk" > selection.json
export UWVM_ROS_SDK_ROOT="$(python3 -c 'import json; print(json.load(open("selection.json"))["directory"])')"
"$UWVM_ROS_SDK_ROOT/bin/wrrs" main.rs -o guest.wasm
```

A standard Rust program starts at `fn main()`. It can use `std`, `core`, `alloc`, and the `uwrosv2` crate. Copy `examples/rust/std` from the installation to a project directory to run `xmake build` and `xmake test`. The example requests the VM's local Rust runtime permissions and the ROS ABI query.

## Profiles

The default is `wasm64_adm16-wasip1`, with standard Wasm EH, MTE instrumentation and a single thread. The three shipped pointer ABIs are `wasm32`, `wasm64` and `wasm64_adm16`. The last one uses 64-bit pointers in a memory with sixteen ignored upper bits. The MTE tag occupies a four-bit field selected by the VM. To select a profile explicitly, use `--target`, `--[no-]eh`, `--[no-]threads` and `--[no-]mte`.

```sh
"$UWVM_ROS_SDK_ROOT/bin/wrrs" --target wasm32 --no-eh main.rs -o guest32.wasm
"$UWVM_ROS_SDK_ROOT/bin/wrrs" --target wasm64_adm16 --threads --no-mte main.rs -o threaded.wasm
```

The 24-request matrix has 16 standard-library sysroots. The eight requests for MTE on plain wasm32 or wasm64 fail before compilation. EH profiles use Rust's unwinding panic runtime. The other profiles use panic abort. Threaded profiles import a bounded `env.memory` and require the VM to grant thread-spawn permission. Use `--shared-memory-pages` to select the maximum in 64 KiB pages. The local Xmake test creates a matching memory provider.

The compiler accepts `--[no-]simd`, `--[no-]bulk-memory` and `--[no-]gc`. With bulk copy and fill disabled, the threaded profiles still use the passive segments and initialization instructions required by WASIp1 threads. Rust uses linear memory for its objects.

The compiler also accepts `wasm32_admM` and `wasm64_admM`, where `M` is a positive integer smaller than the pointer width. MTE requires at least four ignored bits. For an extra ABI, build the matching WASIp1 and Rust libraries and use `--sysroot` to select their prefix. Use `src/qualification/rust/adm.py` to reproduce the compiler and VM probes for `wasm32_adm1`, `wasm32_adm4`, `wasm64_adm7` and `wasm64_adm23`.

MTE covers stack and static objects through the native compiler and heap allocations through the selected WASIp1 allocator. Proven elimination of a linear-memory access also eliminates the need for a tag check on that access. The compiler preserves the applicable checks when a safe API uses unsafe operations internally.

MTE links use WebAssembly bulk copy and fill for the WASIp1 memory routines when the selected instruction set allows them. The VM validates the full tagged ranges before a transfer. With `--no-bulk-memory`, the routines validate the ranges first and then use unaligned word transfers with byte tails. A downstream application can provide its own strong symbols for `memcpy`, `memmove` and `memset`.

Linux x86-64 Rust packages with `clang-rust-memtag` use proven stack lifetime optimizations and register-only high products for instrumented code. The backend can initialize the final stack slot directly when the source temporary never escapes and the destination is unused before the move. Bounded lookups in short constant tables can stay in locals. A private slice spill used only by an empty assembly barrier can also stay in locals when the barrier dominates its reloads. Debug fragments follow the pointer and length values. Each remaining stack allocation retains its own tag and is released on the applicable return or unwind path.

The Rust SDK compiles Core WebAssembly with WASIp1 imports. It rejects WASIp2, WASIp3 and Component Model targets. Guest programs request filesystem, clock, environment and thread access through VM policy.

A freestanding `#![no_std]` crate with a panic handler and an exported `_start` can use `wrrs --reactor`. In Xmake set `set_wros_profile({reactor = true})`. Use `--library NAME ROOT.rs` to compile a local dependency and `--edition` to select the source edition. The source distributions and reproducible build instructions are recorded in the Rust compiler sources.
