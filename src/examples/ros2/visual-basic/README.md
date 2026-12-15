# `ros2` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `ros2` (`ros2`)
- **Vendor Domain SDK / Protocol**: `ROS 2 Jazzy rclcpp / Lifecycle & QoS SDK` (`DDS XCDR1 + rclcpp`, `8` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros2.v1` (`v131072` / profile `1436092777`)
- **Profiles**: `humble@2.0.0` (`3154917560`), `jazzy@2.0.0` (`1436092777`), `khi-ros2@1.0.0` (`2383469745`), `melfa-ros2@1.0.0` (`1090713434`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`6` registered wire types)
- **Interface inventory**: `21` official records, `13` official constants, `17` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=13 nv=13 nu=8`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `builtin_interfaces/Duration` (fields: `sec` (`i32`), `nanosec` (`u32`))
- **Build Target**: `ros2-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `Ros2LifecycleTransitionCmd` | `1464999169` | `transition_id` (enum, `[1..7]`); `target_state_id` (enum, `[1..4]`); `intra_process_bit` (bool, `[0..1]`); `executor_threads` (cnt, `[1..16]`); `liveliness_ms` (ms, `[10..10000]`) | rclcpp_lifecycle::LifecycleNode state & executor transition |
| `Ros2QosPublishCmd` | `1464999170` | `reliability_code` (enum, `[0..2]`); `durability_code` (enum, `[0..2]`); `history_depth` (msgs, `[1..1024]`); `deadline_ms` (ms, `[1..10000]`); `duration_sec` (sec, `[0..86400]`) | ROS 2 QoS reliability/durability/deadline publish frame |
| `Ros2ActionGoalCmd` | `1464999171` | `goal_op_code` (enum, `[1..4]`); `uuid_tag_hi` (id, `[1..999999]`); `feedback_rate_hz` (Hz, `[1..500]`); `timeout_ms` (ms, `[10..60000]`); `cancel_all_bit` (bool, `[0..1]`) | ROS 2 rclcpp_action Goal UUID, Cancel, and Service call |
| `Ros2ExecutorTelemetry` | `1464999172` | `lifecycle_state_id` (enum, `[1..4]`); `dur_sec` (sec, `[-1000000..1000000]`); `dur_subsec_us` (us, `[0..999999]`); `qos_deadline_missed` (cnt, `[0..10000]`); `executor_jitter_us` (us, `[0..50000]`) | ROS 2 builtin_interfaces/Duration, callback jitter, and QoS stats |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `Ros2LifecycleNodeClient` | `trigger_lifecycle_transition` | `Ros2LifecycleTransitionCmd` | `command` | `rclcpp_lifecycle::LifecycleNode::trigger_transition` |
| `Ros2QosPublisherClient` | `publish_with_qos_profile` | `Ros2QosPublishCmd` | `command` | `rclcpp::Publisher::publish / rclcpp::QoS` |
| `Ros2ActionServiceClient` | `send_goal_or_cancel_action` | `Ros2ActionGoalCmd` | `command` | `rclcpp_action::Client::async_send_goal` |
| `Ros2ExecutorTelemetryClient` | `read_duration_and_qos_metrics` | `Ros2ExecutorTelemetry` | `feedback` | `builtin_interfaces::msg::Duration / rclcpp::Executor` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`Ros2LifecycleNodeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`Ros2QosPublisherClient`): Enforce physical safety limits and sequence monotonicity on `Ros2QosPublishCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`Ros2ActionServiceClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `Ros2ActionGoalCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`Ros2ExecutorTelemetryClient`): Exercise `Ros2ExecutorTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `ros2/visual-basic`, then run:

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
