{ WROS Pascal platform bridge for kinova (uwvm_ros_v2.platform_extension.kinova.v1) }
{ Default version: 518, profile: 1530776326 }
{ WireTypes=55, Profiles=55, Records=55, Constants=22, Routes=11489 (feedback=1921, command=9568), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    ServoingModeCode: Integer;
    CtrlModeCode: Integer;
    ClearFaultsBit: Integer;
    BrakeEngageBit: Integer;
    SessionId: Integer;
  end;
  KortexCyclicActuatorCmd = record
    ActuatorIdx: Integer;
    CmdFlags: Integer;
    PositionMdeg: Integer;
    VelocityMdegS: Integer;
    TorqueMnm: Integer;
  end;
  KortexGripperFingerCmd = record
    GripperModeCode: Integer;
    FingerId: Integer;
    PositionPermille: Integer;
    SpeedPermille: Integer;
    ForcePermille: Integer;
  end;
  KortexCyclicTelemetry = record
    ArmStateCode: Integer;
    BusVoltageMv: Integer;
    ActuatorPosMdeg: Integer;
    MotorCurrentMa: Integer;
    FaultBankA: Integer;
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
{ Subsystem KortexBaseConfigClient.ConfigureServoingAndFaults -> KortexServoingModeCmd (Kinova::Api::Base::BaseClient / ActuatorConfigClient) }
{ Subsystem KortexBaseCyclicClient.RefreshCyclicActuatorCmd -> KortexCyclicActuatorCmd (Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh) }
{ Subsystem KortexGripperClient.SendGripperCommand -> KortexGripperFingerCmd (Kinova::Api::Base::SendGripperCommand) }
{ Subsystem KortexFeedbackTelemetryClient.DecodeActuatorCyclicFeedback -> KortexCyclicTelemetry (kortex_driver::ActuatorCyclic_Feedback) }
