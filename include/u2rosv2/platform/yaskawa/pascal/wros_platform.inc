{ WROS Pascal platform bridge for yaskawa (uwvm_ros_v2.platform_extension.yaskawa.v1) }
{ Default version: 512, profile: 2733954916 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    TrajModeOp: LongInt;
    ServoEnableBit: LongInt;
    MotionGroupIdx: LongInt;
    ClearAlarmBit: LongInt;
    WatchdogMs: LongInt;
  end;
  MotoRos2JointTrajPtCmd = record
    GroupIdx: LongInt;
    JointIdx: LongInt;
    PosMrad: LongInt;
    VelMradS: LongInt;
    TimeFromStartMs: LongInt;
  end;
  MotoRos2SingleIoCmd = record
    IoWriteBit: LongInt;
    IoAddress: LongInt;
    IoByteVal: LongInt;
    GroupIoWidth: LongInt;
    RegisterVal: LongInt;
  end;
  MotoRos2ControllerTelemetry = record
    MotionReadyBit: LongInt;
    ErrorCode: LongInt;
    ServosOnBit: LongInt;
    MeasQMrad: LongInt;
    TeachPendantMode: LongInt;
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
{ Subsystem MotoRos2ServoModeClient.StartTrajectoryMode -> MotoRos2TrajModeCmd (motoros2_interfaces::srv::StartTrajMode / StopTrajMode) }
function MotoRos2ServoModeClient_StartTrajectoryMode(cap, seq: QWord; var fields: MotoRos2TrajModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_moto_ros2_servo_mode_client_start_trajectory_mode';
{ Subsystem MotoRos2TrajQueueClient.SendJointTrajectoryPoint -> MotoRos2JointTrajPtCmd (control_msgs::action::FollowJointTrajectory) }
function MotoRos2TrajQueueClient_SendJointTrajectoryPoint(cap, seq: QWord; var fields: MotoRos2JointTrajPtCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_moto_ros2_traj_queue_client_send_joint_trajectory_point';
{ Subsystem MotoRos2IoRegisterClient.WriteSingleIoAddress -> MotoRos2SingleIoCmd (motoros2_interfaces::srv::WriteSingleIO / WriteMRegister) }
function MotoRos2IoRegisterClient_WriteSingleIoAddress(cap, seq: QWord; var fields: MotoRos2SingleIoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_moto_ros2_io_register_client_write_single_io_address';
{ Subsystem MotoRos2StatusTelemetryClient.DecodeErrorInfoAndStatus -> MotoRos2ControllerTelemetry (motoros2_interfaces::msg::ErrorInfo / MotionReady) }
function MotoRos2StatusTelemetryClient_DecodeErrorInfoAndStatus(cap, seq: QWord; var fields: MotoRos2ControllerTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_moto_ros2_status_telemetry_client_decode_error_info_and_status';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
