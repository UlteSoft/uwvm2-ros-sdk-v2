{ WROS Pascal platform bridge for ubtech (uwvm_ros_v2.platform_extension.ubtech.v1) }
{ Default version: 65536, profile: 4288009472 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: UBTECH Walker Humanoid + TK_SDK (32 DOF @ 500 Hz) }
{ Official native_method[0]: WalkerSdk::Connect; MuJoCo: mjcf/tienkung.xml }
const
  WrosDomainDof = 32;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 27;
  WrosMujocoNv = 26;
  WrosMujocoNu = 20;
  WrosMujocoDirectSteps = 128;
  WalkerGaitStand = 0;
  WalkerGaitWalk = 1;
  WalkerGaitCrouch = 2;
  WalkerLimbUpper = 1;
  WalkerLimbLower = 2;
  WalkerHandLeft = 0;
  WalkerHandRight = 1;
  WalkerServoEnabled = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  WalkerGaitModeCmd = record
    GaitModeCode: LongInt;
    ServoPowerBit: LongInt;
    WalkStepHzX10: LongInt;
    StepLengthMm: LongInt;
    WatchdogMs: LongInt;
  end;
  WalkerLimbJointCmd = record
    LimbGroupCode: LongInt;
    JointIndex: LongInt;
    PosQMrad: LongInt;
    VelDqMradS: LongInt;
    StiffnessPermille: LongInt;
  end;
  WalkerHandGraspCmd = record
    HandSideCode: LongInt;
    CandidateScorePermille: LongInt;
    GraspWidthUm: LongInt;
    GraspForceMn: LongInt;
    ObjectClassId: LongInt;
  end;
  WalkerHumanoidTelemetry = record
    GaitModeCode: LongInt;
    BattSocPct: LongInt;
    JointQMrad: LongInt;
    ServoTempMc: LongInt;
    GraspContactBit: LongInt;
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
{ Subsystem WalkerGaitLifecycleClient.SwitchWalkerGaitMode -> WalkerGaitModeCmd (walker_msgs::srv::TaskCall / GaitMode) }
function WalkerGaitLifecycleClient_SwitchWalkerGaitMode(cap, seq: QWord; var fields: WalkerGaitModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_walker_gait_lifecycle_client_switch_walker_gait_mode';
{ Subsystem WalkerLimbMotionClient.PublishLimbJointTarget -> WalkerLimbJointCmd (walker_msgs::msg::JointCommand / MoveL) }
function WalkerLimbMotionClient_PublishLimbJointTarget(cap, seq: QWord; var fields: WalkerLimbJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_walker_limb_motion_client_publish_limb_joint_target';
{ Subsystem WalkerHandGraspClient.ExecuteGraspCandidate -> WalkerHandGraspCmd (grab_demo_msgs::msg::GraspCandidate) }
function WalkerHandGraspClient_ExecuteGraspCandidate(cap, seq: QWord; var fields: WalkerHandGraspCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_walker_hand_grasp_client_execute_grasp_candidate';
{ Subsystem WalkerHumanoidTelemetryClient.DecodeWalkerTelemetry -> WalkerHumanoidTelemetry (grab_demo_msgs::msg::GraspCandidate / JointState) }
function WalkerHumanoidTelemetryClient_DecodeWalkerTelemetry(cap, seq: QWord; var fields: WalkerHumanoidTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_walker_humanoid_telemetry_client_decode_walker_telemetry';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
