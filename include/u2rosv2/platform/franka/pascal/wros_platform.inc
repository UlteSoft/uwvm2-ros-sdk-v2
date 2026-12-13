{ WROS Pascal platform bridge for franka (uwvm_ros_v2.platform_extension.franka.v1) }
{ Default version: 198145, profile: 2696821091 }
{ WireTypes=172, Profiles=121, Records=200, Constants=89, Routes=13431 (feedback=2039, command=11392), RtOps=14; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Franka Robotics libfranka + franka_ros2 (7 DOF @ 1000 Hz) }
{ Official native_method[0]: franka::Torques::Torques; MuJoCo: scene.xml }
const
  WrosDomainDof = 7;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 9;
  WrosMujocoNv = 9;
  WrosMujocoNu = 8;
  WrosMujocoDirectSteps = 128;
  FrankaModeOther = 0;
  FrankaModeIdle = 1;
  FrankaModeMove = 2;
  FrankaModeGuiding = 3;
  FrankaModeReflex = 4;
  FrankaModeRecovery = 6;
  FrankaCtrlJointImpedance = 0;
  FrankaCtrlCartesianImpedance = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  FrankaModeCmd = record
    RobotModeReq: Integer;
    ControllerMode: Integer;
    ErrorRecoveryFlag: Integer;
    RtEnforceFlag: Integer;
    CollisionTorqueMnm: Integer;
  end;
  FrankaJointMotionCmd = record
    MotionTypeCode: Integer;
    JointIndex: Integer;
    PosQMrad: Integer;
    VelDqMradS: Integer;
    TorqueTauMnm: Integer;
  end;
  FrankaGripperGraspCmd = record
    GripperOpCode: Integer;
    TargetWidthUm: Integer;
    SpeedUmS: Integer;
    GraspForceMn: Integer;
    EpsOuterUm: Integer;
  end;
  FrankaModelTelemetry = record
    RobotModeState: Integer;
    ControlRatePct: Integer;
    MeasQMrad: Integer;
    ExtTauMnm: Integer;
    ContactFlagMask: Integer;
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
{ Subsystem FrankaModeRecoveryClient.RecoverAndSetCollision -> FrankaModeCmd (franka::Robot::automaticErrorRecovery / setCollisionBehavior) }
{ Subsystem FrankaArmMotionClient.SendRtJointCommand -> FrankaJointMotionCmd (franka::Robot::control / franka::rate_limit) }
{ Subsystem FrankaGripperClient.ExecuteGraspAction -> FrankaGripperGraspCmd (franka::Gripper::grasp / homing) }
{ Subsystem FrankaModelTelemetryClient.DecodeRobotStateAndElbow -> FrankaModelTelemetry (franka::Model / franka::RobotState) }
