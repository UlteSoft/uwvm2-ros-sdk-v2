--  Complete leju RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.leju.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1738202912;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 17;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_KUAVO_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 3019308907;
   PROFILE_KUAVO_1_0_0 : constant Interfaces.Unsigned_32 := 1738202912;
   WIRE_TYPE_KUAVO_MSGS_BATTERYINFO : constant Interfaces.Unsigned_32 := 1;
   CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_KEEP : constant Interfaces.Integer_32 := 0;
   CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_AUTO : constant Interfaces.Integer_32 := 1;
   CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_EXTERN : constant Interfaces.Integer_32 := 2;
   CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_DISCHARGING : constant Interfaces.Integer_32 := 0;
   CONST_KUAVO_MSGS_MSG_BATTERYINFO_BATT_STATUS_CHARGING : constant Interfaces.Integer_32 := 1;
   CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_LEFT : constant Interfaces.Integer_32 := 0;
   CONST_KUAVO_MSGS_MSG_ROBOTHANDPOSITION_HAND_RIGHT : constant Interfaces.Integer_32 := 1;
   CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_TROT : constant Interfaces.Integer_32 := 2;
   CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_STANCE : constant Interfaces.Integer_32 := 0;
   CONST_KUAVO_MSGS_MSG_GAITTIMENAME_GAIT_WALK : constant Interfaces.Integer_32 := 1;
   CONST_KUAVO_MSGS_MSG_SENSORSDATA_KUAVO_CONTROL_HZ : constant Interfaces.Integer_32 := 500;
   CONST_KUAVO_MSGS_MSG_JOINTCMD_ARM_CONTROL_RL : constant Interfaces.Integer_32 := 3;
   CONST_KUAVO_MSGS_SRV_CHANGEARMCTRLMODE_RESULT_OK : constant Interfaces.Integer_32 := 0;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 28;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 15;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 13;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 3;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "KuavoRobot::init";
   First_Native_Group      : constant String := "kuavo_msgs";
   Kuavo_Phase_Passive : constant Interfaces.Integer_32 := 0;
   Kuavo_Phase_Stand : constant Interfaces.Integer_32 := 1;
   Kuavo_Phase_Trot_Walk : constant Interfaces.Integer_32 := 2;
   Kuavo_Phase_Arm_Traj : constant Interfaces.Integer_32 := 3;
   Kuavo_Arm_Mode_Auto : constant Interfaces.Integer_32 := 2;
   Kuavo_Hand_Side_Left : constant Interfaces.Integer_32 := 0;
   Kuavo_Hand_Side_Right : constant Interfaces.Integer_32 := 1;
   Kuavo_Bms_Normal : constant Interfaces.Integer_32 := 1;
   -- Record KuavoPhaseModeCmd: Kuavo gait phase switch and arm trajectory enable command
   type Kuavo_Phase_Mode_Cmd is record
      Gait_Phase_Code : Interfaces.Integer_32;
      Arm_Ctrl_Mode : Interfaces.Integer_32;
      Chassis_Enable_Bit : Interfaces.Integer_32;
      Calib_Zero_Bit : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuavo_Phase_Mode_Cmd);
   -- Record KuavoWholeBodyJointCmd: 500Hz Kuavo bipedal joint and base velocity command
   type Kuavo_Whole_Body_Joint_Cmd is record
      Joint_Slot_Idx : Interfaces.Integer_32;
      Q_Des_Mrad : Interfaces.Integer_32;
      Dq_Des_Mrad_S : Interfaces.Integer_32;
      Cmd_Vx_Mm_S : Interfaces.Integer_32;
      Cmd_Wz_Mrad_S : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuavo_Whole_Body_Joint_Cmd);
   -- Record KuavoDexHandHeadCmd: Kuavo dual-hand dexterous grasp and 2-DOF head orientation
   type Kuavo_Dex_Hand_Head_Cmd is record
      Hand_Side_Code : Interfaces.Integer_32;
      Finger_Mask : Interfaces.Integer_32;
      Grasp_Permille : Interfaces.Integer_32;
      Head_Yaw_Mrad : Interfaces.Integer_32;
      Head_Pitch_Mrad : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuavo_Dex_Hand_Head_Cmd);
   -- Record KuavoHumanoidTelemetry: Kuavo BatteryInfo, IMU state, and whole-body joint telemetry
   type Kuavo_Humanoid_Telemetry is record
      Gait_Phase_Code : Interfaces.Integer_32;
      Pack_Voltage_Mv : Interfaces.Integer_32;
      Batt_Soc_Pct : Interfaces.Integer_32;
      Joint_Q_Mrad : Interfaces.Integer_32;
      Temp_Max_Mc : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kuavo_Humanoid_Telemetry);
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
   -- Subsystem KuavoPhaseLifecycleClient (Kuavo_Phase_Lifecycle_Client): kuavo_msgs::srv::changeArmCtrlMode / GaitPhaseSwitch
   function Kuavo_Phase_Lifecycle_Client_Change_Gait_Phase_And_Arm_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuavo_phase_lifecycle_client_change_gait_phase_and_arm_mode";
   -- Subsystem KuavoWholeBodyMotionClient (Kuavo_Whole_Body_Motion_Client): kuavo_msgs::msg::jointCmd / sensorsData
   function Kuavo_Whole_Body_Motion_Client_Publish_Whole_Body_Cmd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuavo_whole_body_motion_client_publish_whole_body_cmd";
   -- Subsystem KuavoDexHandHeadClient (Kuavo_Dex_Hand_Head_Client): kuavo_msgs::msg::robotHandPosition / headMotion
   function Kuavo_Dex_Hand_Head_Client_Control_Dex_Hand_And_Head (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuavo_dex_hand_head_client_control_dex_hand_and_head";
   -- Subsystem KuavoHumanoidTelemetryClient (Kuavo_Humanoid_Telemetry_Client): kuavo_msgs::msg::BatteryInfo / sensorsData
   function Kuavo_Humanoid_Telemetry_Client_Read_Battery_And_Sensors (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kuavo_humanoid_telemetry_client_read_battery_and_sensors";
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
