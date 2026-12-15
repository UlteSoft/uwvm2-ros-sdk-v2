# pal Platform Interfaces and All-Language Wrappers

`pal_device_msgs/BatteryState`. Read PAL battery charge state and percentage. The MEDIUM charge state has value 3.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_charge_state`, `read_battery_percentage`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.pal.v1` (default version `v3840`, default profile `3372065317`)
- **Vendor Domain SDK Spec**: `PAL Robotics TIAGo / TALOS SDK (pal_msgs + play_motion)` / `ROS1 / ROS2 Control + play_motion2` (`14` DOF @ `200` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `scene_motor.xml` (joint `arm_1_joint`, actuator `arm_1_joint_motor`, `actuator`, `nq=29 nv=28 nu=14`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `PalPlayMotionModeCmd`, `PalWholeBodyJointCmd`, `PalGripperSpeechCmd`, `PalControllerTelemetry`
- **4 Vendor Subsystem Clients**: `PalMotionManagerClient.execute_play_motion_preset`, `PalWholeBodyTrajClient.send_torso_and_arm_goal`, `PalGripperTtsClient.command_gripper_and_tts`, `PalDiagnosticsClient.read_battery_and_diagnostics`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `1` wire types, `2` profiles, `18` official records, `13` official constants, `6` routes (`2` feedback / `4` command), `0` RT ops, `16` native methods (e.g. `PlayMotionClient::sendGoal`, `PlayMotionClient::cancelMotion`, `PlayMotionClient::isMotionAvailable`, `ControllerManager::switchControllers`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/pal/robot.h>` (`uwrosv2_pal_*`) and `<uwrosv2/pal/robot.hpp>` (`uwrosv2::pal`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/pal/observation` and `uwrosv2/platform/pal/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/pal/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/pal/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform pal` and the desired language, copy `examples/pal/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [pal_device_msgs/msg/BatteryState.msg](https://github.com/pal-robotics/pal_msgs/blob/a9b3d52908626e0cf1f230b4dc4a962299d232f3/pal_device_msgs/msg/BatteryState.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
