--  Complete nvidia RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.nvidia.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 196864;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 4155559655;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 19;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_ISAAC_NOVA_3_1_0 : constant Interfaces.Unsigned_32 := 4155559655;
   WIRE_TYPE_ISAAC_ROS_NOVA_INTERFACES_ENCODERTICKS : constant Interfaces.Unsigned_32 := 1;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PTP_LOCKED : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_PHC_READY : constant Interfaces.Integer_32 := 2;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_LEFT : constant Interfaces.Integer_32 := 0;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_ENCODERTICKS_WHEEL_RIGHT : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_NOMINAL : constant Interfaces.Integer_32 := 0;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_WARN : constant Interfaces.Integer_32 := 1;
   CONST_NAV2_CONTROLLER_NAV_CMD_AUTONOMOUS : constant Interfaces.Integer_32 := 2;
   CONST_ISAAC_ROS_SEGWAY_RMP_RMP_ENABLE_MOTORS : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_NOVADIAGNOSTICS_ORIN_THERMAL_CRIT : constant Interfaces.Integer_32 := 2;
   CONST_ISAAC_ROS_NOVA_INTERFACES_MSG_CORRELATEDTIMESTAMP_SYNC_HOLDOVER : constant Interfaces.Integer_32 := 3;
   CONST_ISAAC_ROS_SEGWAY_RMP_RMP_DISABLE_MOTORS : constant Interfaces.Integer_32 := 0;
   CONST_NAV2_CONTROLLER_NAV_CMD_TELEOP : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_NOVA_NOVA_CARTER_DOF : constant Interfaces.Integer_32 := 2;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 4;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 100;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 15;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 14;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 8;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "NovaNode::OnConfigure";
   First_Native_Group      : constant String := "isaac_ros_nova_interfaces";
   Nova_State_Unconfigured : constant Interfaces.Integer_32 := 1;
   Nova_State_Active : constant Interfaces.Integer_32 := 3;
   Nova_Nav_Teleop : constant Interfaces.Integer_32 := 1;
   Nova_Nav_Autonomous : constant Interfaces.Integer_32 := 2;
   Nova_Hawk_Sync_On : constant Interfaces.Integer_32 := 1;
   Nova_Lidar_Xt32 : constant Interfaces.Integer_32 := 2;
   Nova_Correlate_Ok : constant Interfaces.Integer_32 := 0;
   Nova_Fault_None : constant Interfaces.Integer_32 := 0;
   -- Record NovaLifecycleModeCmd: Nova Orin platform lifecycle & Segway RMP power enable
   type Nova_Lifecycle_Mode_Cmd is record
      Lifecycle_Req_Code : Interfaces.Integer_32;
      Nav_Mode_Code : Interfaces.Integer_32;
      Rmp_Drive_Enable : Interfaces.Integer_32;
      Sensor_Rig_Mask : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nova_Lifecycle_Mode_Cmd);
   -- Record NovaChassisNavCmd: Nova Carter SE2 navigation velocity command
   type Nova_Chassis_Nav_Cmd is record
      Cmd_Priority_Code : Interfaces.Integer_32;
      Vx_Mm_S : Interfaces.Integer_32;
      Vy_Mm_S : Interfaces.Integer_32;
      Wz_Mrad_S : Interfaces.Integer_32;
      Wheel_Limit_Rpm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nova_Chassis_Nav_Cmd);
   -- Record NovaSensorSyncCmd: Nova Hawk stereo camera / Hesai LiDAR PTP trigger configuration
   type Nova_Sensor_Sync_Cmd is record
      Sync_Enable_Bit : Interfaces.Integer_32;
      Hawk_Fps_Hz : Interfaces.Integer_32;
      Lidar_Hz : Interfaces.Integer_32;
      Ptp_Offset_Us : Interfaces.Integer_32;
      Exposure_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nova_Sensor_Sync_Cmd);
   -- Record NovaHealthTelemetry: Nova EncoderTicks, correlated timestamp, and Orin thermal health
   type Nova_Health_Telemetry is record
      Platform_State_Code : Interfaces.Integer_32;
      Left_Ticks_Delta : Interfaces.Integer_32;
      Right_Ticks_Delta : Interfaces.Integer_32;
      Correlate_Err_Us : Interfaces.Integer_32;
      Orin_Temp_Mc : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nova_Health_Telemetry);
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
   -- Subsystem NovaSystemLifecycleClient (Nova_System_Lifecycle_Client): nova_preflight_checker / isaac_ros_nova
   function Nova_System_Lifecycle_Client_Activate_Nova_Manager (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nova_system_lifecycle_client_activate_nova_manager";
   -- Subsystem NovaOdometryNavClient (Nova_Odometry_Nav_Client): isaac_ros_segway_rmp / nav2_controller
   function Nova_Odometry_Nav_Client_Send_Carter_Twist_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nova_odometry_nav_client_send_carter_twist_command";
   -- Subsystem NovaHawkSensorSyncClient (Nova_Hawk_Sensor_Sync_Client): isaac_ros_nova::CorrelatedTimestampDriver
   function Nova_Hawk_Sensor_Sync_Client_Configure_Hawk_Ptp_Sync (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nova_hawk_sensor_sync_client_configure_hawk_ptp_sync";
   -- Subsystem NovaHealthTelemetryClient (Nova_Health_Telemetry_Client): isaac_ros_nova_interfaces::msg::EncoderTicks
   function Nova_Health_Telemetry_Client_Decode_Encoder_Ticks (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nova_health_telemetry_client_decode_encoder_ticks";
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
