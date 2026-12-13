{ WROS Pascal platform bridge for deep_robotics (uwvm_ros_v2.platform_extension.deep_robotics.v1) }
{ Default version: 65792, profile: 247606524 }
{ WireTypes=44, Profiles=21, Records=44, Constants=14, Routes=435 (feedback=197, command=238), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    RobotModeCode: Integer;
    GaitTypeCode: Integer;
    BodyHeightMm: Integer;
    StandEnableBit: Integer;
    WatchdogMs: Integer;
  end;
  DeepRoboticsJointTorqueCmd = record
    LegIndex: Integer;
    JointIndex: Integer;
    PosQMrad: Integer;
    VelDqMradS: Integer;
    TorqueFfMnm: Integer;
  end;
  DeepRoboticsPayloadIoCmd = record
    PayloadRailBit: Integer;
    LidarPowerBit: Integer;
    HeadlightPct: Integer;
    GaitStepHeightMm: Integer;
    AuxPortIdx: Integer;
  end;
  DeepRoboticsStateTelemetry = record
    RobotModeCode: Integer;
    ImuRollMrad: Integer;
    FootContactMask: Integer;
    BattVoltageMv: Integer;
    JointTempMc: Integer;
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
{ Subsystem DeepRoboticsGaitModeClient.SetLocomotionGait -> DeepRoboticsGaitModeCmd (drdds::RobotCommand::SetMode) }
{ Subsystem DeepRoboticsJointTorqueClient.SendLegJointCommand -> DeepRoboticsJointTorqueCmd (drdds::LowCmd::Publish) }
{ Subsystem DeepRoboticsPayloadIoClient.ConfigurePayloadRails -> DeepRoboticsPayloadIoCmd (drdds::AuxControl::SetPayloadPower) }
{ Subsystem DeepRoboticsStateTelemetryClient.DecodeImuAndContact -> DeepRoboticsStateTelemetry (drdds::ImuDataValue / RobotState) }
