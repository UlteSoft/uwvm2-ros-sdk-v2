{ WROS Pascal platform bridge for boston_dynamics (uwvm_ros_v2.platform_extension.boston_dynamics.v1) }
{ Default version: 327681, profile: 535878328 }
{ WireTypes=1371, Profiles=5, Records=1319, Constants=14, Routes=866 (feedback=170, command=696), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    LeaseResourceCode: LongInt;
    EstopStateCode: LongInt;
    MotorPowerCode: LongInt;
    StandHeightMm: LongInt;
    LeaseEpochId: LongInt;
  end;
  SpotSe2VelocityCmd = record
    GaitModeCode: LongInt;
    LocomotionHint: LongInt;
    VxMmS: LongInt;
    VyMmS: LongInt;
    VyawMradS: LongInt;
  end;
  SpotArmClawCmd = record
    ArmStowMode: LongInt;
    ClawOpenPermille: LongInt;
    MaxVelPermille: LongInt;
    MaxTorqueMnm: LongInt;
    ForceOpenFlag: LongInt;
  end;
  SpotMetricsTelemetry = record
    PowerStateCode: LongInt;
    EstopCutFlag: LongInt;
    ChargePct: LongInt;
    BodyVxMmS: LongInt;
    PointCnt: LongInt;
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
{ Subsystem SpotLeasePowerClient.AcquireLeaseAndPowerOn -> SpotLeasePowerCmd (bosdyn.client.lease.LeaseClient / PowerClient) }
function SpotLeasePowerClient_AcquireLeaseAndPowerOn(cap, seq: QWord; var fields: SpotLeasePowerCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_spot_lease_power_client_acquire_lease_and_power_on';
{ Subsystem SpotMobilityCommandClient.SendSe2VelocityCommand -> SpotSe2VelocityCmd (bosdyn.client.robot_command.RobotCommandClient) }
function SpotMobilityCommandClient_SendSe2VelocityCommand(cap, seq: QWord; var fields: SpotSe2VelocityCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_spot_mobility_command_client_send_se2_velocity_command';
{ Subsystem SpotArmGripperClient.CommandArmClawGripper -> SpotArmClawCmd (bosdyn.client.robot_command.arm_cartesian_command) }
function SpotArmGripperClient_CommandArmClawGripper(cap, seq: QWord; var fields: SpotArmClawCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_spot_arm_gripper_client_command_arm_claw_gripper';
{ Subsystem SpotStateMetricsClient.PollRobotStateAndCloud -> SpotMetricsTelemetry (bosdyn.client.robot_state.RobotStateClient) }
function SpotStateMetricsClient_PollRobotStateAndCloud(cap, seq: QWord; var fields: SpotMetricsTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_spot_state_metrics_client_poll_robot_state_and_cloud';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
