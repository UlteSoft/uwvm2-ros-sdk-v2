# yaskawa Platform Interfaces and All-Language Wrappers

`motoros2_interfaces/ErrorInfo`. Read MotoROS2 error number, signed subcode and split timestamp across the variable-length message text.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_number`, `read_sub_code`, `read_datetime_sec`, `read_datetime_nanosec`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.yaskawa.v1` (default version `v512`, default profile `2733954916`)
- **Vendor Domain SDK Spec**: `Yaskawa Motoman MotoROS2 SDK (motoros2_interfaces)` / `Micro-ROS / MotoROS2 DDS XCDR1` (`6` DOF @ `250` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `urdf/sia10d.urdf` (joint `joint_s`, actuator ``, `urdf-joint-effort`, `nq=7 nv=7 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `MotoRos2TrajModeCmd`, `MotoRos2JointTrajPtCmd`, `MotoRos2SingleIoCmd`, `MotoRos2ControllerTelemetry`
- **4 Vendor Subsystem Clients**: `MotoRos2ServoModeClient.start_trajectory_mode`, `MotoRos2TrajQueueClient.send_joint_trajectory_point`, `MotoRos2IoRegisterClient.write_single_io_address`, `MotoRos2StatusTelemetryClient.decode_error_info_and_status`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `19` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `MotoRos2::Init`, `MotoRos2::StartTrajMode`, `MotoRos2::StopTrajMode`, `MotoRos2::ResetError`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/yaskawa/robot.h>` (`uwrosv2_yaskawa_*`) and `<uwrosv2/yaskawa/robot.hpp>` (`uwrosv2::yaskawa`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/yaskawa/observation` and `uwrosv2/platform/yaskawa/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/yaskawa/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/yaskawa/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform yaskawa` and the desired language, copy `examples/yaskawa/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [msg/ErrorInfo.msg](https://github.com/Yaskawa-Global/motoros2_interfaces/blob/24a63cf8a7a582c9fa6744507d605415462c9c17/msg/ErrorInfo.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
