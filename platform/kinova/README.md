# kinova Platform Interfaces and All-Language Wrappers

`kortex_driver/ActuatorCyclic_Feedback`. Read Kortex actuator feedback ID, communication jitter, main-board voltage and motor temperature from the generated ROS message.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_feedback_id_identifier`, `read_jitter_comm`, `read_voltage`, `read_temperature_motor`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.kinova.v1` (default version `v518`, default profile `1530776326`)
- **Vendor Domain SDK Spec**: `Kinova Kortex Gen3 / Gen3 Lite API` / `Kortex UDP Cyclic + TCP Router + ROS1` (`7` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint_1`, actuator `joint_1`, `actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `KortexServoingModeCmd`, `KortexCyclicActuatorCmd`, `KortexGripperFingerCmd`, `KortexCyclicTelemetry`
- **4 Vendor Subsystem Clients**: `KortexBaseConfigClient.configure_servoing_and_faults`, `KortexBaseCyclicClient.refresh_cyclic_actuator_cmd`, `KortexGripperClient.send_gripper_command`, `KortexFeedbackTelemetryClient.decode_actuator_cyclic_feedback`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `55` wire types, `55` profiles, `55` official records, `22` official constants, `11489` routes (`1921` feedback / `9568` command), `0` RT ops, `622` native methods (e.g. `ethcomm.Ethernet_Communication_BroadcastSendPacket`, `ethcomm.Ethernet_Communication_CloseCommunication`, `ethcomm.Ethernet_Communication_GetActiveDevice`, `ethcomm.Ethernet_Communication_GetDeviceCount`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/kinova/robot.h>` (`uwrosv2_kinova_*`) and `<uwrosv2/kinova/robot.hpp>` (`uwrosv2::kinova`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/kinova/observation` and `uwrosv2/platform/kinova/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/kinova/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/kinova/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform kinova` and the desired language, copy `examples/kinova/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_Feedback.msg](https://github.com/Kinovarobotics/ros_kortex/blob/c3280d8a6a6b5d96590d51538e3f265710a6c77d/kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_Feedback.msg)
- [kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_MessageId.msg](https://github.com/Kinovarobotics/ros_kortex/blob/c3280d8a6a6b5d96590d51538e3f265710a6c77d/kortex_driver/msg/generated/actuator_cyclic/ActuatorCyclic_MessageId.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
