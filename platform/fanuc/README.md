# fanuc Platform Interfaces and All-Language Wrappers

`fanuc_msgs/ForceSensor`. Read sensor force in newtons, moment in newton-metres and sensor type (2 denotes an external sensor).

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_force_x`, `read_force_z`, `read_moment_z`, `read_fs_type`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.fanuc.v1` (default version `v132352`, default profile `1130163310`)
- **Vendor Domain SDK Spec**: `FANUC Stream Motion (8ms) + RMI SDK` / `UDP Stream Motion + TCP RMI + ROS2` (`6` DOF @ `125` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `J1`, actuator `J1`, `actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `FanucRmiModeCmd`, `FanucStreamJointCmd`, `FanucToolIoRegCmd`, `FanucStreamStatusTelemetry`
- **4 Vendor Subsystem Clients**: `FanucRmiControllerClient.initialize_rmi_and_start_stream`, `FanucStreamMotionClient.send_stream_joint_command`, `FanucToolIoRegisterClient.write_register_or_dout`, `FanucStreamStatusClient.read_force_and_stream_status`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `151` wire types, `28` profiles, `151` official records, `102` official constants, `1274` routes (`449` feedback / `825` command), `0` RT ops, `65` native methods (e.g. `fanuc_stream/msg/CommandPacket`, `fanuc_stream/msg/ControllerCapabilityPacket`, `fanuc_stream/msg/ControllerCapabilityResultPacket`, `fanuc_stream/msg/ForceSensorConfigPacket`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/fanuc/robot.h>` (`uwrosv2_fanuc_*`) and `<uwrosv2/fanuc/robot.hpp>` (`uwrosv2::fanuc`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/fanuc/observation` and `uwrosv2/platform/fanuc/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/fanuc/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/fanuc/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform fanuc` and the desired language, copy `examples/fanuc/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [fanuc_msgs/msg/ForceSensor.msg](https://github.com/FANUC-CORPORATION/fanuc_driver/blob/da5db3f611cdc9dffe687e056c4e79bea584bf5c/fanuc_msgs/msg/ForceSensor.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
