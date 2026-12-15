# `fourier` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `fourier` (`fourier`)
- **Vendor Domain SDK / Protocol**: `Fourier Intelligence Aurora GR-1 / GR-2 SDK` (`LCM Big-Endian Wire + ROS2 XCDR1`, `32` DOF @ `500` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.fourier.v1` (`v262401` / profile `2370013281`)
- **Profiles**: `aurora-client@0.1.1` (`2892376631`), `aurora-client@0.1.8` (`2741378060`), `aurora@1.3.0` (`2011830247`), `aurora@1.3.0-main` (`2376261751`), `aurora@4.0.6` (`3978289731`), `aurora@4.0.6-integration` (`4240708892`) ...
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`45` registered wire types)
- **Interface inventory**: `45` official records, `13` official constants, `7172` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=30 nv=29 nu=23`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `simulator_pub_msg` (fields: `timestamp` (`i64`), `q` (`f64`), `q_dot` (`f64`), `lf_touch` (`f64`), `rf_touch` (`f64`))
- **Build Target**: `fourier-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `FourierFsmStateCmd` | `1464995073` | `fsm_state_code` (enum, `[0..12]`); `upper_mode_code` (enum, `[0..4]`); `vx_cmd_mm_s` (mm/s, `[-1500..2000]`); `vyaw_mrad_s` (mrad/s, `[-1500..1500]`); `safety_stand_bit` (bool, `[0..1]`) | Fourier Aurora FSM transition and upper-body enable command |
| `FourierWholeBodyPdCmd` | `1464995074` | `body_segment_code` (enum, `[0..4]`); `joint_index` (joint, `[0..31]`); `q_des_mrad` (mrad, `[-3142..3142]`); `dq_des_mrad_s` (mrad/s, `[-8000..8000]`); `kp_gain_milli` (mNm/rad, `[0..600000]`) | 500Hz Fourier whole-body joint PD target command |
| `FourierDexHandCmd` | `1464995075` | `hand_side_code` (side, `[0..1]`); `finger_idx` (joint, `[0..5]`); `angle_permille` (0.1%, `[0..1000]`); `force_cap_mn` (mN, `[200..20000]`); `speed_permille` (0.1%, `[10..1000]`) | Fourier dexterous 6-DOF hand finger target command |
| `FourierAuroraTelemetry` | `1464995076` | `fsm_state_code` (enum, `[0..12]`); `base_vx_mm_s` (mm/s, `[-2000..2500]`); `joint_q_mrad` (mrad, `[-3142..3142]`); `imu_pitch_mrad` (mrad, `[-1570..1570]`); `batt_soc_pct` (pct, `[0..100]`) | Fourier Aurora LCM simulator/hardware state telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `FourierFsmLifecycleClient` | `set_aurora_fsm_state` | `FourierFsmStateCmd` | `command` | `fourier_aurora::AuroraClient::SetFsmState` |
| `FourierWholeBodyPdClient` | `set_joint_pd_command` | `FourierWholeBodyPdCmd` | `command` | `fourier_aurora::AuroraClient::SetJointCmd` |
| `FourierDexHandClient` | `set_dex_hand_fingers` | `FourierDexHandCmd` | `command` | `fourier_aurora::AuroraClient::SetDexHand` |
| `FourierAuroraTelemetryClient` | `decode_aurora_state` | `FourierAuroraTelemetry` | `feedback` | `fourier::simulator_pub_msg` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`FourierFsmLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`FourierWholeBodyPdClient`): Enforce physical safety limits and sequence monotonicity on `FourierWholeBodyPdCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`FourierDexHandClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `FourierDexHandCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`FourierAuroraTelemetryClient`): Exercise `FourierAuroraTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `fourier/visual-basic`, then run:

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
