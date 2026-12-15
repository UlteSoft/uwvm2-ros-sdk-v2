# nvidia-isaac-sim Platform Interfaces and All-Language Wrappers

`Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock`. Read simulator time from the ROS2 Clock output of the Isaac Sim ROS2 Publish Clock graph node. Its timeStamp input is expressed in seconds.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_clock_sec`, `read_clock_nanosec`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1` (default version `v262656`, default profile `3884460128`)
- **Vendor Domain SDK Spec**: `NVIDIA Isaac Sim OmniGraph ROS2 Bridge SDK` / `ROS2 DDS XCDR1 + SimulationControl` (`8` DOF @ `240` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `nv_humanoid.xml` (joint `left_elbow`, actuator `left_elbow`, `actuator`, `nq=28 nv=27 nu=21`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `IsaacSimStepModeCmd`, `IsaacSimArticulationCmd`, `IsaacSimSensorRigCmd`, `IsaacSimPhysicsTelemetry`
- **4 Vendor Subsystem Clients**: `IsaacSimTimelineClient.set_simulation_timeline`, `IsaacSimArticulationClient.command_articulation_joints`, `IsaacSimSensorCaptureClient.configure_rtx_sensor_rig`, `IsaacSimPhysicsTelemetryClient.decode_sim_clock_telemetry`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `1` profiles, `19` official records, `13` official constants, `3` routes (`1` feedback / `2` command), `0` RT ops, `16` native methods (e.g. `SimulationContext::play`, `SimulationContext::pause`, `SimulationContext::step`, `SimulationContext::reset`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/nvidia_isaac_sim/robot.h>` (`uwrosv2_nvidia_isaac_sim_*`) and `<uwrosv2/nvidia_isaac_sim/robot.hpp>` (`uwrosv2::nvidia_isaac_sim`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/nvidia-isaac-sim/observation` and `uwrosv2/platform/nvidia-isaac-sim/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/nvidia-isaac-sim/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/nvidia-isaac-sim/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform nvidia-isaac-sim` and the desired language, copy `examples/nvidia-isaac-sim/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [source/extensions/isaacsim.ros2.nodes/nodes/OgnROS2PublishClock.ogn](https://github.com/isaac-sim/IsaacSim/blob/87c95274f50836068b44eeb030bf62aa2108bdf8/source/extensions/isaacsim.ros2.nodes/nodes/OgnROS2PublishClock.ogn)
- [rosgraph_msgs/msg/Clock.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/rosgraph_msgs/msg/Clock.msg)
- [builtin_interfaces/msg/Time.msg](https://github.com/ros2/rcl_interfaces/blob/7aa3caf43377ea6ad615bc1040832e2c7566bfbe/builtin_interfaces/msg/Time.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
