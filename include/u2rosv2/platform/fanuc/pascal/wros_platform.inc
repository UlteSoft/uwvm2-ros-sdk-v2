{ WROS Pascal platform bridge for fanuc (uwvm_ros_v2.platform_extension.fanuc.v1) }
{ Default version: 132352, profile: 1130163310 }
{ WireTypes=151, Profiles=28, Records=151, Constants=102, Routes=1274 (feedback=449, command=825), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    RmiOpCode: LongInt;
    StreamModeBit: LongInt;
    MotionGroupIdx: LongInt;
    SpeedOverridePct: LongInt;
    SeqSyncId: LongInt;
  end;
  FanucStreamJointCmd = record
    CoordSelectCode: LongInt;
    AxisIndex: LongInt;
    JointCmdMdeg: LongInt;
    IoTypeCode: LongInt;
    LastPacketFlag: LongInt;
  end;
  FanucToolIoRegCmd = record
    RegKindCode: LongInt;
    PortIndex: LongInt;
    RegIntVal: LongInt;
    DoBitVal: LongInt;
    GroupMask: LongInt;
  end;
  FanucStreamStatusTelemetry = record
    StreamStatusCode: LongInt;
    ServoReadyBit: LongInt;
    MeasForceMn: LongInt;
    MeasJointMdeg: LongInt;
    FaultCode: LongInt;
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
{ Subsystem FanucRmiControllerClient.InitializeRmiAndStartStream -> FanucRmiModeCmd (FANUC::RMI::FRC_Initialize / StartStreamMotion) }
function FanucRmiControllerClient_InitializeRmiAndStartStream(cap, seq: QWord; var fields: FanucRmiModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fanuc_rmi_controller_client_initialize_rmi_and_start_stream';
{ Subsystem FanucStreamMotionClient.SendStreamJointCommand -> FanucStreamJointCmd (FANUC::StreamMotion::CommandPacket) }
function FanucStreamMotionClient_SendStreamJointCommand(cap, seq: QWord; var fields: FanucStreamJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fanuc_stream_motion_client_send_stream_joint_command';
{ Subsystem FanucToolIoRegisterClient.WriteRegisterOrDout -> FanucToolIoRegCmd (FANUC::RMI::FRC_WriteNumericRegister / WriteDOUT) }
function FanucToolIoRegisterClient_WriteRegisterOrDout(cap, seq: QWord; var fields: FanucToolIoRegCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fanuc_tool_io_register_client_write_register_or_dout';
{ Subsystem FanucStreamStatusClient.ReadForceAndStreamStatus -> FanucStreamStatusTelemetry (fanuc_msgs::msg::ForceSensor / StreamState) }
function FanucStreamStatusClient_ReadForceAndStreamStatus(cap, seq: QWord; var fields: FanucStreamStatusTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fanuc_stream_status_client_read_force_and_stream_status';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
