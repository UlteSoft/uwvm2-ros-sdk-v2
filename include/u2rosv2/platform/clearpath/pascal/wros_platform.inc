{ WROS Pascal platform bridge for clearpath (uwvm_ros_v2.platform_extension.clearpath.v1) }
{ Default version: 132864, profile: 2557357624 }
{ WireTypes=96, Profiles=6, Records=96, Constants=326, Routes=1240 (feedback=514, command=726), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Clearpath Robotics Platform + Dock ROS 2 SDK (4 DOF @ 100 Hz) }
{ Official native_method[0]: PlatformController::SetStopStatus; MuJoCo: husky_description/urdf/base.urdf.xacro }
const
  WrosDomainDof = 4;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 11;
  WrosMujocoNv = 10;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  ClearpathDockIdle = 0;
  ClearpathDockCharging = 2;
  ClearpathDriveCmdVel = 1;
  ClearpathEstopActive = 1;
  ClearpathLightNormal = 0;
  ClearpathLightNavigate = 2;
  ClearpathLightError = 4;
  ClearpathStopClear = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  ClearpathPlatformModeCmd = record
    PlatformModeCode: Integer;
    EstopClearFlag: Integer;
    McuEnableMask: Integer;
    SafetyStopFlag: Integer;
    WatchdogMs: Integer;
  end;
  ClearpathCmdVelDriveCmd = record
    KinematicsMode: Integer;
    WheelMask: Integer;
    VxMmS: Integer;
    VyMmS: Integer;
    WzMradS: Integer;
  end;
  ClearpathDockLightCmd = record
    DockActionCode: Integer;
    LightPatternCode: Integer;
    RedLvl: Integer;
    GreenLvl: Integer;
    BlueLvl: Integer;
  end;
  ClearpathBmsTelemetry = record
    DockStateCode: Integer;
    BmsSocPct: Integer;
    PackVoltageMv: Integer;
    MeasVxMmS: Integer;
    StopEngagedFlag: Integer;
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
{ Subsystem ClearpathPlatformModeClient.ConfigureSafetyAndDriveMode -> ClearpathPlatformModeCmd (clearpath_platform_msgs::msg::StopStatus) }
{ Subsystem ClearpathDriveMotionClient.PublishVelocityTwist -> ClearpathCmdVelDriveCmd (geometry_msgs::msg::TwistStamped) }
{ Subsystem ClearpathDockLightingClient.TriggerDockAndLights -> ClearpathDockLightCmd (clearpath_platform_msgs::msg::Lights) }
{ Subsystem ClearpathBmsTelemetryClient.DecodeDockAndBattery -> ClearpathBmsTelemetry (clearpath_dock_msgs::msg::DockState) }
