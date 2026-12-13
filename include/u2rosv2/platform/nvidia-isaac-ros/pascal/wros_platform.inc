{ WROS Pascal platform bridge for nvidia-isaac-ros (uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1) }
{ Default version: 196864, profile: 3259767355 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    GraphStateReq: Integer;
    ZeroCopyGpuBit: Integer;
    PoolSlotsCnt: Integer;
    CudaDeviceIdx: Integer;
    FpsTargetHz: Integer;
  end;
  VisualSlamPoseQueryCmd = record
    TrackingOpCode: Integer;
    ImuFusionBit: Integer;
    InitXMm: Integer;
    InitYMm: Integer;
    InitYawMrad: Integer;
  end;
  NvbloxMeshSliceCmd = record
    EsdfSliceEnable: Integer;
    VoxelSizeMm: Integer;
    SliceHeightMm: Integer;
    ClearRadiusMm: Integer;
    MeshRateHz: Integer;
  end;
  NitrosPerfTelemetry = record
    VslamStateCode: Integer;
    TrackedFeatures: Integer;
    TensorHeightPx: Integer;
    TensorWidthPx: Integer;
    PipelineLatUs: Integer;
  end;
function wros_plat_dom_dof: LongWord; external;
function wros_plat_dom_control_hz: LongWord; external;
function wros_plat_verify_domain_workflow: Integer; external;
function wros_plat_has_first_native_method: Integer; external;
function wros_plat_mujoco_admit_target_mrad(angle_mrad: Integer): Integer; external;
function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, qvel_mrad_s: Integer): Integer; external;
function wros_plat_mujoco_encode_driver_submit_32(seq_lo, dl_lo, dl_hi: Integer; angle_mrad: Integer; var out_b: WrosMujocoBuf; cap: Integer): Integer; external;
function wros_plat_mujoco_decode_driver_result_32(var frame: WrosMujocoBuf; flen: Integer; var status_lo, blen_lo, seq_lo: Integer): Integer; external;
function wros_plat_verify_mujoco_protocol: Integer; external;
{ Subsystem NitrosGraphLifecycleClient.ActivateNitrosPipeline -> NitrosGraphConfigCmd (nvidia::isaac_ros::nitros::NitrosNode) }
{ Subsystem VisualSlamTrackingClient.RunVisualSlamReset -> VisualSlamPoseQueryCmd (isaac_ros_visual_slam::VisualSlamNode) }
{ Subsystem NvbloxReconstructionClient.UpdateNvbloxEsdfSlice -> NvbloxMeshSliceCmd (nvblox::NvbloxNode) }
{ Subsystem NitrosPerfTelemetryClient.DecodeTensorAndSlamMetrics -> NitrosPerfTelemetry (isaac_ros_tensor_list_interfaces::msg::TensorShape) }
