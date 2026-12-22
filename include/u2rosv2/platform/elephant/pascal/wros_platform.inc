{ WROS Pascal platform bridge for elephant (uwvm_ros_v2.platform_extension.elephant.v1) }
{ Default version: 0, profile: 4148910398 }
{ WireTypes=196, Profiles=43, Records=196, Constants=130, Routes=12161 (feedback=2489, command=9672), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Elephant Robotics MyCobot / MyArm SDK (6 DOF @ 100 Hz) }
{ Official native_method[0]: ChassisControl/close; MuJoCo: mycobot_pro/mycobotpro450_gazebo/config/mycobot_pro_450_force_gripper.urdf }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 12;
  WrosMujocoNv = 12;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  MycobotPowerOff = 0;
  MycobotPowerOn = 1;
  MycobotServoFocusAll = 7;
  MycobotGripperOpen = 0;
  MycobotGripperClose = 1;
  MyarmPumpOff = 0;
  MyarmPumpOn = 1;
  MycobotFreshModeRt = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  MyCobotPowerModeCmd = record
    PowerOnBit: LongInt;
    FreshModeCode: LongInt;
    ServoFocusBit: LongInt;
    BaudPresetCode: LongInt;
    RgbLedCode: LongInt;
  end;
  MyCobotAnglesSpeedCmd = record
    ServoId: LongInt;
    CoordMode: LongInt;
    AngleMdeg: LongInt;
    SpeedPct: LongInt;
    InterpMode: LongInt;
  end;
  MyCobotGripperIoCmd = record
    GripperStateCode: LongInt;
    GripperValueU8: LongInt;
    GripperSpeedPct: LongInt;
    PumpEnableBit: LongInt;
    PinIoMask: LongInt;
  end;
  MyCobotStatusTelemetry = record
    PowerStatusBit: LongInt;
    PumpActiveBit: LongInt;
    MeasAngleMdeg: LongInt;
    ServoTempMc: LongInt;
    ErrorFlagWord: LongInt;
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
{ Subsystem MyCobotPowerServoClient.PowerOnAndEnableFreshMode -> MyCobotPowerModeCmd (MyCobot::power_on / set_fresh_mode) }
function MyCobotPowerServoClient_PowerOnAndEnableFreshMode(cap, seq: QWord; var fields: MyCobotPowerModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_my_cobot_power_servo_client_power_on_and_enable_fresh_mode';
{ Subsystem MyCobotJointAnglesClient.SendJointAngles -> MyCobotAnglesSpeedCmd (MyCobot::send_angles / send_angle) }
function MyCobotJointAnglesClient_SendJointAngles(cap, seq: QWord; var fields: MyCobotAnglesSpeedCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_my_cobot_joint_angles_client_send_joint_angles';
{ Subsystem MyCobotGripperPumpClient.ControlGripperAndPump -> MyCobotGripperIoCmd (MyCobot::set_gripper_value / pump_control) }
function MyCobotGripperPumpClient_ControlGripperAndPump(cap, seq: QWord; var fields: MyCobotGripperIoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_my_cobot_gripper_pump_client_control_gripper_and_pump';
{ Subsystem MyCobotStatusTelemetryClient.DecodePumpAndServoState -> MyCobotStatusTelemetry (myarm_communication::MyArmPumpStatus) }
function MyCobotStatusTelemetryClient_DecodePumpAndServoState(cap, seq: QWord; var fields: MyCobotStatusTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_my_cobot_status_telemetry_client_decode_pump_and_servo_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
