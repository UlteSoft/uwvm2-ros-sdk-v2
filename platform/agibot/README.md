# agibot Platform Interfaces and All-Language Wrappers

`aimdk_msgs/JointState`. Read joint feedback after the variable-length joint name. The final uint16 is the joint error code.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_position`, `read_velocity`, `read_effort`, `read_error_code`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.agibot.v1` (default version `v65536`, default profile `0`)
- **Vendor Domain SDK Spec**: `AgiBot AimDK Humanoid & Dual-Arm SDK` / `ROS2 DDS XCDR1 + AimRT Proto/JSON` (`32` DOF @ `500` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `left_hip_pitch_joint`, actuator `motor_left_hip_pitch_joint`, `actuator`, `nq=38 nv=37 nu=31`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `AimdkLifecycleCmd`, `AimdkWholeBodyJointCmd`, `AimdkDexHandCmd`, `AimdkSystemTelemetry`
- **4 Vendor Subsystem Clients**: `AimdkLifecycleClient.transition_mc_action`, `AimdkWholeBodyMotionClient.publish_whole_body_joints`, `AimdkDexHandEffectorClient.set_dex_hand_grasp`, `AimdkSystemTelemetryClient.decode_system_telemetry`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `133` wire types, `5` profiles, `133` official records, `176` official constants, `358` routes (`200` feedback / `158` command), `0` RT ops, `18` native methods (e.g. `AimdkClient::GetMcAction`, `AimdkClient::SetMcAction`, `AimdkClient::SetMcPreset`, `AimdkClient::SetMcInputSource`)
- **Wire Codec Operations**: `cdr.encode` / `cdr.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/agibot/robot.h>` (`uwrosv2_agibot_*`) and `<uwrosv2/agibot/robot.hpp>` (`uwrosv2::agibot`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/agibot/observation` and `uwrosv2/platform/agibot/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/agibot/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/agibot/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform agibot` and the desired language, copy `examples/agibot/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [src/aimdk_msgs/interface/robot/hal/msg/JointState.msg](https://x2-aimdk.agibot.com/downloads/aimdk-sdk-v1_0_0-aimdk-aarch64-a424add7-artifacts.zip)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
