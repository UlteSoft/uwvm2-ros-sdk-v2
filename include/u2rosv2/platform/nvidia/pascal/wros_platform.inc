{ WROS Pascal platform bridge for nvidia (uwvm_ros_v2.platform_extension.nvidia.v1) }
{ Default version: 196864, profile: 4155559655 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    LifecycleReqCode: LongInt;
    NavModeCode: LongInt;
    RmpDriveEnable: LongInt;
    SensorRigMask: LongInt;
    WatchdogMs: LongInt;
  end;
  NovaChassisNavCmd = record
    CmdPriorityCode: LongInt;
    VxMmS: LongInt;
    VyMmS: LongInt;
    WzMradS: LongInt;
    WheelLimitRpm: LongInt;
  end;
  NovaSensorSyncCmd = record
    SyncEnableBit: LongInt;
    HawkFpsHz: LongInt;
    LidarHz: LongInt;
    PtpOffsetUs: LongInt;
    ExposureUs: LongInt;
  end;
  NovaHealthTelemetry = record
    PlatformStateCode: LongInt;
    LeftTicksDelta: LongInt;
    RightTicksDelta: LongInt;
    CorrelateErrUs: LongInt;
    OrinTempMc: LongInt;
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
{ Subsystem NovaSystemLifecycleClient.ActivateNovaManager -> NovaLifecycleModeCmd (nova_preflight_checker / isaac_ros_nova) }
function NovaSystemLifecycleClient_ActivateNovaManager(cap, seq: QWord; var fields: NovaLifecycleModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nova_system_lifecycle_client_activate_nova_manager';
{ Subsystem NovaOdometryNavClient.SendCarterTwistCommand -> NovaChassisNavCmd (isaac_ros_segway_rmp / nav2_controller) }
function NovaOdometryNavClient_SendCarterTwistCommand(cap, seq: QWord; var fields: NovaChassisNavCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nova_odometry_nav_client_send_carter_twist_command';
{ Subsystem NovaHawkSensorSyncClient.ConfigureHawkPtpSync -> NovaSensorSyncCmd (isaac_ros_nova::CorrelatedTimestampDriver) }
function NovaHawkSensorSyncClient_ConfigureHawkPtpSync(cap, seq: QWord; var fields: NovaSensorSyncCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync';
{ Subsystem NovaHealthTelemetryClient.DecodeEncoderTicks -> NovaHealthTelemetry (isaac_ros_nova_interfaces::msg::EncoderTicks) }
function NovaHealthTelemetryClient_DecodeEncoderTicks(cap, seq: QWord; var fields: NovaHealthTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_nova_health_telemetry_client_decode_encoder_ticks';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
