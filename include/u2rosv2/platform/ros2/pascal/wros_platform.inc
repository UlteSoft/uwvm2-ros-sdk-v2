{ WROS Pascal platform bridge for ros2 (uwvm_ros_v2.platform_extension.ros2.v1) }
{ Default version: 131072, profile: 1436092777 }
{ WireTypes=6, Profiles=4, Records=21, Constants=13, Routes=17 (feedback=13, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
function wros_plat_recode_observation(src: Pointer; n: SizeUInt; dst: Pointer; cap: SizeUInt; reading: LongInt; bits: QWord): SizeUInt; cdecl; external;
{ Vendor Domain SDK: ROS 2 Jazzy rclcpp / Lifecycle & QoS SDK (8 DOF @ 500 Hz) }
{ Official native_method[0]: rclcpp::Node::create_publisher; MuJoCo: scene.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 500;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 13;
  WrosMujocoNv = 13;
  WrosMujocoNu = 8;
  WrosMujocoDirectSteps = 128;
  Ros2LcUnconfigured = 1;
  Ros2LcInactive = 2;
  Ros2LcActive = 3;
  Ros2LcFinalized = 4;
  Ros2QosSystemDefault = 0;
  Ros2QosSensorData = 1;
  Ros2QosReliable = 1;
  Ros2ActionExecuting = 2;
type
  WrosMujocoBuf = array [0..511] of Char;
  Ros2LifecycleTransitionCmd = record
    TransitionId: LongInt;
    TargetStateId: LongInt;
    IntraProcessBit: LongInt;
    ExecutorThreads: LongInt;
    LivelinessMs: LongInt;
  end;
  Ros2QosPublishCmd = record
    ReliabilityCode: LongInt;
    DurabilityCode: LongInt;
    HistoryDepth: LongInt;
    DeadlineMs: LongInt;
    DurationSec: LongInt;
  end;
  Ros2ActionGoalCmd = record
    GoalOpCode: LongInt;
    UuidTagHi: LongInt;
    FeedbackRateHz: LongInt;
    TimeoutMs: LongInt;
    CancelAllBit: LongInt;
  end;
  Ros2ExecutorTelemetry = record
    LifecycleStateId: LongInt;
    DurSec: LongInt;
    DurSubsecUs: LongInt;
    QosDeadlineMissed: LongInt;
    ExecutorJitterUs: LongInt;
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
{ Subsystem Ros2LifecycleNodeClient.TriggerLifecycleTransition -> Ros2LifecycleTransitionCmd (rclcpp_lifecycle::LifecycleNode::trigger_transition) }
function Ros2LifecycleNodeClient_TriggerLifecycleTransition(cap, seq: QWord; var fields: Ros2LifecycleTransitionCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ros2_lifecycle_node_client_trigger_lifecycle_transition';
{ Subsystem Ros2QosPublisherClient.PublishWithQosProfile -> Ros2QosPublishCmd (rclcpp::Publisher::publish / rclcpp::QoS) }
function Ros2QosPublisherClient_PublishWithQosProfile(cap, seq: QWord; var fields: Ros2QosPublishCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ros2_qos_publisher_client_publish_with_qos_profile';
{ Subsystem Ros2ActionServiceClient.SendGoalOrCancelAction -> Ros2ActionGoalCmd (rclcpp_action::Client::async_send_goal) }
function Ros2ActionServiceClient_SendGoalOrCancelAction(cap, seq: QWord; var fields: Ros2ActionGoalCmd; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ros2_action_service_client_send_goal_or_cancel_action';
{ Subsystem Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics -> Ros2ExecutorTelemetry (builtin_interfaces::msg::Duration / rclcpp::Executor) }
function Ros2ExecutorTelemetryClient_ReadDurationAndQosMetrics(cap, seq: QWord; var fields: Ros2ExecutorTelemetry; dst: Pointer; dcap: SizeUInt; var written: QWord): LongWord; cdecl; external name 'wros_plat_ros2_executor_telemetry_client_read_duration_and_qos_metrics';
function wros_plat_encode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_decode_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_feedback_take_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_submit_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
function wros_plat_command_result_at(key: QWord; memory: LongWord; req, n, dst, capacity, written: QWord): LongWord; cdecl; external;
