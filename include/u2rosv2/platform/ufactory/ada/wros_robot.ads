--  Complete ufactory RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.ufactory.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 740312003;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 20;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_XARM_ROS2_2_0_0 : constant Interfaces.Unsigned_32 := 2924500240;
   PROFILE_XARM_ROS_1_0_0 : constant Interfaces.Unsigned_32 := 740312003;
   WIRE_TYPE_XARM_MSGS_IOSTATE : constant Interfaces.Unsigned_32 := 1;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_POS_TRAJ : constant Interfaces.Integer_32 := 0;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_SERVO_J : constant Interfaces.Integer_32 := 1;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_TEACH_J : constant Interfaces.Integer_32 := 2;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_VEL : constant Interfaces.Integer_32 := 5;
   CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SPORT : constant Interfaces.Integer_32 := 1;
   CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_READY : constant Interfaces.Integer_32 := 2;
   CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_STOP : constant Interfaces.Integer_32 := 4;
   CONST_XARM_MSGS_MSG_IOSTATE_DIGITAL_PORT_COUNT : constant Interfaces.Integer_32 := 8;
   CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_PAUSE : constant Interfaces.Integer_32 := 3;
   CONST_XARM_MSGS_MSG_ROBOTMSG_STATE_SYS_ERROR : constant Interfaces.Integer_32 := 5;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_CART_LINEAR : constant Interfaces.Integer_32 := 4;
   CONST_XARM_MSGS_MSG_ROBOTMSG_MODE_JOG : constant Interfaces.Integer_32 := 6;
   CONST_XARM_MSGS_MSG_IOSTATE_CGPIO_INPUT_COUNT : constant Interfaces.Integer_32 := 16;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 7;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 250;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 6;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "XArmAPI::motion_enable";
   First_Native_Group      : constant String := "xarm_msgs";
   Xarm_Mode_Pos_Traj : constant Interfaces.Integer_32 := 0;
   Xarm_Mode_Servo_J : constant Interfaces.Integer_32 := 1;
   Xarm_Mode_Joint_Teach : constant Interfaces.Integer_32 := 2;
   Xarm_Mode_Cart_Vel : constant Interfaces.Integer_32 := 5;
   Xarm_State_Sport : constant Interfaces.Integer_32 := 1;
   Xarm_State_Ready : constant Interfaces.Integer_32 := 2;
   Xarm_State_Stop : constant Interfaces.Integer_32 := 4;
   Xarm_Err_None : constant Interfaces.Integer_32 := 0;
   -- Record XArmAxisStateModeCmd: xArm motion_enable, set_mode(0..6), set_state, and clean_error
   type X_Arm_Axis_State_Mode_Cmd is record
      Motion_Enable_Bit : Interfaces.Integer_32;
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Robot_State_Req : Interfaces.Integer_32;
      Clean_Error_Bit : Interfaces.Integer_32;
      Axis_Dof_Cnt : Interfaces.Integer_32;
   end record;
   pragma Convention (C, X_Arm_Axis_State_Mode_Cmd);
   -- Record XArmServoJointCmd: 250Hz xArm set_servo_angle_j / set_servo_angle command
   type X_Arm_Servo_Joint_Cmd is record
      Servo_Stream_Bit : Interfaces.Integer_32;
      Axis_Index : Interfaces.Integer_32;
      Angle_Mdeg : Interfaces.Integer_32;
      Speed_Mdeg_S : Interfaces.Integer_32;
      Acc_Mdeg_S2 : Interfaces.Integer_32;
   end record;
   pragma Convention (C, X_Arm_Servo_Joint_Cmd);
   -- Record XArmGripperIoCmd: xArm BIO/Controller GPIO output and Gripper position/speed command
   type X_Arm_Gripper_Io_Cmd is record
      Gripper_Enable_Bit : Interfaces.Integer_32;
      Gripper_Pos_Ticks : Interfaces.Integer_32;
      Gripper_Speed_Ticks : Interfaces.Integer_32;
      Tgpio_Do_Mask : Interfaces.Integer_32;
      Cgpio_Do_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, X_Arm_Gripper_Io_Cmd);
   -- Record XArmRealtimeTelemetry: xArm IOState, error code, and real-time joint angle telemetry
   type X_Arm_Realtime_Telemetry is record
      Err_Code : Interfaces.Integer_32;
      Warn_Code : Interfaces.Integer_32;
      Digital_Io_Word : Interfaces.Integer_32;
      Meas_Q_Mdeg : Interfaces.Integer_32;
      Collision_Sens : Interfaces.Integer_32;
   end record;
   pragma Convention (C, X_Arm_Realtime_Telemetry);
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
   -- Subsystem XArmMotionStateClient (X_Arm_Motion_State_Client): xarm_msgs::srv::SetInt16 / Call
   function X_Arm_Motion_State_Client_Enable_And_Configure_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_x_arm_motion_state_client_enable_and_configure_mode";
   -- Subsystem XArmServoMotionClient (X_Arm_Servo_Motion_Client): xarm_msgs::srv::MoveJoint
   function X_Arm_Servo_Motion_Client_Send_Servo_Joint_Setpoint (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_x_arm_servo_motion_client_send_servo_joint_setpoint";
   -- Subsystem XArmGripperCioClient (X_Arm_Gripper_Cio_Client): xarm_msgs::srv::GripperMove / SetDigitalIO
   function X_Arm_Gripper_Cio_Client_Control_Gripper_And_Gpio (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_x_arm_gripper_cio_client_control_gripper_and_gpio";
   -- Subsystem XArmRealtimeTelemetryClient (X_Arm_Realtime_Telemetry_Client): xarm_msgs::msg::IOState / RobotMsg
   function X_Arm_Realtime_Telemetry_Client_Decode_Io_And_Error_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_x_arm_realtime_telemetry_client_decode_io_and_error_state";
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
