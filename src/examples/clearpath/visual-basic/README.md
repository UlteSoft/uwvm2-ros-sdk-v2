# `clearpath` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `clearpath` (`clearpath`)
- **Vendor Domain SDK / Protocol**: `Clearpath Robotics Platform + Dock ROS 2 SDK` (`ROS1 / ROS2 DDS XCDR1`, `4` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.clearpath.v1` (`v132864` / profile `2557357624`)
- **Profiles**: `clearpath-api@1.3.8` (`3755427142`), `humble@1.0.1` (`2349926334`), `jazzy@2.7.0` (`2557357624`), `noetic@0.10.0` (`3574946932`), `outdoornav-noetic@0.14.0` (`1799064058`), `outdoornav@2.3.0` (`1314775135`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`96` registered wire types)
- **Interface inventory**: `96` official records, `326` official constants, `1240` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `husky_description/urdf/base.urdf.xacro` (`urdf-joint-effort`, `nq=11 nv=10 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `clearpath_dock_msgs/DockState` (fields: `state` (`u8`))
- **Build Target**: `clearpath-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `ClearpathPlatformModeCmd` | `1464993281` | `platform_mode_code` (enum, `[0..5]`); `estop_clear_flag` (bool, `[0..1]`); `mcu_enable_mask` (mask, `[0..15]`); `safety_stop_flag` (bool, `[0..1]`); `watchdog_ms` (ms, `[50..5000]`) | Clearpath platform mode, E-Stop reset, and drive enable |
| `ClearpathCmdVelDriveCmd` | `1464993282` | `kinematics_mode` (enum, `[0..3]`); `wheel_mask` (mask, `[1..15]`); `vx_mm_s` (mm/s, `[-2000..2000]`); `vy_mm_s` (mm/s, `[-1500..1500]`); `wz_mrad_s` (mrad/s, `[-3000..3000]`) | Clearpath Jackal/Husky/Ridgeback differential/omni Twist command |
| `ClearpathDockLightCmd` | `1464993283` | `dock_action_code` (enum, `[0..4]`); `light_pattern_code` (enum, `[0..8]`); `red_lvl` (u8, `[0..255]`); `green_lvl` (u8, `[0..255]`); `blue_lvl` (u8, `[0..255]`) | Clearpath autonomous wireless docking and status LED ring control |
| `ClearpathBmsTelemetry` | `1464993284` | `dock_state_code` (enum, `[0..5]`); `bms_soc_pct` (pct, `[0..100]`); `pack_voltage_mv` (mV, `[21000..58000]`); `meas_vx_mm_s` (mm/s, `[-2000..2000]`); `stop_engaged_flag` (bool, `[0..1]`) | Clearpath dock state, battery charge, and safety status telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `ClearpathPlatformModeClient` | `configure_safety_and_drive_mode` | `ClearpathPlatformModeCmd` | `command` | `clearpath_platform_msgs::msg::StopStatus` |
| `ClearpathDriveMotionClient` | `publish_velocity_twist` | `ClearpathCmdVelDriveCmd` | `command` | `geometry_msgs::msg::TwistStamped` |
| `ClearpathDockLightingClient` | `trigger_dock_and_lights` | `ClearpathDockLightCmd` | `command` | `clearpath_platform_msgs::msg::Lights` |
| `ClearpathBmsTelemetryClient` | `decode_dock_and_battery` | `ClearpathBmsTelemetry` | `feedback` | `clearpath_dock_msgs::msg::DockState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`ClearpathPlatformModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`ClearpathDriveMotionClient`): Enforce physical safety limits and sequence monotonicity on `ClearpathCmdVelDriveCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`ClearpathDockLightingClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `ClearpathDockLightCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`ClearpathBmsTelemetryClient`): Exercise `ClearpathBmsTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `clearpath/visual-basic`, then run:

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
