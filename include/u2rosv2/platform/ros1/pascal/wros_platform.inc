{ WROS Pascal platform bridge for ros1 (uwvm_ros_v2.platform_extension.ros1.v1) }
{ Default version: 69376, profile: 2787983830 }
{ WireTypes=1, Profiles=1, Records=20, Constants=13, Routes=3 (feedback=1, command=2), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: ROS 1 Noetic roscpp NodeHandle SDK (8 DOF @ 200 Hz) }
{ Official native_method[0]: ros::init; MuJoCo: scene.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 200;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 6;
  WrosMujocoNv = 6;
  WrosMujocoNu = 6;
  WrosMujocoDirectSteps = 128;
  Ros1NodeStopped = 0;
  Ros1NodeSpinning = 1;
  Ros1TcpNodelay = 1;
  Ros1LatchTrue = 1;
  Ros1GoalPending = 0;
  Ros1GoalActive = 1;
  Ros1GoalSucceeded = 3;
  Ros1ParamFound = 1;
type
  WrosMujocoBuf = array [0..511] of Char;
  Ros1NodeLifecycleCmd = record
    SpinModeCode: Integer;
    SpinRateHz: Integer;
    TcpNodelayBit: Integer;
    ParamCacheKb: Integer;
    MasterPollMs: Integer;
  end;
  Ros1TopicPublishCmd = record
    QueueSizeMsgs: Integer;
    LatchFlagBit: Integer;
    HeaderSeqNum: Integer;
    StampSec: Integer;
    StampSubsecUs: Integer;
  end;
  Ros1ServiceGoalCmd = record
    RpcKindCode: Integer;
    GoalIdNum: Integer;
    WaitTimeoutMs: Integer;
    PersistentBit: Integer;
    PreemptReqBit: Integer;
  end;
  Ros1MasterGraphTelemetry = record
    NodeStateCode: Integer;
    TimeSec: Integer;
    TimeSubsecUs: Integer;
    SubCount: Integer;
    DroppedMsgs: Integer;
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
{ Subsystem Ros1NodeHandleClient.InitNodeHandleAndRate -> Ros1NodeLifecycleCmd (ros::NodeHandle / ros::Rate) }
{ Subsystem Ros1TopicPublisherClient.PublishRos1Message -> Ros1TopicPublishCmd (ros::Publisher::publish) }
{ Subsystem Ros1ServiceActionClient.CallServiceOrActionGoal -> Ros1ServiceGoalCmd (ros::ServiceClient::call / actionlib::SimpleActionClient) }
{ Subsystem Ros1GraphTelemetryClient.DecodeRos1TimeAndStats -> Ros1MasterGraphTelemetry (std_msgs/Time / ros::master) }
