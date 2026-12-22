{ WROS Pascal platform bridge for unitree (uwvm_ros_v2.platform_extension.unitree.v1) }
{ Default version: 131072, profile: 3146355910 }
{ WireTypes=3, Profiles=1, Records=43, Constants=12, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Unitree Robotics unitree_sdk2 + unitree_ros2 (Go2 / B2 / H1 / G1) (20 DOF @ 1000 Hz) }
{ Official native_method[0]: SportClient::Init; MuJoCo: scene.xml }
const
  WrosDomainDof = 20;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 19;
  WrosMujocoNv = 18;
  WrosMujocoNu = 12;
  WrosMujocoDirectSteps = 128;
  UnitreeSportDamp = 1001;
  UnitreeSportBalanceStand = 1002;
  UnitreeSportStandUp = 1004;
  UnitreeSportSit = 1009;
  UnitreeSportSpeedLevel = 1015;
  UnitreeMotorPosStop = 21460000;
  UnitreeVuiGreen = 2;
  UnitreeBmsActive = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  UnitreeSportModeCmd = record
    SportApiId: LongInt;
    SpeedLevel: LongInt;
    VxMmS: LongInt;
    VyMmS: LongInt;
    VyawMradS: LongInt;
  end;
  UnitreeLowMotorCmd = record
    MotorIndex: LongInt;
    QMrad: LongInt;
    DqMradS: LongInt;
    TauMnm: LongInt;
    KpMilli: LongInt;
  end;
  UnitreeVuiAvoidCmd = record
    VuiVolumeLvl: LongInt;
    LedBrightness: LongInt;
    LedColorCode: LongInt;
    AvoidEnableBit: LongInt;
    RadarFreqHz: LongInt;
  end;
  UnitreeBmsSportTelemetry = record
    BmsSocPct: LongInt;
    BmsCurrentMa: LongInt;
    BmsCycleCnt: LongInt;
    CellTempC: LongInt;
    TickMs: LongInt;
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
{ Subsystem UnitreeSportClient.CallSportApiCommand -> UnitreeSportModeCmd (unitree::robot::go2::SportClient / SportModeCmd) }
function UnitreeSportClient_CallSportApiCommand(cap, seq: QWord; var fields: UnitreeSportModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_unitree_sport_client_call_sport_api_command';
{ Subsystem UnitreeLowLevelMotorClient.PublishLowCmdMotor -> UnitreeLowMotorCmd (unitree_go::msg::dds_::LowCmd_ / MotorCmd_) }
function UnitreeLowLevelMotorClient_PublishLowCmdMotor(cap, seq: QWord; var fields: UnitreeLowMotorCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_unitree_low_level_motor_client_publish_low_cmd_motor';
{ Subsystem UnitreeVuiObstacleClient.ConfigureVuiAndAvoidance -> UnitreeVuiAvoidCmd (unitree::robot::go2::VuiClient / ObstaclesAvoidClient) }
function UnitreeVuiObstacleClient_ConfigureVuiAndAvoidance(cap, seq: QWord; var fields: UnitreeVuiAvoidCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_unitree_vui_obstacle_client_configure_vui_and_avoidance';
{ Subsystem UnitreeBmsTelemetryClient.DecodeBmsAndSportState -> UnitreeBmsSportTelemetry (unitree_go::msg::BmsState / SportModeState) }
function UnitreeBmsTelemetryClient_DecodeBmsAndSportState(cap, seq: QWord; var fields: UnitreeBmsSportTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_unitree_bms_telemetry_client_decode_bms_and_sport_state';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
