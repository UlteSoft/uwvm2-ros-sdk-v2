# `booster` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `booster` (`booster`)
- **Vendor Domain SDK / Protocol**: `Booster Robotics B1/T1 Humanoid SDK` (`FastDDS + ROS2 XCDR1`, `23` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.booster.v1` (`v0` / profile `1381128135`)
- **Profiles**: `dds@0.1.0` (`2156572553`), `robocup@0.0.0` (`3719475107`), `ros2@0.0.0` (`1381128135`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`44` registered wire types)
- **Interface inventory**: `44` official records, `22` official constants, `256` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=30 nv=29 nu=23`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `booster_interface/ImuState` (fields: `rpy` (`f32`), `gyro` (`f32`), `acc` (`f32`))
- **Build Target**: `booster-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `BoosterLocoModeCmd` | `1464992769` | `loco_mode_code` (enum, `[0..5]`); `prepare_height_mm` (mm, `[200..900]`); `gait_enable_bit` (bool, `[0..1]`); `recover_trigger_bit` (bool, `[0..1]`); `api_token_id` (id, `[1000..9999]`) | Booster locomotion FSM mode and fall-recovery command |
| `BoosterLowMotorCmd` | `1464992770` | `motor_slot_idx` (joint, `[0..22]`); `pos_q_mrad` (mrad, `[-3142..3142]`); `vel_dq_mrad_s` (mrad/s, `[-8000..8000]`); `kp_gain_milli` (mNm/rad, `[0..500000]`); `kd_gain_milli` (mNms/rad, `[0..50000]`) | 500Hz Booster low-level motor PD+torque command |
| `BoosterHeadHandAuxCmd` | `1464992771` | `hand_side_code` (side, `[0..1]`); `head_pitch_mrad` (mrad, `[-600..600]`); `head_yaw_mrad` (mrad, `[-1200..1200]`); `hand_close_permille` (0.1%, `[0..1000]`); `led_pattern_code` (enum, `[0..7]`) | Booster head pitch/yaw, dexterous hand, and status LED |
| `BoosterDiagTelemetry` | `1464992772` | `loco_mode_code` (enum, `[0..5]`); `imu_pitch_mrad` (mrad, `[-1570..1570]`); `body_vx_mm_s` (mm/s, `[-2000..2500]`); `batt_soc_pct` (pct, `[0..100]`); `temp_max_mc` (mdegC, `[-10000..95000]`) | Booster IMU quaternion, odometry, and motor health state |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `BoosterLocoModeClient` | `change_locomotion_mode` | `BoosterLocoModeCmd` | `command` | `booster::robot::b1::B1LocoClient::ChangeMode` |
| `BoosterLowMotorClient` | `publish_low_level_motor_cmd` | `BoosterLowMotorCmd` | `command` | `booster_interface::msg::LowCmd` |
| `BoosterHeadHandAuxClient` | `rotate_head_and_control_hand` | `BoosterHeadHandAuxCmd` | `command` | `booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand` |
| `BoosterDiagTelemetryClient` | `decode_imu_and_motor_diag` | `BoosterDiagTelemetry` | `feedback` | `booster_interface::msg::ImuState / LowState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`BoosterLocoModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`BoosterLowMotorClient`): Enforce physical safety limits and sequence monotonicity on `BoosterLowMotorCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`BoosterHeadHandAuxClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `BoosterHeadHandAuxCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`BoosterDiagTelemetryClient`): Exercise `BoosterDiagTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `booster/visual-basic`, then run:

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
