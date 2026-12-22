{ WROS Pascal platform bridge for fourier (uwvm_ros_v2.platform_extension.fourier.v1) }
{ Default version: 262401, profile: 2370013281 }
{ WireTypes=45, Profiles=107, Records=45, Constants=13, Routes=7172 (feedback=229, command=6943), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Fourier Intelligence Aurora GR-1 / GR-2 SDK (32 DOF @ 500 Hz) }
{ Official native_method[0]: AuroraClient::Init; MuJoCo: scene.xml }
const
  WrosDomainDof = 32;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 30;
  WrosMujocoNv = 29;
  WrosMujocoNu = 23;
  WrosMujocoDirectSteps = 128;
  FourierFsmPassive = 0;
  FourierFsmStandUp = 1;
  FourierFsmWalk = 2;
  FourierFsmRlControl = 10;
  FourierPdLowLevel = 1;
  FourierHandLeft = 0;
  FourierHandRight = 1;
  FourierUpperActive = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  FourierFsmStateCmd = record
    FsmStateCode: LongInt;
    UpperModeCode: LongInt;
    VxCmdMmS: LongInt;
    VyawMradS: LongInt;
    SafetyStandBit: LongInt;
  end;
  FourierWholeBodyPdCmd = record
    BodySegmentCode: LongInt;
    JointIndex: LongInt;
    QDesMrad: LongInt;
    DqDesMradS: LongInt;
    KpGainMilli: LongInt;
  end;
  FourierDexHandCmd = record
    HandSideCode: LongInt;
    FingerIdx: LongInt;
    AnglePermille: LongInt;
    ForceCapMn: LongInt;
    SpeedPermille: LongInt;
  end;
  FourierAuroraTelemetry = record
    FsmStateCode: LongInt;
    BaseVxMmS: LongInt;
    JointQMrad: LongInt;
    ImuPitchMrad: LongInt;
    BattSocPct: LongInt;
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
{ Subsystem FourierFsmLifecycleClient.SetAuroraFsmState -> FourierFsmStateCmd (fourier_aurora::AuroraClient::SetFsmState) }
function FourierFsmLifecycleClient_SetAuroraFsmState(cap, seq: QWord; var fields: FourierFsmStateCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fourier_fsm_lifecycle_client_set_aurora_fsm_state';
{ Subsystem FourierWholeBodyPdClient.SetJointPdCommand -> FourierWholeBodyPdCmd (fourier_aurora::AuroraClient::SetJointCmd) }
function FourierWholeBodyPdClient_SetJointPdCommand(cap, seq: QWord; var fields: FourierWholeBodyPdCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fourier_whole_body_pd_client_set_joint_pd_command';
{ Subsystem FourierDexHandClient.SetDexHandFingers -> FourierDexHandCmd (fourier_aurora::AuroraClient::SetDexHand) }
function FourierDexHandClient_SetDexHandFingers(cap, seq: QWord; var fields: FourierDexHandCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fourier_dex_hand_client_set_dex_hand_fingers';
{ Subsystem FourierAuroraTelemetryClient.DecodeAuroraState -> FourierAuroraTelemetry (fourier::simulator_pub_msg) }
function FourierAuroraTelemetryClient_DecodeAuroraState(cap, seq: QWord; var fields: FourierAuroraTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_fourier_aurora_telemetry_client_decode_aurora_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
