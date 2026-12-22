# `fanuc` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `fanuc` (`fanuc`)
- **Vendor Domain SDK / Protocol**: `FANUC Stream Motion (8ms) + RMI SDK` (`UDP Stream Motion + TCP RMI + ROS2`, `6` DOF @ `125` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.fanuc.v1` (`v132352` / profile `1130163310`)
- **Profiles**: `groovy@0.1.0` (`2064046720`), `humble@1.0.0` (`2366703953`), `humble@1.0.1` (`2349926334`), `humble@1.0.2` (`2333148715`), `humble@1.0.3` (`2316371096`), `humble@1.0.4` (`2433814429`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`151` registered wire types)
- **Interface inventory**: `151` official records, `102` official constants, `1274` routes, `0` RT ops, `65` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=6 nv=6 nu=6`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `fanuc_msgs/ForceSensor` (fields: `force_x` (`f32`), `force_z` (`f32`), `moment_z` (`f32`), `fs_type` (`u32`))
- **Build Target**: `fanuc-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `FanucRmiModeCmd` | `1464994561` | `rmi_op_code` (enum, `[0..5]`); `stream_mode_bit` (bool, `[0..1]`); `motion_group_idx` (group, `[1..4]`); `speed_override_pct` (pct, `[1..100]`); `seq_sync_id` (seq, `[1..999999]`) | FANUC RMI Connect/Initialize and Stream Motion start packet |
| `FanucStreamJointCmd` | `1464994562` | `coord_select_code` (enum, `[0..1]`); `axis_index` (joint, `[0..5]`); `joint_cmd_mdeg` (mdeg, `[-360000..360000]`); `io_type_code` (enum, `[0..4]`); `last_packet_flag` (bool, `[0..1]`) | 8ms (125Hz) FANUC Stream Motion joint angle packet |
| `FanucToolIoRegCmd` | `1464994563` | `reg_kind_code` (enum, `[0..3]`); `port_index` (port, `[1..512]`); `reg_int_val` (val, `[-100000..100000]`); `do_bit_val` (bool, `[0..1]`); `group_mask` (mask, `[1..15]`) | FANUC numeric register and Digital/Robot Output write |
| `FanucStreamStatusTelemetry` | `1464994564` | `stream_status_code` (enum, `[0..8]`); `servo_ready_bit` (bool, `[0..1]`); `meas_force_mn` (mN, `[-500000..500000]`); `meas_joint_mdeg` (mdeg, `[-360000..360000]`); `fault_code` (err, `[0..99999]`) | FANUC ForceSensor, servo ready, and Stream Motion echo telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `FanucRmiControllerClient` | `initialize_rmi_and_start_stream` | `FanucRmiModeCmd` | `command` | `FANUC::RMI::FRC_Initialize / StartStreamMotion` |
| `FanucStreamMotionClient` | `send_stream_joint_command` | `FanucStreamJointCmd` | `command` | `FANUC::StreamMotion::CommandPacket` |
| `FanucToolIoRegisterClient` | `write_register_or_dout` | `FanucToolIoRegCmd` | `command` | `FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT` |
| `FanucStreamStatusClient` | `read_force_and_stream_status` | `FanucStreamStatusTelemetry` | `feedback` | `fanuc_msgs::msg::ForceSensor / StreamState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`FanucRmiControllerClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`FanucStreamMotionClient`): Enforce physical safety limits and sequence monotonicity on `FanucStreamJointCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`FanucToolIoRegisterClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `FanucToolIoRegCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`FanucStreamStatusClient`): Exercise `FanucStreamStatusTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `fanuc/visual-basic`, then run:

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
