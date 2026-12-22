{ WROS Pascal platform bridge for booster (uwvm_ros_v2.platform_extension.booster.v1) }
{ Default version: 0, profile: 1381128135 }
{ WireTypes=44, Profiles=3, Records=44, Constants=22, Routes=256 (feedback=77, command=179), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Booster Robotics B1/T1 Humanoid SDK (23 DOF @ 500 Hz) }
{ Official native_method[0]: B1LocoClient::Init; MuJoCo: scene.xml }
const
  WrosDomainDof = 23;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 30;
  WrosMujocoNv = 29;
  WrosMujocoNu = 23;
  WrosMujocoDirectSteps = 128;
  BoosterModeDamping = 0;
  BoosterModePrepare = 1;
  BoosterModeWalking = 2;
  BoosterModeCustom = 3;
  BoosterHandLeft = 0;
  BoosterHandRight = 1;
  BoosterLedReady = 2;
  BoosterSubtitleEn = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  BoosterLocoModeCmd = record
    LocoModeCode: LongInt;
    PrepareHeightMm: LongInt;
    GaitEnableBit: LongInt;
    RecoverTriggerBit: LongInt;
    ApiTokenId: LongInt;
  end;
  BoosterLowMotorCmd = record
    MotorSlotIdx: LongInt;
    PosQMrad: LongInt;
    VelDqMradS: LongInt;
    KpGainMilli: LongInt;
    KdGainMilli: LongInt;
  end;
  BoosterHeadHandAuxCmd = record
    HandSideCode: LongInt;
    HeadPitchMrad: LongInt;
    HeadYawMrad: LongInt;
    HandClosePermille: LongInt;
    LedPatternCode: LongInt;
  end;
  BoosterDiagTelemetry = record
    LocoModeCode: LongInt;
    ImuPitchMrad: LongInt;
    BodyVxMmS: LongInt;
    BattSocPct: LongInt;
    TempMaxMc: LongInt;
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
{ Subsystem BoosterLocoModeClient.ChangeLocomotionMode -> BoosterLocoModeCmd (booster::robot::b1::B1LocoClient::ChangeMode) }
function BoosterLocoModeClient_ChangeLocomotionMode(cap, seq: QWord; var fields: BoosterLocoModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_booster_loco_mode_client_change_locomotion_mode';
{ Subsystem BoosterLowMotorClient.PublishLowLevelMotorCmd -> BoosterLowMotorCmd (booster_interface::msg::LowCmd) }
function BoosterLowMotorClient_PublishLowLevelMotorCmd(cap, seq: QWord; var fields: BoosterLowMotorCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_booster_low_motor_client_publish_low_level_motor_cmd';
{ Subsystem BoosterHeadHandAuxClient.RotateHeadAndControlHand -> BoosterHeadHandAuxCmd (booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand) }
function BoosterHeadHandAuxClient_RotateHeadAndControlHand(cap, seq: QWord; var fields: BoosterHeadHandAuxCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand';
{ Subsystem BoosterDiagTelemetryClient.DecodeImuAndMotorDiag -> BoosterDiagTelemetry (booster_interface::msg::ImuState / LowState) }
function BoosterDiagTelemetryClient_DecodeImuAndMotorDiag(cap, seq: QWord; var fields: BoosterDiagTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
