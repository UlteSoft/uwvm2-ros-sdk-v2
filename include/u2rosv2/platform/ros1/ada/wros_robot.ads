--  Complete ros1 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.ros1.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 69376;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 2787983830;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 20;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_NOETIC_1_15_0 : constant Interfaces.Unsigned_32 := 2787983830;
   WIRE_TYPE_STD_MSGS_TIME : constant Interfaces.Unsigned_32 := 1;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_PENDING : constant Interfaces.Integer_32 := 0;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_ACTIVE : constant Interfaces.Integer_32 := 1;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_PREEMPTED : constant Interfaces.Integer_32 := 2;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_SUCCEEDED : constant Interfaces.Integer_32 := 3;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_ABORTED : constant Interfaces.Integer_32 := 4;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_REJECTED : constant Interfaces.Integer_32 := 5;
   CONST_ROSCPP_TRANSPORTHINTS_TCP_NODELAY : constant Interfaces.Integer_32 := 1;
   CONST_STD_MSGS_TIME_TIME_WIRE_BYTES : constant Interfaces.Integer_32 := 8;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLING : constant Interfaces.Integer_32 := 7;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_RECALLED : constant Interfaces.Integer_32 := 8;
   CONST_ACTIONLIB_MSGS_GOALSTATUS_LOST : constant Interfaces.Integer_32 := 9;
   CONST_ROSCPP_TRANSPORTHINTS_UDP_UNRELIABLE : constant Interfaces.Integer_32 := 2;
   CONST_STD_MSGS_DURATION_DURATION_WIRE_BYTES : constant Interfaces.Integer_32 := 8;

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
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 6;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "ros::init";
   First_Native_Group      : constant String := "roscpp";
   Ros1_Node_Stopped : constant Interfaces.Integer_32 := 0;
   Ros1_Node_Spinning : constant Interfaces.Integer_32 := 1;
   Ros1_Tcp_Nodelay : constant Interfaces.Integer_32 := 1;
   Ros1_Latch_True : constant Interfaces.Integer_32 := 1;
   Ros1_Goal_Pending : constant Interfaces.Integer_32 := 0;
   Ros1_Goal_Active : constant Interfaces.Integer_32 := 1;
   Ros1_Goal_Succeeded : constant Interfaces.Integer_32 := 3;
   Ros1_Param_Found : constant Interfaces.Integer_32 := 1;
   -- Record Ros1NodeLifecycleCmd: ROS 1 NodeHandle init, spin rate, and parameter server setup
   type Ros1_Node_Lifecycle_Cmd is record
      Spin_Mode_Code : Interfaces.Integer_32;
      Spin_Rate_Hz : Interfaces.Integer_32;
      Tcp_Nodelay_Bit : Interfaces.Integer_32;
      Param_Cache_Kb : Interfaces.Integer_32;
      Master_Poll_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros1_Node_Lifecycle_Cmd);
   -- Record Ros1TopicPublishCmd: ROS 1 roscpp Publisher queue, latch, and header stamp packet
   type Ros1_Topic_Publish_Cmd is record
      Queue_Size_Msgs : Interfaces.Integer_32;
      Latch_Flag_Bit : Interfaces.Integer_32;
      Header_Seq_Num : Interfaces.Integer_32;
      Stamp_Sec : Interfaces.Integer_32;
      Stamp_Subsec_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros1_Topic_Publish_Cmd);
   -- Record Ros1ServiceGoalCmd: ROS 1 ServiceClient call and actionlib SimpleGoal command
   type Ros1_Service_Goal_Cmd is record
      Rpc_Kind_Code : Interfaces.Integer_32;
      Goal_Id_Num : Interfaces.Integer_32;
      Wait_Timeout_Ms : Interfaces.Integer_32;
      Persistent_Bit : Interfaces.Integer_32;
      Preempt_Req_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros1_Service_Goal_Cmd);
   -- Record Ros1MasterGraphTelemetry: ROS 1 std_msgs/Time clock and node connection telemetry
   type Ros1_Master_Graph_Telemetry is record
      Node_State_Code : Interfaces.Integer_32;
      Time_Sec : Interfaces.Integer_32;
      Time_Subsec_Us : Interfaces.Integer_32;
      Sub_Count : Interfaces.Integer_32;
      Dropped_Msgs : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros1_Master_Graph_Telemetry);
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
   -- Subsystem Ros1NodeHandleClient (Ros1_Node_Handle_Client): ros::NodeHandle / ros::Rate
   function Ros1_Node_Handle_Client_Init_Node_Handle_And_Rate (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros1_node_handle_client_init_node_handle_and_rate";
   -- Subsystem Ros1TopicPublisherClient (Ros1_Topic_Publisher_Client): ros::Publisher::publish
   function Ros1_Topic_Publisher_Client_Publish_Ros1_Message (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros1_topic_publisher_client_publish_ros1_message";
   -- Subsystem Ros1ServiceActionClient (Ros1_Service_Action_Client): ros::ServiceClient::call / actionlib::SimpleActionClient
   function Ros1_Service_Action_Client_Call_Service_Or_Action_Goal (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros1_service_action_client_call_service_or_action_goal";
   -- Subsystem Ros1GraphTelemetryClient (Ros1_Graph_Telemetry_Client): std_msgs/Time / ros::master
   function Ros1_Graph_Telemetry_Client_Decode_Ros1_Time_And_Stats (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros1_graph_telemetry_client_decode_ros1_time_and_stats";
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
