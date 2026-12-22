{ WROS Pascal platform bridge for ufactory (uwvm_ros_v2.platform_extension.ufactory.v1) }
{ Default version: 65536, profile: 740312003 }
{ WireTypes=1, Profiles=2, Records=20, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: UFactory xArm / Lite6 C++ & ROS 2 SDK (xarm_msgs) (7 DOF @ 250 Hz) }
{ Official native_method[0]: XArmAPI::motion_enable; MuJoCo: scene.xml }
const
  WrosDomainDof = 7;
  WrosDomainControlHz = 250;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  XarmModePosTraj = 0;
  XarmModeServoJ = 1;
  XarmModeJointTeach = 2;
  XarmModeCartVel = 5;
  XarmStateSport = 1;
  XarmStateReady = 2;
  XarmStateStop = 4;
  XarmErrNone = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  XArmAxisStateModeCmd = record
    MotionEnableBit: LongInt;
    CtrlModeCode: LongInt;
    RobotStateReq: LongInt;
    CleanErrorBit: LongInt;
    AxisDofCnt: LongInt;
  end;
  XArmServoJointCmd = record
    ServoStreamBit: LongInt;
    AxisIndex: LongInt;
    AngleMdeg: LongInt;
    SpeedMdegS: LongInt;
    AccMdegS2: LongInt;
  end;
  XArmGripperIoCmd = record
    GripperEnableBit: LongInt;
    GripperPosTicks: LongInt;
    GripperSpeedTicks: LongInt;
    TgpioDoMask: LongInt;
    CgpioDoMask: LongInt;
  end;
  XArmRealtimeTelemetry = record
    ErrCode: LongInt;
    WarnCode: LongInt;
    DigitalIoWord: LongInt;
    MeasQMdeg: LongInt;
    CollisionSens: LongInt;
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
{ Subsystem XArmMotionStateClient.EnableAndConfigureMode -> XArmAxisStateModeCmd (xarm_msgs::srv::SetInt16 / Call) }
function XArmMotionStateClient_EnableAndConfigureMode(cap, seq: QWord; var fields: XArmAxisStateModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_x_arm_motion_state_client_enable_and_configure_mode';
{ Subsystem XArmServoMotionClient.SendServoJointSetpoint -> XArmServoJointCmd (xarm_msgs::srv::MoveJoint) }
function XArmServoMotionClient_SendServoJointSetpoint(cap, seq: QWord; var fields: XArmServoJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_x_arm_servo_motion_client_send_servo_joint_setpoint';
{ Subsystem XArmGripperCioClient.ControlGripperAndGpio -> XArmGripperIoCmd (xarm_msgs::srv::GripperMove / SetDigitalIO) }
function XArmGripperCioClient_ControlGripperAndGpio(cap, seq: QWord; var fields: XArmGripperIoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_x_arm_gripper_cio_client_control_gripper_and_gpio';
{ Subsystem XArmRealtimeTelemetryClient.DecodeIoAndErrorState -> XArmRealtimeTelemetry (xarm_msgs::msg::IOState / RobotMsg) }
function XArmRealtimeTelemetryClient_DecodeIoAndErrorState(cap, seq: QWord; var fields: XArmRealtimeTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_x_arm_realtime_telemetry_client_decode_io_and_error_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
