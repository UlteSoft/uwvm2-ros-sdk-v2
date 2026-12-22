{ WROS Pascal platform bridge for kuka (uwvm_ros_v2.platform_extension.kuka.v1) }
{ Default version: 131072, profile: 1645821729 }
{ WireTypes=67, Profiles=104, Records=67, Constants=76, Routes=3575 (feedback=1850, command=1725), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: KUKA LBR iiwa FRI + RSI + KSS Driver SDK (7 DOF @ 1000 Hz) }
{ Official native_method[0]: kuka.fri.CartesianVector; MuJoCo: scene.xml }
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
  KukaFriSessionIdle = 1;
  KukaFriMonitoringReady = 2;
  KukaFriCommandingWait = 3;
  KukaFriCommandingActive = 4;
  KukaCtrlPosition = 10;
  KukaCtrlJointImpedance = 20;
  KukaSafetyNormal = 0;
  KukaDrivesEnable = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  KukaFriSessionModeCmd = record
    SessionStateReq: LongInt;
    CtrlModeCode: LongInt;
    DrivesEnableBit: LongInt;
    SafetyAckBit: LongInt;
    SampleRateMs: LongInt;
  end;
  KukaFriJointTorqueCmd = record
    AxisIndex: LongInt;
    PosQMrad: LongInt;
    StiffnessNmRad: LongInt;
    DampingPermille: LongInt;
    TorqueOverlayMnm: LongInt;
  end;
  KukaRsiCartesianCmd = record
    RsiFrameId: LongInt;
    DxUm: LongInt;
    DyUm: LongInt;
    DzUm: LongInt;
    KrcDoutMask: LongInt;
  end;
  KukaFriMonitorTelemetry = record
    SessionStateCode: LongInt;
    TrackingPerfPct: LongInt;
    MeasQMrad: LongInt;
    ExtTauMnm: LongInt;
    KssDrivesOnBit: LongInt;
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
{ Subsystem KukaFriSessionClient.ConfigureFriSessionMode -> KukaFriSessionModeCmd (KUKA::FRI::ClientApplication / kuka_drivers::KssController) }
function KukaFriSessionClient_ConfigureFriSessionMode(cap, seq: QWord; var fields: KukaFriSessionModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuka_fri_session_client_configure_fri_session_mode';
{ Subsystem KukaFriJointOverlayClient.SendFriJointImpedanceCmd -> KukaFriJointTorqueCmd (KUKA::FRI::LBRCommand::setJointPosition / setTorque) }
function KukaFriJointOverlayClient_SendFriJointImpedanceCmd(cap, seq: QWord; var fields: KukaFriJointTorqueCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd';
{ Subsystem KukaRsiCartesianIoClient.SendRsiCartesianCorr -> KukaRsiCartesianCmd (kuka_drivers::RsiDriver / KRL IO) }
function KukaRsiCartesianIoClient_SendRsiCartesianCorr(cap, seq: QWord; var fields: KukaRsiCartesianCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr';
{ Subsystem KukaFriMonitorClient.ReadKssAndFriTelemetry -> KukaFriMonitorTelemetry (kuka_driver_interfaces::msg::KssStatus / LBRState) }
function KukaFriMonitorClient_ReadKssAndFriTelemetry(cap, seq: QWord; var fields: KukaFriMonitorTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
