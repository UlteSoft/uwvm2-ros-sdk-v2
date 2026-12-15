# flexiv Platform Interfaces and All-Language Wrappers

`flexiv_msgs/Digital`. Read the digital pin number and its boolean state from a flexiv_msgs/Digital element.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_pin`, `read_state`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.flexiv.v1` (default version `v131328`, default profile `4005340290`)
- **Vendor Domain SDK Spec**: `Flexiv Rizon RDK C++ / ROS 2 SDK` / `Flexiv RDK TCP/UDP + ROS2 XCDR1` (`7` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator `joint1`, `actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `FlexivOperationalModeCmd`, `FlexivRtJointTorqueCmd`, `FlexivCartesianImpedanceCmd`, `FlexivRobotStatesTelemetry`
- **4 Vendor Subsystem Clients**: `FlexivModeLifecycleClient.enable_and_set_rdk_mode`, `FlexivRtTorqueMotionClient.stream_joint_torque_command`, `FlexivCartesianGripperClient.set_cartesian_stiffness_and_gripper`, `FlexivRobotStatesClient.decode_robot_states_and_digital_io`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `80` wire types, `38` profiles, `80` official records, `34` official constants, `4915` routes (`977` feedback / `3938` command), `0` RT ops, `55` native methods (e.g. `Gripper.getGripperStates`, `Gripper.grasp`, `Gripper.move`, `Gripper.stop`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/flexiv/robot.h>` (`uwrosv2_flexiv_*`) and `<uwrosv2/flexiv/robot.hpp>` (`uwrosv2::flexiv`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/flexiv/observation` and `uwrosv2/platform/flexiv/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/flexiv/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/flexiv/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform flexiv` and the desired language, copy `examples/flexiv/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [flexiv_msgs/msg/Digital.msg](https://github.com/flexivrobotics/flexiv_ros2/blob/5188d2a4473e556a88ee0cfbe858e84ddd6979b8/flexiv_msgs/msg/Digital.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
