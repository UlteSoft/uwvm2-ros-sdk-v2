{ WROS Pascal platform bridge for ubtech (uwvm_ros_v2.platform_extension.ubtech.v1) }
{ Default version: 65536, profile: 4288009472 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    GaitModeCode: Integer;
    ServoPowerBit: Integer;
    WalkStepHzX10: Integer;
    StepLengthMm: Integer;
    WatchdogMs: Integer;
  end;
  WalkerLimbJointCmd = record
    LimbGroupCode: Integer;
    JointIndex: Integer;
    PosQMrad: Integer;
    VelDqMradS: Integer;
    StiffnessPermille: Integer;
  end;
  WalkerHandGraspCmd = record
    HandSideCode: Integer;
    CandidateScorePermille: Integer;
    GraspWidthUm: Integer;
    GraspForceMn: Integer;
    ObjectClassId: Integer;
  end;
  WalkerHumanoidTelemetry = record
    GaitModeCode: Integer;
    BattSocPct: Integer;
    JointQMrad: Integer;
    ServoTempMc: Integer;
    GraspContactBit: Integer;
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
{ Subsystem WalkerGaitLifecycleClient.SwitchWalkerGaitMode -> WalkerGaitModeCmd (walker_msgs::srv::TaskCall / GaitMode) }
{ Subsystem WalkerLimbMotionClient.PublishLimbJointTarget -> WalkerLimbJointCmd (walker_msgs::msg::JointCommand / MoveL) }
{ Subsystem WalkerHandGraspClient.ExecuteGraspCandidate -> WalkerHandGraspCmd (grab_demo_msgs::msg::GraspCandidate) }
{ Subsystem WalkerHumanoidTelemetryClient.DecodeWalkerTelemetry -> WalkerHumanoidTelemetry (grab_demo_msgs::msg::GraspCandidate / JointState) }
