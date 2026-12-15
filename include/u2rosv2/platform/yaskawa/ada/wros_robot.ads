--  Complete yaskawa RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.yaskawa.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 512;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 2733954916;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 19;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_MOTOROS2_0_2_0 : constant Interfaces.Unsigned_32 := 2733954916;
   WIRE_TYPE_MOTOROS2_INTERFACES_ERRORINFO : constant Interfaces.Unsigned_32 := 1;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_READY : constant Interfaces.Integer_32 := 0;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_UNSPECIFIED : constant Interfaces.Integer_32 := 1;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ALARM : constant Interfaces.Integer_32 := 2;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_HOLD : constant Interfaces.Integer_32 := 4;
   CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_SUCCESS : constant Interfaces.Integer_32 := 0;
   CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_BUSY : constant Interfaces.Integer_32 := 1;
   CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_NOT_IN_REMOTE : constant Interfaces.Integer_32 := 1027;
   CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_OK : constant Interfaces.Integer_32 := 0;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_ESTOP : constant Interfaces.Integer_32 := 8;
   CONST_MOTOROS2_INTERFACES_MSG_MOTIONREADY_NOT_READY_SERVO_OFF : constant Interfaces.Integer_32 := 16;
   CONST_MOTOROS2_INTERFACES_MSG_QUEUERESULTENUM_QUEUE_INVALID_DATA : constant Interfaces.Integer_32 := 2;
   CONST_MOTOROS2_INTERFACES_MSG_ERRORINFO_ERR_INVALID_FRAME : constant Interfaces.Integer_32 := 1028;
   CONST_MOTOROS2_INTERFACES_SRV_STARTTRAJMODE_RESULT_NOT_READY : constant Interfaces.Integer_32 := 1;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 250;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 0;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "MotoRos2::Init";
   First_Native_Group      : constant String := "motoros2_interfaces";
   Motoros2_Ready_Code : constant Interfaces.Integer_32 := 0;
   Motoros2_Servos_On : constant Interfaces.Integer_32 := 1;
   Motoros2_Traj_Active : constant Interfaces.Integer_32 := 1;
   Motoros2_Traj_Abort : constant Interfaces.Integer_32 := 2;
   Motoros2_Err_Not_Ready : constant Interfaces.Integer_32 := 1027;
   Motoros2_Io_Input : constant Interfaces.Integer_32 := 0;
   Motoros2_Io_Output : constant Interfaces.Integer_32 := 1;
   Motoros2_Group_R1 : constant Interfaces.Integer_32 := 0;
   -- Record MotoRos2TrajModeCmd: MotoROS2 StartTrajMode, StopTrajMode, and ResetError command
   type Moto_Ros2_Traj_Mode_Cmd is record
      Traj_Mode_Op : Interfaces.Integer_32;
      Servo_Enable_Bit : Interfaces.Integer_32;
      Motion_Group_Idx : Interfaces.Integer_32;
      Clear_Alarm_Bit : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Moto_Ros2_Traj_Mode_Cmd);
   -- Record MotoRos2JointTrajPtCmd: 250Hz MotoROS2 FollowJointTrajectory point increment command
   type Moto_Ros2_Joint_Traj_Pt_Cmd is record
      Group_Idx : Interfaces.Integer_32;
      Joint_Idx : Interfaces.Integer_32;
      Pos_Mrad : Interfaces.Integer_32;
      Vel_Mrad_S : Interfaces.Integer_32;
      Time_From_Start_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Moto_Ros2_Joint_Traj_Pt_Cmd);
   -- Record MotoRos2SingleIoCmd: MotoROS2 ReadSingleIO / WriteSingleIO and Register R/W
   type Moto_Ros2_Single_Io_Cmd is record
      Io_Write_Bit : Interfaces.Integer_32;
      Io_Address : Interfaces.Integer_32;
      Io_Byte_Val : Interfaces.Integer_32;
      Group_Io_Width : Interfaces.Integer_32;
      Register_Val : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Moto_Ros2_Single_Io_Cmd);
   -- Record MotoRos2ControllerTelemetry: MotoROS2 ErrorInfo code, MotionReady, and servo telemetry
   type Moto_Ros2_Controller_Telemetry is record
      Motion_Ready_Bit : Interfaces.Integer_32;
      Error_Code : Interfaces.Integer_32;
      Servos_On_Bit : Interfaces.Integer_32;
      Meas_Q_Mrad : Interfaces.Integer_32;
      Teach_Pendant_Mode : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Moto_Ros2_Controller_Telemetry);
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
   -- Subsystem MotoRos2ServoModeClient (Moto_Ros2_Servo_Mode_Client): motoros2_interfaces::srv::StartTrajMode / StopTrajMode
   function Moto_Ros2_Servo_Mode_Client_Start_Trajectory_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_moto_ros2_servo_mode_client_start_trajectory_mode";
   -- Subsystem MotoRos2TrajQueueClient (Moto_Ros2_Traj_Queue_Client): control_msgs::action::FollowJointTrajectory
   function Moto_Ros2_Traj_Queue_Client_Send_Joint_Trajectory_Point (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_moto_ros2_traj_queue_client_send_joint_trajectory_point";
   -- Subsystem MotoRos2IoRegisterClient (Moto_Ros2_Io_Register_Client): motoros2_interfaces::srv::WriteSingleIO / WriteMRegister
   function Moto_Ros2_Io_Register_Client_Write_Single_Io_Address (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_moto_ros2_io_register_client_write_single_io_address";
   -- Subsystem MotoRos2StatusTelemetryClient (Moto_Ros2_Status_Telemetry_Client): motoros2_interfaces::msg::ErrorInfo / MotionReady
   function Moto_Ros2_Status_Telemetry_Client_Decode_Error_Info_And_Status (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_moto_ros2_status_telemetry_client_decode_error_info_and_status";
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
