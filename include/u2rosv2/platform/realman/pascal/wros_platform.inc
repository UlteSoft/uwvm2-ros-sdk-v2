{ WROS Pascal platform bridge for realman (uwvm_ros_v2.platform_extension.realman.v1) }
{ Default version: 131584, profile: 1788676199 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: RealMan RM65 / RM75 Gen3 Robotics SDK (rm_ros2) (7 DOF @ 500 Hz) }
{ Official native_method[0]: RM_Arm::rm_create_robot_arm; MuJoCo: urdf/rm_65.urdf }
const
  WrosDomainDof = 7;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  RealmanArmDisabled = 0;
  RealmanArmEnabled = 1;
  RealmanMoveJoint = 1;
  RealmanMoveCanfd = 2;
  RealmanGripperRelease = 0;
  RealmanGripperPick = 1;
  RealmanCollisionStage2 = 2;
  RealmanErrNone = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  RealmanArmEnableCmd = record
    ArmEnableBit: LongInt;
    ClearErrBit: LongInt;
    CollisionStage: LongInt;
    WorkFrameIdx: LongInt;
    ToolFrameIdx: LongInt;
  end;
  RealmanMoveJServoCmd = record
    CmdKindCode: LongInt;
    JointIdx: LongInt;
    AngleMdeg: LongInt;
    SpeedPct: LongInt;
    FollowFlagBit: LongInt;
  end;
  RealmanForceGripperCmd = record
    EffectorOpCode: LongInt;
    GripperSpeedU16: LongInt;
    GripperForceU16: LongInt;
    ForceZeroBit: LongInt;
    HandPostureIdx: LongInt;
  end;
  RealmanArmTelemetry = record
    ArmErrCode: LongInt;
    JointErrMask: LongInt;
    MeasAngleMdeg: LongInt;
    JointCurrentMa: LongInt;
    ForceFzMn: LongInt;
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
{ Subsystem RealmanArmStateClient.SetArmPowerAndCollision -> RealmanArmEnableCmd (rm_ros_interfaces::msg::Setrealtimepush / ClearErr) }
function RealmanArmStateClient_SetArmPowerAndCollision(cap, seq: QWord; var fields: RealmanArmEnableCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_realman_arm_state_client_set_arm_power_and_collision';
{ Subsystem RealmanCanfdMoveClient.SendMovejCanfd -> RealmanMoveJServoCmd (rm_ros_interfaces::msg::Movej / Jointpos) }
function RealmanCanfdMoveClient_SendMovejCanfd(cap, seq: QWord; var fields: RealmanMoveJServoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_realman_canfd_move_client_send_movej_canfd';
{ Subsystem RealmanForceGripperClient.PickGripperAndZeroForce -> RealmanForceGripperCmd (rm_ros_interfaces::msg::Gripperpick / Handposture) }
function RealmanForceGripperClient_PickGripperAndZeroForce(cap, seq: QWord; var fields: RealmanForceGripperCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_realman_force_gripper_client_pick_gripper_and_zero_force';
{ Subsystem RealmanRealtimeTelemetryClient.DecodeJointErrorAndState -> RealmanArmTelemetry (rm_ros_interfaces::msg::Jointerrorcode / Armstate) }
function RealmanRealtimeTelemetryClient_DecodeJointErrorAndState(cap, seq: QWord; var fields: RealmanArmTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_realman_realtime_telemetry_client_decode_joint_error_and_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
