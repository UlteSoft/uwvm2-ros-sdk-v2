# Universal Robots

C, C++ and Rust provide typed XCDRv1 codecs for all eight ur_dashboard_msgs messages from Universal Robots ROS 2 Driver 7.3.0. Independent qualification is pending. [Dashboard message codecs](cdr.md)

## Platform interfaces and language bindings

`ur_dashboard_msgs/SafetyStatus`. Read the dashboard safety-state code. The named constants include PROTECTIVE_STOP (3) and SAFEGUARD_STOP (5).

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_status`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.universal_robots.v1` (default version `v459520`, default profile `3501097133`)
- **Vendor Domain SDK Spec**: `Universal Robots ur_rtde + ur_robot_driver SDK` / `Dashboard TCP + 500Hz RTDE + ROS2 XCDR1` (`6` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `shoulder_pan_joint`, actuator `shoulder_pan`, `actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `UrDashboardModeCmd`, `UrRtdeServoJCmd`, `UrToolIoPayloadCmd`, `UrRtdeReceiveTelemetry`
- **4 Vendor Subsystem Clients**: `UrDashboardClient.power_on_and_release_brakes`, `UrRtdeControlClient.send_rtde_servo_j`, `UrToolIoClient.set_tool_voltage_and_payload`, `UrRtdeReceiveClient.read_rtde_and_safety_status`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `3` wire types, `1` profiles, `96` official records, `114` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `RTDEControlInterface::moveJ`, `RTDEControlInterface::moveL`, `RTDEControlInterface::servoJ`, `RTDEControlInterface::speedJ`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/universal_robots/robot.h>` (`uwrosv2_universal_robots_*`) and `<uwrosv2/universal_robots/robot.hpp>` (`uwrosv2::universal_robots`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/universal_robots/observation` and `uwrosv2/platform/universal_robots/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/universal_robots/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/universal_robots/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform universal_robots` and the desired language, copy `examples/universal_robots/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [ur_dashboard_msgs/msg/SafetyStatus.msg](https://github.com/UniversalRobots/Universal_Robots_ROS2_Driver/blob/262330ed9b5467a17c8ceae09567991e22d13944/ur_dashboard_msgs/msg/SafetyStatus.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
