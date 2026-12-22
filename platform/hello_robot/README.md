# hello_robot Platform Interfaces and All-Language Wrappers

`Wacc_Protocol_P0.unpack_status`. Read the unextended Stretch wrist accelerometer P0 status body on its little-endian host, after the RPC identifier or optional extension. Timestamp is the raw device counter before host-side conversion.

Supply the field or record described above, in little-endian byte order. Field accessors are `read_ax`, `read_az`, `read_a0`, `read_single_tap_count`, `read_timestamp`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.hello_robot.v1` (default version `v512`, default profile `2260725097`)
- **Vendor Domain SDK Spec**: `Hello Robot Stretch Body / Stretch ROS 2 SDK` / `Wacc P0 USB Binary + ROS2` (`5` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint_head_pan`, actuator `head_pan`, `actuator`, `nq=31 nv=29 nu=8`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `StretchRunstopModeCmd`, `StretchMobileArmCmd`, `StretchDexWristGripperCmd`, `StretchRobotTelemetry`
- **4 Vendor Subsystem Clients**: `StretchHomingModeClient.home_and_set_runstop`, `StretchBaseLiftArmClient.move_base_lift_and_arm`, `StretchWristGripperHeadClient.set_dex_wrist_and_gripper`, `StretchTelemetryClient.unpack_wacc_status`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `120` wire types, `175` profiles, `120` official records, `103` official constants, `9280` routes (`416` feedback / `8864` command), `0` RT ops, `1083` native methods (e.g. `AbstractRobotClient.at_goal`, `AbstractRobotClient.execute_trajectory`, `AbstractRobotClient.get_base_pose`, `AbstractRobotClient.get_pose_graph`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/hello_robot/robot.h>` (`uwrosv2_hello_robot_*`) and `<uwrosv2/hello_robot/robot.hpp>` (`uwrosv2::hello_robot`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/hello_robot/observation` and `uwrosv2/platform/hello_robot/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/hello_robot/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/hello_robot/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform hello_robot` and the desired language, copy `examples/hello_robot/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [body/stretch_body/wacc.py](https://github.com/hello-robot/stretch_body/blob/92c9db0cc9ade6535f822e83bbf10cbd0c68136a/body/stretch_body/wacc.py)
- [body/stretch_body/transport.py](https://github.com/hello-robot/stretch_body/blob/92c9db0cc9ade6535f822e83bbf10cbd0c68136a/body/stretch_body/transport.py)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
