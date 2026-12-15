# `doosan` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `doosan` (`doosan`)
- **Vendor Domain SDK / Protocol**: `Doosan Robotics DRFL C++ / dsr_msgs ROS SDK` (`DRFL Real-Time + ROS1/ROS2`, `6` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.doosan.v1` (`v65792` / profile `3011065143`)
- **Profiles**: `aws-sim@1.0.0` (`2393308467`), `aws@1.0.0` (`551018681`), `drfl-legacy@1.30.0` (`2592698543`), `drfl-v2@1.33.5` (`15899192`), `drfl-v3@1.33.5` (`2037117761`), `humble@1.1.0` (`640984170`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`356` registered wire types)
- **Interface inventory**: `356` official records, `27` official constants, `3854` routes, `0` RT ops, `688` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `m0609/scene.xml` (`actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `dsr_msgs/LogAlarm` (fields: `level` (`i32`), `group` (`i32`), `index` (`i32`))
- **Build Target**: `doosan-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `DoosanAccessModeCmd` | `1464994049` | `access_ctrl_code` (enum, `[0..3]`); `robot_mode_code` (enum, `[0..2]`); `safety_mode_code` (enum, `[0..4]`); `servo_power_bit` (bool, `[0..1]`); `speed_mode_pct` (pct, `[1..100]`) | DRFL manage_access_control and set_robot_mode command |
| `DoosanMoveJRtCmd` | `1464994050` | `traj_coord_mode` (enum, `[0..3]`); `axis_index` (joint, `[0..5]`); `pos_j_mdeg` (mdeg, `[-360000..360000]`); `vel_j_mdeg_s` (mdeg/s, `[100..180000]`); `acc_j_mdeg_s2` (mdeg/s2, `[100..360000]`) | DRFL servoj_rt / movej joint target and velocity command |
| `DoosanForceControlCmd` | `1464994051` | `compliance_enable` (bool, `[0..1]`); `force_axis_mask` (mask, `[0..63]`); `target_force_mn` (mN, `[-80000..80000]`); `stiffness_n_m` (N/m, `[100..20000]`); `tool_do_idx` (port, `[1..6]`) | DRFL task compliance and desired force control command |
| `DoosanMonitoringTelemetry` | `1464994052` | `robot_state_code` (enum, `[0..10]`); `alarm_level_code` (lvl, `[0..3]`); `joint_pos_mdeg` (mdeg, `[-360000..360000]`); `joint_torque_mnm` (mNm, `[-250000..250000]`); `safety_stop_bit` (bool, `[0..1]`) | DRFL LogAlarm, joint torque, and monitoring telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `DoosanAccessControlClient` | `request_access_and_mode` | `DoosanAccessModeCmd` | `command` | `DRFL::manage_access_control / set_robot_mode` |
| `DoosanRtMotionClient` | `send_rt_servo_joint` | `DoosanMoveJRtCmd` | `command` | `DRFL::servoj_rt / movej` |
| `DoosanForceComplianceClient` | `configure_task_compliance` | `DoosanForceControlCmd` | `command` | `DRFL::task_compliance_ctrl / set_desired_force` |
| `DoosanMonitoringTelemetryClient` | `poll_monitoring_and_alarm` | `DoosanMonitoringTelemetry` | `feedback` | `DRFL::get_robot_state / dsr_msgs::LogAlarm` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`DoosanAccessControlClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`DoosanRtMotionClient`): Enforce physical safety limits and sequence monotonicity on `DoosanMoveJRtCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`DoosanForceComplianceClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `DoosanForceControlCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`DoosanMonitoringTelemetryClient`): Exercise `DoosanMonitoringTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `doosan/visual-basic`, then run:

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
