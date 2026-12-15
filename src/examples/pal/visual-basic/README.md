# `pal` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `pal` (`pal`)
- **Vendor Domain SDK / Protocol**: `PAL Robotics TIAGo / TALOS SDK (pal_msgs + play_motion)` (`ROS1 / ROS2 Control + play_motion2`, `14` DOF @ `200` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.pal.v1` (`v3840` / profile `3372065317`)
- **Profiles**: `pal_msgs@0.15.0` (`3372065317`), `pal_msgs_ros2@2.0.0` (`3179888030`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene_motor.xml` (`actuator`, `nq=29 nv=28 nu=14`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `pal_device_msgs/BatteryState` (fields: `charge_state` (`i8`), `battery_percentage` (`f32`))
- **Build Target**: `pal-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `PalPlayMotionModeCmd` | `1464997889` | `motion_preset_code` (enum, `[0..12]`); `skip_planning_bit` (bool, `[0..1]`); `controller_slot_idx` (slot, `[0..7]`); `activate_ctrl_bit` (bool, `[0..1]`); `watchdog_ms` (ms, `[20..5000]`) | PAL play_motion preset activation and controller manager command |
| `PalWholeBodyJointCmd` | `1464997890` | `group_idx` (group, `[0..3]`); `joint_idx` (joint, `[0..13]`); `torso_lift_mm` (mm, `[0..350]`); `arm_q_mrad` (mrad, `[-2749..2749]`); `base_vx_mm_s` (mm/s, `[-1000..1000]`) | TIAGo mobile base, torso lift, and 7-DOF arm trajectory setpoint |
| `PalGripperSpeechCmd` | `1464997891` | `gripper_op_code` (enum, `[0..2]`); `finger_gap_um` (um, `[0..90000]`); `effort_mn` (mN, `[500..45000]`); `tts_phrase_id` (id, `[0..1024]`); `head_tilt_mrad` (mrad, `[-980..790]`) | PAL parallel gripper stroke and robot TTS utterance dispatch |
| `PalControllerTelemetry` | `1464997892` | `charge_level_code` (enum, `[0..5]`); `batt_voltage_mv` (mV, `[21000..29400]`); `torso_meas_mm` (mm, `[0..350]`); `arm_meas_mrad` (mrad, `[-2749..2749]`); `estop_active_bit` (bool, `[0..1]`) | PAL BatteryState charge level, torso encoder, and controller telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `PalMotionManagerClient` | `execute_play_motion_preset` | `PalPlayMotionModeCmd` | `command` | `play_motion2_msgs::action::PlayMotion2 / ControllerManager` |
| `PalWholeBodyTrajClient` | `send_torso_and_arm_goal` | `PalWholeBodyJointCmd` | `command` | `control_msgs::action::FollowJointTrajectory` |
| `PalGripperTtsClient` | `command_gripper_and_tts` | `PalGripperSpeechCmd` | `command` | `pal_interaction_msgs::action::Tts / GripperCommand` |
| `PalDiagnosticsClient` | `read_battery_and_diagnostics` | `PalControllerTelemetry` | `feedback` | `pal_device_msgs::msg::BatteryState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`PalMotionManagerClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`PalWholeBodyTrajClient`): Enforce physical safety limits and sequence monotonicity on `PalWholeBodyJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`PalGripperTtsClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `PalGripperSpeechCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`PalDiagnosticsClient`): Exercise `PalControllerTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `pal/visual-basic`, then run:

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
