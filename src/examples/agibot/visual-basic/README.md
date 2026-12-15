# `agibot` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `agibot` (`agibot`)
- **Vendor Domain SDK / Protocol**: `AgiBot AimDK Humanoid & Dual-Arm SDK` (`ROS2 DDS XCDR1 + AimRT Proto/JSON`, `32` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.agibot.v1` (`v65536` / profile `0`)
- **Profiles**: `0.8.1` (`2049`), `0.8.2` (`2050`), `0.9.0` (`2304`), `1.0.0` (`65536`), `1.1.0` (`65792`)
- **Wire Serialization**: `encode` = `cdr.encode`, `decode` = `cdr.decode` (`133` registered wire types)
- **Interface inventory**: `133` official records, `176` official constants, `358` routes, `0` RT ops, `18` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=38 nv=37 nu=31`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `aimdk_msgs/JointState` (fields: `position` (`f64`), `velocity` (`f64`), `effort` (`f64`), `error_code` (`u16`))
- **Build Target**: `agibot-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `AimdkLifecycleCmd` | `1464992257` | `action_mode_code` (enum, `[0..8]`); `power_domain_idx` (domain, `[0..7]`); `enable_motion_bit` (bool, `[0..1]`); `head_follow_bit` (bool, `[0..1]`); `watchdog_ms` (ms, `[10..5000]`) | AimDK action mode and dual-arm lifecycle command |
| `AimdkWholeBodyJointCmd` | `1464992258` | `limb_group_idx` (group, `[0..5]`); `joint_slot_idx` (joint, `[0..31]`); `pos_target_mrad` (mrad, `[-3142..3142]`); `vel_limit_mrad_s` (mrad/s, `[-6000..6000]`); `effort_limit_mnm` (mNm, `[-150000..150000]`) | 500Hz AimDK humanoid whole-body joint trajectory setpoint |
| `AimdkDexHandCmd` | `1464992259` | `hand_side_code` (side, `[0..1]`); `finger_mask` (mask, `[0..31]`); `closure_permille` (0.1%, `[0..1000]`); `speed_permille` (0.1%, `[1..1000]`); `tactile_cap_mn` (mN, `[100..25000]`) | AgiBot dexterous 5-finger hand grasp and tactile force command |
| `AimdkSystemTelemetry` | `1464992260` | `system_state_code` (enum, `[0..8]`); `active_dof_cnt` (dof, `[1..32]`); `pack_voltage_mv` (mV, `[36000..58800]`); `joint_pos_mrad` (mrad, `[-3142..3142]`); `safety_fault_mask` (mask, `[0..255]`) | AimDK joint state, chest IMU, and power telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `AimdkLifecycleClient` | `transition_mc_action` | `AimdkLifecycleCmd` | `command` | `aimdk_msgs::srv::SetMcAction` |
| `AimdkWholeBodyMotionClient` | `publish_whole_body_joints` | `AimdkWholeBodyJointCmd` | `command` | `aimdk_msgs::msg::JointCommand` |
| `AimdkDexHandEffectorClient` | `set_dex_hand_grasp` | `AimdkDexHandCmd` | `command` | `aimdk_msgs::msg::HandCommand` |
| `AimdkSystemTelemetryClient` | `decode_system_telemetry` | `AimdkSystemTelemetry` | `feedback` | `aimdk_msgs::msg::JointState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`AimdkLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`AimdkWholeBodyMotionClient`): Enforce physical safety limits and sequence monotonicity on `AimdkWholeBodyJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`AimdkDexHandEffectorClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `AimdkDexHandCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`AimdkSystemTelemetryClient`): Exercise `AimdkSystemTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `agibot/visual-basic`, then run:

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
