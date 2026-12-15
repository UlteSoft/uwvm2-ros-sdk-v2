# `deep_robotics` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `deep_robotics` (`deep_robotics`)
- **Vendor Domain SDK / Protocol**: `Deep Robotics Lite3 / X30 Quadruped SDK` (`UDP Motion SDK + ROS2 DDS`, `12` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.deep_robotics.v1` (`v65792` / profile `247606524`)
- **Profiles**: `dr02-monitor@1.0.0` (`1560655757`), `dr02-pro-sim@1.2.0` (`4030549708`), `dr02-pro@1.4.0` (`2278995488`), `dr02-std-sim@1.2.0` (`4005795130`), `dr02-std@1.3.0` (`2332643467`), `drdds@1.1.0` (`247606524`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`44` registered wire types)
- **Interface inventory**: `44` official records, `14` official constants, `435` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `Lite3.xml` (`actuator`, `nq=19 nv=18 nu=12`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `drdds/ImuDataValue` (fields: `roll` (`f32`), `yaw` (`f32`), `omega_z` (`f32`), `acc_z` (`f32`))
- **Build Target**: `deep_robotics-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `DeepRoboticsGaitModeCmd` | `1464993537` | `robot_mode_code` (enum, `[0..6]`); `gait_type_code` (enum, `[0..4]`); `body_height_mm` (mm, `[180..480]`); `stand_enable_bit` (bool, `[0..1]`); `watchdog_ms` (ms, `[10..2000]`) | Deep Robotics locomotion posture and gait mode command |
| `DeepRoboticsJointTorqueCmd` | `1464993538` | `leg_index` (leg, `[0..3]`); `joint_index` (joint, `[0..11]`); `pos_q_mrad` (mrad, `[-3142..3142]`); `vel_dq_mrad_s` (mrad/s, `[-12000..12000]`); `torque_ff_mnm` (mNm, `[-80000..80000]`) | 1kHz Deep Robotics quadruped 12-DOF leg joint torque setpoint |
| `DeepRoboticsPayloadIoCmd` | `1464993539` | `payload_rail_bit` (bool, `[0..1]`); `lidar_power_bit` (bool, `[0..1]`); `headlight_pct` (pct, `[0..100]`); `gait_step_height_mm` (mm, `[20..180]`); `aux_port_idx` (port, `[0..7]`) | Deep Robotics payload rail, LiDAR power, and obstacle lighting |
| `DeepRoboticsStateTelemetry` | `1464993540` | `robot_mode_code` (enum, `[0..6]`); `imu_roll_mrad` (mrad, `[-1570..1570]`); `foot_contact_mask` (mask, `[0..15]`); `batt_voltage_mv` (mV, `[36000..58800]`); `joint_temp_mc` (mdegC, `[-10000..95000]`) | Deep Robotics IMU orientation, contact force, and leg telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `DeepRoboticsGaitModeClient` | `set_locomotion_gait` | `DeepRoboticsGaitModeCmd` | `command` | `drdds::RobotCommand::SetMode` |
| `DeepRoboticsJointTorqueClient` | `send_leg_joint_command` | `DeepRoboticsJointTorqueCmd` | `command` | `drdds::LowCmd::Publish` |
| `DeepRoboticsPayloadIoClient` | `configure_payload_rails` | `DeepRoboticsPayloadIoCmd` | `command` | `drdds::AuxControl::SetPayloadPower` |
| `DeepRoboticsStateTelemetryClient` | `decode_imu_and_contact` | `DeepRoboticsStateTelemetry` | `feedback` | `drdds::ImuDataValue / RobotState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`DeepRoboticsGaitModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`DeepRoboticsJointTorqueClient`): Enforce physical safety limits and sequence monotonicity on `DeepRoboticsJointTorqueCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`DeepRoboticsPayloadIoClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `DeepRoboticsPayloadIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`DeepRoboticsStateTelemetryClient`): Exercise `DeepRoboticsStateTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `deep_robotics/visual-basic`, then run:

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
