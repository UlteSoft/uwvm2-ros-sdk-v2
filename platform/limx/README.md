# limx Platform Interfaces and All-Language Wrappers

`limxsdk::msg::perception_msgs::HeightEstimateResult`. Read the LimX height estimate and header sequence from the compact little-endian mros message, including its trailing description string.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_estimate_height`, `read_header_seq`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.limx.v1` (default version `v65536`, default profile `1313700722`)
- **Vendor Domain SDK Spec**: `LimX Dynamics Tron1 / PointFoot C++ & ROS2 SDK` / `UDP LowLevel + ROS1/ROS2` (`12` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `xml/robot.xml` (joint `hip_L_Joint`, actuator `hip_L_Joint`, `actuator`, `nq=13 nv=12 nu=6`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `LimxLocomotionModeCmd`, `LimxPointFootMotorCmd`, `LimxSensorCalibCmd`, `LimxDiagnosticTelemetry`
- **4 Vendor Subsystem Clients**: `LimxStandLifecycleClient.switch_locomotion_mode`, `LimxLowLevelMotorClient.publish_robot_cmd`, `LimxImuCalibrationClient.trigger_perception_and_calib`, `LimxDiagnosticTelemetryClient.decode_height_and_diag`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `18` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `PointFoot::getInstance`, `PointFoot::init`, `PointFoot::subscribeRobotState`, `PointFoot::publishRobotCmd`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/limx/robot.h>` (`uwrosv2_limx_*`) and `<uwrosv2/limx/robot.hpp>` (`uwrosv2::limx`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/limx/observation` and `uwrosv2/platform/limx/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/limx/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/limx/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform limx` and the desired language, copy `examples/limx/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [include/limxsdk/msg/perception_msgs/HeightEstimateResult.h](https://github.com/limxdynamics/limxsdk-lowlevel/blob/61624b58663b47928717069ff0eab2f1c85ec733/include/limxsdk/msg/perception_msgs/HeightEstimateResult.h)
- [include/limxsdk/codec/codec.h](https://github.com/limxdynamics/limxsdk-lowlevel/blob/61624b58663b47928717069ff0eab2f1c85ec733/include/limxsdk/codec/codec.h)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
