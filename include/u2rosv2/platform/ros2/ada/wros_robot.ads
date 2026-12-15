--  Complete ros2 RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.ros2.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131072;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1436092777;
   Profile_Count           : constant Interfaces.Unsigned_32 := 4;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 6;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 21;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 17;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 13;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_HUMBLE_2_0_0 : constant Interfaces.Unsigned_32 := 3154917560;
   PROFILE_JAZZY_2_0_0 : constant Interfaces.Unsigned_32 := 1436092777;
   PROFILE_KHI_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 2383469745;
   PROFILE_MELFA_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 1090713434;
   WIRE_TYPE_BUILTIN_INTERFACES_DURATION : constant Interfaces.Unsigned_32 := 1;
   WIRE_TYPE_KHI_MSGS_MSG_ACTUALCURRENT : constant Interfaces.Unsigned_32 := 391925530;
   WIRE_TYPE_KHI_MSGS_MSG_ERRORINFO : constant Interfaces.Unsigned_32 := 1673698667;
   WIRE_TYPE_MELFA_MSGS_MSG_CONTROLMODE : constant Interfaces.Unsigned_32 := 3875915072;
   WIRE_TYPE_MELFA_MSGS_MSG_CONTROLLERTYPE : constant Interfaces.Unsigned_32 := 3450438218;
   WIRE_TYPE_MELFA_MSGS_MSG_GPIOSTATE : constant Interfaces.Unsigned_32 := 1865653082;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_UNCONFIGURED : constant Interfaces.Integer_32 := 1;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_INACTIVE : constant Interfaces.Integer_32 := 2;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_ACTIVE : constant Interfaces.Integer_32 := 3;
   CONST_LIFECYCLE_MSGS_MSG_STATE_PRIMARY_STATE_FINALIZED : constant Interfaces.Integer_32 := 4;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CONFIGURE : constant Interfaces.Integer_32 := 1;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_ACTIVATE : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING : constant Interfaces.Integer_32 := 2;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED : constant Interfaces.Integer_32 := 4;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_DEACTIVATE : constant Interfaces.Integer_32 := 4;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_CLEANUP : constant Interfaces.Integer_32 := 2;
   CONST_LIFECYCLE_MSGS_MSG_TRANSITION_TRANSITION_UNCONFIGURED_SHUTDOWN : constant Interfaces.Integer_32 := 5;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED : constant Interfaces.Integer_32 := 6;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 13;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 13;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 8;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "rclcpp::Node::create_publisher";
   First_Native_Group      : constant String := "rclcpp";
   Ros2_Lc_Unconfigured : constant Interfaces.Integer_32 := 1;
   Ros2_Lc_Inactive : constant Interfaces.Integer_32 := 2;
   Ros2_Lc_Active : constant Interfaces.Integer_32 := 3;
   Ros2_Lc_Finalized : constant Interfaces.Integer_32 := 4;
   Ros2_Qos_System_Default : constant Interfaces.Integer_32 := 0;
   Ros2_Qos_Sensor_Data : constant Interfaces.Integer_32 := 1;
   Ros2_Qos_Reliable : constant Interfaces.Integer_32 := 1;
   Ros2_Action_Executing : constant Interfaces.Integer_32 := 2;
   -- Record Ros2LifecycleTransitionCmd: rclcpp_lifecycle::LifecycleNode state & executor transition
   type Ros2_Lifecycle_Transition_Cmd is record
      Transition_Id : Interfaces.Integer_32;
      Target_State_Id : Interfaces.Integer_32;
      Intra_Process_Bit : Interfaces.Integer_32;
      Executor_Threads : Interfaces.Integer_32;
      Liveliness_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros2_Lifecycle_Transition_Cmd);
   -- Record Ros2QosPublishCmd: ROS 2 QoS reliability/durability/deadline publish frame
   type Ros2_Qos_Publish_Cmd is record
      Reliability_Code : Interfaces.Integer_32;
      Durability_Code : Interfaces.Integer_32;
      History_Depth : Interfaces.Integer_32;
      Deadline_Ms : Interfaces.Integer_32;
      Duration_Sec : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros2_Qos_Publish_Cmd);
   -- Record Ros2ActionGoalCmd: ROS 2 rclcpp_action Goal UUID, Cancel, and Service call
   type Ros2_Action_Goal_Cmd is record
      Goal_Op_Code : Interfaces.Integer_32;
      Uuid_Tag_Hi : Interfaces.Integer_32;
      Feedback_Rate_Hz : Interfaces.Integer_32;
      Timeout_Ms : Interfaces.Integer_32;
      Cancel_All_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros2_Action_Goal_Cmd);
   -- Record Ros2ExecutorTelemetry: ROS 2 builtin_interfaces/Duration, callback jitter, and QoS stats
   type Ros2_Executor_Telemetry is record
      Lifecycle_State_Id : Interfaces.Integer_32;
      Dur_Sec : Interfaces.Integer_32;
      Dur_Subsec_Us : Interfaces.Integer_32;
      Qos_Deadline_Missed : Interfaces.Integer_32;
      Executor_Jitter_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ros2_Executor_Telemetry);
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
   -- Subsystem Ros2LifecycleNodeClient (Ros2_Lifecycle_Node_Client): rclcpp_lifecycle::LifecycleNode::trigger_transition
   function Ros2_Lifecycle_Node_Client_Trigger_Lifecycle_Transition (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros2_lifecycle_node_client_trigger_lifecycle_transition";
   -- Subsystem Ros2QosPublisherClient (Ros2_Qos_Publisher_Client): rclcpp::Publisher::publish / rclcpp::QoS
   function Ros2_Qos_Publisher_Client_Publish_With_Qos_Profile (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros2_qos_publisher_client_publish_with_qos_profile";
   -- Subsystem Ros2ActionServiceClient (Ros2_Action_Service_Client): rclcpp_action::Client::async_send_goal
   function Ros2_Action_Service_Client_Send_Goal_Or_Cancel_Action (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros2_action_service_client_send_goal_or_cancel_action";
   -- Subsystem Ros2ExecutorTelemetryClient (Ros2_Executor_Telemetry_Client): builtin_interfaces::msg::Duration / rclcpp::Executor
   function Ros2_Executor_Telemetry_Client_Read_Duration_And_Qos_Metrics (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ros2_executor_telemetry_client_read_duration_and_qos_metrics";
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
