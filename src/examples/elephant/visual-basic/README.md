# `elephant` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `elephant` (`elephant`)
- **Vendor Domain SDK / Protocol**: `Elephant Robotics MyCobot / MyArm SDK` (`Serial Binary + ROS1`, `6` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.elephant.v1` (`v0` / profile `4148910398`)
- **Profiles**: `agv_pro_ros2-humble-dev@1.0.8` (`782925785`), `agv_pro_ros2-humble@1.0.8` (`3563145123`), `foxy@0.0.0` (`3304424573`), `galactic@0.0.0` (`1225428449`), `humble@0.0.0` (`4148910398`), `kinetic@0.1.0` (`1374060347`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`196` registered wire types)
- **Interface inventory**: `196` official records, `130` official constants, `12161` routes, `0` RT ops, `5187` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `mycobot_pro/mycobotpro450_gazebo/config/mycobot_pro_450_force_gripper.urdf` (`urdf-joint-effort`, `nq=12 nv=12 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `myarm_communication/MyArmPumpStatus` (fields: `status` (`bool`), `pin1` (`i8`), `pin2` (`i8`))
- **Build Target**: `elephant-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `MyCobotPowerModeCmd` | `1464994305` | `power_on_bit` (bool, `[0..1]`); `fresh_mode_code` (enum, `[0..1]`); `servo_focus_bit` (bool, `[0..1]`); `baud_preset_code` (enum, `[0..4]`); `rgb_led_code` (enum, `[0..7]`) | MyCobot power_on, release_all_servos, and fresh-mode setup |
| `MyCobotAnglesSpeedCmd` | `1464994306` | `servo_id` (joint, `[1..7]`); `coord_mode` (enum, `[0..2]`); `angle_mdeg` (mdeg, `[-175000..175000]`); `speed_pct` (pct, `[1..100]`); `interp_mode` (enum, `[0..1]`) | MyCobot send_angles and speed profile command |
| `MyCobotGripperIoCmd` | `1464994307` | `gripper_state_code` (enum, `[0..1]`); `gripper_value_u8` (u8, `[0..100]`); `gripper_speed_pct` (pct, `[1..100]`); `pump_enable_bit` (bool, `[0..1]`); `pin_io_mask` (mask, `[0..15]`) | MyArm vacuum pump and adaptive gripper control command |
| `MyCobotStatusTelemetry` | `1464994308` | `power_status_bit` (bool, `[0..1]`); `pump_active_bit` (bool, `[0..1]`); `meas_angle_mdeg` (mdeg, `[-175000..175000]`); `servo_temp_mc` (mdegC, `[0..85000]`); `error_flag_word` (mask, `[0..255]`) | MyArm pump status, servo angles, and error telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `MyCobotPowerServoClient` | `power_on_and_enable_fresh_mode` | `MyCobotPowerModeCmd` | `command` | `MyCobot::power_on / set_fresh_mode` |
| `MyCobotJointAnglesClient` | `send_joint_angles` | `MyCobotAnglesSpeedCmd` | `command` | `MyCobot::send_angles / send_angle` |
| `MyCobotGripperPumpClient` | `control_gripper_and_pump` | `MyCobotGripperIoCmd` | `command` | `MyCobot::set_gripper_value / pump_control` |
| `MyCobotStatusTelemetryClient` | `decode_pump_and_servo_state` | `MyCobotStatusTelemetry` | `feedback` | `myarm_communication::MyArmPumpStatus` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`MyCobotPowerServoClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`MyCobotJointAnglesClient`): Enforce physical safety limits and sequence monotonicity on `MyCobotAnglesSpeedCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`MyCobotGripperPumpClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `MyCobotGripperIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`MyCobotStatusTelemetryClient`): Exercise `MyCobotStatusTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `elephant/visual-basic`, then run:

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
