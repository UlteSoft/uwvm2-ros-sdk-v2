{ WROS Pascal platform bridge for limx (uwvm_ros_v2.platform_extension.limx.v1) }
{ Default version: 65536, profile: 1313700722 }
{ WireTypes=1, Profiles=2, Records=18, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: LimX Dynamics Tron1 / PointFoot C++ & ROS2 SDK (12 DOF @ 1000 Hz) }
{ Official native_method[0]: PointFoot::getInstance; MuJoCo: xml/robot.xml }
const
  WrosDomainDof = 12;
  WrosDomainControlHz = 1000;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 13;
  WrosMujocoNv = 12;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  LimxModeIdle = 0;
  LimxModeStand = 1;
  LimxModeWalk = 2;
  LimxModeDamping = 3;
  LimxMotorKpActive = 1;
  LimxPerceptFlat = 0;
  LimxPerceptStairs = 1;
  LimxImuCalibOk = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  LimxLocomotionModeCmd = record
    LocoModeCode: Integer;
    PerceptModeCode: Integer;
    MotorEnableBit: Integer;
    StandHeightMm: Integer;
    WatchdogMs: Integer;
  end;
  LimxPointFootMotorCmd = record
    LegSlotIdx: Integer;
    MotorIdx: Integer;
    QDesMrad: Integer;
    DqDesMradS: Integer;
    TauFfMnm: Integer;
  end;
  LimxSensorCalibCmd = record
    CalibActionCode: Integer;
    HeightGridHz: Integer;
    ImuRateHz: Integer;
    FrameWidthCells: Integer;
    DiagVerboseBit: Integer;
  end;
  LimxDiagnosticTelemetry = record
    LocoModeCode: Integer;
    EstHeightMm: Integer;
    ImuPitchMrad: Integer;
    BattVoltageMv: Integer;
    DiagFaultMask: Integer;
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
{ Subsystem LimxStandLifecycleClient.SwitchLocomotionMode -> LimxLocomotionModeCmd (limxsdk::PointFoot::subscribeRobotCmd / switchMode) }
{ Subsystem LimxLowLevelMotorClient.PublishRobotCmd -> LimxPointFootMotorCmd (limxsdk::PointFoot::publishRobotCmd) }
{ Subsystem LimxImuCalibrationClient.TriggerPerceptionAndCalib -> LimxSensorCalibCmd (limxsdk::msg::perception_msgs::HeightEstimateCmd) }
{ Subsystem LimxDiagnosticTelemetryClient.DecodeHeightAndDiag -> LimxDiagnosticTelemetry (limxsdk::msg::perception_msgs::HeightEstimateResult) }
