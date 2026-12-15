# nvidia Platform Interfaces and All-Language Wrappers

`isaac_ros_nova_interfaces/EncoderTicks`. Read Nova left/right wheel tick counts and the encoder-provided 64-bit timestamp after the ROS header.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_left_ticks`, `read_right_ticks`, `read_encoder_timestamp`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia.v1` (default version `v196864`, default profile `4155559655`)
- **Vendor Domain SDK Spec**: `NVIDIA Nova Isaac Platform SDK (Carter / Nova Orin)` / `ROS2 DDS XCDR1 + NITROS` (`4` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `nv_ant.xml` (joint `hip_4`, actuator ``, `actuator`, `nq=15 nv=14 nu=8`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `NovaLifecycleModeCmd`, `NovaChassisNavCmd`, `NovaSensorSyncCmd`, `NovaHealthTelemetry`
- **4 Vendor Subsystem Clients**: `NovaSystemLifecycleClient.activate_nova_manager`, `NovaOdometryNavClient.send_carter_twist_command`, `NovaHawkSensorSyncClient.configure_hawk_ptp_sync`, `NovaHealthTelemetryClient.decode_encoder_ticks`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `19` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `NovaNode::OnConfigure`, `NovaNode::OnActivate`, `CorrelatedTimestampDriver::Publish`, `EncoderTicksNode::PublishTicks`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/nvidia/robot.h>` (`uwrosv2_nvidia_*`) and `<uwrosv2/nvidia/robot.hpp>` (`uwrosv2::nvidia`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/nvidia/observation` and `uwrosv2/platform/nvidia/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/nvidia/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/nvidia/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform nvidia` and the desired language, copy `examples/nvidia/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [isaac_ros_nova_interfaces/msg/EncoderTicks.msg](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_common/blob/7bec6ae5dbb2faa11617f40226e8932a4a94e6e4/isaac_ros_nova_interfaces/msg/EncoderTicks.msg)
- [std_msgs/msg/Header.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/std_msgs/msg/Header.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
