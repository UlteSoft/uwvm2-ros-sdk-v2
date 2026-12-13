{ WROS Pascal platform bridge for agibot (uwvm_ros_v2.platform_extension.agibot.v1) }
{ Default version: 65536, profile: 0 }
{ WireTypes=133, Profiles=5, Records=133, Constants=176, Routes=358 (feedback=200, command=158), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: AgiBot AimDK Humanoid & Dual-Arm SDK (32 DOF @ 500 Hz) }
{ Official native_method[0]: AimdkClient::GetMcAction; MuJoCo: scene.xml }
const
  WrosDomainDof = 32;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 38;
  WrosMujocoNv = 37;
  WrosMujocoNu = 31;
  WrosMujocoDirectSteps = 128;
  AimdkActionIdle = 0;
  AimdkActionJointControl = 1;
  AimdkActionWholeBody = 2;
  AimdkHandOmni = 1;
  AimdkAudioDuplex = 2;
  AimdkPowerActive = 1;
  AimdkSafetyOk = 0;
  AimdkSafetyEstop = 3;
type
  WrosMujocoBuf = array [0..511] of Char;
  AimdkLifecycleCmd = record
    ActionModeCode: Integer;
    PowerDomainIdx: Integer;
    EnableMotionBit: Integer;
    HeadFollowBit: Integer;
    WatchdogMs: Integer;
  end;
  AimdkWholeBodyJointCmd = record
    LimbGroupIdx: Integer;
    JointSlotIdx: Integer;
    PosTargetMrad: Integer;
    VelLimitMradS: Integer;
    EffortLimitMnm: Integer;
  end;
  AimdkDexHandCmd = record
    HandSideCode: Integer;
    FingerMask: Integer;
    ClosurePermille: Integer;
    SpeedPermille: Integer;
    TactileCapMn: Integer;
  end;
  AimdkSystemTelemetry = record
    SystemStateCode: Integer;
    ActiveDofCnt: Integer;
    PackVoltageMv: Integer;
    JointPosMrad: Integer;
    SafetyFaultMask: Integer;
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
{ Subsystem AimdkLifecycleClient.TransitionMcAction -> AimdkLifecycleCmd (aimdk_msgs::srv::SetMcAction) }
{ Subsystem AimdkWholeBodyMotionClient.PublishWholeBodyJoints -> AimdkWholeBodyJointCmd (aimdk_msgs::msg::JointCommand) }
{ Subsystem AimdkDexHandEffectorClient.SetDexHandGrasp -> AimdkDexHandCmd (aimdk_msgs::msg::HandCommand) }
{ Subsystem AimdkSystemTelemetryClient.DecodeSystemTelemetry -> AimdkSystemTelemetry (aimdk_msgs::msg::JointState) }
