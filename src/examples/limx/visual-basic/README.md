# `limx` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `limx` (`limx`)
- **Vendor Domain SDK / Protocol**: `LimX Dynamics Tron1 / PointFoot C++ & ROS2 SDK` (`UDP LowLevel + ROS1/ROS2`, `12` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.limx.v1` (`v65536` / profile `1313700722`)
- **Profiles**: `limxsdk-ros2@1.0.0` (`3293243281`), `limxsdk@1.0.0` (`1313700722`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `xml/robot.xml` (`actuator`, `nq=13 nv=12 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `limxsdk::msg::perception_msgs::HeightEstimateResult` (fields: `estimate_height` (`f64`), `header_seq` (`u32`))
- **Build Target**: `limx-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `LimxLocomotionModeCmd` | `1464996609` | `loco_mode_code` (enum, `[0..5]`); `percept_mode_code` (enum, `[0..3]`); `motor_enable_bit` (bool, `[0..1]`); `stand_height_mm` (mm, `[350..850]`); `watchdog_ms` (ms, `[5..2000]`) | LimX PointFoot/Tron1 stand/walk FSM transition command |
| `LimxPointFootMotorCmd` | `1464996610` | `leg_slot_idx` (leg, `[0..1]`); `motor_idx` (joint, `[0..11]`); `q_des_mrad` (mrad, `[-3142..3142]`); `dq_des_mrad_s` (mrad/s, `[-12000..12000]`); `tau_ff_mnm` (mNm, `[-80000..80000]`) | 1kHz LimX PointFoot low-level joint PD + torque setpoint |
| `LimxSensorCalibCmd` | `1464996611` | `calib_action_code` (enum, `[0..3]`); `height_grid_hz` (Hz, `[5..100]`); `imu_rate_hz` (Hz, `[100..1000]`); `frame_width_cells` (cells, `[8..256]`); `diag_verbose_bit` (bool, `[0..1]`) | LimX height-map perception and IMU bias calibration trigger |
| `LimxDiagnosticTelemetry` | `1464996612` | `loco_mode_code` (enum, `[0..5]`); `est_height_mm` (mm, `[0..1200]`); `imu_pitch_mrad` (mrad, `[-1570..1570]`); `batt_voltage_mv` (mV, `[36000..58800]`); `diag_fault_mask` (mask, `[0..255]`) | LimX PointFoot HeightEstimateResult, RobotState, and Diag |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `LimxStandLifecycleClient` | `switch_locomotion_mode` | `LimxLocomotionModeCmd` | `command` | `limxsdk::PointFoot::subscribeRobotCmd / switchMode` |
| `LimxLowLevelMotorClient` | `publish_robot_cmd` | `LimxPointFootMotorCmd` | `command` | `limxsdk::PointFoot::publishRobotCmd` |
| `LimxImuCalibrationClient` | `trigger_perception_and_calib` | `LimxSensorCalibCmd` | `command` | `limxsdk::msg::perception_msgs::HeightEstimateCmd` |
| `LimxDiagnosticTelemetryClient` | `decode_height_and_diag` | `LimxDiagnosticTelemetry` | `feedback` | `limxsdk::msg::perception_msgs::HeightEstimateResult` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`LimxStandLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`LimxLowLevelMotorClient`): Enforce physical safety limits and sequence monotonicity on `LimxPointFootMotorCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`LimxImuCalibrationClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `LimxSensorCalibCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`LimxDiagnosticTelemetryClient`): Exercise `LimxDiagnosticTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `limx/visual-basic`, then run:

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
