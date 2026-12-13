{ WROS Pascal platform bridge for agilex (uwvm_ros_v2.platform_extension.agilex.v1) }
{ Default version: 771, profile: 3566125322 }
{ WireTypes=20, Profiles=14, Records=20, Constants=14, Routes=89 (feedback=66, command=23), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: AgileX Scout/Hunter Chassis + Piper 6-DOF Arm SDK (6 DOF @ 200 Hz) }
{ Official native_method[0]: ScoutBase::Connect; MuJoCo: scene.xml }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 200;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 8;
  WrosMujocoNv = 8;
  WrosMujocoNu = 7;
  WrosMujocoDirectSteps = 128;
  AgilexCtrlIdle = 0;
  AgilexCtrlCan = 1;
  AgilexCtrlRc = 2;
  AgilexLightConstOn = 1;
  AgilexLightBreath = 2;
  AgilexParkOff = 0;
  AgilexParkOn = 1;
  AgilexGripperEnable = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  AgilexChassisModeCmd = record
    CtrlModeCode: Integer;
    ParkBrakeFlag: Integer;
    CanBusIdx: Integer;
    BaseStateReq: Integer;
    WatchdogMs: Integer;
  end;
  AgilexTwistArmCmd = record
    DriveModeCode: Integer;
    ArmJointIdx: Integer;
    LinearXMmS: Integer;
    AngularZMradS: Integer;
    JointPosMrad: Integer;
  end;
  AgilexPiperGripperCmd = record
    GripperEnableFlag: Integer;
    StrokeUm: Integer;
    EffortMn: Integer;
    LightModeCode: Integer;
    LightPct: Integer;
  end;
  AgilexPlatformTelemetry = record
    CtrlModeCode: Integer;
    BmsVoltageMv: Integer;
    BmsCurrentMa: Integer;
    MeasVelMmS: Integer;
    FaultCodeWord: Integer;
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
{ Subsystem AgilexChassisModeClient.EnableCanControlMode -> AgilexChassisModeCmd (scout_msgs::ScoutControlMode / PiperEnable) }
{ Subsystem AgilexMobilityArmClient.SendMotionTwistOrJoint -> AgilexTwistArmCmd (scout_msgs::ScoutMotion / PiperJointCtrl) }
{ Subsystem AgilexPiperGripperClient.SetGripperAndLights -> AgilexPiperGripperCmd (scout_msgs::ScoutLightCmd / PiperGripperCtrl) }
{ Subsystem AgilexPlatformTelemetryClient.DecodeBmsAndMotion -> AgilexPlatformTelemetry (scout_msgs::ScoutBmsStatus) }
