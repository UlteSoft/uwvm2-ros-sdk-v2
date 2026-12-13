{ WROS Pascal platform bridge for ros (uwvm_ros_v2.platform_extension.ros.v1) }
{ Default version: 131072, profile: 2483816442 }
{ WireTypes=1, Profiles=2, Records=16, Constants=13, Routes=6 (feedback=2, command=4), RtOps=0; C exports: wros_plat_agp_page_count, wros_plat_route_role, wros_plat_submit_command_seq, wros_plat_submit_feedback_seq, wros_plat_encode_observation_wire }
{ Vendor Domain SDK: ROS 1 <-> ROS 2 Cross-Generation Common Bridge SDK (8 DOF @ 200 Hz) }
{ Official native_method[0]: BridgeFactory::create_bridge; MuJoCo: scene.xml }
const
  WrosDomainDof = 8;
  WrosDomainControlHz = 200;
  WrosMujocoSubmitBytes = 288;
  WrosMujocoResultBytes = 40;
  WrosMujocoStatusOutOfRange = 13;
  WrosMujocoNq = 7;
  WrosMujocoNv = 7;
  WrosMujocoNu = 7;
  WrosMujocoDirectSteps = 128;
  RosBridgeInactive = 0;
  RosBridgeRos1ToRos2 = 1;
  RosBridgeRos2ToRos1 = 2;
  RosBridgeBidirectional = 3;
  RosQosReliable = 1;
  RosQosBestEffort = 2;
  RosTfStatic = 1;
  RosTfDynamic = 0;
type
  WrosMujocoBuf = array [0..511] of Char;
  RosBridgeRouteModeCmd = record
    BridgeDirCode: Integer;
    QosReliability: Integer;
    LatchDurability: Integer;
    QueueDepth: Integer;
    BridgeChannelId: Integer;
  end;
  RosTf2TransformFrameCmd = record
    TfStaticBit: Integer;
    QuatXMilli: Integer;
    QuatYMilli: Integer;
    QuatZMilli: Integer;
    QuatWMilli: Integer;
  end;
  RosRelayTopicCmd = record
    TopicHashMod: Integer;
    PayloadCapBytes: Integer;
    BigEndianBit: Integer;
    RmwWrapBit: Integer;
    ThrottleHz: Integer;
  end;
  RosBridgeTelemetry = record
    BridgeDirCode: Integer;
    TxMsgCount: Integer;
    DropCount: Integer;
    TranscodeLatUs: Integer;
    ClockSkewUs: Integer;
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
{ Subsystem RosBridgeLifecycleClient.ConfigureBridgeDirection -> RosBridgeRouteModeCmd (ros1_bridge::DynamicBridgeFactory) }
{ Subsystem RosTf2TransformClient.BroadcastTransformQuaternion -> RosTf2TransformFrameCmd (tf2_ros::TransformBroadcaster / geometry_msgs::Quaternion) }
{ Subsystem RosRelayChannelClient.TranscodeAndRelayTopic -> RosRelayTopicCmd (topic_tools::Relay / ros1_bridge::Convert) }
{ Subsystem RosBridgeTelemetryClient.DecodeBridgeHealth -> RosBridgeTelemetry (tf2_msgs::TFMessage / BridgeMetrics) }
