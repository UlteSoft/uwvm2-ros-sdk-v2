{ WROS Pascal platform bridge for dobot (uwvm_ros_v2.platform_extension.dobot.v1) }
{ Default version: 263685, profile: 1184024337 }
{ WireTypes=294, Profiles=14, Records=294, Constants=40, Routes=1206 (feedback=72, command=1134), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Dobot CR / Nova / Magician V4 SDK (6 DOF @ 250 Hz) }
{ Official native_method[0]: DobotDashboard::EnableRobot; MuJoCo: urdf/cr16_robot.urdf }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 250;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  DobotModeInit = 1;
  DobotModeBrakeOpen = 2;
  DobotModePoweroff = 3;
  DobotModeDisabled = 4;
  DobotModeEnable = 5;
  DobotModeRunning = 7;
  DobotModeError = 9;
  DobotServojReady = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  DobotDashboardModeCmd = record
    DashboardOpCode: Integer;
    SpeedFactorPct: Integer;
    PayloadG: Integer;
    UserFrameIdx: Integer;
    ClearAlarmBit: Integer;
  end;
  DobotMovJServoCmd = record
    MotionCmdCode: Integer;
    AxisIndex: Integer;
    TargetMdeg: Integer;
    VelRatioPct: Integer;
    AccRatioPct: Integer;
  end;
  DobotToolIoCmd = record
    ToolDoIdx: Integer;
    ToolDoState: Integer;
    ToolAoMv: Integer;
    CollisionLvl: Integer;
    SuctionEnableBit: Integer;
  end;
  DobotRealtimeTelemetry = record
    RobotModeCode: Integer;
    ErrorStatusFlag: Integer;
    SpeedScalingPct: Integer;
    ActualQMdeg: Integer;
    ToolDiMask: Integer;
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
{ Subsystem DobotDashboardClient.EnableAndClearError -> DobotDashboardModeCmd (dobot_msgs_v4::srv::EnableRobot / ClearError) }
{ Subsystem DobotMotionMoveClient.SendMovJOrServoJ -> DobotMovJServoCmd (dobot_msgs_v4::srv::MovJ / ServoJ) }
{ Subsystem DobotToolIoGripperClient.SetToolDigitalOutput -> DobotToolIoCmd (dobot_msgs_v4::srv::ToolDO / SetCollisionLevel) }
{ Subsystem DobotRealtimeTelemetryClient.ReadRobotStatusPacket -> DobotRealtimeTelemetry (dobot_msgs_v4::msg::RobotStatus) }
