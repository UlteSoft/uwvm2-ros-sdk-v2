{ WROS Pascal platform bridge for deep_robotics (uwvm_ros_v2.platform_extension.deep_robotics.v1) }
{ Default version: 65792, profile: 247606524 }
{ WireTypes=44, Profiles=21, Records=44, Constants=14, Routes=435 (feedback=197, command=238), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Deep Robotics Lite3 / X30 Quadruped SDK (12 DOF @ 1000 Hz) }
{ Official native_method[0]: Sender::SendCmd; MuJoCo: Lite3.xml }
const
  WrosDomainDof = 12;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 19;
  WrosMujocoNv = 18;
  WrosMujocoNu = 12;
  WrosMujocoDirectSteps = 128;
  DrModePassive = 0;
  DrModeStandUp = 1;
  DrModeTrot = 2;
  DrModeJointRt = 4;
  DrGaitNormal = 0;
  DrGaitStairs = 1;
  DrPayloadPowerOn = 1;
  DrImuNominal = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  DeepRoboticsGaitModeCmd = record
    RobotModeCode: LongInt;
    GaitTypeCode: LongInt;
    BodyHeightMm: LongInt;
    StandEnableBit: LongInt;
    WatchdogMs: LongInt;
  end;
  DeepRoboticsJointTorqueCmd = record
    LegIndex: LongInt;
    JointIndex: LongInt;
    PosQMrad: LongInt;
    VelDqMradS: LongInt;
    TorqueFfMnm: LongInt;
  end;
  DeepRoboticsPayloadIoCmd = record
    PayloadRailBit: LongInt;
    LidarPowerBit: LongInt;
    HeadlightPct: LongInt;
    GaitStepHeightMm: LongInt;
    AuxPortIdx: LongInt;
  end;
  DeepRoboticsStateTelemetry = record
    RobotModeCode: LongInt;
    ImuRollMrad: LongInt;
    FootContactMask: LongInt;
    BattVoltageMv: LongInt;
    JointTempMc: LongInt;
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
{ Subsystem DeepRoboticsGaitModeClient.SetLocomotionGait -> DeepRoboticsGaitModeCmd (drdds::RobotCommand::SetMode) }
function DeepRoboticsGaitModeClient_SetLocomotionGait(cap, seq: QWord; var fields: DeepRoboticsGaitModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait';
{ Subsystem DeepRoboticsJointTorqueClient.SendLegJointCommand -> DeepRoboticsJointTorqueCmd (drdds::LowCmd::Publish) }
function DeepRoboticsJointTorqueClient_SendLegJointCommand(cap, seq: QWord; var fields: DeepRoboticsJointTorqueCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command';
{ Subsystem DeepRoboticsPayloadIoClient.ConfigurePayloadRails -> DeepRoboticsPayloadIoCmd (drdds::AuxControl::SetPayloadPower) }
function DeepRoboticsPayloadIoClient_ConfigurePayloadRails(cap, seq: QWord; var fields: DeepRoboticsPayloadIoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_deep_robotics_payload_io_client_configure_payload_rails';
{ Subsystem DeepRoboticsStateTelemetryClient.DecodeImuAndContact -> DeepRoboticsStateTelemetry (drdds::ImuDataValue / RobotState) }
function DeepRoboticsStateTelemetryClient_DecodeImuAndContact(cap, seq: QWord; var fields: DeepRoboticsStateTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
