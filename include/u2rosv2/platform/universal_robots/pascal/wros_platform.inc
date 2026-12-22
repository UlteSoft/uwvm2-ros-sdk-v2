{ WROS Pascal platform bridge for universal_robots (uwvm_ros_v2.platform_extension.universal_robots.v1) }
{ Default version: 459520, profile: 3501097133 }
{ WireTypes=3, Profiles=1, Records=96, Constants=114, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    DashboardOpCode: LongInt;
    RobotModeTarget: LongInt;
    SafetyResetBit: LongInt;
    ProgramSlotId: LongInt;
    SpeedSliderPct: LongInt;
  end;
  UrRtdeServoJCmd = record
    AxisIndex: LongInt;
    QDesMrad: LongInt;
    DqDesMradS: LongInt;
    LookaheadMs: LongInt;
    GainP: LongInt;
  end;
  UrToolIoPayloadCmd = record
    ToolVoltageV: LongInt;
    DoutPinIdx: LongInt;
    DoutLevelBit: LongInt;
    PayloadMassG: LongInt;
    AoutPermille: LongInt;
  end;
  UrRtdeReceiveTelemetry = record
    RobotModeCode: LongInt;
    SafetyModeCode: LongInt;
    ProgramRunning: LongInt;
    ActualQMrad: LongInt;
    SpeedScalingPct: LongInt;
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
{ Subsystem UrDashboardClient.PowerOnAndReleaseBrakes -> UrDashboardModeCmd (ur_dashboard_msgs::srv::RawRequest / Load / Play) }
function UrDashboardClient_PowerOnAndReleaseBrakes(cap, seq: QWord; var fields: UrDashboardModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ur_dashboard_client_power_on_and_release_brakes';
{ Subsystem UrRtdeControlClient.SendRtdeServoJ -> UrRtdeServoJCmd (ur_rtde::RTDEControlInterface::servoJ / moveJ) }
function UrRtdeControlClient_SendRtdeServoJ(cap, seq: QWord; var fields: UrRtdeServoJCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ur_rtde_control_client_send_rtde_servo_j';
{ Subsystem UrToolIoClient.SetToolVoltageAndPayload -> UrToolIoPayloadCmd (ur_msgs::srv::SetIO / SetPayload) }
function UrToolIoClient_SetToolVoltageAndPayload(cap, seq: QWord; var fields: UrToolIoPayloadCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ur_tool_io_client_set_tool_voltage_and_payload';
{ Subsystem UrRtdeReceiveClient.ReadRtdeAndSafetyStatus -> UrRtdeReceiveTelemetry (ur_dashboard_msgs::msg::SafetyStatus / RTDE) }
function UrRtdeReceiveClient_ReadRtdeAndSafetyStatus(cap, seq: QWord; var fields: UrRtdeReceiveTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ur_rtde_receive_client_read_rtde_and_safety_status';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
