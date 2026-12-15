# `yaskawa` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `yaskawa` (`yaskawa`)
- **Vendor Domain SDK / Protocol**: `Yaskawa Motoman MotoROS2 SDK (motoros2_interfaces)` (`Micro-ROS / MotoROS2 DDS XCDR1`, `6` DOF @ `250` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.yaskawa.v1` (`v512` / profile `2733954916`)
- **Profiles**: `motoros2@0.2.0` (`2733954916`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `19` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `urdf/sia10d.urdf` (`urdf-joint-effort`, `nq=7 nv=7 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `motoros2_interfaces/ErrorInfo` (fields: `number` (`u32`), `sub_code` (`i32`), `datetime_sec` (`i32`), `datetime_nanosec` (`u32`))
- **Build Target**: `yaskawa-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `MotoRos2TrajModeCmd` | `1465000961` | `traj_mode_op` (enum, `[0..3]`); `servo_enable_bit` (bool, `[0..1]`); `motion_group_idx` (group, `[0..3]`); `clear_alarm_bit` (bool, `[0..1]`); `watchdog_ms` (ms, `[10..5000]`) | MotoROS2 StartTrajMode, StopTrajMode, and ResetError command |
| `MotoRos2JointTrajPtCmd` | `1465000962` | `group_idx` (group, `[0..3]`); `joint_idx` (joint, `[0..5]`); `pos_mrad` (mrad, `[-3142..3142]`); `vel_mrad_s` (mrad/s, `[-4000..4000]`); `time_from_start_ms` (ms, `[4..30000]`) | 250Hz MotoROS2 FollowJointTrajectory point increment command |
| `MotoRos2SingleIoCmd` | `1465000963` | `io_write_bit` (bool, `[0..1]`); `io_address` (addr, `[1..4096]`); `io_byte_val` (u8, `[0..255]`); `group_io_width` (bits, `[1..16]`); `register_val` (val, `[0..65535]`) | MotoROS2 ReadSingleIO / WriteSingleIO and Register R/W |
| `MotoRos2ControllerTelemetry` | `1465000964` | `motion_ready_bit` (bool, `[0..1]`); `error_code` (err, `[0..9999]`); `servos_on_bit` (bool, `[0..1]`); `meas_q_mrad` (mrad, `[-3142..3142]`); `teach_pendant_mode` (enum, `[0..2]`) | MotoROS2 ErrorInfo code, MotionReady, and servo telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `MotoRos2ServoModeClient` | `start_trajectory_mode` | `MotoRos2TrajModeCmd` | `command` | `motoros2_interfaces::srv::StartTrajMode / StopTrajMode` |
| `MotoRos2TrajQueueClient` | `send_joint_trajectory_point` | `MotoRos2JointTrajPtCmd` | `command` | `control_msgs::action::FollowJointTrajectory` |
| `MotoRos2IoRegisterClient` | `write_single_io_address` | `MotoRos2SingleIoCmd` | `command` | `motoros2_interfaces::srv::WriteSingleIO / WriteMRegister` |
| `MotoRos2StatusTelemetryClient` | `decode_error_info_and_status` | `MotoRos2ControllerTelemetry` | `feedback` | `motoros2_interfaces::msg::ErrorInfo / MotionReady` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`MotoRos2ServoModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`MotoRos2TrajQueueClient`): Enforce physical safety limits and sequence monotonicity on `MotoRos2JointTrajPtCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`MotoRos2IoRegisterClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `MotoRos2SingleIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`MotoRos2StatusTelemetryClient`): Exercise `MotoRos2ControllerTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `yaskawa/visual-basic`, then run:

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
