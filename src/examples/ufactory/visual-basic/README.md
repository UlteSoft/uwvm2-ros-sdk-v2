# `ufactory` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `ufactory` (`ufactory`)
- **Vendor Domain SDK / Protocol**: `UFactory xArm / Lite6 C++ & ROS 2 SDK (xarm_msgs)` (`xArm TCP Socket + ROS1/ROS2`, `7` DOF @ `250` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ufactory.v1` (`v65536` / profile `740312003`)
- **Profiles**: `xarm_ros2@2.0.0` (`2924500240`), `xarm_ros@1.0.0` (`740312003`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `20` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `xarm_msgs/IOState` (fields: `digital_1` (`i32`), `digital_2` (`i32`), `analog_1` (`f32`), `analog_2` (`f32`))
- **Build Target**: `ufactory-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `XArmAxisStateModeCmd` | `1464999937` | `motion_enable_bit` (bool, `[0..1]`); `ctrl_mode_code` (enum, `[0..7]`); `robot_state_req` (enum, `[0..5]`); `clean_error_bit` (bool, `[0..1]`); `axis_dof_cnt` (dof, `[5..7]`) | xArm motion_enable, set_mode(0..6), set_state, and clean_error |
| `XArmServoJointCmd` | `1464999938` | `servo_stream_bit` (bool, `[0..1]`); `axis_index` (joint, `[0..6]`); `angle_mdeg` (mdeg, `[-360000..360000]`); `speed_mdeg_s` (mdeg/s, `[100..180000]`); `acc_mdeg_s2` (mdeg/s2, `[100..500000]`) | 250Hz xArm set_servo_angle_j / set_servo_angle command |
| `XArmGripperIoCmd` | `1464999939` | `gripper_enable_bit` (bool, `[0..1]`); `gripper_pos_ticks` (ticks, `[0..850]`); `gripper_speed_ticks` (ticks/s, `[100..5000]`); `tgpio_do_mask` (mask, `[0..3]`); `cgpio_do_mask` (mask, `[0..255]`) | xArm BIO/Controller GPIO output and Gripper position/speed command |
| `XArmRealtimeTelemetry` | `1464999940` | `err_code` (err, `[0..255]`); `warn_code` (warn, `[0..255]`); `digital_io_word` (mask, `[0..65535]`); `meas_q_mdeg` (mdeg, `[-360000..360000]`); `collision_sens` (lvl, `[0..5]`) | xArm IOState, error code, and real-time joint angle telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `XArmMotionStateClient` | `enable_and_configure_mode` | `XArmAxisStateModeCmd` | `command` | `xarm_msgs::srv::SetInt16 / Call` |
| `XArmServoMotionClient` | `send_servo_joint_setpoint` | `XArmServoJointCmd` | `command` | `xarm_msgs::srv::MoveJoint` |
| `XArmGripperCioClient` | `control_gripper_and_gpio` | `XArmGripperIoCmd` | `command` | `xarm_msgs::srv::GripperMove / SetDigitalIO` |
| `XArmRealtimeTelemetryClient` | `decode_io_and_error_state` | `XArmRealtimeTelemetry` | `feedback` | `xarm_msgs::msg::IOState / RobotMsg` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`XArmMotionStateClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`XArmServoMotionClient`): Enforce physical safety limits and sequence monotonicity on `XArmServoJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`XArmGripperCioClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `XArmGripperIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`XArmRealtimeTelemetryClient`): Exercise `XArmRealtimeTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `ufactory/visual-basic`, then run:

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
