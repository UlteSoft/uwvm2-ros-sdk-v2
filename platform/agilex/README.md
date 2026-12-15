# agilex Platform Interfaces and All-Language Wrappers

`scout_msgs/ScoutBmsStatus`. Read the Scout battery management system charge, voltage, current and first alarm byte.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_soc`, `read_battery_voltage`, `read_battery_current`, `read_alarm_status_1`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.agilex.v1` (default version `v771`, default profile `3566125322`)
- **Vendor Domain SDK Spec**: `AgileX Scout/Hunter Chassis + Piper 6-DOF Arm SDK` / `SocketCAN + ROS1/ROS2 Bridge` (`6` DOF @ `200` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator `joint1`, `actuator`, `nq=8 nv=8 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `AgilexChassisModeCmd`, `AgilexTwistArmCmd`, `AgilexPiperGripperCmd`, `AgilexPlatformTelemetry`
- **4 Vendor Subsystem Clients**: `AgilexChassisModeClient.enable_can_control_mode`, `AgilexMobilityArmClient.send_motion_twist_or_joint`, `AgilexPiperGripperClient.set_gripper_and_lights`, `AgilexPlatformTelemetryClient.decode_bms_and_motion`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `20` wire types, `14` profiles, `20` official records, `14` official constants, `89` routes (`66` feedback / `23` command), `0` RT ops, `16` native methods (e.g. `ScoutBase::Connect`, `ScoutBase::EnableCommandedMode`, `ScoutBase::SetMotionCommand`, `ScoutBase::SetLightCommand`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/agilex/robot.h>` (`uwrosv2_agilex_*`) and `<uwrosv2/agilex/robot.hpp>` (`uwrosv2::agilex`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/agilex/observation` and `uwrosv2/platform/agilex/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/agilex/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/agilex/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform agilex` and the desired language, copy `examples/agilex/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [scout_msgs/msg/ScoutBmsStatus.msg](https://github.com/agilexrobotics/scout_ros/blob/01e07881cdc566c3a657e288c59a75577992d13e/scout_msgs/msg/ScoutBmsStatus.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
