{ WROS Pascal platform bridge for robotis (uwvm_ros_v2.platform_extension.robotis.v1) }
{ Default version: 66054, profile: 169880558 }
{ WireTypes=1, Profiles=2, Records=18, Constants=16, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    DxlMotorId: LongInt;
    OperatingMode: LongInt;
    TorqueEnableBit: LongInt;
    ProtocolVer: LongInt;
    BaudrateCode: LongInt;
  end;
  DynamixelSyncGoalCmd = record
    ServoCount: LongInt;
    TargetMotorId: LongInt;
    GoalTickPos: LongInt;
    ProfileVelTicks: LongInt;
    GoalCurrentMa: LongInt;
  end;
  DynamixelRegisterIoCmd = record
    RegAddr: LongInt;
    RegWidthBytes: LongInt;
    RegVal: LongInt;
    Tb3SoundId: LongInt;
    LedStatusBit: LongInt;
  end;
  DynamixelBusTelemetry = record
    BumperStateMask: LongInt;
    BattVoltageMv: LongInt;
    LeftEncTicks: LongInt;
    RightEncTicks: LongInt;
    HwErrStatus: LongInt;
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
{ Subsystem DynamixelTorqueModeClient.SetOperatingModeAndTorque -> DynamixelOperatingModeCmd (dynamixel::PacketHandler::write1ByteTxRx) }
function DynamixelTorqueModeClient_SetOperatingModeAndTorque(cap, seq: QWord; var fields: DynamixelOperatingModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_dynamixel_torque_mode_client_set_operating_mode_and_torque';
{ Subsystem DynamixelSyncWriteClient.GroupSyncWriteGoalPositions -> DynamixelSyncGoalCmd (dynamixel::GroupSyncWrite::txPacket) }
function DynamixelSyncWriteClient_GroupSyncWriteGoalPositions(cap, seq: QWord; var fields: DynamixelSyncGoalCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_dynamixel_sync_write_client_group_sync_write_goal_positions';
{ Subsystem DynamixelControlTableClient.WriteControlTableRegister -> DynamixelRegisterIoCmd (dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound) }
function DynamixelControlTableClient_WriteControlTableRegister(cap, seq: QWord; var fields: DynamixelRegisterIoCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_dynamixel_control_table_client_write_control_table_register';
{ Subsystem DynamixelBusTelemetryClient.DecodeTurtleBot3SensorState -> DynamixelBusTelemetry (turtlebot3_msgs::msg::SensorState / SyncRead) }
function DynamixelBusTelemetryClient_DecodeTurtleBot3SensorState(cap, seq: QWord; var fields: DynamixelBusTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
