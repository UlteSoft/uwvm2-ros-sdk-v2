# dobot Platform Interfaces and All-Language Wrappers

`dobot_msgs_v4/RobotStatus`. Read the independent enable and connection flags in the six-axis V4 status message.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_is_enable`, `read_is_connected`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.dobot.v1` (default version `v263685`, default profile `1184024337`)
- **Vendor Domain SDK Spec**: `Dobot CR / Nova / Magician V4 SDK` / `TCP JSON/Binary + ROS2 XCDR1` (`6` DOF @ `250` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `urdf/cr16_robot.urdf` (joint `joint1`, actuator ``, `urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `DobotDashboardModeCmd`, `DobotMovJServoCmd`, `DobotToolIoCmd`, `DobotRealtimeTelemetry`
- **4 Vendor Subsystem Clients**: `DobotDashboardClient.enable_and_clear_error`, `DobotMotionMoveClient.send_mov_j_or_servo_j`, `DobotToolIoGripperClient.set_tool_digital_output`, `DobotRealtimeTelemetryClient.read_robot_status_packet`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `294` wire types, `14` profiles, `294` official records, `40` official constants, `1206` routes (`72` feedback / `1134` command), `0` RT ops, `16` native methods (e.g. `DobotDashboard::EnableRobot`, `DobotDashboard::DisableRobot`, `DobotDashboard::ClearError`, `DobotDashboard::ResetRobot`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/dobot/robot.h>` (`uwrosv2_dobot_*`) and `<uwrosv2/dobot/robot.hpp>` (`uwrosv2::dobot`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/dobot/observation` and `uwrosv2/platform/dobot/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/dobot/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/dobot/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform dobot` and the desired language, copy `examples/dobot/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [dobot_msgs_v4/msg/RobotStatus.msg](https://github.com/Dobot-Arm/DOBOT_6Axis_ROS2_V4/blob/ec201c40d5db63185a3593ec9c39f80fe25aa527/dobot_msgs_v4/msg/RobotStatus.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
