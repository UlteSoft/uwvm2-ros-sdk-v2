# deep_robotics Platform Interfaces and All-Language Wrappers

`drdds/ImuDataValue`. Read attitude and inertial components from the ImuDataValue carried inside drdds/ImuData.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_roll`, `read_yaw`, `read_omega_z`, `read_acc_z`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.deep_robotics.v1` (default version `v65792`, default profile `247606524`)
- **Vendor Domain SDK Spec**: `Deep Robotics Lite3 / X30 Quadruped SDK` / `UDP Motion SDK + ROS2 DDS` (`12` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `Lite3.xml` (joint `FL_HipX_joint`, actuator `FL_HipX_joint_ctrl`, `actuator`, `nq=19 nv=18 nu=12`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `DeepRoboticsGaitModeCmd`, `DeepRoboticsJointTorqueCmd`, `DeepRoboticsPayloadIoCmd`, `DeepRoboticsStateTelemetry`
- **4 Vendor Subsystem Clients**: `DeepRoboticsGaitModeClient.set_locomotion_gait`, `DeepRoboticsJointTorqueClient.send_leg_joint_command`, `DeepRoboticsPayloadIoClient.configure_payload_rails`, `DeepRoboticsStateTelemetryClient.decode_imu_and_contact`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `44` wire types, `21` profiles, `44` official records, `14` official constants, `435` routes (`197` feedback / `238` command), `0` RT ops, `16` native methods (e.g. `Sender::SendCmd`, `Sender::RobotCtl`, `Sender::AllJointBackZero`, `Receiver::GetRobotData`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/deep_robotics/robot.h>` (`uwrosv2_deep_robotics_*`) and `<uwrosv2/deep_robotics/robot.hpp>` (`uwrosv2::deep_robotics`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/deep_robotics/observation` and `uwrosv2/platform/deep_robotics/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/deep_robotics/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/deep_robotics/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform deep_robotics` and the desired language, copy `examples/deep_robotics/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [src/drdds/msg/ImuDataValue.msg](https://github.com/DeepRoboticsLab/sdk_deploy/blob/9ea6ee94bfe90c9a36f5799d39f8dc1d821128db/src/drdds/msg/ImuDataValue.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
