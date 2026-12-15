# clearpath Platform Interfaces and All-Language Wrappers

`clearpath_dock_msgs/DockState`. Read the docking state. The upstream enum assigns 1 to DOCKED and 3 to FAILED.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_state`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.clearpath.v1` (default version `v132864`, default profile `2557357624`)
- **Vendor Domain SDK Spec**: `Clearpath Robotics Platform + Dock ROS 2 SDK` / `ROS1 / ROS2 DDS XCDR1` (`4` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `husky_description/urdf/base.urdf.xacro` (joint `joint_front_left_wheel`, actuator ``, `urdf-joint-effort`, `nq=11 nv=10 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `ClearpathPlatformModeCmd`, `ClearpathCmdVelDriveCmd`, `ClearpathDockLightCmd`, `ClearpathBmsTelemetry`
- **4 Vendor Subsystem Clients**: `ClearpathPlatformModeClient.configure_safety_and_drive_mode`, `ClearpathDriveMotionClient.publish_velocity_twist`, `ClearpathDockLightingClient.trigger_dock_and_lights`, `ClearpathBmsTelemetryClient.decode_dock_and_battery`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `96` wire types, `6` profiles, `96` official records, `326` official constants, `1240` routes (`514` feedback / `726` command), `0` RT ops, `16` native methods (e.g. `PlatformController::SetStopStatus`, `PlatformController::SendCmdVel`, `PlatformController::SetLights`, `PlatformController::SetFanControl`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/clearpath/robot.h>` (`uwrosv2_clearpath_*`) and `<uwrosv2/clearpath/robot.hpp>` (`uwrosv2::clearpath`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/clearpath/observation` and `uwrosv2/platform/clearpath/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/clearpath/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/clearpath/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform clearpath` and the desired language, copy `examples/clearpath/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [clearpath_outdoornav_msgs/clearpath_dock_msgs/msg/DockState.msg](https://github.com/clearpathrobotics/clearpath_msgs/blob/c17b52e7ba7061310493b43d5b1cd4ffd33cc9b6/clearpath_outdoornav_msgs/clearpath_dock_msgs/msg/DockState.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
