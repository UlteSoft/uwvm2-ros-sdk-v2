{ WROS Pascal platform bridge for franka (uwvm_ros_v2.platform_extension.franka.v1) }
{ Default version: 198145, profile: 2696821091 }
{ WireTypes=172, Profiles=121, Records=200, Constants=89, Routes=13431 (feedback=2039, command=11392), RtOps=14; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    RobotModeReq: LongInt;
    ControllerMode: LongInt;
    ErrorRecoveryFlag: LongInt;
    RtEnforceFlag: LongInt;
    CollisionTorqueMnm: LongInt;
  end;
  FrankaJointMotionCmd = record
    MotionTypeCode: LongInt;
    JointIndex: LongInt;
    PosQMrad: LongInt;
    VelDqMradS: LongInt;
    TorqueTauMnm: LongInt;
  end;
  FrankaGripperGraspCmd = record
    GripperOpCode: LongInt;
    TargetWidthUm: LongInt;
    SpeedUmS: LongInt;
    GraspForceMn: LongInt;
    EpsOuterUm: LongInt;
  end;
  FrankaModelTelemetry = record
    RobotModeState: LongInt;
    ControlRatePct: LongInt;
    MeasQMrad: LongInt;
    ExtTauMnm: LongInt;
    ContactFlagMask: LongInt;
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
{ Subsystem FrankaModeRecoveryClient.RecoverAndSetCollision -> FrankaModeCmd (franka::Robot::automaticErrorRecovery / setCollisionBehavior) }
function FrankaModeRecoveryClient_RecoverAndSetCollision(cap, seq: QWord; var fields: FrankaModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_franka_mode_recovery_client_recover_and_set_collision';
{ Subsystem FrankaArmMotionClient.SendRtJointCommand -> FrankaJointMotionCmd (franka::Robot::control / franka::rate_limit) }
function FrankaArmMotionClient_SendRtJointCommand(cap, seq: QWord; var fields: FrankaJointMotionCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_franka_arm_motion_client_send_rt_joint_command';
{ Subsystem FrankaGripperClient.ExecuteGraspAction -> FrankaGripperGraspCmd (franka::Gripper::grasp / homing) }
function FrankaGripperClient_ExecuteGraspAction(cap, seq: QWord; var fields: FrankaGripperGraspCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_franka_gripper_client_execute_grasp_action';
{ Subsystem FrankaModelTelemetryClient.DecodeRobotStateAndElbow -> FrankaModelTelemetry (franka::Model / franka::RobotState) }
function FrankaModelTelemetryClient_DecodeRobotStateAndElbow(cap, seq: QWord; var fields: FrankaModelTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_franka_model_telemetry_client_decode_robot_state_and_elbow';
function wros_plat_rt_compute_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_rt_validate_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
