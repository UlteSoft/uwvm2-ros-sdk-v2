--  Complete ros RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.ros.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131072;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 2483816442;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 16;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_COMMON_2_0_0 : constant Interfaces.Unsigned_32 := 2483816442;
   PROFILE_ROS1_1_15_0 : constant Interfaces.Unsigned_32 := 3097326217;
   WIRE_TYPE_GEOMETRY_MSGS_QUATERNION : constant Interfaces.Unsigned_32 := 1;
   CONST_ROS1_BRIDGE_BRIDGE_ROS1_TO_ROS2 : constant Interfaces.Integer_32 := 1;
   CONST_ROS1_BRIDGE_BRIDGE_ROS2_TO_ROS1 : constant Interfaces.Integer_32 := 2;
   CONST_ROS1_BRIDGE_BRIDGE_BIDIRECTIONAL : constant Interfaces.Integer_32 := 3;
   CONST_GEOMETRY_MSGS_MSG_QUATERNION_QUATERNION_BYTES : constant Interfaces.Integer_32 := 32;
   CONST_TF2_ROS_TF_STATIC_TRUE : constant Interfaces.Integer_32 := 1;
   CONST_TF2_ROS_TF_STATIC_FALSE : constant Interfaces.Integer_32 := 0;
   CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_CHARGING : constant Interfaces.Integer_32 := 1;
   CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_TRUE : constant Interfaces.Integer_32 := 1;
   CONST_GEOMETRY_MSGS_MSG_POSE_POSE_BYTES : constant Interfaces.Integer_32 := 56;
   CONST_GEOMETRY_MSGS_MSG_TRANSFORM_TRANSFORM_BYTES : constant Interfaces.Integer_32 := 56;
   CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_DISCHARGING : constant Interfaces.Integer_32 := 2;
   CONST_SENSOR_MSGS_MSG_BATTERYSTATE_POWER_SUPPLY_STATUS_FULL : constant Interfaces.Integer_32 := 4;
   CONST_STD_SRVS_SRV_SETBOOL_SUCCESS_FALSE : constant Interfaces.Integer_32 := 0;

   function Version return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_version";
   function Profile return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_profile";
   function Recode_Observation (Src : System.Address; N : Interfaces.C.size_t;
      Dst : System.Address; Cap : Interfaces.C.size_t; Reading : Interfaces.C.int;
      Bits : Interfaces.Unsigned_64) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_recode_observation";
   function Verify_Robot_Client return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_robot";
   function Verify_Agp return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_agp";
   function Verify_Parity return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_parity";
   function Agp_Page_Count (Total_Len : Interfaces.Unsigned_64; Page_Cap : Interfaces.Unsigned_32) return Interfaces.Unsigned_64
     with Import, Convention => C, External_Name => "wros_plat_agp_page_count";
   Domain_Dof              : constant Interfaces.Unsigned_32 := 8;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 200;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 7;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "BridgeFactory::create_bridge";
   First_Native_Group      : constant String := "geometry_msgs";
   Ros_Bridge_Inactive : constant Interfaces.Integer_32 := 0;
   Ros_Bridge_Ros1_To_Ros2 : constant Interfaces.Integer_32 := 1;
   Ros_Bridge_Ros2_To_Ros1 : constant Interfaces.Integer_32 := 2;
   Ros_Bridge_Bidirectional : constant Interfaces.Integer_32 := 3;
   Ros_Qos_Reliable : constant Interfaces.Integer_32 := 1;
   Ros_Qos_Best_Effort : constant Interfaces.Integer_32 := 2;
   Ros_Tf_Static : constant Interfaces.Integer_32 := 1;
   Ros_Tf_Dynamic : constant Interfaces.Integer_32 := 0;
   -- Record RosBridgeRouteModeCmd: Cross-generation ROS1/ROS2 bridge direction & QoS bridging policy
   type Ros_Bridge_Route_Mode_Cmd is record
      Bridge_Dir_Code : Interfaces.Integer_32;
      Qos_Reliability : Interfaces.Integer_32;
      Latch_Durability : Interfaces.Integer_32;
      Queue_Depth : Interfaces.Integer_32;
      Bridge_Channel_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros_Bridge_Route_Mode_Cmd);
   -- Record RosTf2TransformFrameCmd: ROS common geometry_msgs/TransformStamped orientation & offset
   type Ros_Tf2_Transform_Frame_Cmd is record
      Tf_Static_Bit : Interfaces.Integer_32;
      Quat_X_Milli : Interfaces.Integer_32;
      Quat_Y_Milli : Interfaces.Integer_32;
      Quat_Z_Milli : Interfaces.Integer_32;
      Quat_W_Milli : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros_Tf2_Transform_Frame_Cmd);
   -- Record RosRelayTopicCmd: ROS common topic relay & cross-wire CDR/ROS1 transcode rule
   type Ros_Relay_Topic_Cmd is record
      Topic_Hash_Mod : Interfaces.Integer_32;
      Payload_Cap_Bytes : Interfaces.Integer_32;
      Big_Endian_Bit : Interfaces.Integer_32;
      Rmw_Wrap_Bit : Interfaces.Integer_32;
      Throttle_Hz : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros_Relay_Topic_Cmd);
   -- Record RosBridgeTelemetry: ROS bridge bridged message counter, drop count, and TF lag telemetry
   type Ros_Bridge_Telemetry is record
      Bridge_Dir_Code : Interfaces.Integer_32;
      Tx_Msg_Count : Interfaces.Integer_32;
      Drop_Count : Interfaces.Integer_32;
      Transcode_Lat_Us : Interfaces.Integer_32;
      Clock_Skew_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros_Bridge_Telemetry);
   function Domain_Dof_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_dof";
   function Domain_Hz_Query return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dom_control_hz";
   function Verify_Domain_Workflow return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_domain_workflow";
   function Has_First_Native_Method return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_first_native_method";
   function Has_Native_Method_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_method_n";
   function Has_Native_Group_N (Name : System.Address; Len : Interfaces.C.size_t) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_has_native_group_n";
   function Mujoco_Admit_Target_Mrad (Angle_Mrad : Interfaces.Integer_32) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_admit_target_mrad";
   function Mujoco_Compute_Pd_Milli (Target_Mrad, Qpos_Mrad, Qvel_Mrad_S : Interfaces.Integer_32) return Interfaces.Integer_32
     with Import, Convention => C, External_Name => "wros_plat_mujoco_compute_pd_milli";
   function Mujoco_Encode_Driver_Submit (Seq, Deadline_Ns : Interfaces.Unsigned_64; Angle_Mrad : Interfaces.Integer_32; Dst : System.Address; Cap : Interfaces.C.size_t) return Interfaces.C.size_t
     with Import, Convention => C, External_Name => "wros_plat_mujoco_encode_driver_submit";
   function Mujoco_Decode_Driver_Result (Frame : System.Address; Len : Interfaces.C.size_t; Status_Out, Body_Len_Out, Seq_Out : System.Address) return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_mujoco_decode_driver_result";
   function Verify_Mujoco_Protocol return Interfaces.C.int
     with Import, Convention => C, External_Name => "wros_plat_verify_mujoco_protocol";
   -- Subsystem RosBridgeLifecycleClient (Ros_Bridge_Lifecycle_Client): ros1_bridge::DynamicBridgeFactory
   function Ros_Bridge_Lifecycle_Client_Configure_Bridge_Direction (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros_bridge_lifecycle_client_configure_bridge_direction";
   -- Subsystem RosTf2TransformClient (Ros_Tf2_Transform_Client): tf2_ros::TransformBroadcaster / geometry_msgs::Quaternion
   function Ros_Tf2_Transform_Client_Broadcast_Transform_Quaternion (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros_tf2_transform_client_broadcast_transform_quaternion";
   -- Subsystem RosRelayChannelClient (Ros_Relay_Channel_Client): topic_tools::Relay / ros1_bridge::Convert
   function Ros_Relay_Channel_Client_Transcode_And_Relay_Topic (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros_relay_channel_client_transcode_and_relay_topic";
   -- Subsystem RosBridgeTelemetryClient (Ros_Bridge_Telemetry_Client): tf2_msgs::TFMessage / BridgeMetrics
   function Ros_Bridge_Telemetry_Client_Decode_Bridge_Health (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros_bridge_telemetry_client_decode_bridge_health";
   function wros_plat_encode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_encode_at";
   function wros_plat_decode_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_decode_at";
   function wros_plat_feedback_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_submit_at";
   function wros_plat_feedback_take_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_feedback_take_at";
   function wros_plat_command_submit_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_submit_at";
   function wros_plat_command_result_at (Key : Interfaces.Unsigned_64; Memory : Interfaces.Unsigned_32;
      Req, N, Dst, Capacity, Written : Interfaces.Unsigned_64) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_command_result_at";
end Wros_Robot;
