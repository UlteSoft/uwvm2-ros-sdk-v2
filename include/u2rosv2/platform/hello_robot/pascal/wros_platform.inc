{ WROS Pascal platform bridge for hello_robot (uwvm_ros_v2.platform_extension.hello_robot.v1) }
{ Default version: 512, profile: 2260725097 }
{ WireTypes=120, Profiles=175, Records=120, Constants=103, Routes=9280 (feedback=416, command=8864), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Hello Robot Stretch Body / Stretch ROS 2 SDK (5 DOF @ 100 Hz) }
{ Official native_method[0]: AbstractRobotClient.at_goal; MuJoCo: scene.xml }
const
  WrosDomainDof = 5;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 31;
  WrosMujocoNv = 29;
  WrosMujocoNu = 8;
  WrosMujocoDirectSteps = 128;
  StretchRunstopOff = 0;
  StretchRunstopOn = 1;
  StretchModePosition = 1;
  StretchModeNavigation = 2;
  StretchModeTrajectory = 3;
  StretchHomedTrue = 1;
  StretchGripperClose = 0;
  StretchGripperOpen = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  StretchRunstopModeCmd = record
    CtrlModeCode: Integer;
    RunstopEngageBit: Integer;
    HomeLiftArmBit: Integer;
    WaccSafetyFlag: Integer;
    WatchdogMs: Integer;
  end;
  StretchMobileArmCmd = record
    AxisGroupCode: Integer;
    BaseVxMmS: Integer;
    LiftPosMm: Integer;
    ArmExtMm: Integer;
    BaseWzMradS: Integer;
  end;
  StretchDexWristGripperCmd = record
    WristYawMrad: Integer;
    WristPitchMrad: Integer;
    GripperPct: Integer;
    HeadPanMrad: Integer;
    HeadTiltMrad: Integer;
  end;
  StretchRobotTelemetry = record
    RunstopActiveBit: Integer;
    HomedReadyBit: Integer;
    PackVoltageMv: Integer;
    LiftMeasMm: Integer;
    ArmMeasMm: Integer;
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
{ Subsystem StretchHomingModeClient.HomeAndSetRunstop -> StretchRunstopModeCmd (stretch_body.robot.Robot.home / switch_to_position_mode) }
{ Subsystem StretchBaseLiftArmClient.MoveBaseLiftAndArm -> StretchMobileArmCmd (stretch_body.robot.Robot.base / lift / arm) }
{ Subsystem StretchWristGripperHeadClient.SetDexWristAndGripper -> StretchDexWristGripperCmd (stretch_body.end_of_arm.EndOfArm / Head) }
{ Subsystem StretchTelemetryClient.UnpackWaccStatus -> StretchRobotTelemetry (Wacc_Protocol_P0.unpack_status / stretch_body.robot.Robot.get_status) }
