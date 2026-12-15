# `unitree` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `unitree` (`unitree`)
- **Vendor Domain SDK / Protocol**: `Unitree Robotics unitree_sdk2 + unitree_ros2 (Go2 / B2 / H1 / G1)` (`CycloneDDS XCDR1 + SportClient RPC`, `20` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.unitree.v1` (`v131072` / profile `3146355910`)
- **Profiles**: `unitree_ros2@2.0.0` (`3146355910`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`3` registered wire types)
- **Interface inventory**: `43` official records, `12` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=19 nv=18 nu=12`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `unitree_go/BmsState` (fields: `soc` (`u8`), `current` (`i32`), `cycle` (`u16`), `cell_vol` (`u16`))
- **Build Target**: `unitree-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `UnitreeSportModeCmd` | `1465000193` | `sport_api_id` (api_id, `[1001..1050]`); `speed_level` (lvl, `[-1..1]`); `vx_mm_s` (mm/s, `[-2500..3500]`); `vy_mm_s` (mm/s, `[-1500..1500]`); `vyaw_mrad_s` (mrad/s, `[-4000..4000]`) | Unitree SportClient RPC API command (StandUp, BalanceStand, Move) |
| `UnitreeLowMotorCmd` | `1465000194` | `motor_index` (joint, `[0..19]`); `q_mrad` (mrad, `[-3142..3142]`); `dq_mrad_s` (mrad/s, `[-12000..12000]`); `tau_mnm` (mNm, `[-45000..45000]`); `kp_milli` (mNm/rad, `[0..200000]`) | 1kHz unitree_go/MotorCmd joint q, dq, tau, kp, kd frame |
| `UnitreeVuiAvoidCmd` | `1465000195` | `vui_volume_lvl` (0..10, `[0..10]`); `led_brightness` (0..10, `[0..10]`); `led_color_code` (enum, `[0..6]`); `avoid_enable_bit` (bool, `[0..1]`); `radar_freq_hz` (Hz, `[5..30]`) | Unitree VUI volume/LED color and obstacle avoidance toggle |
| `UnitreeBmsSportTelemetry` | `1465000196` | `bms_soc_pct` (pct, `[0..100]`); `bms_current_ma` (mA, `[-60000..60000]`); `bms_cycle_cnt` (cycles, `[0..5000]`); `cell_temp_c` (degC, `[-20..80]`); `tick_ms` (ms, `[0..10000000]`) | Unitree BmsState SOC, current, cycle count, and IMU telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `UnitreeSportClient` | `call_sport_api_command` | `UnitreeSportModeCmd` | `command` | `unitree::robot::go2::SportClient / SportModeCmd` |
| `UnitreeLowLevelMotorClient` | `publish_low_cmd_motor` | `UnitreeLowMotorCmd` | `command` | `unitree_go::msg::dds_::LowCmd_ / MotorCmd_` |
| `UnitreeVuiObstacleClient` | `configure_vui_and_avoidance` | `UnitreeVuiAvoidCmd` | `command` | `unitree::robot::go2::VuiClient / ObstaclesAvoidClient` |
| `UnitreeBmsTelemetryClient` | `decode_bms_and_sport_state` | `UnitreeBmsSportTelemetry` | `feedback` | `unitree_go::msg::BmsState / SportModeState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`UnitreeSportClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`UnitreeLowLevelMotorClient`): Enforce physical safety limits and sequence monotonicity on `UnitreeLowMotorCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`UnitreeVuiObstacleClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `UnitreeVuiAvoidCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`UnitreeBmsTelemetryClient`): Exercise `UnitreeBmsSportTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `unitree/visual-basic`, then run:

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
