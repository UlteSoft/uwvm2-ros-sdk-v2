{ WROS Pascal platform bridge for nvidia (uwvm_ros_v2.platform_extension.nvidia.v1) }
{ Default version: 196864, profile: 4155559655 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: NVIDIA Nova Isaac Platform SDK (Carter / Nova Orin) (4 DOF @ 100 Hz) }
{ Official native_method[0]: NovaNode::OnConfigure; MuJoCo: nv_ant.xml }
const
  WrosDomainDof = 4;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 15;
  WrosMujocoNv = 14;
  WrosMujocoNu = 8;
  WrosMujocoDirectSteps = 128;
  NovaStateUnconfigured = 1;
  NovaStateActive = 3;
  NovaNavTeleop = 1;
  NovaNavAutonomous = 2;
  NovaHawkSyncOn = 1;
  NovaLidarXt32 = 2;
  NovaCorrelateOk = 0;
  NovaFaultNone = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  NovaLifecycleModeCmd = record
    LifecycleReqCode: Integer;
    NavModeCode: Integer;
    RmpDriveEnable: Integer;
    SensorRigMask: Integer;
    WatchdogMs: Integer;
  end;
  NovaChassisNavCmd = record
    CmdPriorityCode: Integer;
    VxMmS: Integer;
    VyMmS: Integer;
    WzMradS: Integer;
    WheelLimitRpm: Integer;
  end;
  NovaSensorSyncCmd = record
    SyncEnableBit: Integer;
    HawkFpsHz: Integer;
    LidarHz: Integer;
    PtpOffsetUs: Integer;
    ExposureUs: Integer;
  end;
  NovaHealthTelemetry = record
    PlatformStateCode: Integer;
    LeftTicksDelta: Integer;
    RightTicksDelta: Integer;
    CorrelateErrUs: Integer;
    OrinTempMc: Integer;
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
{ Subsystem NovaSystemLifecycleClient.ActivateNovaManager -> NovaLifecycleModeCmd (nova_preflight_checker / isaac_ros_nova) }
{ Subsystem NovaOdometryNavClient.SendCarterTwistCommand -> NovaChassisNavCmd (isaac_ros_segway_rmp / nav2_controller) }
{ Subsystem NovaHawkSensorSyncClient.ConfigureHawkPtpSync -> NovaSensorSyncCmd (isaac_ros_nova::CorrelatedTimestampDriver) }
{ Subsystem NovaHealthTelemetryClient.DecodeEncoderTicks -> NovaHealthTelemetry (isaac_ros_nova_interfaces::msg::EncoderTicks) }
