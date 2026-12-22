{ WROS Pascal platform bridge for flexiv (uwvm_ros_v2.platform_extension.flexiv.v1) }
{ Default version: 131328, profile: 4005340290 }
{ WireTypes=80, Profiles=38, Records=80, Constants=34, Routes=4915 (feedback=977, command=3938), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    RdkModeCode: LongInt;
    EnableDriveBit: LongInt;
    ClearFaultBit: LongInt;
    PlanIndexId: LongInt;
    WatchdogMs: LongInt;
  end;
  FlexivRtJointTorqueCmd = record
    ControlModeCode: LongInt;
    AxisIndex: LongInt;
    PosQMrad: LongInt;
    TorqueMnm: LongInt;
    MaxVelMradS: LongInt;
  end;
  FlexivCartesianImpedanceCmd = record
    GripperOpCode: LongInt;
    WidthUm: LongInt;
    ForceLimitMn: LongInt;
    TransStiffNM: LongInt;
    DoPortMask: LongInt;
  end;
  FlexivRobotStatesTelemetry = record
    RdkModeCode: LongInt;
    FaultStateBit: LongInt;
    JointQMrad: LongInt;
    ExtForceMn: LongInt;
    DigitalInMask: LongInt;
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
{ Subsystem FlexivModeLifecycleClient.EnableAndSetRdkMode -> FlexivOperationalModeCmd (flexiv::rdk::Robot::Enable / SetMode / ClearFault) }
function FlexivModeLifecycleClient_EnableAndSetRdkMode(cap, seq: QWord; var fields: FlexivOperationalModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode';
{ Subsystem FlexivRtTorqueMotionClient.StreamJointTorqueCommand -> FlexivRtJointTorqueCmd (flexiv::rdk::Robot::StreamJointTorque) }
function FlexivRtTorqueMotionClient_StreamJointTorqueCommand(cap, seq: QWord; var fields: FlexivRtJointTorqueCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_flexiv_rt_torque_motion_client_stream_joint_torque_command';
{ Subsystem FlexivCartesianGripperClient.SetCartesianStiffnessAndGripper -> FlexivCartesianImpedanceCmd (flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance) }
function FlexivCartesianGripperClient_SetCartesianStiffnessAndGripper(cap, seq: QWord; var fields: FlexivCartesianImpedanceCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper';
{ Subsystem FlexivRobotStatesClient.DecodeRobotStatesAndDigitalIo -> FlexivRobotStatesTelemetry (flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates) }
function FlexivRobotStatesClient_DecodeRobotStatesAndDigitalIo(cap, seq: QWord; var fields: FlexivRobotStatesTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_flexiv_robot_states_client_decode_robot_states_and_digital_io';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
