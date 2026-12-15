# robotis Platform Interfaces and All-Language Wrappers

`turtlebot3_msgs/SensorState`. Read the TurtleBot3 bumper bitmask, signed wheel encoders and battery field after its variable-size ROS header.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_bumper`, `read_left_encoder`, `read_right_encoder`, `read_battery`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.robotis.v1` (default version `v66054`, default profile `169880558`)
- **Vendor Domain SDK Spec**: `ROBOTIS Dynamixel SDK 2.0 + TurtleBot3 SDK` / `Dynamixel Protocol 2.0 + ROS1/ROS2` (`6` DOF @ `250` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `head_pan`, actuator `head_pan_act`, `actuator`, `nq=27 nv=26 nu=20`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `DynamixelOperatingModeCmd`, `DynamixelSyncGoalCmd`, `DynamixelRegisterIoCmd`, `DynamixelBusTelemetry`
- **4 Vendor Subsystem Clients**: `DynamixelTorqueModeClient.set_operating_mode_and_torque`, `DynamixelSyncWriteClient.group_sync_write_goal_positions`, `DynamixelControlTableClient.write_control_table_register`, `DynamixelBusTelemetryClient.decode_turtle_bot3_sensor_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `18` official records, `16` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `PortHandler::openPort`, `PortHandler::setBaudRate`, `PacketHandler::ping`, `PacketHandler::write1ByteTxRx`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/robotis/robot.h>` (`uwrosv2_robotis_*`) and `<uwrosv2/robotis/robot.hpp>` (`uwrosv2::robotis`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/robotis/observation` and `uwrosv2/platform/robotis/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/robotis/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/robotis/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform robotis` and the desired language, copy `examples/robotis/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [msg/SensorState.msg](https://github.com/ROBOTIS-GIT/turtlebot3_msgs/blob/76e78b0a34e07cf1dd16dafdc54c44f35c5b83eb/msg/SensorState.msg)
- [msg/Header.msg](https://github.com/ros/std_msgs/blob/34198520757d1aab358118a0ef294fe2609fde33/msg/Header.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
