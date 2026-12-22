# `kinova` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `kinova` (`kinova`)
- **Vendor Domain SDK / Protocol**: `Kinova Kortex Gen3 / Gen3 Lite API` (`Kortex UDP Cyclic + TCP Router + ROS1`, `7` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.kinova.v1` (`v518` / profile `1530776326`)
- **Profiles**: `jaco-1.0.0@1.0.0` (`996754363`), `jaco-1.0.1@1.0.1` (`4252020531`), `jaco-indigo@0.0.1` (`2517841796`), `jaco-jaco-0.0.1@0.0.1` (`1537690239`), `jaco-kinetic@0.0.1` (`1110659435`), `jaco-melodic@0.0.1` (`2070572997`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`55` registered wire types)
- **Interface inventory**: `55` official records, `22` official constants, `11489` routes, `0` RT ops, `601` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `kortex_driver/ActuatorCyclic_Feedback` (fields: `feedback_id_identifier` (`u32`), `jitter_comm` (`u32`), `voltage` (`f32`), `temperature_motor` (`f32`))
- **Build Target**: `kinova-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `KortexServoingModeCmd` | `1464995841` | `servoing_mode_code` (enum, `[0..4]`); `ctrl_mode_code` (enum, `[0..4]`); `clear_faults_bit` (bool, `[0..1]`); `brake_engage_bit` (bool, `[0..1]`); `session_id` (id, `[1..99999]`) | Kortex SetServoingMode, ClearFaults, and ActuatorConfig mode |
| `KortexCyclicActuatorCmd` | `1464995842` | `actuator_idx` (joint, `[0..6]`); `cmd_flags` (mask, `[0..15]`); `position_mdeg` (mdeg, `[0..360000]`); `velocity_mdeg_s` (mdeg/s, `[-80000..80000]`); `torque_mnm` (mNm, `[-50000..50000]`) | 1kHz Kinova BaseCyclic actuator position/velocity/torque command |
| `KortexGripperFingerCmd` | `1464995843` | `gripper_mode_code` (enum, `[1..3]`); `finger_id` (finger, `[0..1]`); `position_permille` (0.1%, `[0..1000]`); `speed_permille` (0.1%, `[0..1000]`); `force_permille` (0.1%, `[0..1000]`) | Kinova Robotiq 2F-85 gripper finger position/speed/force |
| `KortexCyclicTelemetry` | `1464995844` | `arm_state_code` (enum, `[0..8]`); `bus_voltage_mv` (mV, `[18000..29000]`); `actuator_pos_mdeg` (mdeg, `[0..360000]`); `motor_current_ma` (mA, `[-10000..10000]`); `fault_bank_a` (mask, `[0..65535]`) | Kortex ActuatorCyclic_Feedback voltage, current, and torque |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `KortexBaseConfigClient` | `configure_servoing_and_faults` | `KortexServoingModeCmd` | `command` | `Kinova::Api::Base::BaseClient / ActuatorConfigClient` |
| `KortexBaseCyclicClient` | `refresh_cyclic_actuator_cmd` | `KortexCyclicActuatorCmd` | `command` | `Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh` |
| `KortexGripperClient` | `send_gripper_command` | `KortexGripperFingerCmd` | `command` | `Kinova::Api::Base::SendGripperCommand` |
| `KortexFeedbackTelemetryClient` | `decode_actuator_cyclic_feedback` | `KortexCyclicTelemetry` | `feedback` | `kortex_driver::ActuatorCyclic_Feedback` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`KortexBaseConfigClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`KortexBaseCyclicClient`): Enforce physical safety limits and sequence monotonicity on `KortexCyclicActuatorCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`KortexGripperClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `KortexGripperFingerCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`KortexFeedbackTelemetryClient`): Exercise `KortexCyclicTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `kinova/visual-basic`, then run:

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
