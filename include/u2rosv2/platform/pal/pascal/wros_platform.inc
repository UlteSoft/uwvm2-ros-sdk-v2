{ WROS Pascal platform bridge for pal (uwvm_ros_v2.platform_extension.pal.v1) }
{ Default version: 3840, profile: 3372065317 }
{ WireTypes=1, Profiles=2, Records=18, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: PAL Robotics TIAGo / TALOS SDK (pal_msgs + play_motion) (14 DOF @ 200 Hz) }
{ Official native_method[0]: PlayMotionClient::sendGoal; MuJoCo: scene_motor.xml }
const
  WrosDomainDof = 14;
  WrosDomainControlHz = 200;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 29;
  WrosMujocoNv = 28;
  WrosMujocoNu = 14;
  WrosMujocoDirectSteps = 128;
  PalChargeFull = 5;
  PalChargeHigh = 4;
  PalChargeMedium = 3;
  PalChargeLow = 2;
  PalMotionStopped = 0;
  PalMotionActive = 2;
  PalGripperOpen = 1;
  PalTtsEn = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  PalPlayMotionModeCmd = record
    MotionPresetCode: LongInt;
    SkipPlanningBit: LongInt;
    ControllerSlotIdx: LongInt;
    ActivateCtrlBit: LongInt;
    WatchdogMs: LongInt;
  end;
  PalWholeBodyJointCmd = record
    GroupIdx: LongInt;
    JointIdx: LongInt;
    TorsoLiftMm: LongInt;
    ArmQMrad: LongInt;
    BaseVxMmS: LongInt;
  end;
  PalGripperSpeechCmd = record
    GripperOpCode: LongInt;
    FingerGapUm: LongInt;
    EffortMn: LongInt;
    TtsPhraseId: LongInt;
    HeadTiltMrad: LongInt;
  end;
  PalControllerTelemetry = record
    ChargeLevelCode: LongInt;
    BattVoltageMv: LongInt;
    TorsoMeasMm: LongInt;
    ArmMeasMrad: LongInt;
    EstopActiveBit: LongInt;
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
{ Subsystem PalMotionManagerClient.ExecutePlayMotionPreset -> PalPlayMotionModeCmd (play_motion2_msgs::action::PlayMotion2 / ControllerManager) }
function PalMotionManagerClient_ExecutePlayMotionPreset(cap, seq: QWord; var fields: PalPlayMotionModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_pal_motion_manager_client_execute_play_motion_preset';
{ Subsystem PalWholeBodyTrajClient.SendTorsoAndArmGoal -> PalWholeBodyJointCmd (control_msgs::action::FollowJointTrajectory) }
function PalWholeBodyTrajClient_SendTorsoAndArmGoal(cap, seq: QWord; var fields: PalWholeBodyJointCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_pal_whole_body_traj_client_send_torso_and_arm_goal';
{ Subsystem PalGripperTtsClient.CommandGripperAndTts -> PalGripperSpeechCmd (pal_interaction_msgs::action::Tts / GripperCommand) }
function PalGripperTtsClient_CommandGripperAndTts(cap, seq: QWord; var fields: PalGripperSpeechCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_pal_gripper_tts_client_command_gripper_and_tts';
{ Subsystem PalDiagnosticsClient.ReadBatteryAndDiagnostics -> PalControllerTelemetry (pal_device_msgs::msg::BatteryState) }
function PalDiagnosticsClient_ReadBatteryAndDiagnostics(cap, seq: QWord; var fields: PalControllerTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_pal_diagnostics_client_read_battery_and_diagnostics';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
