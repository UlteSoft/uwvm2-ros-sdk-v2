{ WROS Pascal platform bridge for nvidia-isaac-sim (uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1) }
{ Default version: 262656, profile: 3884460128 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: NVIDIA Isaac Sim OmniGraph ROS2 Bridge SDK (8 DOF @ 240 Hz) }
{ Official native_method[0]: SimulationContext::play; MuJoCo: nv_humanoid.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 240;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 28;
  WrosMujocoNv = 27;
  WrosMujocoNu = 21;
  WrosMujocoDirectSteps = 128;
  IsaacSimTimelineStop = 0;
  IsaacSimTimelinePlay = 1;
  IsaacSimTimelinePause = 2;
  IsaacSimCtrlPosition = 1;
  IsaacSimCtrlVelocity = 2;
  IsaacSimSensorRgbd = 1;
  IsaacSimPhysxGpu = 1;
  IsaacSimStepOk = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  IsaacSimStepModeCmd = record
    TimelineStateCode: LongInt;
    PhysxGpuBit: LongInt;
    PhysicsDtUs: LongInt;
    SubstepsCnt: LongInt;
    StepFramesCnt: LongInt;
  end;
  IsaacSimArticulationCmd = record
    DriveModeCode: LongInt;
    JointIndex: LongInt;
    TargetPosMrad: LongInt;
    TargetVelMradS: LongInt;
    MaxEffortMnm: LongInt;
  end;
  IsaacSimSensorRigCmd = record
    RtxLidarEnable: LongInt;
    RgbdCameraEnable: LongInt;
    RenderWidthPx: LongInt;
    RenderHeightPx: LongInt;
    PublishFpsHz: LongInt;
  end;
  IsaacSimPhysicsTelemetry = record
    TimelineStateCode: LongInt;
    SimSec: LongInt;
    SimSubsecUs: LongInt;
    PhysxStepUs: LongInt;
    ActiveContacts: LongInt;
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
{ Subsystem IsaacSimTimelineClient.SetSimulationTimeline -> IsaacSimStepModeCmd (simulation_interfaces::srv::SetSimulationState / StepSimulation) }
function IsaacSimTimelineClient_SetSimulationTimeline(cap, seq: QWord; var fields: IsaacSimStepModeCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_isaac_sim_timeline_client_set_simulation_timeline';
{ Subsystem IsaacSimArticulationClient.CommandArticulationJoints -> IsaacSimArticulationCmd (omni.isaac.ros2_bridge / JointStateCmd) }
function IsaacSimArticulationClient_CommandArticulationJoints(cap, seq: QWord; var fields: IsaacSimArticulationCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_isaac_sim_articulation_client_command_articulation_joints';
{ Subsystem IsaacSimSensorCaptureClient.ConfigureRtxSensorRig -> IsaacSimSensorRigCmd (omni.isaac.sensor.RtxLidar / Camera) }
function IsaacSimSensorCaptureClient_ConfigureRtxSensorRig(cap, seq: QWord; var fields: IsaacSimSensorRigCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig';
{ Subsystem IsaacSimPhysicsTelemetryClient.DecodeSimClockTelemetry -> IsaacSimPhysicsTelemetry (rosgraph_msgs::msg::Clock) }
function IsaacSimPhysicsTelemetryClient_DecodeSimClockTelemetry(cap, seq: QWord; var fields: IsaacSimPhysicsTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
