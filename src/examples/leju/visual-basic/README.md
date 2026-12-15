# `leju` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `leju` (`leju`)
- **Vendor Domain SDK / Protocol**: `Leju Robotics Kuavo Humanoid SDK (kuavo-ros2 / kuavo)` (`ROS1/ROS2 DDS XCDR1`, `28` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.leju.v1` (`v65536` / profile `1738202912`)
- **Profiles**: `kuavo-ros2@1.0.0` (`3019308907`), `kuavo@1.0.0` (`1738202912`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `17` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml` (`actuator`, `nq=15 nv=13 nu=3`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `kuavo_msgs/BatteryInfo` (fields: `voltage` (`u32`), `current` (`i32`), `percentage` (`u8`), `temperatures` (`i16`))
- **Build Target**: `leju-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `KuavoPhaseModeCmd` | `1464996353` | `gait_phase_code` (enum, `[0..6]`); `arm_ctrl_mode` (enum, `[0..3]`); `chassis_enable_bit` (bool, `[0..1]`); `calib_zero_bit` (bool, `[0..1]`); `watchdog_ms` (ms, `[10..5000]`) | Kuavo gait phase switch and arm trajectory enable command |
| `KuavoWholeBodyJointCmd` | `1464996354` | `joint_slot_idx` (joint, `[0..27]`); `q_des_mrad` (mrad, `[-3142..3142]`); `dq_des_mrad_s` (mrad/s, `[-8000..8000]`); `cmd_vx_mm_s` (mm/s, `[-1200..1500]`); `cmd_wz_mrad_s` (mrad/s, `[-1200..1200]`) | 500Hz Kuavo bipedal joint and base velocity command |
| `KuavoDexHandHeadCmd` | `1464996355` | `hand_side_code` (side, `[0..1]`); `finger_mask` (mask, `[0..63]`); `grasp_permille` (0.1%, `[0..1000]`); `head_yaw_mrad` (mrad, `[-1200..1200]`); `head_pitch_mrad` (mrad, `[-600..600]`) | Kuavo dual-hand dexterous grasp and 2-DOF head orientation |
| `KuavoHumanoidTelemetry` | `1464996356` | `gait_phase_code` (enum, `[0..6]`); `pack_voltage_mv` (mV, `[38000..58800]`); `batt_soc_pct` (pct, `[0..100]`); `joint_q_mrad` (mrad, `[-3142..3142]`); `temp_max_mc` (mdegC, `[-10000..90000]`) | Kuavo BatteryInfo, IMU state, and whole-body joint telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `KuavoPhaseLifecycleClient` | `change_gait_phase_and_arm_mode` | `KuavoPhaseModeCmd` | `command` | `kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch` |
| `KuavoWholeBodyMotionClient` | `publish_whole_body_cmd` | `KuavoWholeBodyJointCmd` | `command` | `kuavo_msgs::msg::jointCmd / sensorsData` |
| `KuavoDexHandHeadClient` | `control_dex_hand_and_head` | `KuavoDexHandHeadCmd` | `command` | `kuavo_msgs::msg::robotHandPosition / headMotion` |
| `KuavoHumanoidTelemetryClient` | `read_battery_and_sensors` | `KuavoHumanoidTelemetry` | `feedback` | `kuavo_msgs::msg::BatteryInfo / sensorsData` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`KuavoPhaseLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`KuavoWholeBodyMotionClient`): Enforce physical safety limits and sequence monotonicity on `KuavoWholeBodyJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`KuavoDexHandHeadClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `KuavoDexHandHeadCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`KuavoHumanoidTelemetryClient`): Exercise `KuavoHumanoidTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `leju/visual-basic`, then run:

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
