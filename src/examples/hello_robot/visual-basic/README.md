# `hello_robot` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `hello_robot` (`hello_robot`)
- **Vendor Domain SDK / Protocol**: `Hello Robot Stretch Body / Stretch ROS 2 SDK` (`Wacc P0 USB Binary + ROS2`, `5` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.hello_robot.v1` (`v512` / profile `2260725097`)
- **Profiles**: `ai-client@0.3.3` (`2405034601`), `body4@2026.10.21` (`2835648073`), `body4@2026.10.21.2` (`3616106549`), `body4@2026.11.2` (`3286626025`), `body4@2026.5.12` (`3379923799`), `body4@2026.5.14` (`3346368561`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`120` registered wire types)
- **Interface inventory**: `120` official records, `103` official constants, `9280` routes, `0` RT ops, `1083` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=31 nv=29 nu=8`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `Wacc_Protocol_P0.unpack_status` (fields: `ax` (`f32`), `az` (`f32`), `a0` (`i16`), `single_tap_count` (`u32`), `timestamp` (`u32`))
- **Build Target**: `hello_robot-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `StretchRunstopModeCmd` | `1464995585` | `ctrl_mode_code` (enum, `[0..4]`); `runstop_engage_bit` (bool, `[0..1]`); `home_lift_arm_bit` (bool, `[0..1]`); `wacc_safety_flag` (bool, `[0..1]`); `watchdog_ms` (ms, `[20..5000]`) | Stretch homing, runstop safety, and controller mode switch |
| `StretchMobileArmCmd` | `1464995586` | `axis_group_code` (enum, `[0..3]`); `base_vx_mm_s` (mm/s, `[-600..600]`); `lift_pos_mm` (mm, `[0..1100]`); `arm_ext_mm` (mm, `[0..520]`); `base_wz_mrad_s` (mrad/s, `[-1500..1500]`) | Stretch base velocity plus telescoping lift and arm extension |
| `StretchDexWristGripperCmd` | `1464995587` | `wrist_yaw_mrad` (mrad, `[-1750..3900]`); `wrist_pitch_mrad` (mrad, `[-1570..560]`); `gripper_pct` (pct, `[-100..100]`); `head_pan_mrad` (mrad, `[-3800..1600]`); `head_tilt_mrad` (mrad, `[-1600..450]`) | Stretch DexWrist roll/pitch/yaw, gripper, and Realsense head |
| `StretchRobotTelemetry` | `1464995588` | `runstop_active_bit` (bool, `[0..1]`); `homed_ready_bit` (bool, `[0..1]`); `pack_voltage_mv` (mV, `[10500..14600]`); `lift_meas_mm` (mm, `[0..1100]`); `arm_meas_mm` (mm, `[0..520]`) | Stretch Wacc P0 status, battery voltage, and lift/arm feedback |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `StretchHomingModeClient` | `home_and_set_runstop` | `StretchRunstopModeCmd` | `command` | `stretch_body.robot.Robot.home / switch_to_position_mode` |
| `StretchBaseLiftArmClient` | `move_base_lift_and_arm` | `StretchMobileArmCmd` | `command` | `stretch_body.robot.Robot.base / lift / arm` |
| `StretchWristGripperHeadClient` | `set_dex_wrist_and_gripper` | `StretchDexWristGripperCmd` | `command` | `stretch_body.end_of_arm.EndOfArm / Head` |
| `StretchTelemetryClient` | `unpack_wacc_status` | `StretchRobotTelemetry` | `feedback` | `Wacc_Protocol_P0.unpack_status / stretch_body.robot.Robot.get_status` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`StretchHomingModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`StretchBaseLiftArmClient`): Enforce physical safety limits and sequence monotonicity on `StretchMobileArmCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`StretchWristGripperHeadClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `StretchDexWristGripperCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`StretchTelemetryClient`): Exercise `StretchRobotTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `hello_robot/visual-basic`, then run:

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
