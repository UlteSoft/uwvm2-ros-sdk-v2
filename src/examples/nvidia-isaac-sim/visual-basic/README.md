# `nvidia-isaac-sim` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `nvidia-isaac-sim` (`nvidia_isaac_sim`)
- **Vendor Domain SDK / Protocol**: `NVIDIA Isaac Sim OmniGraph ROS2 Bridge SDK` (`ROS2 DDS XCDR1 + SimulationControl`, `8` DOF @ `240` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1` (`v262656` / profile `3884460128`)
- **Profiles**: `isaac-sim@4.2.0` (`3884460128`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `19` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `nv_humanoid.xml` (`actuator`, `nq=28 nv=27 nu=21`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `Isaac Sim ROS2 Publish Clock / rosgraph_msgs/Clock` (fields: `clock_sec` (`i32`), `clock_nanosec` (`u32`))
- **Build Target**: `nvidia-isaac-sim-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `IsaacSimStepModeCmd` | `1464997633` | `timeline_state_code` (enum, `[0..3]`); `physx_gpu_bit` (bool, `[0..1]`); `physics_dt_us` (us, `[1000..50000]`); `substeps_cnt` (steps, `[1..32]`); `step_frames_cnt` (frames, `[0..1000]`) | Isaac Sim simulation timeline Play/Pause/Step command |
| `IsaacSimArticulationCmd` | `1464997634` | `drive_mode_code` (enum, `[1..3]`); `joint_index` (joint, `[0..31]`); `target_pos_mrad` (mrad, `[-3142..3142]`); `target_vel_mrad_s` (mrad/s, `[-8000..8000]`); `max_effort_mnm` (mNm, `[0..200000]`) | Isaac Sim ArticulationRoot joint position/velocity command |
| `IsaacSimSensorRigCmd` | `1464997635` | `rtx_lidar_enable` (bool, `[0..1]`); `rgbd_camera_enable` (bool, `[0..1]`); `render_width_px` (px, `[64..1920]`); `render_height_px` (px, `[64..1080]`); `publish_fps_hz` (Hz, `[5..120]`) | Isaac Sim RTX LiDAR, depth camera, and contact sensor toggle |
| `IsaacSimPhysicsTelemetry` | `1464997636` | `timeline_state_code` (enum, `[0..3]`); `sim_sec` (sec, `[0..8640000]`); `sim_subsec_us` (us, `[0..999999]`); `physx_step_us` (us, `[10..50000]`); `active_contacts` (cnt, `[0..10000]`) | Isaac Sim rosgraph/Clock time and PhysX contact telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `IsaacSimTimelineClient` | `set_simulation_timeline` | `IsaacSimStepModeCmd` | `command` | `simulation_interfaces::srv::SetSimulationState / StepSimulation` |
| `IsaacSimArticulationClient` | `command_articulation_joints` | `IsaacSimArticulationCmd` | `command` | `omni.isaac.ros2_bridge / JointStateCmd` |
| `IsaacSimSensorCaptureClient` | `configure_rtx_sensor_rig` | `IsaacSimSensorRigCmd` | `command` | `omni.isaac.sensor.RtxLidar / Camera` |
| `IsaacSimPhysicsTelemetryClient` | `decode_sim_clock_telemetry` | `IsaacSimPhysicsTelemetry` | `feedback` | `rosgraph_msgs::msg::Clock` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`IsaacSimTimelineClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`IsaacSimArticulationClient`): Enforce physical safety limits and sequence monotonicity on `IsaacSimArticulationCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`IsaacSimSensorCaptureClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `IsaacSimSensorRigCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`IsaacSimPhysicsTelemetryClient`): Exercise `IsaacSimPhysicsTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `nvidia-isaac-sim/visual-basic`, then run:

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
