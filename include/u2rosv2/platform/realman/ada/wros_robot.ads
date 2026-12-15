--  Complete realman RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.realman.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131584;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1788676199;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_RM_ROS2_2_2_0 : constant Interfaces.Unsigned_32 := 1788676199;
   WIRE_TYPE_RM_ROS_INTERFACES_JOINTERRORCODE : constant Interfaces.Unsigned_32 := 1;
   CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM65 : constant Interfaces.Integer_32 := 6;
   CONST_RM_ROS_INTERFACES_MSG_JOINTERRORCODE_DOF_RM75 : constant Interfaces.Integer_32 := 7;
   CONST_RM_ROS_INTERFACES_MSG_MOVEJ_MAX_SPEED_PCT : constant Interfaces.Integer_32 := 100;
   CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_PICK_FORCE : constant Interfaces.Integer_32 := 350;
   CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_OPEN : constant Interfaces.Integer_32 := 1;
   CONST_RM_ROS_INTERFACES_MSG_HANDPOSTURE_POSTURE_GRASP : constant Interfaces.Integer_32 := 2;
   CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_2 : constant Interfaces.Integer_32 := 2;
   CONST_RM_ROS_INTERFACES_MSG_STOP_EMERGENCY_HALT : constant Interfaces.Integer_32 := 1;
   CONST_RM_ROS_INTERFACES_MSG_MOVEJ_DEFAULT_SPEED_PCT : constant Interfaces.Integer_32 := 20;
   CONST_RM_ROS_INTERFACES_MSG_GRIPPERPICK_GRIPPER_DEFAULT_SPEED : constant Interfaces.Integer_32 := 500;
   CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_5 : constant Interfaces.Integer_32 := 5;
   CONST_RM_ROS_INTERFACES_MSG_SETREALTIMEPUSH_UDP_CYCLE_MS_10 : constant Interfaces.Integer_32 := 10;
   CONST_RM_ROS_INTERFACES_MSG_STOP_SOFT_STOP : constant Interfaces.Integer_32 := 0;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 0;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "RM_Arm::rm_create_robot_arm";
   First_Native_Group      : constant String := "rm_ros_interfaces";
   Realman_Arm_Disabled : constant Interfaces.Integer_32 := 0;
   Realman_Arm_Enabled : constant Interfaces.Integer_32 := 1;
   Realman_Move_Joint : constant Interfaces.Integer_32 := 1;
   Realman_Move_Canfd : constant Interfaces.Integer_32 := 2;
   Realman_Gripper_Release : constant Interfaces.Integer_32 := 0;
   Realman_Gripper_Pick : constant Interfaces.Integer_32 := 1;
   Realman_Collision_Stage_2 : constant Interfaces.Integer_32 := 2;
   Realman_Err_None : constant Interfaces.Integer_32 := 0;
   -- Record RealmanArmEnableCmd: RealMan arm power enable, error reset, and collision level
   type Realman_Arm_Enable_Cmd is record
      Arm_Enable_Bit : Interfaces.Integer_32;
      Clear_Err_Bit : Interfaces.Integer_32;
      Collision_Stage : Interfaces.Integer_32;
      Work_Frame_Idx : Interfaces.Integer_32;
      Tool_Frame_Idx : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Realman_Arm_Enable_Cmd);
   -- Record RealmanMoveJServoCmd: RealMan MoveJ / MovejCANFD 500Hz joint servo target
   type Realman_Move_J_Servo_Cmd is record
      Cmd_Kind_Code : Interfaces.Integer_32;
      Joint_Idx : Interfaces.Integer_32;
      Angle_Mdeg : Interfaces.Integer_32;
      Speed_Pct : Interfaces.Integer_32;
      Follow_Flag_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Realman_Move_J_Servo_Cmd);
   -- Record RealmanForceGripperCmd: RealMan 6-axis force sensor zeroing, gripper pick, and dexterous hand
   type Realman_Force_Gripper_Cmd is record
      Effector_Op_Code : Interfaces.Integer_32;
      Gripper_Speed_U16 : Interfaces.Integer_32;
      Gripper_Force_U16 : Interfaces.Integer_32;
      Force_Zero_Bit : Interfaces.Integer_32;
      Hand_Posture_Idx : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Realman_Force_Gripper_Cmd);
   -- Record RealmanArmTelemetry: RealMan Jointerrorcode, joint state, and 6-axis force telemetry
   type Realman_Arm_Telemetry is record
      Arm_Err_Code : Interfaces.Integer_32;
      Joint_Err_Mask : Interfaces.Integer_32;
      Meas_Angle_Mdeg : Interfaces.Integer_32;
      Joint_Current_Ma : Interfaces.Integer_32;
      Force_Fz_Mn : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Realman_Arm_Telemetry);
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
   -- Subsystem RealmanArmStateClient (Realman_Arm_State_Client): rm_ros_interfaces::msg::Setrealtimepush / ClearErr
   function Realman_Arm_State_Client_Set_Arm_Power_And_Collision (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_realman_arm_state_client_set_arm_power_and_collision";
   -- Subsystem RealmanCanfdMoveClient (Realman_Canfd_Move_Client): rm_ros_interfaces::msg::Movej / Jointpos
   function Realman_Canfd_Move_Client_Send_Movej_Canfd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_realman_canfd_move_client_send_movej_canfd";
   -- Subsystem RealmanForceGripperClient (Realman_Force_Gripper_Client): rm_ros_interfaces::msg::Gripperpick / Handposture
   function Realman_Force_Gripper_Client_Pick_Gripper_And_Zero_Force (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_realman_force_gripper_client_pick_gripper_and_zero_force";
   -- Subsystem RealmanRealtimeTelemetryClient (Realman_Realtime_Telemetry_Client): rm_ros_interfaces::msg::Jointerrorcode / Armstate
   function Realman_Realtime_Telemetry_Client_Decode_Joint_Error_And_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_realman_realtime_telemetry_client_decode_joint_error_and_state";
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
