--  Complete trossen RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.trossen.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 2513120984;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 19;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_INTERBOTIX_ROS2_2_0_0 : constant Interfaces.Unsigned_32 := 3548952230;
   PROFILE_INTERBOTIX_1_0_0 : constant Interfaces.Unsigned_32 := 2513120984;
   WIRE_TYPE_INTERBOTIX_XS_MSGS_JOINTTEMPS : constant Interfaces.Unsigned_32 := 1;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_POSITION : constant Interfaces.Integer_32 := 0;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_EXT_POSITION : constant Interfaces.Integer_32 := 1;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_VELOCITY : constant Interfaces.Integer_32 := 2;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_PWM : constant Interfaces.Integer_32 := 3;
   CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_GROUP : constant Interfaces.Integer_32 := 0;
   CONST_INTERBOTIX_XS_MSGS_SRV_TORQUEENABLE_CMD_TYPE_SINGLE : constant Interfaces.Integer_32 := 1;
   CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_SHUTDOWN_TEMP_C : constant Interfaces.Integer_32 := 80;
   CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_DEFAULT_PWM : constant Interfaces.Integer_32 := 250;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT : constant Interfaces.Integer_32 := 4;
   CONST_INTERBOTIX_XS_MSGS_SRV_OPERATINGMODES_MODE_CURRENT_POS : constant Interfaces.Integer_32 := 5;
   CONST_INTERBOTIX_XS_MSGS_MSG_JOINTTEMPS_WARN_TEMP_C : constant Interfaces.Integer_32 := 70;
   CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MIN_PWM : constant Interfaces.Integer_32 := 150;
   CONST_INTERBOTIX_XS_MSGS_MSG_JOINTSINGLECOMMAND_GRIPPER_MAX_PWM : constant Interfaces.Integer_32 := 350;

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
   First_Native_Method     : constant String := "InterbotixManipulatorXS::start_robot";
   First_Native_Group      : constant String := "interbotix_xs_msgs";
   Interbotix_Op_Position : constant Interfaces.Integer_32 := 0;
   Interbotix_Op_Ext_Position : constant Interfaces.Integer_32 := 1;
   Interbotix_Op_Velocity : constant Interfaces.Integer_32 := 2;
   Interbotix_Op_Pwm : constant Interfaces.Integer_32 := 3;
   Interbotix_Torque_On : constant Interfaces.Integer_32 := 1;
   Interbotix_Torque_Off : constant Interfaces.Integer_32 := 0;
   Interbotix_Gripper_Release : constant Interfaces.Integer_32 := 0;
   Interbotix_Gripper_Grasp : constant Interfaces.Integer_32 := 1;
   -- Record InterbotixOperatingModeCmd: Interbotix OperatingModes service and TorqueEnable command
   type Interbotix_Operating_Mode_Cmd is record
      Cmd_Target_Type : Interfaces.Integer_32;
      Operating_Mode : Interfaces.Integer_32;
      Torque_Enable_Bit : Interfaces.Integer_32;
      Profile_Vel_Ms : Interfaces.Integer_32;
      Profile_Acc_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Interbotix_Operating_Mode_Cmd);
   -- Record InterbotixJointGroupCmd: Interbotix JointGroupCommand multi-axis target radians
   type Interbotix_Joint_Group_Cmd is record
      Group_Idx : Interfaces.Integer_32;
      Joint_Idx : Interfaces.Integer_32;
      Angle_Mrad : Interfaces.Integer_32;
      Moving_Time_Ms : Interfaces.Integer_32;
      Accel_Time_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Interbotix_Joint_Group_Cmd);
   -- Record InterbotixGripperPwmCmd: Interbotix WidowX/ViperX PWM gripper grasp/release command
   type Interbotix_Gripper_Pwm_Cmd is record
      Gripper_Mode_Code : Interfaces.Integer_32;
      Pwm_Cmd_Ticks : Interfaces.Integer_32;
      Delay_Ms : Interfaces.Integer_32;
      Pressure_Permille : Interfaces.Integer_32;
      Sleep_Pose_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Interbotix_Gripper_Pwm_Cmd);
   -- Record InterbotixArmTelemetry: Interbotix JointTemps (celsius) and servo load telemetry
   type Interbotix_Arm_Telemetry is record
      Joint_Count : Interfaces.Integer_32;
      Waist_Temp_C : Interfaces.Integer_32;
      Shoulder_Temp_C : Interfaces.Integer_32;
      Meas_Q_Mrad : Interfaces.Integer_32;
      Torque_Enabled_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Interbotix_Arm_Telemetry);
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
   -- Subsystem InterbotixModeConfigClient (Interbotix_Mode_Config_Client): interbotix_xs_msgs::srv::OperatingModes / TorqueEnable
   function Interbotix_Mode_Config_Client_Set_Operating_Mode_And_Torque (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_interbotix_mode_config_client_set_operating_mode_and_torque";
   -- Subsystem InterbotixJointGroupClient (Interbotix_Joint_Group_Client): interbotix_xs_msgs::msg::JointGroupCommand
   function Interbotix_Joint_Group_Client_Publish_Joint_Group_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_interbotix_joint_group_client_publish_joint_group_command";
   -- Subsystem InterbotixGripperPwmClient (Interbotix_Gripper_Pwm_Client): interbotix_xs_msgs::msg::JointSingleCommand
   function Interbotix_Gripper_Pwm_Client_Actuate_Gripper_Pwm (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_interbotix_gripper_pwm_client_actuate_gripper_pwm";
   -- Subsystem InterbotixArmTelemetryClient (Interbotix_Arm_Telemetry_Client): interbotix_xs_msgs::msg::JointTemps
   function Interbotix_Arm_Telemetry_Client_Read_Joint_Temps_And_Loads (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_interbotix_arm_telemetry_client_read_joint_temps_and_loads";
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
