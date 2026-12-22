# `abb` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `abb` (`abb`)
- **Vendor Domain SDK / Protocol**: `ABB RobotWare abb_libegm + abb_librws` (`RWS REST/WebSocket + EGM UDP + ROS1`, `6` DOF @ `250` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.abb.v1` (`v1280` / profile `66756009`)
- **Profiles**: `abb_robot_driver@0.5.0` (`66756009`), `abb_ros2@1.0.0` (`1147717684`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`3` registered wire types)
- **Interface inventory**: `139` official records, `127` official constants, `6` routes, `0` RT ops, `286` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `abb_irb1200_support/urdf/irb1200_5_90.xacro` (`urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `abb_rapid_msgs/Pos` (fields: `x` (`f32`), `y` (`f32`), `z` (`f32`))
- **Build Target**: `abb-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `AbbRwsStateCmd` | `1464992001` | `op_mode_code` (enum, `[0..4]`); `motors_state` (enum, `[0..2]`); `rapid_exec_flag` (bool, `[0..1]`); `sm_addin_state` (enum, `[0..8]`); `mech_unit_idx` (unit, `[0..7]`) | RWS state machine and motor power transition command |
| `AbbEgmJointCmd` | `1464992002` | `egm_channel_idx` (chan, `[0..3]`); `axis_index` (joint, `[0..5]`); `joint_target_mdeg` (mdeg, `[-180000..180000]`); `speed_ref_mdeg_s` (mdeg/s, `[-120000..120000]`); `cond_min_ms` (ms, `[1..5000]`) | 250Hz EGM joint position and speed reference |
| `AbbRapidIoCmd` | `1464992003` | `signal_port_idx` (port, `[0..63]`); `digital_out_val` (bit, `[0..1]`); `analog_mv_out` (mV, `[-10000..10000]`); `rapid_task_idx` (task, `[0..7]`); `symbol_tag_id` (id, `[1..99999]`) | RAPID symbol write and digital/analog signal command |
| `AbbEgmControllerTelemetry` | `1464992004` | `ctrl_mode_code` (enum, `[0..4]`); `egm_util_pct` (pct, `[0..100]`); `axis_pos_mdeg` (mdeg, `[-180000..180000]`); `axis_vel_mdeg_s` (mdeg/s, `[-120000..120000]`); `motors_on_bit` (bool, `[0..1]`) | ABB controller EGM utilization and RWS motor telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `AbbRwsStateMachineClient` | `set_auto_motors_and_rapid` | `AbbRwsStateCmd` | `command` | `abb::rws::RWSStateMachineInterface::services` |
| `AbbEgmGuidanceClient` | `send_egm_joint_reference` | `AbbEgmJointCmd` | `command` | `abb::egm::EGMControllerInterface::write` |
| `AbbRapidIoClient` | `write_signal_and_symbol` | `AbbRapidIoCmd` | `command` | `abb::rws::RWSInterface::setIOSignal` |
| `AbbControllerMonitorClient` | `monitor_controller_state` | `AbbEgmControllerTelemetry` | `feedback` | `abb::egm::EGMControllerInterface::read` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`AbbRwsStateMachineClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`AbbEgmGuidanceClient`): Enforce physical safety limits and sequence monotonicity on `AbbEgmJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`AbbRapidIoClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `AbbRapidIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`AbbControllerMonitorClient`): Exercise `AbbEgmControllerTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `abb/visual-basic`, then run:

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
