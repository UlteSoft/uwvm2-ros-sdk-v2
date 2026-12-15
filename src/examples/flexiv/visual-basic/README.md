# `flexiv` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `flexiv` (`flexiv`)
- **Vendor Domain SDK / Protocol**: `Flexiv Rizon RDK C++ / ROS 2 SDK` (`Flexiv RDK TCP/UDP + ROS2 XCDR1`, `7` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.flexiv.v1` (`v131328` / profile `4005340290`)
- **Profiles**: `foxy-head@0.9.0` (`1266375369`), `foxy@0.6.0` (`1190304571`), `foxy@0.6.1` (`1173526952`), `foxy@0.7.0` (`1612016852`), `foxy@0.8.0` (`3464912213`), `foxy@0.9.0` (`3886624494`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`80` registered wire types)
- **Interface inventory**: `80` official records, `34` official constants, `4915` routes, `0` RT ops, `55` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `flexiv_msgs/Digital` (fields: `pin` (`u8`), `state` (`bool`))
- **Build Target**: `flexiv-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `FlexivOperationalModeCmd` | `1464994817` | `rdk_mode_code` (enum, `[0..7]`); `enable_drive_bit` (bool, `[0..1]`); `clear_fault_bit` (bool, `[0..1]`); `plan_index_id` (id, `[0..255]`); `watchdog_ms` (ms, `[1..2000]`) | Flexiv RDK SetMode, Enable, and ClearFault command |
| `FlexivRtJointTorqueCmd` | `1464994818` | `control_mode_code` (enum, `[1..3]`); `axis_index` (joint, `[0..6]`); `pos_q_mrad` (mrad, `[-3142..3142]`); `torque_mnm` (mNm, `[-120000..120000]`); `max_vel_mrad_s` (mrad/s, `[50..4000]`) | 1kHz Flexiv RDK StreamJointTorque / StreamJointPosition |
| `FlexivCartesianImpedanceCmd` | `1464994819` | `gripper_op_code` (enum, `[0..3]`); `width_um` (um, `[0..100000]`); `force_limit_mn` (mN, `[1000..60000]`); `trans_stiff_n_m` (N/m, `[100..10000]`); `do_port_mask` (mask, `[0..65535]`) | Flexiv RDK Cartesian impedance stiffness and Gripper command |
| `FlexivRobotStatesTelemetry` | `1464994820` | `rdk_mode_code` (enum, `[0..7]`); `fault_state_bit` (bool, `[0..1]`); `joint_q_mrad` (mrad, `[-3142..3142]`); `ext_force_mn` (mN, `[-200000..200000]`); `digital_in_mask` (mask, `[0..65535]`) | Flexiv RDK RobotStates, digital IO, and external wrench telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `FlexivModeLifecycleClient` | `enable_and_set_rdk_mode` | `FlexivOperationalModeCmd` | `command` | `flexiv::rdk::Robot::Enable / SetMode / ClearFault` |
| `FlexivRtTorqueMotionClient` | `stream_joint_torque_command` | `FlexivRtJointTorqueCmd` | `command` | `flexiv::rdk::Robot::StreamJointTorque` |
| `FlexivCartesianGripperClient` | `set_cartesian_stiffness_and_gripper` | `FlexivCartesianImpedanceCmd` | `command` | `flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance` |
| `FlexivRobotStatesClient` | `decode_robot_states_and_digital_io` | `FlexivRobotStatesTelemetry` | `feedback` | `flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`FlexivModeLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`FlexivRtTorqueMotionClient`): Enforce physical safety limits and sequence monotonicity on `FlexivRtJointTorqueCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`FlexivCartesianGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `FlexivCartesianImpedanceCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`FlexivRobotStatesClient`): Exercise `FlexivRobotStatesTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `flexiv/visual-basic`, then run:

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
