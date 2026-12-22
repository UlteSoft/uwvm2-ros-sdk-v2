{ WROS Pascal platform bridge for nvidia-groot (uwvm_ros_v2.platform_extension.nvidia-groot.v1) }
{ Default version: 65536, profile: 3366076661 }
{ WireTypes=1, Profiles=1, Records=18, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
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
    PolicyModeCode: LongInt;
    EmbodimentId: LongInt;
    DenoisingSteps: LongInt;
    ActionHorizon: LongInt;
    SafetyClampBit: LongInt;
  end;
  GrootActionChunkCmd = record
    HorizonStepIdx: LongInt;
    DofChannelIdx: LongInt;
    DeltaQMrad: LongInt;
    EefVelMmS: LongInt;
    ConfidencePermille: LongInt;
  end;
  GrootObservationTokenCmd = record
    CameraRigMask: LongInt;
    ImgWidthPx: LongInt;
    ImgHeightPx: LongInt;
    ProprioDim: LongInt;
    PromptHashId: LongInt;
  end;
  GrootInferenceTelemetry = record
    PolicyStateCode: LongInt;
    InferLatencyUs: LongInt;
    ActiveHorizonLen: LongInt;
    ProprioQMrad: LongInt;
    ClampTriggeredBit: LongInt;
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
{ Subsystem GrootPolicyLifecycleClient.LoadAndWarmupPolicy -> GrootPolicyConfigCmd (gr00t.model.policy.Gr00tPolicy) }
function GrootPolicyLifecycleClient_LoadAndWarmupPolicy(cap, seq: QWord; var fields: GrootPolicyConfigCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy';
{ Subsystem GrootActionChunkClient.ValidateAndDispatchActionChunk -> GrootActionChunkCmd (gr00t.model.policy.Gr00tPolicy.get_action) }
function GrootActionChunkClient_ValidateAndDispatchActionChunk(cap, seq: QWord; var fields: GrootActionChunkCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk';
{ Subsystem GrootObservationTokenClient.EncodeMultiModalObservation -> GrootObservationTokenCmd (gr00t.data.embodiment_tags / observation.state) }
function GrootObservationTokenClient_EncodeMultiModalObservation(cap, seq: QWord; var fields: GrootObservationTokenCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_groot_observation_token_client_encode_multi_modal_observation';
{ Subsystem GrootInferenceTelemetryClient.MonitorPolicyLatency -> GrootInferenceTelemetry (gr00t.eval.service.RobotInferenceClient) }
function GrootInferenceTelemetryClient_MonitorPolicyLatency(cap, seq: QWord; var fields: GrootInferenceTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_groot_inference_telemetry_client_monitor_policy_latency';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
