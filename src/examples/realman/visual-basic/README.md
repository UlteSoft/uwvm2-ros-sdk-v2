# `realman` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `realman` (`realman`)
- **Vendor Domain SDK / Protocol**: `RealMan RM65 / RM75 Gen3 Robotics SDK (rm_ros2)` (`RM Socket TCP/UDP CANFD + ROS2 XCDR1`, `7` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.realman.v1` (`v131584` / profile `1788676199`)
- **Profiles**: `rm_ros2@2.2.0` (`1788676199`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `urdf/rm_65.urdf` (`urdf-joint-effort`, `nq=6 nv=6 nu=0`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `rm_ros_interfaces/Jointerrorcode` (fields: `joint_error` (`u16`), `dof` (`u8`))
- **Build Target**: `realman-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `RealmanArmEnableCmd` | `1464998145` | `arm_enable_bit` (bool, `[0..1]`); `clear_err_bit` (bool, `[0..1]`); `collision_stage` (lvl, `[0..8]`); `work_frame_idx` (frame, `[0..10]`); `tool_frame_idx` (frame, `[0..10]`) | RealMan arm power enable, error reset, and collision level |
| `RealmanMoveJServoCmd` | `1464998146` | `cmd_kind_code` (enum, `[1..3]`); `joint_idx` (joint, `[0..6]`); `angle_mdeg` (mdeg, `[-360000..360000]`); `speed_pct` (pct, `[1..100]`); `follow_flag_bit` (bool, `[0..1]`) | RealMan MoveJ / MovejCANFD 500Hz joint servo target |
| `RealmanForceGripperCmd` | `1464998147` | `effector_op_code` (enum, `[0..3]`); `gripper_speed_u16` (spd, `[1..1000]`); `gripper_force_u16` (force, `[50..1000]`); `force_zero_bit` (bool, `[0..1]`); `hand_posture_idx` (id, `[0..40]`) | RealMan 6-axis force sensor zeroing, gripper pick, and dexterous hand |
| `RealmanArmTelemetry` | `1464998148` | `arm_err_code` (err, `[0..65535]`); `joint_err_mask` (mask, `[0..255]`); `meas_angle_mdeg` (mdeg, `[-360000..360000]`); `joint_current_ma` (mA, `[-20000..20000]`); `force_fz_mn` (mN, `[-200000..200000]`) | RealMan Jointerrorcode, joint state, and 6-axis force telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `RealmanArmStateClient` | `set_arm_power_and_collision` | `RealmanArmEnableCmd` | `command` | `rm_ros_interfaces::msg::Setrealtimepush / ClearErr` |
| `RealmanCanfdMoveClient` | `send_movej_canfd` | `RealmanMoveJServoCmd` | `command` | `rm_ros_interfaces::msg::Movej / Jointpos` |
| `RealmanForceGripperClient` | `pick_gripper_and_zero_force` | `RealmanForceGripperCmd` | `command` | `rm_ros_interfaces::msg::Gripperpick / Handposture` |
| `RealmanRealtimeTelemetryClient` | `decode_joint_error_and_state` | `RealmanArmTelemetry` | `feedback` | `rm_ros_interfaces::msg::Jointerrorcode / Armstate` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`RealmanArmStateClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`RealmanCanfdMoveClient`): Enforce physical safety limits and sequence monotonicity on `RealmanMoveJServoCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`RealmanForceGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `RealmanForceGripperCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`RealmanRealtimeTelemetryClient`): Exercise `RealmanArmTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `realman/visual-basic`, then run:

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
