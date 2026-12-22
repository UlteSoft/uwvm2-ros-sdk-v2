{ WROS Pascal platform bridge for leju (uwvm_ros_v2.platform_extension.leju.v1) }
{ Default version: 65536, profile: 1738202912 }
{ WireTypes=1, Profiles=2, Records=17, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: Leju Robotics Kuavo Humanoid SDK (kuavo-ros2 / kuavo) (28 DOF @ 500 Hz) }
{ Official native_method[0]: KuavoRobot::init; MuJoCo: kuavo_solver/robot-descriptions/waists/biped_waist_7gen/mjcf/biped_waist.xml }
const
  WrosDomainDof = 28;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 15;
  WrosMujocoNv = 13;
  WrosMujocoNu = 3;
  WrosMujocoDirectSteps = 128;
  KuavoPhasePassive = 0;
  KuavoPhaseStand = 1;
  KuavoPhaseTrotWalk = 2;
  KuavoPhaseArmTraj = 3;
  KuavoArmModeAuto = 2;
  KuavoHandSideLeft = 0;
  KuavoHandSideRight = 1;
  KuavoBmsNormal = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  KuavoPhaseModeCmd = record
    GaitPhaseCode: LongInt;
    ArmCtrlMode: LongInt;
    ChassisEnableBit: LongInt;
    CalibZeroBit: LongInt;
    WatchdogMs: LongInt;
  end;
  KuavoWholeBodyJointCmd = record
    JointSlotIdx: LongInt;
    QDesMrad: LongInt;
    DqDesMradS: LongInt;
    CmdVxMmS: LongInt;
    CmdWzMradS: LongInt;
  end;
  KuavoDexHandHeadCmd = record
    HandSideCode: LongInt;
    FingerMask: LongInt;
    GraspPermille: LongInt;
    HeadYawMrad: LongInt;
    HeadPitchMrad: LongInt;
  end;
  KuavoHumanoidTelemetry = record
    GaitPhaseCode: LongInt;
    PackVoltageMv: LongInt;
    BattSocPct: LongInt;
    JointQMrad: LongInt;
    TempMaxMc: LongInt;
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
{ Subsystem KuavoPhaseLifecycleClient.ChangeGaitPhaseAndArmMode -> KuavoPhaseModeCmd (kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch) }
function KuavoPhaseLifecycleClient_ChangeGaitPhaseAndArmMode(cap, seq: QWord; var fields: KuavoPhaseModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode';
{ Subsystem KuavoWholeBodyMotionClient.PublishWholeBodyCmd -> KuavoWholeBodyJointCmd (kuavo_msgs::msg::jointCmd / sensorsData) }
function KuavoWholeBodyMotionClient_PublishWholeBodyCmd(cap, seq: QWord; var fields: KuavoWholeBodyJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuavo_whole_body_motion_client_publish_whole_body_cmd';
{ Subsystem KuavoDexHandHeadClient.ControlDexHandAndHead -> KuavoDexHandHeadCmd (kuavo_msgs::msg::robotHandPosition / headMotion) }
function KuavoDexHandHeadClient_ControlDexHandAndHead(cap, seq: QWord; var fields: KuavoDexHandHeadCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuavo_dex_hand_head_client_control_dex_hand_and_head';
{ Subsystem KuavoHumanoidTelemetryClient.ReadBatteryAndSensors -> KuavoHumanoidTelemetry (kuavo_msgs::msg::BatteryInfo / sensorsData) }
function KuavoHumanoidTelemetryClient_ReadBatteryAndSensors(cap, seq: QWord; var fields: KuavoHumanoidTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_kuavo_humanoid_telemetry_client_read_battery_and_sensors';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
