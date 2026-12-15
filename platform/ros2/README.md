# ROS 2

The default is Jazzy. Two opt-in profiles add nine Mitsubishi MELFA status topics and two Kawasaki KHI status topics. [MELFA and KHI telemetry](industrial.md)

## Platform interfaces and language bindings

`builtin_interfaces/Duration`. Read normalized ROS 2 duration fields. For instance, -2 seconds and 300000000 nanoseconds represent -1.7 seconds.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_sec`, `read_nanosec`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros2.v1` (default version `v131072`, default profile `1436092777`)
- **Vendor Domain SDK Spec**: `ROS 2 Jazzy rclcpp / Lifecycle & QoS SDK` / `DDS XCDR1 + rclcpp` (`8` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator `act1`, `actuator`, `nq=13 nv=13 nu=8`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `Ros2LifecycleTransitionCmd`, `Ros2QosPublishCmd`, `Ros2ActionGoalCmd`, `Ros2ExecutorTelemetry`
- **4 Vendor Subsystem Clients**: `Ros2LifecycleNodeClient.trigger_lifecycle_transition`, `Ros2QosPublisherClient.publish_with_qos_profile`, `Ros2ActionServiceClient.send_goal_or_cancel_action`, `Ros2ExecutorTelemetryClient.read_duration_and_qos_metrics`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `6` wire types, `4` profiles, `21` official records, `13` official constants, `17` routes (`13` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `rclcpp::Node::create_publisher`, `rclcpp::Node::create_subscription`, `rclcpp::Node::create_client`, `rclcpp::Node::create_service`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/ros2/robot.h>` (`uwrosv2_ros2_*`) and `<uwrosv2/ros2/robot.hpp>` (`uwrosv2::ros2`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/ros2/observation` and `uwrosv2/platform/ros2/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/ros2/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/ros2/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform ros2` and the desired language, copy `examples/ros2/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [builtin_interfaces/msg/Duration.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Duration.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
