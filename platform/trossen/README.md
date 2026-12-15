# trossen Platform Interfaces and All-Language Wrappers

`interbotix_xs_msgs/JointTemps`. Read a joint temperature in degrees Celsius by its index in the diagnostic message. The joint names precede the temperature sequence.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_temps`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.trossen.v1` (default version `v65536`, default profile `2513120984`)
- **Vendor Domain SDK Spec**: `Trossen Robotics Interbotix X-Series Arm SDK` / `Interbotix XS Dynamixel + ROS1/ROS2` (`6` DOF @ `200` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `waist`, actuator `waist`, `actuator`, `nq=8 nv=8 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `InterbotixOperatingModeCmd`, `InterbotixJointGroupCmd`, `InterbotixGripperPwmCmd`, `InterbotixArmTelemetry`
- **4 Vendor Subsystem Clients**: `InterbotixModeConfigClient.set_operating_mode_and_torque`, `InterbotixJointGroupClient.publish_joint_group_command`, `InterbotixGripperPwmClient.actuate_gripper_pwm`, `InterbotixArmTelemetryClient.read_joint_temps_and_loads`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `19` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `InterbotixManipulatorXS::start_robot`, `InterbotixArmXSInterface::set_ee_pose_components`, `InterbotixArmXSInterface::set_joint_positions`, `InterbotixArmXSInterface::go_to_home_pose`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/trossen/robot.h>` (`uwrosv2_trossen_*`) and `<uwrosv2/trossen/robot.hpp>` (`uwrosv2::trossen`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/trossen/observation` and `uwrosv2/platform/trossen/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/trossen/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/trossen/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform trossen` and the desired language, copy `examples/trossen/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [interbotix_ros_xseries/interbotix_xs_msgs/msg/JointTemps.msg](https://github.com/Interbotix/interbotix_ros_core/blob/172841ffa93f7556fff9c7455ad0e77688fa156e/interbotix_ros_xseries/interbotix_xs_msgs/msg/JointTemps.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
