--  Complete agilex RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.agilex.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 771;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3566125322;
   Profile_Count           : constant Interfaces.Unsigned_32 := 14;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 20;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 20;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 14;
   Route_Count             : constant Interfaces.Unsigned_32 := 89;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 66;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 23;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_BUNKER_ROS2_0_1_0 : constant Interfaces.Unsigned_32 := 4088204024;
   PROFILE_BUNKER_ROS_0_3_3 : constant Interfaces.Unsigned_32 := 1158266563;
   PROFILE_HUNTER_ROS2_0_0_0 : constant Interfaces.Unsigned_32 := 602953770;
   PROFILE_HUNTER_ROS_0_0_0 : constant Interfaces.Unsigned_32 := 2556491372;
   PROFILE_LIMO_ROS2_0_0_1 : constant Interfaces.Unsigned_32 := 1803409470;
   PROFILE_LIMO_ROS_0_0_0 : constant Interfaces.Unsigned_32 := 2011160489;
   PROFILE_RANGER_ROS2_0_0_1 : constant Interfaces.Unsigned_32 := 3843848140;
   PROFILE_RANGER_ROS_0_1_0 : constant Interfaces.Unsigned_32 := 1994716960;
   PROFILE_SCOUT_MINI_OMNI_ROS_0_3_3 : constant Interfaces.Unsigned_32 := 3115481864;
   PROFILE_SCOUT_ROS2_0_1_0 : constant Interfaces.Unsigned_32 := 2966649747;
   PROFILE_SCOUT_ROS_0_3_3 : constant Interfaces.Unsigned_32 := 3566125322;
   PROFILE_TITAN_ROS_0_1_0 : constant Interfaces.Unsigned_32 := 371417601;
   PROFILE_TRACER_ROS2_0_1_0 : constant Interfaces.Unsigned_32 := 3984242740;
   PROFILE_TRACER_ROS_0_0_0 : constant Interfaces.Unsigned_32 := 1704217659;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTBMSSTATUS : constant Interfaces.Unsigned_32 := 756478153;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE : constant Interfaces.Unsigned_32 := 1403995258;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTSTATUS : constant Interfaces.Unsigned_32 := 1545351409;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT : constant Interfaces.Unsigned_32 := 1571244019;
   WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE : constant Interfaces.Unsigned_32 := 1872740098;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTSTATE : constant Interfaces.Unsigned_32 := 1904982770;
   WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY : constant Interfaces.Unsigned_32 := 1939916691;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE : constant Interfaces.Unsigned_32 := 2430634955;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTMOTORSTATE : constant Interfaces.Unsigned_32 := 3246500489;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTLIGHTCMD : constant Interfaces.Unsigned_32 := 3284720527;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE : constant Interfaces.Unsigned_32 := 3617021779;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED : constant Interfaces.Unsigned_32 := 3741478445;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTDRIVERSTATE : constant Interfaces.Unsigned_32 := 3772078606;
   WIRE_TYPE_SCOUT_MSGS_MSG_SCOUTRSSTATUS : constant Interfaces.Unsigned_32 := 4263365726;
   CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_BREATH : constant Interfaces.Integer_32 := 2;
   CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_OFF : constant Interfaces.Integer_32 := 0;
   CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CONST_ON : constant Interfaces.Integer_32 := 1;
   CONST_SCOUT_MSGS_MSG_SCOUTLIGHTCMD_LIGHT_CUSTOM : constant Interfaces.Integer_32 := 3;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_FRONT : constant Interfaces.Integer_32 := 0;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_LIGHT_ID_REAR : constant Interfaces.Integer_32 := 1;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_LEFT : constant Interfaces.Integer_32 := 1;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_FRONT_RIGHT : constant Interfaces.Integer_32 := 0;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_LEFT : constant Interfaces.Integer_32 := 3;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_MOTOR_ID_REAR_RIGHT : constant Interfaces.Integer_32 := 2;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_NORMAL : constant Interfaces.Integer_32 := 0;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_BASE_STATE_ESTOP : constant Interfaces.Integer_32 := 1;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_RC : constant Interfaces.Integer_32 := 0;
   CONST_SCOUT_MSGS_MSG_SCOUTSTATUS_CONTROL_MODE_CAN : constant Interfaces.Integer_32 := 1;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 6;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 200;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 8;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 8;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 7;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "ScoutBase::Connect";
   First_Native_Group      : constant String := "scout_msgs";
   Agilex_Ctrl_Idle : constant Interfaces.Integer_32 := 0;
   Agilex_Ctrl_Can : constant Interfaces.Integer_32 := 1;
   Agilex_Ctrl_Rc : constant Interfaces.Integer_32 := 2;
   Agilex_Light_Const_On : constant Interfaces.Integer_32 := 1;
   Agilex_Light_Breath : constant Interfaces.Integer_32 := 2;
   Agilex_Park_Off : constant Interfaces.Integer_32 := 0;
   Agilex_Park_On : constant Interfaces.Integer_32 := 1;
   Agilex_Gripper_Enable : constant Interfaces.Integer_32 := 1;
   -- Record AgilexChassisModeCmd: AgileX CAN command mode and parking brake configuration
   type Agilex_Chassis_Mode_Cmd is record
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Park_Brake_Flag : Interfaces.Integer_32;
      Can_Bus_Idx : Interfaces.Integer_32;
      Base_State_Req : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Agilex_Chassis_Mode_Cmd);
   -- Record AgilexTwistArmCmd: Scout chassis SE2 twist or Piper 6-DOF joint setpoint
   type Agilex_Twist_Arm_Cmd is record
      Drive_Mode_Code : Interfaces.Integer_32;
      Arm_Joint_Idx : Interfaces.Integer_32;
      Linear_X_Mm_S : Interfaces.Integer_32;
      Angular_Z_Mrad_S : Interfaces.Integer_32;
      Joint_Pos_Mrad : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Agilex_Twist_Arm_Cmd);
   -- Record AgilexPiperGripperCmd: Piper end-effector width and front/rear lighting control
   type Agilex_Piper_Gripper_Cmd is record
      Gripper_Enable_Flag : Interfaces.Integer_32;
      Stroke_Um : Interfaces.Integer_32;
      Effort_Mn : Interfaces.Integer_32;
      Light_Mode_Code : Interfaces.Integer_32;
      Light_Pct : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Agilex_Piper_Gripper_Cmd);
   -- Record AgilexPlatformTelemetry: Scout BMS battery voltage, chassis velocity, and Piper feedback
   type Agilex_Platform_Telemetry is record
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Bms_Voltage_Mv : Interfaces.Integer_32;
      Bms_Current_Ma : Interfaces.Integer_32;
      Meas_Vel_Mm_S : Interfaces.Integer_32;
      Fault_Code_Word : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Agilex_Platform_Telemetry);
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
   -- Subsystem AgilexChassisModeClient (Agilex_Chassis_Mode_Client): scout_msgs::ScoutControlMode / PiperEnable
   function Agilex_Chassis_Mode_Client_Enable_Can_Control_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_agilex_chassis_mode_client_enable_can_control_mode";
   -- Subsystem AgilexMobilityArmClient (Agilex_Mobility_Arm_Client): scout_msgs::ScoutMotion / PiperJointCtrl
   function Agilex_Mobility_Arm_Client_Send_Motion_Twist_Or_Joint (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_agilex_mobility_arm_client_send_motion_twist_or_joint";
   -- Subsystem AgilexPiperGripperClient (Agilex_Piper_Gripper_Client): scout_msgs::ScoutLightCmd / PiperGripperCtrl
   function Agilex_Piper_Gripper_Client_Set_Gripper_And_Lights (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_agilex_piper_gripper_client_set_gripper_and_lights";
   -- Subsystem AgilexPlatformTelemetryClient (Agilex_Platform_Telemetry_Client): scout_msgs::ScoutBmsStatus
   function Agilex_Platform_Telemetry_Client_Decode_Bms_And_Motion (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_agilex_platform_telemetry_client_decode_bms_and_motion";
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
