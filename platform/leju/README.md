# leju Platform Interfaces and All-Language Wrappers

`kuavo_msgs/BatteryInfo`. Read millivolts, signed milliamperes, percentage and six NTC temperatures in degrees Celsius.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_voltage`, `read_current`, `read_percentage`, `read_temperatures`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.leju.v1` (default version `v65536`, default profile `1738202912`)
- **Vendor Domain SDK Spec**: `Leju Robotics Kuavo Humanoid SDK (kuavo-ros2 / kuavo)` / `ROS1/ROS2 DDS XCDR1` (`28` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml` (joint `waist_yaw_joint`, actuator `waist_yaw_motor`, `actuator`, `nq=15 nv=13 nu=3`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `KuavoPhaseModeCmd`, `KuavoWholeBodyJointCmd`, `KuavoDexHandHeadCmd`, `KuavoHumanoidTelemetry`
- **4 Vendor Subsystem Clients**: `KuavoPhaseLifecycleClient.change_gait_phase_and_arm_mode`, `KuavoWholeBodyMotionClient.publish_whole_body_cmd`, `KuavoDexHandHeadClient.control_dex_hand_and_head`, `KuavoHumanoidTelemetryClient.read_battery_and_sensors`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `17` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `KuavoRobot::init`, `KuavoRobot::controlArm`, `KuavoRobot::controlHand`, `KuavoRobot::controlHead`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/leju/robot.h>` (`uwrosv2_leju_*`) and `<uwrosv2/leju/robot.hpp>` (`uwrosv2::leju`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/leju/observation` and `uwrosv2/platform/leju/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/leju/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/leju/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform leju` and the desired language, copy `examples/leju/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [src/kuavo_msgs/msg/BatteryInfo.msg](https://github.com/LejuRobotics/kuavo-ros-opensource/blob/2634d9fa891bb9b4987cddc7977599922342a316/src/kuavo_msgs/msg/BatteryInfo.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
