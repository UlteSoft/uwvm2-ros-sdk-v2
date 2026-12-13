{ WROS Pascal platform bridge for trossen (uwvm_ros_v2.platform_extension.trossen.v1) }
{ Default version: 65536, profile: 2513120984 }
{ WireTypes=1, Profiles=2, Records=19, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Trossen Robotics Interbotix X-Series Arm SDK (6 DOF @ 200 Hz) }
{ Official native_method[0]: InterbotixManipulatorXS::start_robot; MuJoCo: scene.xml }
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
  InterbotixOpPosition = 0;
  InterbotixOpExtPosition = 1;
  InterbotixOpVelocity = 2;
  InterbotixOpPwm = 3;
  InterbotixTorqueOn = 1;
  InterbotixTorqueOff = 0;
  InterbotixGripperRelease = 0;
  InterbotixGripperGrasp = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  InterbotixOperatingModeCmd = record
    CmdTargetType: Integer;
    OperatingMode: Integer;
    TorqueEnableBit: Integer;
    ProfileVelMs: Integer;
    ProfileAccMs: Integer;
  end;
  InterbotixJointGroupCmd = record
    GroupIdx: Integer;
    JointIdx: Integer;
    AngleMrad: Integer;
    MovingTimeMs: Integer;
    AccelTimeMs: Integer;
  end;
  InterbotixGripperPwmCmd = record
    GripperModeCode: Integer;
    PwmCmdTicks: Integer;
    DelayMs: Integer;
    PressurePermille: Integer;
    SleepPoseBit: Integer;
  end;
  InterbotixArmTelemetry = record
    JointCount: Integer;
    WaistTempC: Integer;
    ShoulderTempC: Integer;
    MeasQMrad: Integer;
    TorqueEnabledBit: Integer;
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
{ Subsystem InterbotixModeConfigClient.SetOperatingModeAndTorque -> InterbotixOperatingModeCmd (interbotix_xs_msgs::srv::OperatingModes / TorqueEnable) }
{ Subsystem InterbotixJointGroupClient.PublishJointGroupCommand -> InterbotixJointGroupCmd (interbotix_xs_msgs::msg::JointGroupCommand) }
{ Subsystem InterbotixGripperPwmClient.ActuateGripperPwm -> InterbotixGripperPwmCmd (interbotix_xs_msgs::msg::JointSingleCommand) }
{ Subsystem InterbotixArmTelemetryClient.ReadJointTempsAndLoads -> InterbotixArmTelemetry (interbotix_xs_msgs::msg::JointTemps) }
