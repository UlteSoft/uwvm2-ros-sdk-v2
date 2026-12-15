# ABB

C, C++ and Rust encode and decode 25 ABB ROS 1 messages, 22 service request/response pairs and the shared Header. [ROS1 message and service records](ros1.md)

## Platform interfaces and language bindings

`abb_rapid_msgs/Pos`. Read X, Y and Z from the ROS representation of a RAPID pos.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_x`, `read_y`, `read_z`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.abb.v1` (default version `v1280`, default profile `66756009`)
- **Vendor Domain SDK Spec**: `ABB RobotWare abb_libegm + abb_librws` / `RWS REST/WebSocket + EGM UDP + ROS1` (`6` DOF @ `250` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `abb_irb1200_support/urdf/irb1200_5_90.xacro` (joint `joint_3`, actuator ``, `urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `AbbRwsStateCmd`, `AbbEgmJointCmd`, `AbbRapidIoCmd`, `AbbEgmControllerTelemetry`
- **4 Vendor Subsystem Clients**: `AbbRwsStateMachineClient.set_auto_motors_and_rapid`, `AbbEgmGuidanceClient.send_egm_joint_reference`, `AbbRapidIoClient.write_signal_and_symbol`, `AbbControllerMonitorClient.monitor_controller_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `3` wire types, `2` profiles, `139` official records, `127` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `508` native methods (e.g. `Channel::getMechanicalUnitGroupName`, `Channel::read`, `Channel::write`, `Controller::calculate`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/abb/robot.h>` (`uwrosv2_abb_*`) and `<uwrosv2/abb/robot.hpp>` (`uwrosv2::abb`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/abb/observation` and `uwrosv2/platform/abb/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/abb/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/abb/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform abb` and the desired language, copy `examples/abb/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [abb_rapid_msgs/msg/Pos.msg](https://github.com/ros-industrial/abb_robot_driver_interfaces/blob/da809cd0bb6f270c0814fca07d7d4a5c0385fc39/abb_rapid_msgs/msg/Pos.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
