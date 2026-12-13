{ WROS Pascal platform bridge for fourier (uwvm_ros_v2.platform_extension.fourier.v1) }
{ Default version: 262401, profile: 2370013281 }
{ WireTypes=45, Profiles=107, Records=45, Constants=13, Routes=7172 (feedback=229, command=6943), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    FsmStateCode: Integer;
    UpperModeCode: Integer;
    VxCmdMmS: Integer;
    VyawMradS: Integer;
    SafetyStandBit: Integer;
  end;
  FourierWholeBodyPdCmd = record
    BodySegmentCode: Integer;
    JointIndex: Integer;
    QDesMrad: Integer;
    DqDesMradS: Integer;
    KpGainMilli: Integer;
  end;
  FourierDexHandCmd = record
    HandSideCode: Integer;
    FingerIdx: Integer;
    AnglePermille: Integer;
    ForceCapMn: Integer;
    SpeedPermille: Integer;
  end;
  FourierAuroraTelemetry = record
    FsmStateCode: Integer;
    BaseVxMmS: Integer;
    JointQMrad: Integer;
    ImuPitchMrad: Integer;
    BattSocPct: Integer;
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
{ Subsystem FourierFsmLifecycleClient.SetAuroraFsmState -> FourierFsmStateCmd (fourier_aurora::AuroraClient::SetFsmState) }
{ Subsystem FourierWholeBodyPdClient.SetJointPdCommand -> FourierWholeBodyPdCmd (fourier_aurora::AuroraClient::SetJointCmd) }
{ Subsystem FourierDexHandClient.SetDexHandFingers -> FourierDexHandCmd (fourier_aurora::AuroraClient::SetDexHand) }
{ Subsystem FourierAuroraTelemetryClient.DecodeAuroraState -> FourierAuroraTelemetry (fourier::simulator_pub_msg) }
