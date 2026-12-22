# Franka

C, C++, Rust and Go (standard Go and TinyGo) encode and decode 137 ROS 2 XCDRv1 records for the Franka arm, gripper, spine and their standard dependencies. [CDR message and service records](cdr.md)

## Platform interfaces and language bindings

`franka_msgs/Elbow`. Read either component of all five elbow arrays and validate the complete record.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_position`, `read_desired_position`, `read_commanded_position`, `read_commanded_velocity`, `read_commanded_acceleration`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.franka.v1` (default version `v198145`, default profile `2696821091`)
- **Vendor Domain SDK Spec**: `Franka Robotics libfranka + franka_ros2` / `FCI UDP 1kHz + ROS2 XCDR1 + RT Host Validation` (`7` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator `actuator1`, `actuator`, `nq=9 nv=9 nu=8`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `FrankaModeCmd`, `FrankaJointMotionCmd`, `FrankaGripperGraspCmd`, `FrankaModelTelemetry`
- **4 Vendor Subsystem Clients**: `FrankaModeRecoveryClient.recover_and_set_collision`, `FrankaArmMotionClient.send_rt_joint_command`, `FrankaGripperClient.execute_grasp_action`, `FrankaModelTelemetryClient.decode_robot_state_and_elbow`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `172` wire types, `121` profiles, `200` official records, `89` official constants, `13431` routes (`2039` feedback / `11392` command), `14` RT ops, `122` native methods (e.g. `franka::Torques::Torques`, `franka::JointPositions::JointPositions`, `franka::JointVelocities::JointVelocities`, `franka::CartesianPose::CartesianPose`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging plus `rt.compute` / `rt.validate`
- **C / C++**: `<uwrosv2/franka/robot.h>` (`uwrosv2_franka_*`) and `<uwrosv2/franka/robot.hpp>` (`uwrosv2::franka`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/franka/observation` and `uwrosv2/platform/franka/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/franka/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/franka/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform franka` and the desired language, copy `examples/franka/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [franka_msgs/msg/Elbow.msg](https://github.com/frankarobotics/franka_ros2/blob/4acc05c01ebfcdf916ee6b3df966df0ad7b2f9ec/franka_msgs/msg/Elbow.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
