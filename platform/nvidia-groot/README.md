# nvidia-groot Platform Interfaces and All-Language Wrappers

`DROID observation.state`. Read one DROID sample from the GR00T demonstration dataset. Supply the 17 decoded float32 values in little-endian order. The end-effector slice is [0,9), gripper [9,10), and seven joints [10,17).

Supply the field or record described above, in little-endian byte order. Field accessors are `read_eef_9d`, `read_gripper_position`, `read_joint_position`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-groot.v1` (default version `v65536`, default profile `3366076661`)
- **Vendor Domain SDK Spec**: `NVIDIA Isaac GR00T N1 Foundation VLA Policy SDK` / `Packed DROID Tensor + ZMQ/ROS2` (`16` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `left_hip_pitch_joint`, actuator `left_hip_pitch_joint`, `actuator`, `nq=36 nv=35 nu=29`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `GrootPolicyConfigCmd`, `GrootActionChunkCmd`, `GrootObservationTokenCmd`, `GrootInferenceTelemetry`
- **4 Vendor Subsystem Clients**: `GrootPolicyLifecycleClient.load_and_warmup_policy`, `GrootActionChunkClient.validate_and_dispatch_action_chunk`, `GrootObservationTokenClient.encode_multi_modal_observation`, `GrootInferenceTelemetryClient.monitor_policy_latency`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `18` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `Gr00tPolicy::load_from_pretrained`, `Gr00tPolicy::get_action`, `Gr00tPolicy::reset`, `Gr00tPolicy::get_modality_config`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/nvidia_groot/robot.h>` (`uwrosv2_nvidia_groot_*`) and `<uwrosv2/nvidia_groot/robot.hpp>` (`uwrosv2::nvidia_groot`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/nvidia-groot/observation` and `uwrosv2/platform/nvidia-groot/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/nvidia-groot/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/nvidia-groot/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform nvidia-groot` and the desired language, copy `examples/nvidia-groot/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [demo_data/droid_sample/meta/modality.json](https://github.com/NVIDIA/Isaac-GR00T/blob/dac54b313160c201c450f97df0fd74ebd379c892/demo_data/droid_sample/meta/modality.json)
- [demo_data/droid_sample/meta/info.json](https://github.com/NVIDIA/Isaac-GR00T/blob/dac54b313160c201c450f97df0fd74ebd379c892/demo_data/droid_sample/meta/info.json)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
