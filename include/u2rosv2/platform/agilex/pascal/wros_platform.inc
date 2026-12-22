{ WROS Pascal platform bridge for agilex (uwvm_ros_v2.platform_extension.agilex.v1) }
{ Default version: 771, profile: 3566125322 }
{ WireTypes=20, Profiles=14, Records=20, Constants=14, Routes=89 (feedback=66, command=23), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    CtrlModeCode: LongInt;
    ParkBrakeFlag: LongInt;
    CanBusIdx: LongInt;
    BaseStateReq: LongInt;
    WatchdogMs: LongInt;
  end;
  AgilexTwistArmCmd = record
    DriveModeCode: LongInt;
    ArmJointIdx: LongInt;
    LinearXMmS: LongInt;
    AngularZMradS: LongInt;
    JointPosMrad: LongInt;
  end;
  AgilexPiperGripperCmd = record
    GripperEnableFlag: LongInt;
    StrokeUm: LongInt;
    EffortMn: LongInt;
    LightModeCode: LongInt;
    LightPct: LongInt;
  end;
  AgilexPlatformTelemetry = record
    CtrlModeCode: LongInt;
    BmsVoltageMv: LongInt;
    BmsCurrentMa: LongInt;
    MeasVelMmS: LongInt;
    FaultCodeWord: LongInt;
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
{ Subsystem AgilexChassisModeClient.EnableCanControlMode -> AgilexChassisModeCmd (scout_msgs::ScoutControlMode / PiperEnable) }
function AgilexChassisModeClient_EnableCanControlMode(cap, seq: QWord; var fields: AgilexChassisModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_agilex_chassis_mode_client_enable_can_control_mode';
{ Subsystem AgilexMobilityArmClient.SendMotionTwistOrJoint -> AgilexTwistArmCmd (scout_msgs::ScoutMotion / PiperJointCtrl) }
function AgilexMobilityArmClient_SendMotionTwistOrJoint(cap, seq: QWord; var fields: AgilexTwistArmCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_agilex_mobility_arm_client_send_motion_twist_or_joint';
{ Subsystem AgilexPiperGripperClient.SetGripperAndLights -> AgilexPiperGripperCmd (scout_msgs::ScoutLightCmd / PiperGripperCtrl) }
function AgilexPiperGripperClient_SetGripperAndLights(cap, seq: QWord; var fields: AgilexPiperGripperCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_agilex_piper_gripper_client_set_gripper_and_lights';
{ Subsystem AgilexPlatformTelemetryClient.DecodeBmsAndMotion -> AgilexPlatformTelemetry (scout_msgs::ScoutBmsStatus) }
function AgilexPlatformTelemetryClient_DecodeBmsAndMotion(cap, seq: QWord; var fields: AgilexPlatformTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_agilex_platform_telemetry_client_decode_bms_and_motion';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
