{ WROS Pascal platform bridge for robotis (uwvm_ros_v2.platform_extension.robotis.v1) }
{ Default version: 66054, profile: 169880558 }
{ WireTypes=1, Profiles=2, Records=18, Constants=16, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: ROBOTIS Dynamixel SDK 2.0 + TurtleBot3 SDK (6 DOF @ 250 Hz) }
{ Official native_method[0]: PortHandler::openPort; MuJoCo: scene.xml }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 250;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 27;
  WrosMujocoNv = 26;
  WrosMujocoNu = 20;
  WrosMujocoDirectSteps = 128;
  DxlTorqueDisable = 0;
  DxlTorqueEnable = 1;
  DxlModeCurrent = 0;
  DxlModeVelocity = 1;
  DxlModePosition = 3;
  DxlModeExtPosition = 4;
  Tb3BumperNone = 0;
  DxlCommSuccess = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  DynamixelOperatingModeCmd = record
    DxlMotorId: Integer;
    OperatingMode: Integer;
    TorqueEnableBit: Integer;
    ProtocolVer: Integer;
    BaudrateCode: Integer;
  end;
  DynamixelSyncGoalCmd = record
    ServoCount: Integer;
    TargetMotorId: Integer;
    GoalTickPos: Integer;
    ProfileVelTicks: Integer;
    GoalCurrentMa: Integer;
  end;
  DynamixelRegisterIoCmd = record
    RegAddr: Integer;
    RegWidthBytes: Integer;
    RegVal: Integer;
    Tb3SoundId: Integer;
    LedStatusBit: Integer;
  end;
  DynamixelBusTelemetry = record
    BumperStateMask: Integer;
    BattVoltageMv: Integer;
    LeftEncTicks: Integer;
    RightEncTicks: Integer;
    HwErrStatus: Integer;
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
{ Subsystem DynamixelTorqueModeClient.SetOperatingModeAndTorque -> DynamixelOperatingModeCmd (dynamixel::PacketHandler::write1ByteTxRx) }
{ Subsystem DynamixelSyncWriteClient.GroupSyncWriteGoalPositions -> DynamixelSyncGoalCmd (dynamixel::GroupSyncWrite::txPacket) }
{ Subsystem DynamixelControlTableClient.WriteControlTableRegister -> DynamixelRegisterIoCmd (dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound) }
{ Subsystem DynamixelBusTelemetryClient.DecodeTurtleBot3SensorState -> DynamixelBusTelemetry (turtlebot3_msgs::msg::SensorState / SyncRead) }
