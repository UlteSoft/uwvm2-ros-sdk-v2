# booster Platform Interfaces and All-Language Wrappers

`booster_interface/ImuState`. Read an indexed roll/pitch/yaw, gyroscope or accelerometer component. Each array has three elements.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_rpy`, `read_gyro`, `read_acc`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.booster.v1` (default version `v0`, default profile `1381128135`)
- **Vendor Domain SDK Spec**: `Booster Robotics B1/T1 Humanoid SDK` / `FastDDS + ROS2 XCDR1` (`23` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `AAHead_yaw`, actuator `AAHead_yaw`, `actuator`, `nq=30 nv=29 nu=23`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `BoosterLocoModeCmd`, `BoosterLowMotorCmd`, `BoosterHeadHandAuxCmd`, `BoosterDiagTelemetry`
- **4 Vendor Subsystem Clients**: `BoosterLocoModeClient.change_locomotion_mode`, `BoosterLowMotorClient.publish_low_level_motor_cmd`, `BoosterHeadHandAuxClient.rotate_head_and_control_hand`, `BoosterDiagTelemetryClient.decode_imu_and_motor_diag`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `44` wire types, `3` profiles, `44` official records, `22` official constants, `256` routes (`77` feedback / `179` command), `0` RT ops, `16` native methods (e.g. `B1LocoClient::Init`, `B1LocoClient::ChangeMode`, `B1LocoClient::Move`, `B1LocoClient::RotateHead`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/booster/robot.h>` (`uwrosv2_booster_*`) and `<uwrosv2/booster/robot.hpp>` (`uwrosv2::booster`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/booster/observation` and `uwrosv2/platform/booster/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/booster/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/booster/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform booster` and the desired language, copy `examples/booster/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [src/interface/booster_ros2_interface/msg/ImuState.msg](https://github.com/BoosterRobotics/robocup_demo/blob/fa4f31ccb4428a9e60e90b4f54eb80499caeb0ca/src/interface/booster_ros2_interface/msg/ImuState.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
