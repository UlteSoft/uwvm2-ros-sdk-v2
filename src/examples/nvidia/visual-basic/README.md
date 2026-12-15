# `nvidia` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `nvidia` (`nvidia`)
- **Vendor Domain SDK / Protocol**: `NVIDIA Nova Isaac Platform SDK (Carter / Nova Orin)` (`ROS2 DDS XCDR1 + NITROS`, `4` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia.v1` (`v196864` / profile `4155559655`)
- **Profiles**: `isaac-nova@3.1.0` (`4155559655`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `19` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `nv_ant.xml` (`actuator`, `nq=15 nv=14 nu=8`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `isaac_ros_nova_interfaces/EncoderTicks` (fields: `left_ticks` (`u32`), `right_ticks` (`u32`), `encoder_timestamp` (`u64`))
- **Build Target**: `nvidia-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `NovaLifecycleModeCmd` | `1464996865` | `lifecycle_req_code` (enum, `[1..4]`); `nav_mode_code` (enum, `[0..3]`); `rmp_drive_enable` (bool, `[0..1]`); `sensor_rig_mask` (mask, `[0..63]`); `watchdog_ms` (ms, `[20..5000]`) | Nova Orin platform lifecycle & Segway RMP power enable |
| `NovaChassisNavCmd` | `1464996866` | `cmd_priority_code` (enum, `[0..4]`); `vx_mm_s` (mm/s, `[-2000..2000]`); `vy_mm_s` (mm/s, `[-500..500]`); `wz_mrad_s` (mrad/s, `[-2500..2500]`); `wheel_limit_rpm` (rpm, `[10..400]`) | Nova Carter SE2 navigation velocity command |
| `NovaSensorSyncCmd` | `1464996867` | `sync_enable_bit` (bool, `[0..1]`); `hawk_fps_hz` (Hz, `[10..60]`); `lidar_hz` (Hz, `[5..20]`); `ptp_offset_us` (us, `[-1000..1000]`); `exposure_us` (us, `[100..30000]`) | Nova Hawk stereo camera / Hesai LiDAR PTP trigger configuration |
| `NovaHealthTelemetry` | `1464996868` | `platform_state_code` (enum, `[1..4]`); `left_ticks_delta` (ticks, `[-100000..100000]`); `right_ticks_delta` (ticks, `[-100000..100000]`); `correlate_err_us` (us, `[0..5000]`); `orin_temp_mc` (mdegC, `[0..95000]`) | Nova EncoderTicks, correlated timestamp, and Orin thermal health |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `NovaSystemLifecycleClient` | `activate_nova_manager` | `NovaLifecycleModeCmd` | `command` | `nova_preflight_checker / isaac_ros_nova` |
| `NovaOdometryNavClient` | `send_carter_twist_command` | `NovaChassisNavCmd` | `command` | `isaac_ros_segway_rmp / nav2_controller` |
| `NovaHawkSensorSyncClient` | `configure_hawk_ptp_sync` | `NovaSensorSyncCmd` | `command` | `isaac_ros_nova::CorrelatedTimestampDriver` |
| `NovaHealthTelemetryClient` | `decode_encoder_ticks` | `NovaHealthTelemetry` | `feedback` | `isaac_ros_nova_interfaces::msg::EncoderTicks` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`NovaSystemLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`NovaOdometryNavClient`): Enforce physical safety limits and sequence monotonicity on `NovaChassisNavCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`NovaHawkSensorSyncClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `NovaSensorSyncCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`NovaHealthTelemetryClient`): Exercise `NovaHealthTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `nvidia/visual-basic`, then run:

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
