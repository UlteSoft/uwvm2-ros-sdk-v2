# `ros` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `ros` (`ros`)
- **Vendor Domain SDK / Protocol**: `ROS 1 <-> ROS 2 Cross-Generation Common Bridge SDK` (`ROS1 TCPROS + ROS2 XCDR1 + TF2`, `8` DOF @ `200` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.ros.v1` (`v131072` / profile `2483816442`)
- **Profiles**: `common@2.0.0` (`2483816442`), `ros1@1.15.0` (`3097326217`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `16` official records, `13` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `geometry_msgs/Quaternion` (fields: `x` (`f64`), `y` (`f64`), `z` (`f64`), `w` (`f64`))
- **Build Target**: `ros-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `RosBridgeRouteModeCmd` | `1464998657` | `bridge_dir_code` (enum, `[0..3]`); `qos_reliability` (enum, `[1..2]`); `latch_durability` (enum, `[0..2]`); `queue_depth` (msgs, `[1..1024]`); `bridge_channel_id` (id, `[1..4096]`) | Cross-generation ROS1/ROS2 bridge direction & QoS bridging policy |
| `RosTf2TransformFrameCmd` | `1464998658` | `tf_static_bit` (bool, `[0..1]`); `quat_x_milli` (0.001, `[-1000..1000]`); `quat_y_milli` (0.001, `[-1000..1000]`); `quat_z_milli` (0.001, `[-1000..1000]`); `quat_w_milli` (0.001, `[-1000..1000]`) | ROS common geometry_msgs/TransformStamped orientation & offset |
| `RosRelayTopicCmd` | `1464998659` | `topic_hash_mod` (id, `[1..999999]`); `payload_cap_bytes` (bytes, `[8..65536]`); `big_endian_bit` (bool, `[0..1]`); `rmw_wrap_bit` (bool, `[0..1]`); `throttle_hz` (Hz, `[1..1000]`) | ROS common topic relay & cross-wire CDR/ROS1 transcode rule |
| `RosBridgeTelemetry` | `1464998660` | `bridge_dir_code` (enum, `[0..3]`); `tx_msg_count` (msgs, `[0..10000000]`); `drop_count` (msgs, `[0..100000]`); `transcode_lat_us` (us, `[1..50000]`); `clock_skew_us` (us, `[-100000..100000]`) | ROS bridge bridged message counter, drop count, and TF lag telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `RosBridgeLifecycleClient` | `configure_bridge_direction` | `RosBridgeRouteModeCmd` | `command` | `ros1_bridge::DynamicBridgeFactory` |
| `RosTf2TransformClient` | `broadcast_transform_quaternion` | `RosTf2TransformFrameCmd` | `command` | `tf2_ros::TransformBroadcaster / geometry_msgs::Quaternion` |
| `RosRelayChannelClient` | `transcode_and_relay_topic` | `RosRelayTopicCmd` | `command` | `topic_tools::Relay / ros1_bridge::Convert` |
| `RosBridgeTelemetryClient` | `decode_bridge_health` | `RosBridgeTelemetry` | `feedback` | `tf2_msgs::TFMessage / BridgeMetrics` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`RosBridgeLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`RosTf2TransformClient`): Enforce physical safety limits and sequence monotonicity on `RosTf2TransformFrameCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`RosRelayChannelClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `RosRelayTopicCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`RosBridgeTelemetryClient`): Exercise `RosBridgeTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `ros/visual-basic`, then run:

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
