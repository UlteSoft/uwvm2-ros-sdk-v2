# `ros1` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `ros1` (`ros1`)
- **Vendor Domain SDK / Protocol**: `ROS 1 Noetic roscpp NodeHandle SDK` (`ROS 1 Compact Binary / TCPROS`, `8` DOF @ `200` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros1.v1` (`v69376` / profile `2787983830`)
- **Profiles**: `noetic@1.15.0` (`2787983830`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `20` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `std_msgs/Time` (fields: `data_sec` (`u32`), `data_nsec` (`u32`))
- **Build Target**: `ros1-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `Ros1NodeLifecycleCmd` | `1464998913` | `spin_mode_code` (enum, `[0..2]`); `spin_rate_hz` (Hz, `[1..1000]`); `tcp_nodelay_bit` (bool, `[0..1]`); `param_cache_kb` (KB, `[1..4096]`); `master_poll_ms` (ms, `[10..10000]`) | ROS 1 NodeHandle init, spin rate, and parameter server setup |
| `Ros1TopicPublishCmd` | `1464998914` | `queue_size_msgs` (msgs, `[1..1024]`); `latch_flag_bit` (bool, `[0..1]`); `header_seq_num` (seq, `[0..10000000]`); `stamp_sec` (sec, `[0..10000000]`); `stamp_subsec_us` (us, `[0..999999]`) | ROS 1 roscpp Publisher queue, latch, and header stamp packet |
| `Ros1ServiceGoalCmd` | `1464998915` | `rpc_kind_code` (enum, `[1..2]`); `goal_id_num` (id, `[1..999999]`); `wait_timeout_ms` (ms, `[10..60000]`); `persistent_bit` (bool, `[0..1]`); `preempt_req_bit` (bool, `[0..1]`) | ROS 1 ServiceClient call and actionlib SimpleGoal command |
| `Ros1MasterGraphTelemetry` | `1464998916` | `node_state_code` (enum, `[0..2]`); `time_sec` (sec, `[0..10000000]`); `time_subsec_us` (us, `[0..999999]`); `sub_count` (subs, `[0..512]`); `dropped_msgs` (msgs, `[0..100000]`) | ROS 1 std_msgs/Time clock and node connection telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `Ros1NodeHandleClient` | `init_node_handle_and_rate` | `Ros1NodeLifecycleCmd` | `command` | `ros::NodeHandle / ros::Rate` |
| `Ros1TopicPublisherClient` | `publish_ros1_message` | `Ros1TopicPublishCmd` | `command` | `ros::Publisher::publish` |
| `Ros1ServiceActionClient` | `call_service_or_action_goal` | `Ros1ServiceGoalCmd` | `command` | `ros::ServiceClient::call / actionlib::SimpleActionClient` |
| `Ros1GraphTelemetryClient` | `decode_ros1_time_and_stats` | `Ros1MasterGraphTelemetry` | `feedback` | `std_msgs/Time / ros::master` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`Ros1NodeHandleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`Ros1TopicPublisherClient`): Enforce physical safety limits and sequence monotonicity on `Ros1TopicPublishCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`Ros1ServiceActionClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `Ros1ServiceGoalCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`Ros1GraphTelemetryClient`): Exercise `Ros1MasterGraphTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `ros1/visual-basic`, then run:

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
