--  Complete pal RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.pal.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 3840;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3372065317;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_PAL_MSGS_0_15_0 : constant Interfaces.Unsigned_32 := 3372065317;
   PROFILE_PAL_MSGS_ROS2_2_0_0 : constant Interfaces.Unsigned_32 := 3179888030;
   WIRE_TYPE_PAL_DEVICE_MSGS_BATTERYSTATE : constant Interfaces.Unsigned_32 := 1;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_FULL : constant Interfaces.Integer_32 := 5;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_HIGH : constant Interfaces.Integer_32 := 4;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_MEDIUM : constant Interfaces.Integer_32 := 3;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_LOW : constant Interfaces.Integer_32 := 2;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_CRITICAL_LOW : constant Interfaces.Integer_32 := 1;
   CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_SUCCEEDED : constant Interfaces.Integer_32 := 1;
   CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_MOTION_NOT_FOUND : constant Interfaces.Integer_32 := -1;
   CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MAX_RATE : constant Interfaces.Integer_32 := 100;
   CONST_PAL_DEVICE_MSGS_BATTERYSTATE_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_TIMED_OUT : constant Interfaces.Integer_32 := -2;
   CONST_PLAY_MOTION_MSGS_ACTION_PLAYMOTION_RESULT_IN_COLLISION : constant Interfaces.Integer_32 := -3;
   CONST_PAL_INTERACTION_MSGS_ACTION_TTS_GOAL_MIN_RATE : constant Interfaces.Integer_32 := 10;
   CONST_PAL_CONTROL_MSGS_MSG_ACTUATORCURRENTLIMIT_TIAGO_ARM_DOF : constant Interfaces.Integer_32 := 7;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 14;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 200;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 29;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 28;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 14;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "PlayMotionClient::sendGoal";
   First_Native_Group      : constant String := "pal_device_msgs";
   Pal_Charge_Full : constant Interfaces.Integer_32 := 5;
   Pal_Charge_High : constant Interfaces.Integer_32 := 4;
   Pal_Charge_Medium : constant Interfaces.Integer_32 := 3;
   Pal_Charge_Low : constant Interfaces.Integer_32 := 2;
   Pal_Motion_Stopped : constant Interfaces.Integer_32 := 0;
   Pal_Motion_Active : constant Interfaces.Integer_32 := 2;
   Pal_Gripper_Open : constant Interfaces.Integer_32 := 1;
   Pal_Tts_En : constant Interfaces.Integer_32 := 1;
   -- Record PalPlayMotionModeCmd: PAL play_motion preset activation and controller manager command
   type Pal_Play_Motion_Mode_Cmd is record
      Motion_Preset_Code : Interfaces.Integer_32;
      Skip_Planning_Bit : Interfaces.Integer_32;
      Controller_Slot_Idx : Interfaces.Integer_32;
      Activate_Ctrl_Bit : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Pal_Play_Motion_Mode_Cmd);
   -- Record PalWholeBodyJointCmd: TIAGo mobile base, torso lift, and 7-DOF arm trajectory setpoint
   type Pal_Whole_Body_Joint_Cmd is record
      Group_Idx : Interfaces.Integer_32;
      Joint_Idx : Interfaces.Integer_32;
      Torso_Lift_Mm : Interfaces.Integer_32;
      Arm_Q_Mrad : Interfaces.Integer_32;
      Base_Vx_Mm_S : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Pal_Whole_Body_Joint_Cmd);
   -- Record PalGripperSpeechCmd: PAL parallel gripper stroke and robot TTS utterance dispatch
   type Pal_Gripper_Speech_Cmd is record
      Gripper_Op_Code : Interfaces.Integer_32;
      Finger_Gap_Um : Interfaces.Integer_32;
      Effort_Mn : Interfaces.Integer_32;
      Tts_Phrase_Id : Interfaces.Integer_32;
      Head_Tilt_Mrad : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Pal_Gripper_Speech_Cmd);
   -- Record PalControllerTelemetry: PAL BatteryState charge level, torso encoder, and controller telemetry
   type Pal_Controller_Telemetry is record
      Charge_Level_Code : Interfaces.Integer_32;
      Batt_Voltage_Mv : Interfaces.Integer_32;
      Torso_Meas_Mm : Interfaces.Integer_32;
      Arm_Meas_Mrad : Interfaces.Integer_32;
      Estop_Active_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Pal_Controller_Telemetry);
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
   -- Subsystem PalMotionManagerClient (Pal_Motion_Manager_Client): play_motion2_msgs::action::PlayMotion2 / ControllerManager
   function Pal_Motion_Manager_Client_Execute_Play_Motion_Preset (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_pal_motion_manager_client_execute_play_motion_preset";
   -- Subsystem PalWholeBodyTrajClient (Pal_Whole_Body_Traj_Client): control_msgs::action::FollowJointTrajectory
   function Pal_Whole_Body_Traj_Client_Send_Torso_And_Arm_Goal (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_pal_whole_body_traj_client_send_torso_and_arm_goal";
   -- Subsystem PalGripperTtsClient (Pal_Gripper_Tts_Client): pal_interaction_msgs::action::Tts / GripperCommand
   function Pal_Gripper_Tts_Client_Command_Gripper_And_Tts (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_pal_gripper_tts_client_command_gripper_and_tts";
   -- Subsystem PalDiagnosticsClient (Pal_Diagnostics_Client): pal_device_msgs::msg::BatteryState
   function Pal_Diagnostics_Client_Read_Battery_And_Diagnostics (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_pal_diagnostics_client_read_battery_and_diagnostics";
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
