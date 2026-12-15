# Boston Dynamics

Spot SDK 5.0.1 (default) and 5.2.0, Spot ROS 1 and ROS 2, and three read-only Orbit v1 queries. [Profiles and site peers](profiles.md)

## Platform interfaces and language bindings

`bosdyn.api.PointCloud.data`. Read the XYZ_32F data field of a Spot point cloud. Each point contains three consecutive little-endian float32s. Pass the extracted protobuf bytes field and a zero-based point index.

Supply the field or record described above, in little-endian byte order. Field accessors are `read_x`, `read_y`, `read_z`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.boston_dynamics.v1` (default version `v327681`, default profile `535878328`)
- **Vendor Domain SDK Spec**: `Boston Dynamics bosdyn.client Spot SDK` / `Protobuf over gRPC + ROS2` (`12` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (joint `fl_hx`, actuator `fl_hx`, `actuator`, `nq=19 nv=18 nu=12`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `SpotLeasePowerCmd`, `SpotSe2VelocityCmd`, `SpotArmClawCmd`, `SpotMetricsTelemetry`
- **4 Vendor Subsystem Clients**: `SpotLeasePowerClient.acquire_lease_and_power_on`, `SpotMobilityCommandClient.send_se2_velocity_command`, `SpotArmGripperClient.command_arm_claw_gripper`, `SpotStateMetricsClient.poll_robot_state_and_cloud`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1371` wire types, `5` profiles, `1319` official records, `14` official constants, `866` routes (`170` feedback / `696` command), `0` RT ops, `16` native methods (e.g. `LeaseClient::AcquireLease`, `LeaseClient::ReturnLease`, `LeaseKeepAlive::Start`, `EstopClient::RegisterEndpoint`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/boston_dynamics/robot.h>` (`uwrosv2_boston_dynamics_*`) and `<uwrosv2/boston_dynamics/robot.hpp>` (`uwrosv2::boston_dynamics`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/boston_dynamics/observation` and `uwrosv2/platform/boston_dynamics/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/boston_dynamics/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/boston_dynamics/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform boston_dynamics` and the desired language, copy `examples/boston_dynamics/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [protos/bosdyn/api/point_cloud.proto](https://github.com/boston-dynamics/spot-sdk/blob/16a98aae3b818082288504c6e53b59a67666aaeb/protos/bosdyn/api/point_cloud.proto)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
