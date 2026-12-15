# `agilex` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `agilex` (`agilex`)
- **Vendor Domain SDK / Protocol**: `AgileX Scout/Hunter Chassis + Piper 6-DOF Arm SDK` (`SocketCAN + ROS1/ROS2 Bridge`, `6` DOF @ `200` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.agilex.v1` (`v771` / profile `3566125322`)
- **Profiles**: `bunker_ros2@0.1.0` (`4088204024`), `bunker_ros@0.3.3` (`1158266563`), `hunter_ros2@0.0.0` (`602953770`), `hunter_ros@0.0.0` (`2556491372`), `limo_ros2@0.0.1` (`1803409470`), `limo_ros@0.0.0` (`2011160489`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`20` registered wire types)
- **Interface inventory**: `20` official records, `14` official constants, `89` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=8 nv=8 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `scout_msgs/ScoutBmsStatus` (fields: `soc` (`f64`), `battery_voltage` (`f64`), `battery_current` (`f64`), `alarm_status_1` (`u8`))
- **Build Target**: `agilex-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `AgilexChassisModeCmd` | `1464992513` | `ctrl_mode_code` (enum, `[0..3]`); `park_brake_flag` (bool, `[0..1]`); `can_bus_idx` (bus, `[0..3]`); `base_state_req` (enum, `[0..4]`); `watchdog_ms` (ms, `[20..2000]`) | AgileX CAN command mode and parking brake configuration |
| `AgilexTwistArmCmd` | `1464992514` | `drive_mode_code` (enum, `[0..3]`); `arm_joint_idx` (joint, `[0..5]`); `linear_x_mm_s` (mm/s, `[-3000..3000]`); `angular_z_mrad_s` (mrad/s, `[-2500..2500]`); `joint_pos_mrad` (mrad, `[-3142..3142]`) | Scout chassis SE2 twist or Piper 6-DOF joint setpoint |
| `AgilexPiperGripperCmd` | `1464992515` | `gripper_enable_flag` (bool, `[0..1]`); `stroke_um` (um, `[0..70000]`); `effort_mn` (mN, `[500..50000]`); `light_mode_code` (enum, `[0..3]`); `light_pct` (pct, `[0..100]`) | Piper end-effector width and front/rear lighting control |
| `AgilexPlatformTelemetry` | `1464992516` | `ctrl_mode_code` (enum, `[0..3]`); `bms_voltage_mv` (mV, `[20000..30500]`); `bms_current_ma` (mA, `[-50000..50000]`); `meas_vel_mm_s` (mm/s, `[-3000..3000]`); `fault_code_word` (mask, `[0..65535]`) | Scout BMS battery voltage, chassis velocity, and Piper feedback |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `AgilexChassisModeClient` | `enable_can_control_mode` | `AgilexChassisModeCmd` | `command` | `scout_msgs::ScoutControlMode / PiperEnable` |
| `AgilexMobilityArmClient` | `send_motion_twist_or_joint` | `AgilexTwistArmCmd` | `command` | `scout_msgs::ScoutMotion / PiperJointCtrl` |
| `AgilexPiperGripperClient` | `set_gripper_and_lights` | `AgilexPiperGripperCmd` | `command` | `scout_msgs::ScoutLightCmd / PiperGripperCtrl` |
| `AgilexPlatformTelemetryClient` | `decode_bms_and_motion` | `AgilexPlatformTelemetry` | `feedback` | `scout_msgs::ScoutBmsStatus` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`AgilexChassisModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`AgilexMobilityArmClient`): Enforce physical safety limits and sequence monotonicity on `AgilexTwistArmCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`AgilexPiperGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `AgilexPiperGripperCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`AgilexPlatformTelemetryClient`): Exercise `AgilexPlatformTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `agilex/visual-basic`, then run:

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
