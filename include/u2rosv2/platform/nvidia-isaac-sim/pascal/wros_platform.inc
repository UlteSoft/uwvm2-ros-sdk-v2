{ WROS Pascal platform bridge for nvidia-isaac-sim (uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1) }
{ Default version: 262656, profile: 3884460128 }
{ WireTypes=1, Profiles=1, Records=19, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    TimelineStateCode: Integer;
    PhysxGpuBit: Integer;
    PhysicsDtUs: Integer;
    SubstepsCnt: Integer;
    StepFramesCnt: Integer;
  end;
  IsaacSimArticulationCmd = record
    DriveModeCode: Integer;
    JointIndex: Integer;
    TargetPosMrad: Integer;
    TargetVelMradS: Integer;
    MaxEffortMnm: Integer;
  end;
  IsaacSimSensorRigCmd = record
    RtxLidarEnable: Integer;
    RgbdCameraEnable: Integer;
    RenderWidthPx: Integer;
    RenderHeightPx: Integer;
    PublishFpsHz: Integer;
  end;
  IsaacSimPhysicsTelemetry = record
    TimelineStateCode: Integer;
    SimSec: Integer;
    SimSubsecUs: Integer;
    PhysxStepUs: Integer;
    ActiveContacts: Integer;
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
{ Subsystem IsaacSimTimelineClient.SetSimulationTimeline -> IsaacSimStepModeCmd (simulation_interfaces::srv::SetSimulationState / StepSimulation) }
{ Subsystem IsaacSimArticulationClient.CommandArticulationJoints -> IsaacSimArticulationCmd (omni.isaac.ros2_bridge / JointStateCmd) }
{ Subsystem IsaacSimSensorCaptureClient.ConfigureRtxSensorRig -> IsaacSimSensorRigCmd (omni.isaac.sensor.RtxLidar / Camera) }
{ Subsystem IsaacSimPhysicsTelemetryClient.DecodeSimClockTelemetry -> IsaacSimPhysicsTelemetry (rosgraph_msgs::msg::Clock) }
