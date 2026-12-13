{ WROS Pascal platform bridge for boston_dynamics (uwvm_ros_v2.platform_extension.boston_dynamics.v1) }
{ Default version: 327681, profile: 535878328 }
{ WireTypes=1319, Profiles=3, Records=1319, Constants=14, Routes=599 (feedback=170, command=429), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Boston Dynamics bosdyn.client Spot SDK (12 DOF @ 100 Hz) }
{ Official native_method[0]: LeaseClient::AcquireLease; MuJoCo: scene.xml }
const
  WrosDomainDof = 12;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 19;
  WrosMujocoNv = 18;
  WrosMujocoNu = 12;
  WrosMujocoDirectSteps = 128;
  SpotLeaseBody = 1;
  SpotLeaseArm = 2;
  SpotEstopNone = 1;
  SpotEstopCut = 3;
  SpotPowerOff = 1;
  SpotPowerOn = 2;
  SpotGaitTrot = 3;
  SpotGripperOpen = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  SpotLeasePowerCmd = record
    LeaseResourceCode: Integer;
    EstopStateCode: Integer;
    MotorPowerCode: Integer;
    StandHeightMm: Integer;
    LeaseEpochId: Integer;
  end;
  SpotSe2VelocityCmd = record
    GaitModeCode: Integer;
    LocomotionHint: Integer;
    VxMmS: Integer;
    VyMmS: Integer;
    VyawMradS: Integer;
  end;
  SpotArmClawCmd = record
    ArmStowMode: Integer;
    ClawOpenPermille: Integer;
    MaxVelPermille: Integer;
    MaxTorqueMnm: Integer;
    ForceOpenFlag: Integer;
  end;
  SpotMetricsTelemetry = record
    PowerStateCode: Integer;
    EstopCutFlag: Integer;
    ChargePct: Integer;
    BodyVxMmS: Integer;
    PointCnt: Integer;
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
{ Subsystem SpotLeasePowerClient.AcquireLeaseAndPowerOn -> SpotLeasePowerCmd (bosdyn.client.lease.LeaseClient / PowerClient) }
{ Subsystem SpotMobilityCommandClient.SendSe2VelocityCommand -> SpotSe2VelocityCmd (bosdyn.client.robot_command.RobotCommandClient) }
{ Subsystem SpotArmGripperClient.CommandArmClawGripper -> SpotArmClawCmd (bosdyn.client.robot_command.arm_cartesian_command) }
{ Subsystem SpotStateMetricsClient.PollRobotStateAndCloud -> SpotMetricsTelemetry (bosdyn.client.robot_state.RobotStateClient) }
