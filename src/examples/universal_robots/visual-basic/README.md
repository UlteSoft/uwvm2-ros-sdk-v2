# `universal_robots` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `universal_robots` (`universal_robots`)
- **Vendor Domain SDK / Protocol**: `Universal Robots ur_rtde + ur_robot_driver SDK` (`Dashboard TCP + 500Hz RTDE + ROS2 XCDR1`, `6` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.universal_robots.v1` (`v459520` / profile `3501097133`)
- **Profiles**: `ur_ros2@7.3.0` (`3501097133`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`3` registered wire types)
- **Interface inventory**: `96` official records, `114` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `ur_dashboard_msgs/SafetyStatus` (fields: `status` (`i8`))
- **Build Target**: `universal_robots-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `UrDashboardModeCmd` | `1465000449` | `dashboard_op_code` (enum, `[0..8]`); `robot_mode_target` (enum, `[0..8]`); `safety_reset_bit` (bool, `[0..1]`); `program_slot_id` (id, `[0..1024]`); `speed_slider_pct` (pct, `[1..100]`) | UR Dashboard PowerOn, BrakeRelease, LoadProgram, and Play command |
| `UrRtdeServoJCmd` | `1465000450` | `axis_index` (joint, `[0..5]`); `q_des_mrad` (mrad, `[-6283..6283]`); `dq_des_mrad_s` (mrad/s, `[-3300..3300]`); `lookahead_ms` (ms, `[30..200]`); `gain_p` (gain, `[100..2000]`) | 500Hz UR RTDE servoJ joint angle, velocity, and lookahead frame |
| `UrToolIoPayloadCmd` | `1465000451` | `tool_voltage_v` (V, `[0..24]`); `dout_pin_idx` (pin, `[0..17]`); `dout_level_bit` (bool, `[0..1]`); `payload_mass_g` (gram, `[0..20000]`); `aout_permille` (0.1%, `[0..1000]`) | UR tool 24V power, digital/analog outputs, and payload mass |
| `UrRtdeReceiveTelemetry` | `1465000452` | `robot_mode_code` (enum, `[0..8]`); `safety_mode_code` (enum, `[1..11]`); `program_running` (bool, `[0..1]`); `actual_q_mrad` (mrad, `[-6283..6283]`); `speed_scaling_pct` (pct, `[0..100]`) | UR Dashboard SafetyStatus, RobotMode, and actual RTDE q telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `UrDashboardClient` | `power_on_and_release_brakes` | `UrDashboardModeCmd` | `command` | `ur_dashboard_msgs::srv::RawRequest / Load / Play` |
| `UrRtdeControlClient` | `send_rtde_servo_j` | `UrRtdeServoJCmd` | `command` | `ur_rtde::RTDEControlInterface::servoJ / moveJ` |
| `UrToolIoClient` | `set_tool_voltage_and_payload` | `UrToolIoPayloadCmd` | `command` | `ur_msgs::srv::SetIO / SetPayload` |
| `UrRtdeReceiveClient` | `read_rtde_and_safety_status` | `UrRtdeReceiveTelemetry` | `feedback` | `ur_dashboard_msgs::msg::SafetyStatus / RTDE` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`UrDashboardClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`UrRtdeControlClient`): Enforce physical safety limits and sequence monotonicity on `UrRtdeServoJCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`UrToolIoClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `UrToolIoPayloadCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`UrRtdeReceiveClient`): Exercise `UrRtdeReceiveTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `universal_robots/visual-basic`, then run:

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
