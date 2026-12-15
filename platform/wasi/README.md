# wasi Platform Interfaces and All-Language Wrappers

`__wasi_fdstat_t`. Read the WASI Preview 1 fd_fdstat_get result in guest memory, including both 64-bit rights masks. The ABI places these masks at offsets 8 and 16.

Supply the field or record described above, in little-endian byte order. Field accessors are `read_fs_filetype`, `read_fs_flags`, `read_fs_rights_base`, `read_fs_rights_inheriting`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.wasi.v1` (default version `v256`, default profile `127807053`)
- **Vendor Domain SDK Spec**: `WASI Snapshot Preview 1 Capability-Safe System SDK` / `WASI Preview 1 + Wasm64 ADM16 MTE` (`8` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `humanoid.xml` (joint `abdomen_z`, actuator `abdomen_z`, `actuator`, `nq=28 nv=27 nu=21`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `WasiRightsModeCmd`, `WasiFdReadWriteCmd`, `WasiClockPollSubCmd`, `WasiFdStatTelemetry`
- **4 Vendor Subsystem Clients**: `WasiCapabilityGrantClient.verify_preopen_fd_stat`, `WasiDescriptorIoClient.execute_bounded_fd_io`, `WasiClockPollClient.sample_clock_and_poll`, `WasiFdStatTelemetryClient.decode_fd_stat_struct`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `18` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `18` native methods (e.g. `wasi::args_get`, `wasi::args_sizes_get`, `wasi::environ_get`, `wasi::clock_time_get`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/wasi/robot.h>` (`uwrosv2_wasi_*`) and `<uwrosv2/wasi/robot.hpp>` (`uwrosv2::wasi`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/wasi/observation` and `uwrosv2/platform/wasi/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/wasi/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/wasi/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform wasi` and the desired language, copy `examples/wasi/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [libc-bottom-half/headers/public/wasi/wasip1.h](https://github.com/WebAssembly/wasi-libc/blob/2e6fb9d8ee0cdf9e431fbcabe8af3115de000a13/libc-bottom-half/headers/public/wasi/wasip1.h)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
