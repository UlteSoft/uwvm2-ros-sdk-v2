# `nvidia-isaac-ros` / `visual-basic` WROS SDK Example

Demonstrates the example workflow using project-specific domain subsystems, typed 24-byte LE records with field checks, a projected `ObservationRecord`, `DriverEnvelope` command sequencing, live `RobotClient` host wire/RT transcoding, and 48-byte 2-page `AGP\1` batching.

The inventory counts registered names. Observation records project selected fields and may lose the remaining data on re-encoding. Verify each vendor release independently.

## Platform and SDK contract

- **Platform**: `nvidia-isaac-ros` (`nvidia_isaac_ros`)
- **Vendor Domain SDK / Protocol**: `NVIDIA Isaac ROS NITROS + VisualSLAM + Nvblox SDK` (`ROS2 NITROS GXF + DDS XCDR1`, `8` DOF @ `120` Hz)
- **Host Extension Module**: `uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1` (`v196864` / profile `3259767355`)
- **Profiles**: `isaac-ros@3.1.0` (`3259767355`)
- **Wire Serialization**: `encode` = `wire.encode`, `decode` = `wire.decode` (`1` registered wire types)
- **Interface inventory**: `18` official records, `13` official constants, `3` routes, `0` RT ops, `16` native methods, plus 24-byte `AGP\1` attachment paging
- **MuJoCo 3.9.0 Simulation Model**: `scene.xml` (`actuator`, `nq=7 nv=7 nu=7`, `288B` submit / `40B` result)
- **Real-Time Ops**: `standard wire & driver routing`
- **Observation Message**: `isaac_ros_tensor_list_interfaces/TensorShape` (fields: `rank` (`u8`), `dims` (`u32`))
- **Build Target**: `nvidia-isaac-ros-visual-basic-robot` (`kind=binary`, `language=visual-basic`, `tests=int, aot`)

### Domain Records (24-Byte LE Wire Codecs)

| Record | Magic | Fields & Safety Bounds | Summary |
| --- | --- | --- | --- |
| `NitrosGraphConfigCmd` | `1464997377` | `graph_state_req` (enum, `[1..4]`); `zero_copy_gpu_bit` (bool, `[0..1]`); `pool_slots_cnt` (slots, `[4..128]`); `cuda_device_idx` (gpu, `[0..7]`); `fps_target_hz` (Hz, `[10..240]`) | Isaac ROS NITROS GXF graph node configuration command |
| `VisualSlamPoseQueryCmd` | `1464997378` | `tracking_op_code` (enum, `[0..4]`); `imu_fusion_bit` (bool, `[0..1]`); `init_x_mm` (mm, `[-100000..100000]`); `init_y_mm` (mm, `[-100000..100000]`); `init_yaw_mrad` (mrad, `[-3142..3142]`) | Isaac ROS cuVSLAM stereo tracking & odometry reset command |
| `NvbloxMeshSliceCmd` | `1464997379` | `esdf_slice_enable` (bool, `[0..1]`); `voxel_size_mm` (mm, `[10..500]`); `slice_height_mm` (mm, `[-500..3000]`); `clear_radius_mm` (mm, `[500..50000]`); `mesh_rate_hz` (Hz, `[1..60]`) | Isaac ROS nvblox 3D TSDF/ESDF slice update command |
| `NitrosPerfTelemetry` | `1464997380` | `vslam_state_code` (enum, `[0..4]`); `tracked_features` (cnt, `[0..8192]`); `tensor_height_px` (px, `[64..4096]`); `tensor_width_px` (px, `[64..4096]`); `pipeline_lat_us` (us, `[100..100000]`) | Isaac ROS TensorShape, VSLAM tracking state, and ESDF telemetry |

### Subsystem Client Wrappers

| Subsystem Client | Method | Record | Route Kind | Upstream API |
| --- | --- | --- | --- | --- |
| `NitrosGraphLifecycleClient` | `activate_nitros_pipeline` | `NitrosGraphConfigCmd` | `command` | `nvidia::isaac_ros::nitros::NitrosNode` |
| `VisualSlamTrackingClient` | `run_visual_slam_reset` | `VisualSlamPoseQueryCmd` | `command` | `isaac_ros_visual_slam::VisualSlamNode` |
| `NvbloxReconstructionClient` | `update_nvblox_esdf_slice` | `NvbloxMeshSliceCmd` | `command` | `nvblox::NvbloxNode` |
| `NitrosPerfTelemetryClient` | `decode_tensor_and_slam_metrics` | `NitrosPerfTelemetry` | `feedback` | `isaac_ros_tensor_list_interfaces::msg::TensorShape` |

## 5-Phase Robotics Workflow

1. **Phase 1 — Discovery & Parity**: Query live host version/profile, verify `DOMAIN_DOF` / `DOMAIN_CONTROL_HZ`, check official parity counts and route lookups.
2. **Phase 2 — Lifecycle / Mode Control** (`NitrosGraphLifecycleClient`): Reject out-of-range commands (`status=22` / error without advancing `next_seq`), round-trip valid 24-byte LE frames, and dispatch sequenced commands.
3. **Phase 3 — Primary Motion Control** (`VisualSlamTrackingClient`): Enforce physical safety limits and sequence monotonicity on `VisualSlamPoseQueryCmd` frames.
4. **Phase 4 — End-Effector / Aux Control** (`NvbloxReconstructionClient`): Validate, encode, reject truncated/corrupt frames, and sequence-dispatch `NvbloxMeshSliceCmd`.
5. **Phase 5 — Telemetry, Live Wire/RT & Multi-Page `AGP\1`** (`NitrosPerfTelemetryClient`): Exercise `NitrosPerfTelemetry`, decode/encode LE+BE `ObservationRecord`, run live `decode_wire`/`encode_wire`/`bad_wire`, and split/reassemble a 48-byte 2-page `AGP\1` batch.
6. **Phase 6 — MuJoCo 3.9.0 Protocol & Closed-Loop PD**: Verify `has_native_method`/`has_native_group` vendor bindings, target range admission (`±1000 mrad`), closed-loop PD computation, canonical 288-byte `driver.submit` IEEE-754 encoding, and 40-byte `driver.result` decoding.

## Build and Test with Xmake

Ensure `UWVM_ROS_SDK_ROOT` points to the installed SDK root for `nvidia-isaac-ros/visual-basic`, then run:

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
