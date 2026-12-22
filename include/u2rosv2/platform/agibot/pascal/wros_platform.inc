{ WROS Pascal platform bridge for agibot (uwvm_ros_v2.platform_extension.agibot.v1) }
{ Default version: 65536, profile: 0 }
{ WireTypes=133, Profiles=5, Records=133, Constants=176, Routes=358 (feedback=200, command=158), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    ActionModeCode: LongInt;
    PowerDomainIdx: LongInt;
    EnableMotionBit: LongInt;
    HeadFollowBit: LongInt;
    WatchdogMs: LongInt;
  end;
  AimdkWholeBodyJointCmd = record
    LimbGroupIdx: LongInt;
    JointSlotIdx: LongInt;
    PosTargetMrad: LongInt;
    VelLimitMradS: LongInt;
    EffortLimitMnm: LongInt;
  end;
  AimdkDexHandCmd = record
    HandSideCode: LongInt;
    FingerMask: LongInt;
    ClosurePermille: LongInt;
    SpeedPermille: LongInt;
    TactileCapMn: LongInt;
  end;
  AimdkSystemTelemetry = record
    SystemStateCode: LongInt;
    ActiveDofCnt: LongInt;
    PackVoltageMv: LongInt;
    JointPosMrad: LongInt;
    SafetyFaultMask: LongInt;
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
{ Subsystem AimdkLifecycleClient.TransitionMcAction -> AimdkLifecycleCmd (aimdk_msgs::srv::SetMcAction) }
function AimdkLifecycleClient_TransitionMcAction(cap, seq: QWord; var fields: AimdkLifecycleCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_aimdk_lifecycle_client_transition_mc_action';
{ Subsystem AimdkWholeBodyMotionClient.PublishWholeBodyJoints -> AimdkWholeBodyJointCmd (aimdk_msgs::msg::JointCommand) }
function AimdkWholeBodyMotionClient_PublishWholeBodyJoints(cap, seq: QWord; var fields: AimdkWholeBodyJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_aimdk_whole_body_motion_client_publish_whole_body_joints';
{ Subsystem AimdkDexHandEffectorClient.SetDexHandGrasp -> AimdkDexHandCmd (aimdk_msgs::msg::HandCommand) }
function AimdkDexHandEffectorClient_SetDexHandGrasp(cap, seq: QWord; var fields: AimdkDexHandCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_aimdk_dex_hand_effector_client_set_dex_hand_grasp';
{ Subsystem AimdkSystemTelemetryClient.DecodeSystemTelemetry -> AimdkSystemTelemetry (aimdk_msgs::msg::JointState) }
function AimdkSystemTelemetryClient_DecodeSystemTelemetry(cap, seq: QWord; var fields: AimdkSystemTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_aimdk_system_telemetry_client_decode_system_telemetry';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
