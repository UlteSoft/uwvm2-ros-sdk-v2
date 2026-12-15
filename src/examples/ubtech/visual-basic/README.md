# `ubtech` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `ubtech` (`ubtech`)
- **Vendor Domain SDK / Protocol**: `UBTECH Walker Humanoid + TK_SDK` (`ROS2 DDS XCDR1`, `32` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ubtech.v1` (`v65536` / profile `4288009472`)
- **Profiles**: `tk_sdk@1.0.0` (`4288009472`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `mjcf/tienkung.xml` (`actuator`, `nq=27 nv=26 nu=20`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `grab_demo_msgs/GraspCandidate` (fields: `confidence` (`f32`), `pose_pose_position_z` (`f64`))
- **Build Target**: `ubtech-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `WalkerGaitModeCmd` | `1464999681` | `gait_mode_code` (enum, `[0..5]`); `servo_power_bit` (bool, `[0..1]`); `walk_step_hz_x10` (0.1Hz, `[5..30]`); `step_length_mm` (mm, `[0..450]`); `watchdog_ms` (ms, `[10..5000]`) | Walker bipedal gait mode and servo enable transition command |
| `WalkerLimbJointCmd` | `1464999682` | `limb_group_code` (enum, `[1..2]`); `joint_index` (joint, `[0..31]`); `pos_q_mrad` (mrad, `[-3142..3142]`); `vel_dq_mrad_s` (mrad/s, `[-6000..6000]`); `stiffness_permille` (0.1%, `[0..1000]`) | 500Hz Walker upper/lower limb joint trajectory command |
| `WalkerHandGraspCmd` | `1464999683` | `hand_side_code` (side, `[0..1]`); `candidate_score_permille` (0.1%, `[0..1000]`); `grasp_width_um` (um, `[0..95000]`); `grasp_force_mn` (mN, `[500..30000]`); `object_class_id` (id, `[0..10000]`) | UBTECH Walker GraspCandidate pose score and finger grasp |
| `WalkerHumanoidTelemetry` | `1464999684` | `gait_mode_code` (enum, `[0..5]`); `batt_soc_pct` (pct, `[0..100]`); `joint_q_mrad` (mrad, `[-3142..3142]`); `servo_temp_mc` (mdegC, `[0..90000]`); `grasp_contact_bit` (bool, `[0..1]`) | Walker servo temperature, gait phase, and grasp telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `WalkerGaitLifecycleClient` | `switch_walker_gait_mode` | `WalkerGaitModeCmd` | `command` | `walker_msgs::srv::TaskCall / GaitMode` |
| `WalkerLimbMotionClient` | `publish_limb_joint_target` | `WalkerLimbJointCmd` | `command` | `walker_msgs::msg::JointCommand / MoveL` |
| `WalkerHandGraspClient` | `execute_grasp_candidate` | `WalkerHandGraspCmd` | `command` | `grab_demo_msgs::msg::GraspCandidate` |
| `WalkerHumanoidTelemetryClient` | `decode_walker_telemetry` | `WalkerHumanoidTelemetry` | `feedback` | `grab_demo_msgs::msg::GraspCandidate / JointState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`WalkerGaitLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`WalkerLimbMotionClient`): Enforce physical safety limits and sequence monotonicity on `WalkerLimbJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`WalkerHandGraspClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `WalkerHandGraspCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`WalkerHumanoidTelemetryClient`): Exercise `WalkerHumanoidTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `ubtech/visual-basic`, then run:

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
