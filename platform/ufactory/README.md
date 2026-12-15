# ufactory Platform Interfaces and All-Language Wrappers

`xarm_msgs/IOState`. Read both digital and both analog input-port states from xArm IOState.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_digital_1`, `read_digital_2`, `read_analog_1`, `read_analog_2`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ufactory.v1` (default version `v65536`, default profile `740312003`)
- **Vendor Domain SDK Spec**: `UFactory xArm / Lite6 C++ & ROS 2 SDK (xarm_msgs)` / `xArm TCP Socket + ROS1/ROS2` (`7` DOF @ `250` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator ``, `actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `XArmAxisStateModeCmd`, `XArmServoJointCmd`, `XArmGripperIoCmd`, `XArmRealtimeTelemetry`
- **4 Vendor Subsystem Clients**: `XArmMotionStateClient.enable_and_configure_mode`, `XArmServoMotionClient.send_servo_joint_setpoint`, `XArmGripperCioClient.control_gripper_and_gpio`, `XArmRealtimeTelemetryClient.decode_io_and_error_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `20` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `XArmAPI::motion_enable`, `XArmAPI::set_mode`, `XArmAPI::set_state`, `XArmAPI::clean_error`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/ufactory/robot.h>` (`uwrosv2_ufactory_*`) and `<uwrosv2/ufactory/robot.hpp>` (`uwrosv2::ufactory`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/ufactory/observation` and `uwrosv2/platform/ufactory/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/ufactory/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/ufactory/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform ufactory` and the desired language, copy `examples/ufactory/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [xarm_msgs/msg/IOState.msg](https://github.com/xArm-Developer/xarm_ros/blob/3bc6c4da51769d90ce2a6d1419a0b65446d177e3/xarm_msgs/msg/IOState.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
