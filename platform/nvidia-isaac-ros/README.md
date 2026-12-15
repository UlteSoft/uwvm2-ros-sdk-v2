# nvidia-isaac-ros Platform Interfaces and All-Language Wrappers

`isaac_ros_tensor_list_interfaces/TensorShape`. Read declared tensor rank and an indexed dimension from its length-prefixed uint32 dimension sequence.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_rank`, `read_dims`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1` (default version `v196864`, default profile `3259767355`)
- **Vendor Domain SDK Spec**: `NVIDIA Isaac ROS NITROS + VisualSLAM + Nvblox SDK` / `ROS2 NITROS GXF + DDS XCDR1` (`8` DOF @ `120` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `fr3_joint1`, actuator `fr3_joint1`, `actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `NitrosGraphConfigCmd`, `VisualSlamPoseQueryCmd`, `NvbloxMeshSliceCmd`, `NitrosPerfTelemetry`
- **4 Vendor Subsystem Clients**: `NitrosGraphLifecycleClient.activate_nitros_pipeline`, `VisualSlamTrackingClient.run_visual_slam_reset`, `NvbloxReconstructionClient.update_nvblox_esdf_slice`, `NitrosPerfTelemetryClient.decode_tensor_and_slam_metrics`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `18` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `NitrosNode::onConfigure`, `NitrosNode::onActivate`, `NitrosNode::registerSupportedType`, `VisualSlamNode::RegisterImu`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/nvidia_isaac_ros/robot.h>` (`uwrosv2_nvidia_isaac_ros_*`) and `<uwrosv2/nvidia_isaac_ros/robot.hpp>` (`uwrosv2::nvidia_isaac_ros`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/nvidia-isaac-ros/observation` and `uwrosv2/platform/nvidia-isaac-ros/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/nvidia-isaac-ros/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/nvidia-isaac-ros/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform nvidia-isaac-ros` and the desired language, copy `examples/nvidia-isaac-ros/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [isaac_ros_tensor_list_interfaces/msg/TensorShape.msg](https://github.com/NVIDIA-ISAAC-ROS/isaac_ros_common/blob/7bec6ae5dbb2faa11617f40226e8932a4a94e6e4/isaac_ros_tensor_list_interfaces/msg/TensorShape.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
