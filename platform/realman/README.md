# realman Platform Interfaces and All-Language Wrappers

`rm_ros_interfaces/Jointerrorcode`. Read an indexed 16-bit joint error code and the separately reported degree-of-freedom count.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_joint_error`, `read_dof`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.realman.v1` (default version `v131584`, default profile `1788676199`)
- **Vendor Domain SDK Spec**: `RealMan RM65 / RM75 Gen3 Robotics SDK (rm_ros2)` / `RM Socket TCP/UDP CANFD + ROS2 XCDR1` (`7` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `urdf/rm_65.urdf` (joint `joint1`, actuator ``, `urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `RealmanArmEnableCmd`, `RealmanMoveJServoCmd`, `RealmanForceGripperCmd`, `RealmanArmTelemetry`
- **4 Vendor Subsystem Clients**: `RealmanArmStateClient.set_arm_power_and_collision`, `RealmanCanfdMoveClient.send_movej_canfd`, `RealmanForceGripperClient.pick_gripper_and_zero_force`, `RealmanRealtimeTelemetryClient.decode_joint_error_and_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `18` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `RM_Arm::rm_create_robot_arm`, `RM_Arm::rm_get_arm_software_info`, `RM_Arm::rm_movej`, `RM_Arm::rm_movel`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/realman/robot.h>` (`uwrosv2_realman_*`) and `<uwrosv2/realman/robot.hpp>` (`uwrosv2::realman`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/realman/observation` and `uwrosv2/platform/realman/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/realman/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/realman/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform realman` and the desired language, copy `examples/realman/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [rm_ros_interfaces/msg/Jointerrorcode.msg](https://github.com/RealManRobot/ros2_rm_robot/blob/5fc226e93358e73c165b2af54b583389f813049e/rm_ros_interfaces/msg/Jointerrorcode.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
