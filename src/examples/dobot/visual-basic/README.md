# `dobot` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `dobot` (`dobot`)
- **Vendor Domain SDK / Protocol**: `Dobot CR / Nova / Magician V4 SDK` (`TCP JSON/Binary + ROS2 XCDR1`, `6` DOF @ `250` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.dobot.v1` (`v263685` / profile `1184024337`)
- **Profiles**: `atom-sdk@0.0.0` (`1904563625`), `atom@0.0.0` (`2995682040`), `m1pro@1.0.0` (`2937013493`), `magician@0.0.0` (`3043431004`), `mg400@1.0.0` (`1144540664`), `ros1-v3@1.0.0` (`1268151081`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`294` registered wire types)
- **Interface inventory**: `294` official records, `40` official constants, `1206` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `urdf/cr16_robot.urdf` (`urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `dobot_msgs_v4/RobotStatus` (fields: `is_enable` (`bool`), `is_connected` (`bool`))
- **Build Target**: `dobot-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `DobotDashboardModeCmd` | `1464993793` | `dashboard_op_code` (enum, `[1..11]`); `speed_factor_pct` (pct, `[1..100]`); `payload_g` (gram, `[0..20000]`); `user_frame_idx` (frame, `[0..9]`); `clear_alarm_bit` (bool, `[0..1]`) | Dobot V4 Dashboard EnableRobot/ClearError/SpeedFactor |
| `DobotMovJServoCmd` | `1464993794` | `motion_cmd_code` (enum, `[0..5]`); `axis_index` (joint, `[0..5]`); `target_mdeg` (mdeg, `[-360000..360000]`); `vel_ratio_pct` (pct, `[1..100]`); `acc_ratio_pct` (pct, `[1..100]`) | Dobot V4 MovJ/ServoJ joint angle and blend command |
| `DobotToolIoCmd` | `1464993795` | `tool_do_idx` (port, `[0..15]`); `tool_do_state` (bool, `[0..1]`); `tool_ao_mv` (mV, `[0..10000]`); `collision_lvl` (lvl, `[0..5]`); `suction_enable_bit` (bool, `[0..1]`) | Dobot tool flange DO/AO and collision sensitivity command |
| `DobotRealtimeTelemetry` | `1464993796` | `robot_mode_code` (enum, `[1..11]`); `error_status_flag` (bool, `[0..1]`); `speed_scaling_pct` (pct, `[0..100]`); `actual_q_mdeg` (mdeg, `[-360000..360000]`); `tool_di_mask` (mask, `[0..255]`) | Dobot V4 8ms real-time RobotStatus feedback packet |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `DobotDashboardClient` | `enable_and_clear_error` | `DobotDashboardModeCmd` | `command` | `dobot_msgs_v4::srv::EnableRobot / ClearError` |
| `DobotMotionMoveClient` | `send_mov_j_or_servo_j` | `DobotMovJServoCmd` | `command` | `dobot_msgs_v4::srv::MovJ / ServoJ` |
| `DobotToolIoGripperClient` | `set_tool_digital_output` | `DobotToolIoCmd` | `command` | `dobot_msgs_v4::srv::ToolDO / SetCollisionLevel` |
| `DobotRealtimeTelemetryClient` | `read_robot_status_packet` | `DobotRealtimeTelemetry` | `feedback` | `dobot_msgs_v4::msg::RobotStatus` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`DobotDashboardClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`DobotMotionMoveClient`): Enforce physical safety limits and sequence monotonicity on `DobotMovJServoCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`DobotToolIoGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `DobotToolIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`DobotRealtimeTelemetryClient`): Exercise `DobotRealtimeTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `dobot/visual-basic`, then run:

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
