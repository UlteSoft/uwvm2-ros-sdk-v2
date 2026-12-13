{ WROS Pascal platform bridge for ros2 (uwvm_ros_v2.platform_extension.ros2.v1) }
{ Default version: 131072, profile: 1436092777 }
{ WireTypes=1, Profiles=2, Records=16, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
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
    TransitionId: Integer;
    TargetStateId: Integer;
    IntraProcessBit: Integer;
    ExecutorThreads: Integer;
    LivelinessMs: Integer;
  end;
  Ros2QosPublishCmd = record
    ReliabilityCode: Integer;
    DurabilityCode: Integer;
    HistoryDepth: Integer;
    DeadlineMs: Integer;
    DurationSec: Integer;
  end;
  Ros2ActionGoalCmd = record
    GoalOpCode: Integer;
    UuidTagHi: Integer;
    FeedbackRateHz: Integer;
    TimeoutMs: Integer;
    CancelAllBit: Integer;
  end;
  Ros2ExecutorTelemetry = record
    LifecycleStateId: Integer;
    DurSec: Integer;
    DurSubsecUs: Integer;
    QosDeadlineMissed: Integer;
    ExecutorJitterUs: Integer;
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
{ Subsystem Ros2LifecycleNodeClient.TriggerLifecycleTransition -> Ros2LifecycleTransitionCmd (rclcpp_lifecycle::LifecycleNode::trigger_transition) }
{ Subsystem Ros2QosPublisherClient.PublishWithQosProfile -> Ros2QosPublishCmd (rclcpp::Publisher::publish / rclcpp::QoS) }
{ Subsystem Ros2ActionServiceClient.SendGoalOrCancelAction -> Ros2ActionGoalCmd (rclcpp_action::Client::async_send_goal) }
{ Subsystem Ros2ExecutorTelemetryClient.ReadDurationAndQosMetrics -> Ros2ExecutorTelemetry (builtin_interfaces::msg::Duration / rclcpp::Executor) }
