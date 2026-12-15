# `trossen` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `trossen` (`trossen`)
- **Vendor Domain SDK / Protocol**: `Trossen Robotics Interbotix X-Series Arm SDK` (`Interbotix XS Dynamixel + ROS1/ROS2`, `6` DOF @ `200` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.trossen.v1` (`v65536` / profile `2513120984`)
- **Profiles**: `interbotix-ros2@2.0.0` (`3548952230`), `interbotix@1.0.0` (`2513120984`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `19` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=8 nv=8 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `interbotix_xs_msgs/JointTemps` (fields: `temps` (`i32`))
- **Build Target**: `trossen-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `InterbotixOperatingModeCmd` | `1464999425` | `cmd_target_type` (enum, `[0..2]`); `operating_mode` (enum, `[0..5]`); `torque_enable_bit` (bool, `[0..1]`); `profile_vel_ms` (ms, `[0..10000]`); `profile_acc_ms` (ms, `[0..5000]`) | Interbotix OperatingModes service and TorqueEnable command |
| `InterbotixJointGroupCmd` | `1464999426` | `group_idx` (group, `[0..4]`); `joint_idx` (joint, `[0..5]`); `angle_mrad` (mrad, `[-3142..3142]`); `moving_time_ms` (ms, `[10..30000]`); `accel_time_ms` (ms, `[0..10000]`) | Interbotix JointGroupCommand multi-axis target radians |
| `InterbotixGripperPwmCmd` | `1464999427` | `gripper_mode_code` (enum, `[0..2]`); `pwm_cmd_ticks` (pwm, `[-500..500]`); `delay_ms` (ms, `[0..5000]`); `pressure_permille` (0.1%, `[100..1000]`); `sleep_pose_bit` (bool, `[0..1]`) | Interbotix WidowX/ViperX PWM gripper grasp/release command |
| `InterbotixArmTelemetry` | `1464999428` | `joint_count` (dof, `[1..8]`); `waist_temp_c` (degC, `[0..85]`); `shoulder_temp_c` (degC, `[0..85]`); `meas_q_mrad` (mrad, `[-3142..3142]`); `torque_enabled_bit` (bool, `[0..1]`) | Interbotix JointTemps (celsius) and servo load telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `InterbotixModeConfigClient` | `set_operating_mode_and_torque` | `InterbotixOperatingModeCmd` | `command` | `interbotix_xs_msgs::srv::OperatingModes / TorqueEnable` |
| `InterbotixJointGroupClient` | `publish_joint_group_command` | `InterbotixJointGroupCmd` | `command` | `interbotix_xs_msgs::msg::JointGroupCommand` |
| `InterbotixGripperPwmClient` | `actuate_gripper_pwm` | `InterbotixGripperPwmCmd` | `command` | `interbotix_xs_msgs::msg::JointSingleCommand` |
| `InterbotixArmTelemetryClient` | `read_joint_temps_and_loads` | `InterbotixArmTelemetry` | `feedback` | `interbotix_xs_msgs::msg::JointTemps` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`InterbotixModeConfigClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`InterbotixJointGroupClient`): Enforce physical safety limits and sequence monotonicity on `InterbotixJointGroupCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`InterbotixGripperPwmClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `InterbotixGripperPwmCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`InterbotixArmTelemetryClient`): Exercise `InterbotixArmTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `trossen/visual-basic`, then run:

```bash
xmake f -y
xmake build
xmake test -j1
```

To target a specific Wasm ABI profile (for example Wasm32 or Memory64 WasmMTE):

```bash
xmake f -y -a wasm64_adm16 --wros_mte=y
xmake build && xmake test -j1
```

## Build and Test with Python (`build.py`)

Every example also ships an executable PEP 8 Python build driver delegating cleanly to `$UWVM_ROS_SDK_ROOT/tools/xmake/wros_build.py`:

```bash
python3 build.py info --json
python3 build.py configure
python3 build.py build
python3 build.py test
```

See also [Python Build Guide](../../../document/en/python-build.md) and [Xmake Build Guide](../../../document/en/install-xmake.md).
