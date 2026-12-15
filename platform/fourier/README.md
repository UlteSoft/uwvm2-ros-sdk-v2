# fourier Platform Interfaces and All-Language Wrappers

`simulator_pub_msg`. Decode the complete Fourier Aurora MuJoCo simulator feedback message including its LCM fingerprint, signed motor count and big-endian joint and contact values.

Supply the big-endian LCM message body, starting at the eight-byte type fingerprint. Field accessors are `read_timestamp`, `read_q`, `read_q_dot`, `read_lf_touch`, `read_rf_touch`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.fourier.v1` (default version `v262401`, default profile `2370013281`)
- **Vendor Domain SDK Spec**: `Fourier Intelligence Aurora GR-1 / GR-2 SDK` / `LCM Big-Endian Wire + ROS2 XCDR1` (`32` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `left_hip_pitch_joint`, actuator `left_hip_pitch_link`, `actuator`, `nq=30 nv=29 nu=23`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `FourierFsmStateCmd`, `FourierWholeBodyPdCmd`, `FourierDexHandCmd`, `FourierAuroraTelemetry`
- **4 Vendor Subsystem Clients**: `FourierFsmLifecycleClient.set_aurora_fsm_state`, `FourierWholeBodyPdClient.set_joint_pd_command`, `FourierDexHandClient.set_dex_hand_fingers`, `FourierAuroraTelemetryClient.decode_aurora_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `45` wire types, `107` profiles, `45` official records, `13` official constants, `7172` routes (`229` feedback / `6943` command), `0` RT ops, `16` native methods (e.g. `AuroraClient::Init`, `AuroraClient::SetFsmState`, `AuroraClient::GetFsmState`, `AuroraClient::SetVelocityCommand`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/fourier/robot.h>` (`uwrosv2_fourier_*`) and `<uwrosv2/fourier/robot.hpp>` (`uwrosv2::fourier`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/fourier/observation` and `uwrosv2/platform/fourier/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/fourier/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/fourier/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform fourier` and the desired language, copy `examples/fourier/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [sim/mujoco/simulator_pub_msg.py](https://github.com/FFTAI/fourier_aurora_sdk/blob/b434869719ae256d02d8285e88ea2b22c1515602/sim/mujoco/simulator_pub_msg.py)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
