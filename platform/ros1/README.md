# ros1 Platform Interfaces and All-Language Wrappers

`std_msgs/Time`. Read ROS 1 time as two unsigned 32-bit values, seconds and nanoseconds.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_data_sec`, `read_data_nsec`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros1.v1` (default version `v69376`, default profile `2787983830`)
- **Vendor Domain SDK Spec**: `ROS 1 Noetic roscpp NodeHandle SDK` / `ROS 1 Compact Binary / TCPROS` (`8` DOF @ `200` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `shoulder_pan_joint`, actuator `shoulder_pan`, `actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `Ros1NodeLifecycleCmd`, `Ros1TopicPublishCmd`, `Ros1ServiceGoalCmd`, `Ros1MasterGraphTelemetry`
- **4 Vendor Subsystem Clients**: `Ros1NodeHandleClient.init_node_handle_and_rate`, `Ros1TopicPublisherClient.publish_ros1_message`, `Ros1ServiceActionClient.call_service_or_action_goal`, `Ros1GraphTelemetryClient.decode_ros1_time_and_stats`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `20` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `ros::init`, `ros::NodeHandle::advertise`, `ros::NodeHandle::subscribe`, `ros::NodeHandle::serviceClient`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/ros1/robot.h>` (`uwrosv2_ros1_*`) and `<uwrosv2/ros1/robot.hpp>` (`uwrosv2::ros1`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/ros1/observation` and `uwrosv2/platform/ros1/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/ros1/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/ros1/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform ros1` and the desired language, copy `examples/ros1/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [msg/Time.msg](https://github.com/ros/std_msgs/blob/34198520757d1aab358118a0ef294fe2609fde33/msg/Time.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
