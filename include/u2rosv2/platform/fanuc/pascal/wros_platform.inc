{ WROS Pascal platform bridge for fanuc (uwvm_ros_v2.platform_extension.fanuc.v1) }
{ Default version: 132352, profile: 1130163310 }
{ WireTypes=151, Profiles=28, Records=151, Constants=102, Routes=1274 (feedback=449, command=825), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: FANUC Stream Motion (8ms) + RMI SDK (6 DOF @ 125 Hz) }
{ Official native_method[0]: fanuc_stream/msg/CommandPacket; MuJoCo: scene.xml }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 125;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  FanucRmiConnect = 1;
  FanucRmiInit = 2;
  FanucStreamStart = 1;
  FanucStreamStop = 2;
  FanucMotionJoint = 0;
  FanucMotionCartesian = 1;
  FanucDoOn = 1;
  FanucSafetyNormal = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  FanucRmiModeCmd = record
    RmiOpCode: Integer;
    StreamModeBit: Integer;
    MotionGroupIdx: Integer;
    SpeedOverridePct: Integer;
    SeqSyncId: Integer;
  end;
  FanucStreamJointCmd = record
    CoordSelectCode: Integer;
    AxisIndex: Integer;
    JointCmdMdeg: Integer;
    IoTypeCode: Integer;
    LastPacketFlag: Integer;
  end;
  FanucToolIoRegCmd = record
    RegKindCode: Integer;
    PortIndex: Integer;
    RegIntVal: Integer;
    DoBitVal: Integer;
    GroupMask: Integer;
  end;
  FanucStreamStatusTelemetry = record
    StreamStatusCode: Integer;
    ServoReadyBit: Integer;
    MeasForceMn: Integer;
    MeasJointMdeg: Integer;
    FaultCode: Integer;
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
{ Subsystem FanucRmiControllerClient.InitializeRmiAndStartStream -> FanucRmiModeCmd (FANUC::RMI::FRC_Initialize / StartStreamMotion) }
{ Subsystem FanucStreamMotionClient.SendStreamJointCommand -> FanucStreamJointCmd (FANUC::StreamMotion::CommandPacket) }
{ Subsystem FanucToolIoRegisterClient.WriteRegisterOrDout -> FanucToolIoRegCmd (FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT) }
{ Subsystem FanucStreamStatusClient.ReadForceAndStreamStatus -> FanucStreamStatusTelemetry (fanuc_msgs::msg::ForceSensor / StreamState) }
