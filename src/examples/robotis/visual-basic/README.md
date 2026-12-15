# `robotis` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `robotis` (`robotis`)
- **Vendor Domain SDK / Protocol**: `ROBOTIS Dynamixel SDK 2.0 + TurtleBot3 SDK` (`Dynamixel Protocol 2.0 + ROS1/ROS2`, `6` DOF @ `250` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.robotis.v1` (`v66054` / profile `169880558`)
- **Profiles**: `turtlebot3-ros2@2.2.6` (`2017983292`), `turtlebot3@1.2.6` (`169880558`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `16` official constants, `6` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=27 nv=26 nu=20`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `turtlebot3_msgs/SensorState` (fields: `bumper` (`u8`), `left_encoder` (`i32`), `right_encoder` (`i32`), `battery` (`f32`))
- **Build Target**: `robotis-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `DynamixelOperatingModeCmd` | `1464998401` | `dxl_motor_id` (id, `[1..252]`); `operating_mode` (enum, `[0..16]`); `torque_enable_bit` (bool, `[0..1]`); `protocol_ver` (ver, `[1..2]`); `baudrate_code` (enum, `[0..7]`) | Dynamixel Protocol 2.0 TorqueEnable and OperatingMode setup |
| `DynamixelSyncGoalCmd` | `1464998402` | `servo_count` (cnt, `[1..12]`); `target_motor_id` (id, `[1..252]`); `goal_tick_pos` (ticks, `[-1048575..1048575]`); `profile_vel_ticks` (ticks/s, `[0..32767]`); `goal_current_ma` (mA, `[-5000..5000]`) | 250Hz GroupSyncWrite GoalPosition / TurtleBot3 velocity command |
| `DynamixelRegisterIoCmd` | `1464998403` | `reg_addr` (addr, `[0..650]`); `reg_width_bytes` (bytes, `[1..4]`); `reg_val` (val, `[-1000000..1000000]`); `tb3_sound_id` (id, `[0..6]`); `led_status_bit` (bool, `[0..1]`) | Dynamixel control-table register R/W and TurtleBot3 LED/sound |
| `DynamixelBusTelemetry` | `1464998404` | `bumper_state_mask` (mask, `[0..15]`); `batt_voltage_mv` (mV, `[9500..13200]`); `left_enc_ticks` (ticks, `[-10000000..10000000]`); `right_enc_ticks` (ticks, `[-10000000..10000000]`); `hw_err_status` (mask, `[0..255]`) | TurtleBot3 SensorState encoders, bumper, cliff, and battery telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `DynamixelTorqueModeClient` | `set_operating_mode_and_torque` | `DynamixelOperatingModeCmd` | `command` | `dynamixel::PacketHandler::write1ByteTxRx` |
| `DynamixelSyncWriteClient` | `group_sync_write_goal_positions` | `DynamixelSyncGoalCmd` | `command` | `dynamixel::GroupSyncWrite::txPacket` |
| `DynamixelControlTableClient` | `write_control_table_register` | `DynamixelRegisterIoCmd` | `command` | `dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound` |
| `DynamixelBusTelemetryClient` | `decode_turtle_bot3_sensor_state` | `DynamixelBusTelemetry` | `feedback` | `turtlebot3_msgs::msg::SensorState / SyncRead` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`DynamixelTorqueModeClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`DynamixelSyncWriteClient`): Enforce physical safety limits and sequence monotonicity on `DynamixelSyncGoalCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`DynamixelControlTableClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `DynamixelRegisterIoCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`DynamixelBusTelemetryClient`): Exercise `DynamixelBusTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `robotis/visual-basic`, then run:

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
