# doosan Platform Interfaces and All-Language Wrappers

`dsr_msgs/LogAlarm`. Read alarm level, group and index, with bounds checks on all three trailing parameter strings.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_level`, `read_group`, `read_index`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.doosan.v1` (default version `v65792`, default profile `3011065143`)
- **Vendor Domain SDK Spec**: `Doosan Robotics DRFL C++ / dsr_msgs ROS SDK` / `DRFL Real-Time + ROS1/ROS2` (`6` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `m0609/scene.xml` (joint `joint_1`, actuator ``, `actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `DoosanAccessModeCmd`, `DoosanMoveJRtCmd`, `DoosanForceControlCmd`, `DoosanMonitoringTelemetry`
- **4 Vendor Subsystem Clients**: `DoosanAccessControlClient.request_access_and_mode`, `DoosanRtMotionClient.send_rt_servo_joint`, `DoosanForceComplianceClient.configure_task_compliance`, `DoosanMonitoringTelemetryClient.poll_monitoring_and_alarm`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `356` wire types, `15` profiles, `356` official records, `27` official constants, `3854` routes (`302` feedback / `3552` command), `0` RT ops, `688` native methods (e.g. `c/CheckNewFlange`, `c/PrintFParam`, `c/PrintUCParam`, `c/_CloseConnection`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/doosan/robot.h>` (`uwrosv2_doosan_*`) and `<uwrosv2/doosan/robot.hpp>` (`uwrosv2::doosan`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/doosan/observation` and `uwrosv2/platform/doosan/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/doosan/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/doosan/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform doosan` and the desired language, copy `examples/doosan/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [robot_ws/src/dsr_msgs/msg/LogAlarm.msg](https://github.com/DoosanRobotics/doosan-robot/blob/19d520d7df599dc9751f3e8a41337c399c418a47/robot_ws/src/dsr_msgs/msg/LogAlarm.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
