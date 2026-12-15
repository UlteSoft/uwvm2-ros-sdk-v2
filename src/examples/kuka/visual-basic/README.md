# `kuka` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `kuka` (`kuka`)
- **Vendor Domain SDK / Protocol**: `KUKA LBR iiwa FRI + RSI + KSS Driver SDK` (`FRI UDP 1kHz + RSI XML + ROS2`, `7` DOF @ `1000` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.kuka.v1` (`v131072` / profile `1645821729`)
- **Profiles**: `eac-head@2.0.0` (`1769215551`), `eac@1.3.0` (`2434008114`), `eac@1.3.1` (`2450785733`), `eac@1.4.0` (`2722190991`), `eac@1.4.1` (`2705413372`), `eac@2.0.0` (`4204571414`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`67` registered wire types)
- **Interface inventory**: `67` official records, `76` official constants, `3575` routes, `0` RT ops, `24` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `kuka_driver_interfaces/KssStatus` (fields: `cycle_time` (`u8`), `drives_powered` (`bool`), `guard_stop` (`bool`), `operation_mode` (`u8`))
- **Build Target**: `kuka-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `KukaFriSessionModeCmd` | `1464996097` | `session_state_req` (enum, `[1..5]`); `ctrl_mode_code` (enum, `[10..30]`); `drives_enable_bit` (bool, `[0..1]`); `safety_ack_bit` (bool, `[0..1]`); `sample_rate_ms` (ms, `[1..20]`) | KUKA FRI/KSS session arming and control-mode configuration |
| `KukaFriJointTorqueCmd` | `1464996098` | `axis_index` (joint, `[0..6]`); `pos_q_mrad` (mrad, `[-2967..2967]`); `stiffness_nm_rad` (Nm/rad, `[0..3000]`); `damping_permille` (0.1%, `[0..1000]`); `torque_overlay_mnm` (mNm, `[-176000..176000]`) | 1kHz KUKA LBR iiwa FRI joint position + stiffness + torque overlay |
| `KukaRsiCartesianCmd` | `1464996099` | `rsi_frame_id` (id, `[1..99999]`); `dx_um` (um, `[-50000..50000]`); `dy_um` (um, `[-50000..50000]`); `dz_um` (um, `[-50000..50000]`); `krc_dout_mask` (mask, `[0..255]`) | KUKA RSI Cartesian correction and KRC IO output command |
| `KukaFriMonitorTelemetry` | `1464996100` | `session_state_code` (enum, `[1..5]`); `tracking_perf_pct` (pct, `[0..100]`); `meas_q_mrad` (mrad, `[-2967..2967]`); `ext_tau_mnm` (mNm, `[-176000..176000]`); `kss_drives_on_bit` (bool, `[0..1]`) | KUKA KssStatus, tracking quality, and measured joint torque telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `KukaFriSessionClient` | `configure_fri_session_mode` | `KukaFriSessionModeCmd` | `command` | `KUKA::FRI::ClientApplication / kuka_drivers::KssController` |
| `KukaFriJointOverlayClient` | `send_fri_joint_impedance_cmd` | `KukaFriJointTorqueCmd` | `command` | `KUKA::FRI::LBRCommand::setJointPosition / setTorque` |
| `KukaRsiCartesianIoClient` | `send_rsi_cartesian_corr` | `KukaRsiCartesianCmd` | `command` | `kuka_drivers::RsiDriver / KRL IO` |
| `KukaFriMonitorClient` | `read_kss_and_fri_telemetry` | `KukaFriMonitorTelemetry` | `feedback` | `kuka_driver_interfaces::msg::KssStatus / LBRState` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`KukaFriSessionClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`KukaFriJointOverlayClient`): Enforce physical safety limits and sequence monotonicity on `KukaFriJointTorqueCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`KukaRsiCartesianIoClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `KukaRsiCartesianCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`KukaFriMonitorClient`): Exercise `KukaFriMonitorTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `kuka/visual-basic`, then run:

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
