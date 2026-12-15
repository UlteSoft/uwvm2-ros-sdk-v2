# kuka Platform Interfaces and All-Language Wrappers

`kuka_driver_interfaces/KssStatus`. Read the reported RSI cycle (1 means 4 ms, 2 means 12 ms), drive power, guard stop and operation mode.

Supply an encapsulated ROS 2 CDR1 message, with big- or little-endian representation. Field accessors are `read_cycle_time`, `read_drives_powered`, `read_guard_stop`, `read_operation_mode`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.kuka.v1` (default version `v131072`, default profile `1645821729`)
- **Vendor Domain SDK Spec**: `KUKA LBR iiwa FRI + RSI + KSS Driver SDK` / `FRI UDP 1kHz + RSI XML + ROS2` (`7` DOF @ `1000` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `joint1`, actuator `actuator1`, `actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `KukaFriSessionModeCmd`, `KukaFriJointTorqueCmd`, `KukaRsiCartesianCmd`, `KukaFriMonitorTelemetry`
- **4 Vendor Subsystem Clients**: `KukaFriSessionClient.configure_fri_session_mode`, `KukaFriJointOverlayClient.send_fri_joint_impedance_cmd`, `KukaRsiCartesianIoClient.send_rsi_cartesian_corr`, `KukaFriMonitorClient.read_kss_and_fri_telemetry`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `67` wire types, `104` profiles, `67` official records, `76` official constants, `3575` routes (`1850` feedback / `1725` command), `0` RT ops, `24` native methods (e.g. `kuka.fri.CartesianVector`, `kuka.fri.ConnectionInfo`, `kuka.fri.FRICommandMessage`, `kuka.fri.FRIMonitoringMessage`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/kuka/robot.h>` (`uwrosv2_kuka_*`) and `<uwrosv2/kuka/robot.hpp>` (`uwrosv2::kuka`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/kuka/observation` and `uwrosv2/platform/kuka/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/kuka/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/kuka/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform kuka` and the desired language, copy `examples/kuka/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [kuka_driver_interfaces/msg/KssStatus.msg](https://github.com/kuka-ros/kuka_drivers/blob/15fbb6941356390c38bbd135a0676dfd96a050c0/kuka_driver_interfaces/msg/KssStatus.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
