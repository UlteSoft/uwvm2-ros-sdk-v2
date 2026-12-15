# elephant Platform Interfaces and All-Language Wrappers

`myarm_communication/MyArmPumpStatus`. Read myArm pump status and the two signed pin fields.

Supply a compact ROS 1 message body, starting at its first field. Field accessors are `read_status`, `read_pin1`, `read_pin2`; the SDK provides `ObservationRecord`, `DriverEnvelope`, 48-byte 2-page `AGP\1` attachment paging, WasmMTE-safe `RobotClient` host bindings, and subsystem wrappers.

- **Host Extension Module**: `uwvm_ros_v2.platform_extension.elephant.v1` (default version `v0`, default profile `4148910398`)
- **Vendor Domain SDK Spec**: `Elephant Robotics MyCobot / MyArm SDK` / `Serial Binary + ROS1` (`6` DOF @ `100` Hz)
- **MuJoCo 3.9.0 Simulation Model**: `mycobot_pro/mycobotpro450_gazebo/config/mycobot_pro_450_force_gripper.urdf` (joint `joint1`, actuator ``, `urdf-joint-effort`, `nq=12 nv=12 nu=0`, `288B` submit / `40B` result / reject status `13`)
- **4 Typed 24-Byte LE Domain Records**: `MyCobotPowerModeCmd`, `MyCobotAnglesSpeedCmd`, `MyCobotGripperIoCmd`, `MyCobotStatusTelemetry`
- **4 Vendor Subsystem Clients**: `MyCobotPowerServoClient.power_on_and_enable_fresh_mode`, `MyCobotJointAnglesClient.send_joint_angles`, `MyCobotGripperPumpClient.control_gripper_and_pump`, `MyCobotStatusTelemetryClient.decode_pump_and_servo_state`

The inventory counts registered names. High-level observation records project selected fields. Re-encoding may discard other fields. Verify the upstream API, simulator and device separately for each version.

- **Interface inventory**: `196` wire types, `43` profiles, `196` official records, `130` official constants, `12161` routes (`2489` feedback / `9672` command), `0` RT ops, `5187` native methods (e.g. `ChassisControl/close`, `ChassisControl/get_base_version`, `ChassisControl/get_power_voltage`, `ChassisControl/get_ultrasonic_value`)
- **Wire Codec Operations**: `wire.encode` / `wire.decode` with 24-byte `AGP\1` attachment paging
- **C / C++**: `<uwrosv2/elephant/robot.h>` (`uwrosv2_elephant_*`) and `<uwrosv2/elephant/robot.hpp>` (`uwrosv2::elephant`)
- **Rust**: `wros_observation` / `wros_robot` crates export `read_*`, `ObservationRecord`, `DriverEnvelope`, and `RobotClient`.
- **JS / TypeScript**: `uwrosv2/platform/elephant/observation` and `uwrosv2/platform/elephant/robot` (`Uint8Array`, `bigint`, `wros.addressOf`).
- **AssemblyScript / WAT**: `uwrosv2/platform/elephant/robot` (Memory64 WasmMTE) and `include/u2rosv2/platform/elephant/wat/robot.wat` alongside `observation.ts` / `observation.wat`.
- **32 languages with separate Go and TinyGo targets**: C, C++, ObjC, ObjC++, Rust, Zig, Odin, D, Nim, Fortran, Pascal, Ada, MoonBit, Swift, Go, TinyGo, Java, Kotlin, C#, F#, Visual Basic, AssemblyScript, JavaScript, TypeScript, Python, WAT, Common Lisp, Lua, Perl, PHP, GNU R, Ruby, and Tcl.

## Build and Run (Xmake & Python)

Install `--platform elephant` and the desired language, copy `examples/elephant/<language>` to a working directory, and set `UWVM_ROS_SDK_ROOT` and `WROS_VM`:

- **Official Xmake**: `xmake f -y && xmake build && xmake test -j1` (uses canonical `set_wros_*()` controls in `tools/xmake/ros.lua`)
- **Normative Python**: `python3 build.py configure && python3 build.py build && python3 build.py test` (delegates to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`)

## Upstream Definitions

- [myArm/myarm_communication/msg/MyArmPumpStatus.msg](https://github.com/elephantrobotics/mycobot_ros/blob/3a0357d2afec2706c299f6d51ac46b6b128067f8/myArm/myarm_communication/msg/MyArmPumpStatus.msg)

The `platform.json` manifest records each source revision, SHA-256, and platform extension contract metadata.
