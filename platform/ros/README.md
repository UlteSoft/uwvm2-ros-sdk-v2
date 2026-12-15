# ros Platform Interfaces and All-Language Wrappers

`geometry_msgs/Quaternion`. Read quaternion components in ROS x, y, z, w order. The decoder accepts a packed ROS 1 body or an encapsulated ROS 2 CDR1 body.

Supply a 32-byte ROS 1 quaternion or a CDR1-encapsulated ROS 2 quaternion. Field accessors are `read_x`, `read_y`, `read_z`, `read_w`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros.v1` (default version `v131072`, default profile `2483816442`)
- **Vendor Domain SDK Spec**: `ROS 1 <-> ROS 2 Cross-Generation Common Bridge SDK` / `ROS1 TCPROS + ROS2 XCDR1 + TF2` (`8` DOF @ `200` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `right_j0`, actuator `a0`, `actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `RosBridgeRouteModeCmd`, `RosTf2TransformFrameCmd`, `RosRelayTopicCmd`, `RosBridgeTelemetry`
- **4 Vendor Subsystem Clients**: `RosBridgeLifecycleClient.configure_bridge_direction`, `RosTf2TransformClient.broadcast_transform_quaternion`, `RosRelayChannelClient.transcode_and_relay_topic`, `RosBridgeTelemetryClient.decode_bridge_health`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `16` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `BridgeFactory::create_bridge`, `BridgeFactory::convert_ros1_to_ros2`, `BridgeFactory::convert_ros2_to_ros1`, `TransformBroadcaster::sendTransform`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/ros/robot.h>` (`uwrosv2_ros_*`) and `<uwrosv2/ros/robot.hpp>` (`uwrosv2::ros`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/ros/observation` and `uwrosv2/platform/ros/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/ros/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/ros/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform ros` and the desired language, copy `examples/ros/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros/common_msgs/blob/092bc230c8153dd4cfee0c84c9796cc7e6b09fdb/geometry_msgs/msg/Quaternion.msg)
- [geometry_msgs/msg/Quaternion.msg](https://github.com/ros2/common_interfaces/blob/a941f14bb318d8d904505ed935ccbb97f24a70a4/geometry_msgs/msg/Quaternion.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
