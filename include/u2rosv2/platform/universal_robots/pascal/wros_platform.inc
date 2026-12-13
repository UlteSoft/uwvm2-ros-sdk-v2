{ WROS Pascal platform bridge for universal_robots (uwvm_ros_v2.platform_extension.universal_robots.v1) }
{ Default version: 459520, profile: 3501097133 }
{ WireTypes=3, Profiles=1, Records=96, Constants=114, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Universal Robots ur_rtde + ur_robot_driver SDK (6 DOF @ 500 Hz) }
{ Official native_method[0]: RTDEControlInterface::moveJ; MuJoCo: scene.xml }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  UrModePowerOff = 3;
  UrModeIdle = 5;
  UrModeRunning = 7;
  UrSafetyNormal = 1;
  UrSafetyProtectiveStop = 3;
  UrProgStopped = 0;
  UrProgPlaying = 1;
  UrToolVoltage24V = 24;
type
  WrosMujocoBuf = array [0..511] of Char;
  UrDashboardModeCmd = record
    DashboardOpCode: Integer;
    RobotModeTarget: Integer;
    SafetyResetBit: Integer;
    ProgramSlotId: Integer;
    SpeedSliderPct: Integer;
  end;
  UrRtdeServoJCmd = record
    AxisIndex: Integer;
    QDesMrad: Integer;
    DqDesMradS: Integer;
    LookaheadMs: Integer;
    GainP: Integer;
  end;
  UrToolIoPayloadCmd = record
    ToolVoltageV: Integer;
    DoutPinIdx: Integer;
    DoutLevelBit: Integer;
    PayloadMassG: Integer;
    AoutPermille: Integer;
  end;
  UrRtdeReceiveTelemetry = record
    RobotModeCode: Integer;
    SafetyModeCode: Integer;
    ProgramRunning: Integer;
    ActualQMrad: Integer;
    SpeedScalingPct: Integer;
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
{ Subsystem UrDashboardClient.PowerOnAndReleaseBrakes -> UrDashboardModeCmd (ur_dashboard_msgs::srv::RawRequest / Load / Play) }
{ Subsystem UrRtdeControlClient.SendRtdeServoJ -> UrRtdeServoJCmd (ur_rtde::RTDEControlInterface::servoJ / moveJ) }
{ Subsystem UrToolIoClient.SetToolVoltageAndPayload -> UrToolIoPayloadCmd (ur_msgs::srv::SetIO / SetPayload) }
{ Subsystem UrRtdeReceiveClient.ReadRtdeAndSafetyStatus -> UrRtdeReceiveTelemetry (ur_dashboard_msgs::msg::SafetyStatus / RTDE) }
