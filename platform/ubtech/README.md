# ubtech Platform Interfaces and All-Language Wrappers

`grab_demo_msgs/GraspCandidate`. Read the detection confidence and candidate height reported by the perception node. The message includes two stamped frames, group and class strings.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_confidence`, `read_pose_pose_position_z`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ubtech.v1` (default version `v65536`, default profile `4288009472`)
- **Vendor Domain SDK Spec**: `UBTECH Walker Humanoid + TK_SDK` / `ROS2 DDS XCDR1` (`32` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `mjcf/tienkung.xml` (joint `hip_roll_l_joint`, actuator `hip_roll_l_joint1`, `actuator`, `nq=27 nv=26 nu=20`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `WalkerGaitModeCmd`, `WalkerLimbJointCmd`, `WalkerHandGraspCmd`, `WalkerHumanoidTelemetry`
- **4 Vendor Subsystem Clients**: `WalkerGaitLifecycleClient.switch_walker_gait_mode`, `WalkerLimbMotionClient.publish_limb_joint_target`, `WalkerHandGraspClient.execute_grasp_candidate`, `WalkerHumanoidTelemetryClient.decode_walker_telemetry`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `18` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `WalkerSdk::Connect`, `WalkerSdk::EnableServos`, `WalkerSdk::SwitchGaitMode`, `WalkerSdk::SendWalkVelocity`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/ubtech/robot.h>` (`uwrosv2_ubtech_*`) and `<uwrosv2/ubtech/robot.hpp>` (`uwrosv2::ubtech`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/ubtech/observation` and `uwrosv2/platform/ubtech/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/ubtech/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/ubtech/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform ubtech` and the desired language, copy `examples/ubtech/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [src/grab_demo_msgs/msg/GraspCandidate.msg](https://github.com/UBTECH-Robot/tk_sdk_demo/blob/3df9f9dc7689203fb673a21d8205bb597ed4fafe/src/grab_demo_msgs/msg/GraspCandidate.msg)
- [std_msgs/msg/Header.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/std_msgs/msg/Header.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)
- [geometry_msgs/msg/PoseStamped.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/PoseStamped.msg)
- [geometry_msgs/msg/Pose.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Pose.msg)
- [geometry_msgs/msg/Point.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Point.msg)
- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Quaternion.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
