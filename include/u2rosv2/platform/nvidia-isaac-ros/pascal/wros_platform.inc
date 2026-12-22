{ WROS Pascal platform bridge for nvidia-isaac-ros (uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1) }
{ Default version: 196864, profile: 3259767355 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: NVIDIA Isaac ROS NITROS + VisualSLAM + Nvblox SDK (8 DOF @ 120 Hz) }
{ Official native_method[0]: NitrosNode::onConfigure; MuJoCo: scene.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 120;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 7;
  WrosMujocoNv = 7;
  WrosMujocoNu = 7;
  WrosMujocoDirectSteps = 128;
  NitrosGraphUnconfigured = 1;
  NitrosGraphActive = 3;
  NitrosGpuZeroCopy = 1;
  VslamTrackingOk = 1;
  VslamTrackingLost = 2;
  NvbloxEsdfReady = 1;
  ApriltagDetectorOn = 1;
  IsaacRosSuccess = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  NitrosGraphConfigCmd = record
    GraphStateReq: LongInt;
    ZeroCopyGpuBit: LongInt;
    PoolSlotsCnt: LongInt;
    CudaDeviceIdx: LongInt;
    FpsTargetHz: LongInt;
  end;
  VisualSlamPoseQueryCmd = record
    TrackingOpCode: LongInt;
    ImuFusionBit: LongInt;
    InitXMm: LongInt;
    InitYMm: LongInt;
    InitYawMrad: LongInt;
  end;
  NvbloxMeshSliceCmd = record
    EsdfSliceEnable: LongInt;
    VoxelSizeMm: LongInt;
    SliceHeightMm: LongInt;
    ClearRadiusMm: LongInt;
    MeshRateHz: LongInt;
  end;
  NitrosPerfTelemetry = record
    VslamStateCode: LongInt;
    TrackedFeatures: LongInt;
    TensorHeightPx: LongInt;
    TensorWidthPx: LongInt;
    PipelineLatUs: LongInt;
  end;
function wros_plat_dom_dof: LongWord; external;
function wros_plat_dom_control_hz: LongWord; external;
function wros_plat_verify_domain_workflow: Integer; external;
function wros_plat_has_native_method_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;
function wros_plat_has_native_group_n(name: Pointer; n: SizeUInt): LongInt; cdecl; external;
function wros_plat_has_first_native_method: Integer; external;
function wros_plat_mujoco_admit_target_mrad(angle_mrad: Integer): Integer; external;
function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s: Integer): Integer; external;
function wros_plat_mujoco_encode_driver_submit_32(seq_lo, dl_lo, dl_hi: Integer; angle_mrad: Integer; var out_b: WrosMujocoBuf; cap: Integer): Integer; external;
function wros_plat_mujoco_decode_driver_result_32(var frame: WrosMujocoBuf; flen: Integer; var status_lo, blen_lo, seq_lo: Integer): Integer; external;
function wros_plat_verify_mujoco_protocol: Integer; external;
{ Subsystem NitrosGraphLifecycleClient.ActivateNitrosPipeline -> NitrosGraphConfigCmd (nvidia::isaac_ros::nitros::NitrosNode) }
function NitrosGraphLifecycleClient_ActivateNitrosPipeline(cap, seq: QWord; var fields: NitrosGraphConfigCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nitros_graph_lifecycle_client_activate_nitros_pipeline';
{ Subsystem VisualSlamTrackingClient.RunVisualSlamReset -> VisualSlamPoseQueryCmd (isaac_ros_visual_slam::VisualSlamNode) }
function VisualSlamTrackingClient_RunVisualSlamReset(cap, seq: QWord; var fields: VisualSlamPoseQueryCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_visual_slam_tracking_client_run_visual_slam_reset';
{ Subsystem NvbloxReconstructionClient.UpdateNvbloxEsdfSlice -> NvbloxMeshSliceCmd (nvblox::NvbloxNode) }
function NvbloxReconstructionClient_UpdateNvbloxEsdfSlice(cap, seq: QWord; var fields: NvbloxMeshSliceCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nvblox_reconstruction_client_update_nvblox_esdf_slice';
{ Subsystem NitrosPerfTelemetryClient.DecodeTensorAndSlamMetrics -> NitrosPerfTelemetry (isaac_ros_tensor_list_interfaces::msg::TensorShape) }
function NitrosPerfTelemetryClient_DecodeTensorAndSlamMetrics(cap, seq: QWord; var fields: NitrosPerfTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
