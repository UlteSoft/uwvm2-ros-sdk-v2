{ WROS Pascal platform bridge for ufactory (uwvm_ros_v2.platform_extension.ufactory.v1) }
{ Default version: 65536, profile: 740312003 }
{ WireTypes=1, Profiles=2, Records=20, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    MotionEnableBit: Integer;
    CtrlModeCode: Integer;
    RobotStateReq: Integer;
    CleanErrorBit: Integer;
    AxisDofCnt: Integer;
  end;
  XArmServoJointCmd = record
    ServoStreamBit: Integer;
    AxisIndex: Integer;
    AngleMdeg: Integer;
    SpeedMdegS: Integer;
    AccMdegS2: Integer;
  end;
  XArmGripperIoCmd = record
    GripperEnableBit: Integer;
    GripperPosTicks: Integer;
    GripperSpeedTicks: Integer;
    TgpioDoMask: Integer;
    CgpioDoMask: Integer;
  end;
  XArmRealtimeTelemetry = record
    ErrCode: Integer;
    WarnCode: Integer;
    DigitalIoWord: Integer;
    MeasQMdeg: Integer;
    CollisionSens: Integer;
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
{ Subsystem XArmMotionStateClient.EnableAndConfigureMode -> XArmAxisStateModeCmd (xarm_msgs::srv::SetInt16 / Call) }
{ Subsystem XArmServoMotionClient.SendServoJointSetpoint -> XArmServoJointCmd (xarm_msgs::srv::MoveJoint) }
{ Subsystem XArmGripperCioClient.ControlGripperAndGpio -> XArmGripperIoCmd (xarm_msgs::srv::GripperMove / SetDigitalIO) }
{ Subsystem XArmRealtimeTelemetryClient.DecodeIoAndErrorState -> XArmRealtimeTelemetry (xarm_msgs::msg::IOState / RobotMsg) }
