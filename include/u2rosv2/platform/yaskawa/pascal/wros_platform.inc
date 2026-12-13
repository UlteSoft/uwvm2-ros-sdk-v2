{ WROS Pascal platform bridge for yaskawa (uwvm_ros_v2.platform_extension.yaskawa.v1) }
{ Default version: 512, profile: 2733954916 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Yaskawa Motoman MotoROS2 SDK (motoros2_interfaces) (6 DOF @ 250 Hz) }
{ Official native_method[0]: MotoRos2::Init; MuJoCo: urdf/sia10d.urdf }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 250;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 7;
  WrosMujocoNv = 7;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  Motoros2ReadyCode = 0;
  Motoros2ServosOn = 1;
  Motoros2TrajActive = 1;
  Motoros2TrajAbort = 2;
  Motoros2ErrNotReady = 1027;
  Motoros2IoInput = 0;
  Motoros2IoOutput = 1;
  Motoros2GroupR1 = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  MotoRos2TrajModeCmd = record
    TrajModeOp: Integer;
    ServoEnableBit: Integer;
    MotionGroupIdx: Integer;
    ClearAlarmBit: Integer;
    WatchdogMs: Integer;
  end;
  MotoRos2JointTrajPtCmd = record
    GroupIdx: Integer;
    JointIdx: Integer;
    PosMrad: Integer;
    VelMradS: Integer;
    TimeFromStartMs: Integer;
  end;
  MotoRos2SingleIoCmd = record
    IoWriteBit: Integer;
    IoAddress: Integer;
    IoByteVal: Integer;
    GroupIoWidth: Integer;
    RegisterVal: Integer;
  end;
  MotoRos2ControllerTelemetry = record
    MotionReadyBit: Integer;
    ErrorCode: Integer;
    ServosOnBit: Integer;
    MeasQMrad: Integer;
    TeachPendantMode: Integer;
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
{ Subsystem MotoRos2ServoModeClient.StartTrajectoryMode -> MotoRos2TrajModeCmd (motoros2_interfaces::srv::StartTrajMode / StopTrajMode) }
{ Subsystem MotoRos2TrajQueueClient.SendJointTrajectoryPoint -> MotoRos2JointTrajPtCmd (control_msgs::action::FollowJointTrajectory) }
{ Subsystem MotoRos2IoRegisterClient.WriteSingleIoAddress -> MotoRos2SingleIoCmd (motoros2_interfaces::srv::WriteSingleIO / WriteMRegister) }
{ Subsystem MotoRos2StatusTelemetryClient.DecodeErrorInfoAndStatus -> MotoRos2ControllerTelemetry (motoros2_interfaces::msg::ErrorInfo / MotionReady) }
