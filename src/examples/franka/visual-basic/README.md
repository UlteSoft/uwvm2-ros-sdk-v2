# `franka` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `franka` (`franka`)
- **Vendor Domain SDK / Protocol**: `Franka Robotics libfranka + franka_ros2` (`FCI UDP 1kHz + ROS2 XCDR1 + RT Host Validation`, `7` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.franka.v1` (`v198145` / profile `2696821091`)
- **Profiles**: `libfranka@0.1.0` (`3150428748`), `libfranka@0.10.0` (`2160523800`), `libfranka@0.11.0` (`1738811519`), `libfranka@0.12.0` (`2860076366`), `libfranka@0.12.1` (`2876853985`), `libfranka@0.13.0` (`290828853`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`172` registered wire types)
- **Interface inventory**: `200` official records, `89` official constants, `13431` routes, `14` RT ops, `122` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=9 nv=9 nu=8`, `288B` submit / `40B` result)
- **Real-Time Ops**: `enabled (rt.compute / rt.validate)`
- **Observation Message**: `franka_msgs/Elbow` (fields: `position` (`f64`), `desired_position` (`f64`), `commanded_position` (`f64`), `commanded_velocity` (`f64`), `commanded_acceleration` (`f64`))
- **Build Target**: `franka-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `FrankaModeCmd` | `1464995329` | `robot_mode_req` (enum, `[0..6]`); `controller_mode` (enum, `[0..3]`); `error_recovery_flag` (bool, `[0..1]`); `rt_enforce_flag` (bool, `[0..1]`); `collision_torque_mnm` (mNm, `[1000..100000]`) | Franka FCI error recovery and collision threshold configuration |
| `FrankaJointMotionCmd` | `1464995330` | `motion_type_code` (enum, `[0..3]`); `joint_index` (joint, `[0..6]`); `pos_q_mrad` (mrad, `[-2897..2897]`); `vel_dq_mrad_s` (mrad/s, `[-2175..2175]`); `torque_tau_mnm` (mNm, `[-87000..87000]`) | 1kHz Franka 7-DOF joint/torque command with rate limits |
| `FrankaGripperGraspCmd` | `1464995331` | `gripper_op_code` (enum, `[0..3]`); `target_width_um` (um, `[0..80000]`); `speed_um_s` (um/s, `[1000..100000]`); `grasp_force_mn` (mN, `[1000..140000]`); `eps_outer_um` (um, `[0..10000]`) | Franka Hand homing/grasp width, speed, force, and epsilon |
| `FrankaModelTelemetry` | `1464995332` | `robot_mode_state` (enum, `[0..6]`); `control_rate_pct` (pct, `[0..100]`); `meas_q_mrad` (mrad, `[-2897..2897]`); `ext_tau_mnm` (mNm, `[-87000..87000]`); `contact_flag_mask` (mask, `[0..127]`) | Franka Elbow, Jacobian/Mass status, and joint torque telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `FrankaModeRecoveryClient` | `recover_and_set_collision` | `FrankaModeCmd` | `command` | `franka::Robot::automaticErrorRecovery / setCollisionBehavior` |
| `FrankaArmMotionClient` | `send_rt_joint_command` | `FrankaJointMotionCmd` | `command` | `franka::Robot::control / franka::rate_limit` |
| `FrankaGripperClient` | `execute_grasp_action` | `FrankaGripperGraspCmd` | `command` | `franka::Gripper::grasp / homing` |
| `FrankaModelTelemetryClient` | `decode_robot_state_and_elbow` | `FrankaModelTelemetry` | `feedback` | `franka::Model / franka::RobotState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`FrankaModeRecoveryClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`FrankaArmMotionClient`): Enforce physical safety limits and sequence monotonicity on `FrankaJointMotionCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`FrankaGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `FrankaGripperGraspCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`FrankaModelTelemetryClient`): Exercise `FrankaModelTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire` plus `rt_validate`/`rt_compute`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `franka/visual-basic`, then run:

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
