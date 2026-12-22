{ WROS Pascal platform bridge for kinova (uwvm_ros_v2.platform_extension.kinova.v1) }
{ Default version: 518, profile: 1530776326 }
{ WireTypes=55, Profiles=55, Records=55, Constants=22, Routes=11489 (feedback=1921, command=9568), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Kinova Kortex Gen3 / Gen3 Lite API (7 DOF @ 1000 Hz) }
{ Official native_method[0]: ethcomm.Ethernet_Communication_BroadcastSendPacket; MuJoCo: scene.xml }
const
  WrosDomainDof = 7;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 7;
  WrosMujocoNv = 7;
  WrosMujocoNu = 7;
  WrosMujocoDirectSteps = 128;
  KortexServoSingleLevel = 2;
  KortexServoLowLevel = 3;
  KortexArmReady = 3;
  KortexFaultClear = 1;
  KortexCtrlPosition = 1;
  KortexCtrlTorque = 3;
  KortexGripperPosition = 3;
  KortexToolTwist = 2;
type
  WrosMujocoBuf = array [0..511] of Char;
  KortexServoingModeCmd = record
    ServoingModeCode: LongInt;
    CtrlModeCode: LongInt;
    ClearFaultsBit: LongInt;
    BrakeEngageBit: LongInt;
    SessionId: LongInt;
  end;
  KortexCyclicActuatorCmd = record
    ActuatorIdx: LongInt;
    CmdFlags: LongInt;
    PositionMdeg: LongInt;
    VelocityMdegS: LongInt;
    TorqueMnm: LongInt;
  end;
  KortexGripperFingerCmd = record
    GripperModeCode: LongInt;
    FingerId: LongInt;
    PositionPermille: LongInt;
    SpeedPermille: LongInt;
    ForcePermille: LongInt;
  end;
  KortexCyclicTelemetry = record
    ArmStateCode: LongInt;
    BusVoltageMv: LongInt;
    ActuatorPosMdeg: LongInt;
    MotorCurrentMa: LongInt;
    FaultBankA: LongInt;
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
{ Subsystem KortexBaseConfigClient.ConfigureServoingAndFaults -> KortexServoingModeCmd (Kinova::Api::Base::BaseClient / ActuatorConfigClient) }
function KortexBaseConfigClient_ConfigureServoingAndFaults(cap, seq: QWord; var fields: KortexServoingModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kortex_base_config_client_configure_servoing_and_faults';
{ Subsystem KortexBaseCyclicClient.RefreshCyclicActuatorCmd -> KortexCyclicActuatorCmd (Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh) }
function KortexBaseCyclicClient_RefreshCyclicActuatorCmd(cap, seq: QWord; var fields: KortexCyclicActuatorCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd';
{ Subsystem KortexGripperClient.SendGripperCommand -> KortexGripperFingerCmd (Kinova::Api::Base::SendGripperCommand) }
function KortexGripperClient_SendGripperCommand(cap, seq: QWord; var fields: KortexGripperFingerCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kortex_gripper_client_send_gripper_command';
{ Subsystem KortexFeedbackTelemetryClient.DecodeActuatorCyclicFeedback -> KortexCyclicTelemetry (kortex_driver::ActuatorCyclic_Feedback) }
function KortexFeedbackTelemetryClient_DecodeActuatorCyclicFeedback(cap, seq: QWord; var fields: KortexCyclicTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
