--  Complete unitree RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.unitree.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131072;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3146355910;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 3;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 43;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 12;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_UNITREE_ROS2_2_0_0 : constant Interfaces.Unsigned_32 := 3146355910;
   WIRE_TYPE_UNITREE_GO_BMSSTATE : constant Interfaces.Unsigned_32 := 1;
   WIRE_TYPE_UNITREE_GO_IMUSTATE : constant Interfaces.Unsigned_32 := 2;
   WIRE_TYPE_UNITREE_GO_AUXFLOAT32 : constant Interfaces.Unsigned_32 := 3;
   CONST_UNITREE_GO_MSG_LOWSTATE_LOW_STATE_CDR_BYTES : constant Interfaces.Integer_32 := 1054;
   CONST_UNITREE_GO_MSG_BMSSTATE_BMS_STATE_BODY_BYTES : constant Interfaces.Integer_32 := 44;
   CONST_UNITREE_GO_MSG_MOTORSTATE_MOTOR_COUNT : constant Interfaces.Integer_32 := 20;
   CONST_UNITREE_HG_MSG_LOWSTATE_HG_LOW_STATE_CDR_BYTES : constant Interfaces.Integer_32 := 1987;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_DAMP : constant Interfaces.Integer_32 := 1001;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_BALANCE_STAND : constant Interfaces.Integer_32 := 1002;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_UP : constant Interfaces.Integer_32 := 1004;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_STAND_DOWN : constant Interfaces.Integer_32 := 1005;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_MOVE : constant Interfaces.Integer_32 := 1008;
   CONST_UNITREE_ROBOT_GO2_SPORTCLIENT_SPORT_API_SIT : constant Interfaces.Integer_32 := 1009;
   CONST_UNITREE_GO_MSG_LOWSTATE_GO2_MOTOR_COUNT : constant Interfaces.Integer_32 := 20;
   CONST_UNITREE_GO_MSG_BMSSTATE_BMS_CELL_COUNT : constant Interfaces.Integer_32 := 8;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 20;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 1000;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 19;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 18;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 12;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "SportClient::Init";
   First_Native_Group      : constant String := "unitree_api";
   Unitree_Sport_Damp : constant Interfaces.Integer_32 := 1001;
   Unitree_Sport_Balance_Stand : constant Interfaces.Integer_32 := 1002;
   Unitree_Sport_Stand_Up : constant Interfaces.Integer_32 := 1004;
   Unitree_Sport_Sit : constant Interfaces.Integer_32 := 1009;
   Unitree_Sport_Speed_Level : constant Interfaces.Integer_32 := 1015;
   Unitree_Motor_Pos_Stop : constant Interfaces.Integer_32 := 21460000;
   Unitree_Vui_Green : constant Interfaces.Integer_32 := 2;
   Unitree_Bms_Active : constant Interfaces.Integer_32 := 1;
   -- Record UnitreeSportModeCmd: Unitree SportClient RPC API command (StandUp, BalanceStand, Move)
   type Unitree_Sport_Mode_Cmd is record
      Sport_Api_Id : Interfaces.Integer_32;
      Speed_Level : Interfaces.Integer_32;
      Vx_Mm_S : Interfaces.Integer_32;
      Vy_Mm_S : Interfaces.Integer_32;
      Vyaw_Mrad_S : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Unitree_Sport_Mode_Cmd);
   -- Record UnitreeLowMotorCmd: 1kHz unitree_go/MotorCmd joint q, dq, tau, kp, kd frame
   type Unitree_Low_Motor_Cmd is record
      Motor_Index : Interfaces.Integer_32;
      Q_Mrad : Interfaces.Integer_32;
      Dq_Mrad_S : Interfaces.Integer_32;
      Tau_Mnm : Interfaces.Integer_32;
      Kp_Milli : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Unitree_Low_Motor_Cmd);
   -- Record UnitreeVuiAvoidCmd: Unitree VUI volume/LED color and obstacle avoidance toggle
   type Unitree_Vui_Avoid_Cmd is record
      Vui_Volume_Lvl : Interfaces.Integer_32;
      Led_Brightness : Interfaces.Integer_32;
      Led_Color_Code : Interfaces.Integer_32;
      Avoid_Enable_Bit : Interfaces.Integer_32;
      Radar_Freq_Hz : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Unitree_Vui_Avoid_Cmd);
   -- Record UnitreeBmsSportTelemetry: Unitree BmsState SOC, current, cycle count, and IMU telemetry
   type Unitree_Bms_Sport_Telemetry is record
      Bms_Soc_Pct : Interfaces.Integer_32;
      Bms_Current_Ma : Interfaces.Integer_32;
      Bms_Cycle_Cnt : Interfaces.Integer_32;
      Cell_Temp_C : Interfaces.Integer_32;
      Tick_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Unitree_Bms_Sport_Telemetry);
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
   -- Subsystem UnitreeSportClient (Unitree_Sport_Client): unitree::robot::go2::SportClient / SportModeCmd
   function Unitree_Sport_Client_Call_Sport_Api_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_unitree_sport_client_call_sport_api_command";
   -- Subsystem UnitreeLowLevelMotorClient (Unitree_Low_Level_Motor_Client): unitree_go::msg::dds_::LowCmd_ / MotorCmd_
   function Unitree_Low_Level_Motor_Client_Publish_Low_Cmd_Motor (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_unitree_low_level_motor_client_publish_low_cmd_motor";
   -- Subsystem UnitreeVuiObstacleClient (Unitree_Vui_Obstacle_Client): unitree::robot::go2::VuiClient / ObstaclesAvoidClient
   function Unitree_Vui_Obstacle_Client_Configure_Vui_And_Avoidance (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_unitree_vui_obstacle_client_configure_vui_and_avoidance";
   -- Subsystem UnitreeBmsTelemetryClient (Unitree_Bms_Telemetry_Client): unitree_go::msg::BmsState / SportModeState
   function Unitree_Bms_Telemetry_Client_Decode_Bms_And_Sport_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_unitree_bms_telemetry_client_decode_bms_and_sport_state";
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
