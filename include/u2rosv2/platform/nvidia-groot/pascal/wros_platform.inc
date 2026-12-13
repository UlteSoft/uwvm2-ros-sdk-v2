{ WROS Pascal platform bridge for nvidia-groot (uwvm_ros_v2.platform_extension.nvidia-groot.v1) }
{ Default version: 65536, profile: 3366076661 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: NVIDIA Isaac GR00T N1 Foundation VLA Policy SDK (16 DOF @ 100 Hz) }
{ Official native_method[0]: Gr00tPolicy::load_from_pretrained; MuJoCo: scene.xml }
const
  WrosDomainDof = 16;
  WrosDomainControlHz = 100;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 36;
  WrosMujocoNv = 35;
  WrosMujocoNu = 29;
  WrosMujocoDirectSteps = 128;
  GrootPolicyIdle = 0;
  GrootPolicyWarmup = 1;
  GrootPolicyInfer = 2;
  GrootEmbodimentGr1 = 1;
  GrootEmbodimentFranka = 2;
  GrootDiffusionSteps4 = 4;
  GrootChunkReady = 1;
  GrootSafetyClampOn = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  GrootPolicyConfigCmd = record
    PolicyModeCode: Integer;
    EmbodimentId: Integer;
    DenoisingSteps: Integer;
    ActionHorizon: Integer;
    SafetyClampBit: Integer;
  end;
  GrootActionChunkCmd = record
    HorizonStepIdx: Integer;
    DofChannelIdx: Integer;
    DeltaQMrad: Integer;
    EefVelMmS: Integer;
    ConfidencePermille: Integer;
  end;
  GrootObservationTokenCmd = record
    CameraRigMask: Integer;
    ImgWidthPx: Integer;
    ImgHeightPx: Integer;
    ProprioDim: Integer;
    PromptHashId: Integer;
  end;
  GrootInferenceTelemetry = record
    PolicyStateCode: Integer;
    InferLatencyUs: Integer;
    ActiveHorizonLen: Integer;
    ProprioQMrad: Integer;
    ClampTriggeredBit: Integer;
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
{ Subsystem GrootPolicyLifecycleClient.LoadAndWarmupPolicy -> GrootPolicyConfigCmd (gr00t.model.policy.Gr00tPolicy) }
{ Subsystem GrootActionChunkClient.ValidateAndDispatchActionChunk -> GrootActionChunkCmd (gr00t.model.policy.Gr00tPolicy.get_action) }
{ Subsystem GrootObservationTokenClient.EncodeMultiModalObservation -> GrootObservationTokenCmd (gr00t.data.embodiment_tags / observation.state) }
{ Subsystem GrootInferenceTelemetryClient.MonitorPolicyLatency -> GrootInferenceTelemetry (gr00t.eval.service.RobotInferenceClient) }
