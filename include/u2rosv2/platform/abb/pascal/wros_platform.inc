{ WROS Pascal platform bridge for abb (uwvm_ros_v2.platform_extension.abb.v1) }
{ Default version: 1280, profile: 66756009 }
{ WireTypes=3, Profiles=2, Records=139, Constants=127, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: ABB RobotWare abb_libegm + abb_librws (6 DOF @ 250 Hz) }
{ Official native_method[0]: Channel::getMechanicalUnitGroupName; MuJoCo: abb_irb1200_support/urdf/irb1200_5_90.xacro }
const
  WrosDomainDof = 6;
  WrosDomainControlHz = 250;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 0;
  WrosMujocoDirectSteps = 128;
  AbbRwsOpmodeInit = 0;
  AbbRwsOpmodeAuto = 1;
  AbbRwsOpmodeManualReduced = 2;
  AbbEgmStateStopped = 0;
  AbbEgmStateRunning = 2;
  AbbMotorsOff = 0;
  AbbMotorsOn = 1;
  AbbRapidExecRunning = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  AbbRwsStateCmd = record
    OpModeCode: Integer;
    MotorsState: Integer;
    RapidExecFlag: Integer;
    SmAddinState: Integer;
    MechUnitIdx: Integer;
  end;
  AbbEgmJointCmd = record
    EgmChannelIdx: Integer;
    AxisIndex: Integer;
    JointTargetMdeg: Integer;
    SpeedRefMdegS: Integer;
    CondMinMs: Integer;
  end;
  AbbRapidIoCmd = record
    SignalPortIdx: Integer;
    DigitalOutVal: Integer;
    AnalogMvOut: Integer;
    RapidTaskIdx: Integer;
    SymbolTagId: Integer;
  end;
  AbbEgmControllerTelemetry = record
    CtrlModeCode: Integer;
    EgmUtilPct: Integer;
    AxisPosMdeg: Integer;
    AxisVelMdegS: Integer;
    MotorsOnBit: Integer;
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
{ Subsystem AbbRwsStateMachineClient.SetAutoMotorsAndRapid -> AbbRwsStateCmd (abb::rws::RWSStateMachineInterface::services) }
{ Subsystem AbbEgmGuidanceClient.SendEgmJointReference -> AbbEgmJointCmd (abb::egm::EGMControllerInterface::write) }
{ Subsystem AbbRapidIoClient.WriteSignalAndSymbol -> AbbRapidIoCmd (abb::rws::RWSInterface::setIOSignal) }
{ Subsystem AbbControllerMonitorClient.MonitorControllerState -> AbbEgmControllerTelemetry (abb::egm::EGMControllerInterface::read) }
