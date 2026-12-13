{ WROS Pascal platform bridge for flexiv (uwvm_ros_v2.platform_extension.flexiv.v1) }
{ Default version: 131328, profile: 4005340290 }
{ WireTypes=80, Profiles=38, Records=80, Constants=34, Routes=4915 (feedback=977, command=3938), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: Flexiv Rizon RDK C++ / ROS 2 SDK (7 DOF @ 1000 Hz) }
{ Official native_method[0]: Gripper.getGripperStates; MuJoCo: scene.xml }
const
  WrosDomainDof = 7;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 7;
  WrosMujocoNv = 7;
  WrosMujocoNu = 7;
  WrosMujocoDirectSteps = 128;
  FlexivModeIdle = 0;
  FlexivModeRtJointPosition = 1;
  FlexivModeRtJointTorque = 2;
  FlexivModeNrtCartesian = 4;
  FlexivModeNrtPlanExec = 5;
  FlexivGripperMove = 1;
  FlexivGripperGrasp = 2;
  FlexivFaultNone = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  FlexivOperationalModeCmd = record
    RdkModeCode: Integer;
    EnableDriveBit: Integer;
    ClearFaultBit: Integer;
    PlanIndexId: Integer;
    WatchdogMs: Integer;
  end;
  FlexivRtJointTorqueCmd = record
    ControlModeCode: Integer;
    AxisIndex: Integer;
    PosQMrad: Integer;
    TorqueMnm: Integer;
    MaxVelMradS: Integer;
  end;
  FlexivCartesianImpedanceCmd = record
    GripperOpCode: Integer;
    WidthUm: Integer;
    ForceLimitMn: Integer;
    TransStiffNM: Integer;
    DoPortMask: Integer;
  end;
  FlexivRobotStatesTelemetry = record
    RdkModeCode: Integer;
    FaultStateBit: Integer;
    JointQMrad: Integer;
    ExtForceMn: Integer;
    DigitalInMask: Integer;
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
{ Subsystem FlexivModeLifecycleClient.EnableAndSetRdkMode -> FlexivOperationalModeCmd (flexiv::rdk::Robot::Enable / SetMode / ClearFault) }
{ Subsystem FlexivRtTorqueMotionClient.StreamJointTorqueCommand -> FlexivRtJointTorqueCmd (flexiv::rdk::Robot::StreamJointTorque) }
{ Subsystem FlexivCartesianGripperClient.SetCartesianStiffnessAndGripper -> FlexivCartesianImpedanceCmd (flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance) }
{ Subsystem FlexivRobotStatesClient.DecodeRobotStatesAndDigitalIo -> FlexivRobotStatesTelemetry (flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates) }
