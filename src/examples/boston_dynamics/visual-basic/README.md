# `boston_dynamics` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `boston_dynamics` (`boston_dynamics`)
- **Vendor Domain SDK / Protocol**: `Boston Dynamics bosdyn.client Spot SDK` (`Protobuf over gRPC + ROS2`, `12` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.boston_dynamics.v1` (`v327681` / profile `535878328`)
- **Profiles**: `spot-ros1@1.1.0` (`1201739687`), `spot-ros2@0.0.0` (`3673518462`), `spot-sdk@5.0.1` (`535878328`), `spot-sdk@5.2.0` (`3399640577`), `orbit-api@1.0.0` (`1837070837`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1371` registered wire types)
- **Interface inventory**: `1319` official records, `14` official constants, `866` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=19 nv=18 nu=12`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `bosdyn.api.PointCloud.data` (fields: `x` (`f32`), `y` (`f32`), `z` (`f32`))
- **Build Target**: `boston_dynamics-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `SpotLeasePowerCmd` | `1464993025` | `lease_resource_code` (enum, `[1..4]`); `estop_state_code` (enum, `[1..3]`); `motor_power_code` (enum, `[0..3]`); `stand_height_mm` (mm, `[-160..160]`); `lease_epoch_id` (id, `[1..999999]`) | Spot lease claim, E-Stop keepalive, and motor power command |
| `SpotSe2VelocityCmd` | `1464993026` | `gait_mode_code` (enum, `[0..8]`); `locomotion_hint` (enum, `[0..10]`); `vx_mm_s` (mm/s, `[-2000..2000]`); `vy_mm_s` (mm/s, `[-1500..1500]`); `vyaw_mrad_s` (mrad/s, `[-2000..2000]`) | Spot body SE2 velocity trajectory and gait command |
| `SpotArmClawCmd` | `1464993027` | `arm_stow_mode` (enum, `[0..3]`); `claw_open_permille` (0.1%, `[0..1000]`); `max_vel_permille` (0.1%, `[1..1000]`); `max_torque_mnm` (mNm, `[500..15000]`); `force_open_flag` (bool, `[0..1]`) | Spot 6-DOF Arm claw gripper opening and payload hold |
| `SpotMetricsTelemetry` | `1464993028` | `power_state_code` (enum, `[0..4]`); `estop_cut_flag` (bool, `[0..1]`); `charge_pct` (pct, `[0..100]`); `body_vx_mm_s` (mm/s, `[-2000..2000]`); `point_cnt` (pts, `[0..200000]`) | Spot battery metrics, E-Stop level, and chassis velocity |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `SpotLeasePowerClient` | `acquire_lease_and_power_on` | `SpotLeasePowerCmd` | `command` | `bosdyn.client.lease.LeaseClient / PowerClient` |
| `SpotMobilityCommandClient` | `send_se2_velocity_command` | `SpotSe2VelocityCmd` | `command` | `bosdyn.client.robot_command.RobotCommandClient` |
| `SpotArmGripperClient` | `command_arm_claw_gripper` | `SpotArmClawCmd` | `command` | `bosdyn.client.robot_command.arm_cartesian_command` |
| `SpotStateMetricsClient` | `poll_robot_state_and_cloud` | `SpotMetricsTelemetry` | `feedback` | `bosdyn.client.robot_state.RobotStateClient` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`SpotLeasePowerClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`SpotMobilityCommandClient`): Enforce physical safety limits and sequence monotonicity on `SpotSe2VelocityCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`SpotArmGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `SpotArmClawCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`SpotStateMetricsClient`): Exercise `SpotMetricsTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `boston_dynamics/visual-basic`, then run:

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
