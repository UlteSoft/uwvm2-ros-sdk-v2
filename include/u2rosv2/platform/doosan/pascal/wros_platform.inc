{ WROS Pascal platform bridge for doosan (uwvm_ros_v2.platform_extension.doosan.v1) }
{ Default version: 65792, profile: 3011065143 }
{ WireTypes=356, Profiles=15, Records=356, Constants=27, Routes=3854 (feedback=302, command=3552), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Doosan Robotics DRFL C++ / dsr_msgs ROS SDK (6 DOF @ 1000 Hz) }
{ Official native_method[0]: c/CheckNewFlange; MuJoCo: m0609/scene.xml }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  DrStateInitializing = 0;
  DrStateStandby = 1;
  DrStateMoving = 2;
  DrStateSafeStop = 3;
  DrCtrlAccessGranted = 1;
  DrMoveModeJoint = 0;
  DrComplianceOn = 1;
  DrToolOutputOn = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  DoosanAccessModeCmd = record
    AccessCtrlCode: Integer;
    RobotModeCode: Integer;
    SafetyModeCode: Integer;
    ServoPowerBit: Integer;
    SpeedModePct: Integer;
  end;
  DoosanMoveJRtCmd = record
    TrajCoordMode: Integer;
    AxisIndex: Integer;
    PosJMdeg: Integer;
    VelJMdegS: Integer;
    AccJMdegS2: Integer;
  end;
  DoosanForceControlCmd = record
    ComplianceEnable: Integer;
    ForceAxisMask: Integer;
    TargetForceMn: Integer;
    StiffnessNM: Integer;
    ToolDoIdx: Integer;
  end;
  DoosanMonitoringTelemetry = record
    RobotStateCode: Integer;
    AlarmLevelCode: Integer;
    JointPosMdeg: Integer;
    JointTorqueMnm: Integer;
    SafetyStopBit: Integer;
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
{ Subsystem DoosanAccessControlClient.RequestAccessAndMode -> DoosanAccessModeCmd (DRFL::manage_access_control / set_robot_mode) }
{ Subsystem DoosanRtMotionClient.SendRtServoJoint -> DoosanMoveJRtCmd (DRFL::servoj_rt / movej) }
{ Subsystem DoosanForceComplianceClient.ConfigureTaskCompliance -> DoosanForceControlCmd (DRFL::task_compliance_ctrl / set_desired_force) }
{ Subsystem DoosanMonitoringTelemetryClient.PollMonitoringAndAlarm -> DoosanMonitoringTelemetry (DRFL::get_robot_state / dsr_msgs::LogAlarm) }
