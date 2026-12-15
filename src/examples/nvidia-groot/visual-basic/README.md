# `nvidia-groot` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `nvidia-groot` (`nvidia_groot`)
- **Vendor Domain SDK / Protocol**: `NVIDIA Isaac GR00T N1 Foundation VLA Policy SDK` (`Packed DROID Tensor + ZMQ/ROS2`, `16` DOF @ `100` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-groot.v1` (`v65536` / profile `3366076661`)
- **Profiles**: `groot@1.0.0` (`3366076661`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=36 nv=35 nu=29`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `DROID observation.state` (fields: `eef_9d` (`f32`), `gripper_position` (`f32`), `joint_position` (`f32`))
- **Build Target**: `nvidia-groot-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `GrootPolicyConfigCmd` | `1464997121` | `policy_mode_code` (enum, `[0..3]`); `embodiment_id` (enum, `[1..16]`); `denoising_steps` (steps, `[1..16]`); `action_horizon` (steps, `[1..32]`); `safety_clamp_bit` (bool, `[0..1]`) | GR00T embodiment, diffusion denoising step, and horizon setup |
| `GrootActionChunkCmd` | `1464997122` | `horizon_step_idx` (step, `[0..15]`); `dof_channel_idx` (dof, `[0..15]`); `delta_q_mrad` (mrad, `[-500..500]`); `eef_vel_mm_s` (mm/s, `[-800..800]`); `confidence_permille` (0.1%, `[100..1000]`) | GR00T predicted 16-DOF bimanual/arm action chunk delta |
| `GrootObservationTokenCmd` | `1464997123` | `camera_rig_mask` (mask, `[1..15]`); `img_width_px` (px, `[64..1280]`); `img_height_px` (px, `[64..720]`); `proprio_dim` (dims, `[7..64]`); `prompt_hash_id` (id, `[1..999999]`) | GR00T multi-view camera + proprioceptive observation packet |
| `GrootInferenceTelemetry` | `1464997124` | `policy_state_code` (enum, `[0..3]`); `infer_latency_us` (us, `[100..100000]`); `active_horizon_len` (steps, `[1..32]`); `proprio_q_mrad` (mrad, `[-3142..3142]`); `clamp_triggered_bit` (bool, `[0..1]`) | GR00T TensorRT inference latency, denoising, and action chunk status |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `GrootPolicyLifecycleClient` | `load_and_warmup_policy` | `GrootPolicyConfigCmd` | `command` | `gr00t.model.policy.Gr00tPolicy` |
| `GrootActionChunkClient` | `validate_and_dispatch_action_chunk` | `GrootActionChunkCmd` | `command` | `gr00t.model.policy.Gr00tPolicy.get_action` |
| `GrootObservationTokenClient` | `encode_multi_modal_observation` | `GrootObservationTokenCmd` | `command` | `gr00t.data.embodiment_tags / observation.state` |
| `GrootInferenceTelemetryClient` | `monitor_policy_latency` | `GrootInferenceTelemetry` | `feedback` | `gr00t.eval.service.RobotInferenceClient` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`GrootPolicyLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`GrootActionChunkClient`): Enforce physical safety limits and sequence monotonicity on `GrootActionChunkCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`GrootObservationTokenClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `GrootObservationTokenCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`GrootInferenceTelemetryClient`): Exercise `GrootInferenceTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `nvidia-groot/visual-basic`, then run:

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
