--  Complete booster RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.booster.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 0;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1381128135;
   Profile_Count           : constant Interfaces.Unsigned_32 := 3;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 44;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 44;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 22;
   Route_Count             : constant Interfaces.Unsigned_32 := 256;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 77;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 179;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_DDS_0_1_0 : constant Interfaces.Unsigned_32 := 2156572553;
   PROFILE_ROBOCUP_0_0_0 : constant Interfaces.Unsigned_32 := 3719475107;
   PROFILE_ROS2_0_0_0 : constant Interfaces.Unsigned_32 := 1381128135;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_ODOMETER : constant Interfaces.Unsigned_32 := 133884411;
   WIRE_TYPE_SENSOR_MSGS_MSG_IMAGE : constant Interfaces.Unsigned_32 := 232456162;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTSTATESMSG : constant Interfaces.Unsigned_32 := 921379441;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_RESPONSE : constant Interfaces.Unsigned_32 := 1212298560;
   WIRE_TYPE_SENSOR_MSGS_MSG_CAMERAINFO : constant Interfaces.Unsigned_32 := 1264000006;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDCOMMAND : constant Interfaces.Unsigned_32 := 1328383740;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE : constant Interfaces.Unsigned_32 := 1403995258;
   WIRE_TYPE_SENSOR_MSGS_MSG_POINTCLOUD2 : constant Interfaces.Unsigned_32 := 1505041768;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG : constant Interfaces.Unsigned_32 := 1539807115;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORSTATE : constant Interfaces.Unsigned_32 := 1566055396;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT : constant Interfaces.Unsigned_32 := 1571244019;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWCMD : constant Interfaces.Unsigned_32 := 1574650312;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE : constant Interfaces.Unsigned_32 := 1590628540;
   WIRE_TYPE_SENSOR_MSGS_MSG_IMU : constant Interfaces.Unsigned_32 := 1719955074;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_MOTORCMD : constant Interfaces.Unsigned_32 := 1741710169;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIRESPMSG : constant Interfaces.Unsigned_32 := 1759816953;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_ROBOTREPLAYTRAJID : constant Interfaces.Unsigned_32 := 1794595277;
   WIRE_TYPE_TF2_MSGS_MSG_TFMESSAGE : constant Interfaces.Unsigned_32 := 1872740098;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDACTIONSTATUS : constant Interfaces.Unsigned_32 := 1896550415;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_REMOTECONTROLLERSTATE : constant Interfaces.Unsigned_32 := 1912194301;
   WIRE_TYPE_NAV_MSGS_MSG_ODOMETRY : constant Interfaces.Unsigned_32 := 1939916691;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_PRONEBODYCONTROLSTATUS : constant Interfaces.Unsigned_32 := 2035415419;
   WIRE_TYPE_SENSOR_MSGS_MSG_REGIONOFINTEREST : constant Interfaces.Unsigned_32 := 2356305858;
   WIRE_TYPE_BOOSTER_INTERFACE_SRV_AGENTSERVICE_REQUEST : constant Interfaces.Unsigned_32 := 2423911084;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTWITHCOVARIANCE : constant Interfaces.Unsigned_32 := 2430634955;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_BOOSTERAPIREQMSG : constant Interfaces.Unsigned_32 := 2625770875;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE : constant Interfaces.Unsigned_32 := 2818941008;
   WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_REQUEST : constant Interfaces.Unsigned_32 := 2949663358;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDDDSMSG : constant Interfaces.Unsigned_32 := 3202059037;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_IMUSTATE : constant Interfaces.Unsigned_32 := 3345205692;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_HANDPARAM : constant Interfaces.Unsigned_32 := 3398891788;
   WIRE_TYPE_SENSOR_MSGS_MSG_POINTFIELD : constant Interfaces.Unsigned_32 := 3512663715;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSEWITHCOVARIANCE : constant Interfaces.Unsigned_32 := 3617021779;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_LOWSTATE : constant Interfaces.Unsigned_32 := 3714408117;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORMSTAMPED : constant Interfaces.Unsigned_32 := 3741478445;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_SUBTITLE : constant Interfaces.Unsigned_32 := 3785134926;
   WIRE_TYPE_BOOSTER_INTERFACE_SRV_RPCSERVICE_RESPONSE : constant Interfaces.Unsigned_32 := 3951959874;
   WIRE_TYPE_BOOSTER_INTERFACE_MSG_RAWBYTESMSG : constant Interfaces.Unsigned_32 := 4207518768;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_DOUBLE_CLICK : constant Interfaces.Integer_32 := 1;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_END : constant Interfaces.Integer_32 := 1;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_HOLD : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_LONG_PRESS_START : constant Interfaces.Integer_32 := 1;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_DOWN : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_PRESS_UP : constant Interfaces.Integer_32 := 1;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_SINGLE_CLICK : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_BUTTONEVENTMSG_TRIPLE_CLICK : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_HAS_FALLEN : constant Interfaces.Integer_32 := 2;
   CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_FALLING : constant Interfaces.Integer_32 := 1;
   CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_GETTING_UP : constant Interfaces.Integer_32 := 3;
   CONST_BOOSTER_INTERFACE_MSG_FALLDOWNSTATE_IS_READY : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_PARALLEL : constant Interfaces.Integer_32 := 0;
   CONST_BOOSTER_INTERFACE_MSG_LOWCMD_CMD_TYPE_SERIAL : constant Interfaces.Integer_32 := 1;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT32 : constant Interfaces.Integer_32 := 7;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_FLOAT64 : constant Interfaces.Integer_32 := 8;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_INT16 : constant Interfaces.Integer_32 := 3;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_INT32 : constant Interfaces.Integer_32 := 5;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_INT8 : constant Interfaces.Integer_32 := 1;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT16 : constant Interfaces.Integer_32 := 4;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT32 : constant Interfaces.Integer_32 := 6;
   CONST_SENSOR_MSGS_MSG_POINTFIELD_UINT8 : constant Interfaces.Integer_32 := 2;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 23;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 30;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 29;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 23;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "B1LocoClient::Init";
   First_Native_Group      : constant String := "booster_interface";
   Booster_Mode_Damping : constant Interfaces.Integer_32 := 0;
   Booster_Mode_Prepare : constant Interfaces.Integer_32 := 1;
   Booster_Mode_Walking : constant Interfaces.Integer_32 := 2;
   Booster_Mode_Custom : constant Interfaces.Integer_32 := 3;
   Booster_Hand_Left : constant Interfaces.Integer_32 := 0;
   Booster_Hand_Right : constant Interfaces.Integer_32 := 1;
   Booster_Led_Ready : constant Interfaces.Integer_32 := 2;
   Booster_Subtitle_En : constant Interfaces.Integer_32 := 1;
   -- Record BoosterLocoModeCmd: Booster locomotion FSM mode and fall-recovery command
   type Booster_Loco_Mode_Cmd is record
      Loco_Mode_Code : Interfaces.Integer_32;
      Prepare_Height_Mm : Interfaces.Integer_32;
      Gait_Enable_Bit : Interfaces.Integer_32;
      Recover_Trigger_Bit : Interfaces.Integer_32;
      Api_Token_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Booster_Loco_Mode_Cmd);
   -- Record BoosterLowMotorCmd: 500Hz Booster low-level motor PD+torque command
   type Booster_Low_Motor_Cmd is record
      Motor_Slot_Idx : Interfaces.Integer_32;
      Pos_Q_Mrad : Interfaces.Integer_32;
      Vel_Dq_Mrad_S : Interfaces.Integer_32;
      Kp_Gain_Milli : Interfaces.Integer_32;
      Kd_Gain_Milli : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Booster_Low_Motor_Cmd);
   -- Record BoosterHeadHandAuxCmd: Booster head pitch/yaw, dexterous hand, and status LED
   type Booster_Head_Hand_Aux_Cmd is record
      Hand_Side_Code : Interfaces.Integer_32;
      Head_Pitch_Mrad : Interfaces.Integer_32;
      Head_Yaw_Mrad : Interfaces.Integer_32;
      Hand_Close_Permille : Interfaces.Integer_32;
      Led_Pattern_Code : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Booster_Head_Hand_Aux_Cmd);
   -- Record BoosterDiagTelemetry: Booster IMU quaternion, odometry, and motor health state
   type Booster_Diag_Telemetry is record
      Loco_Mode_Code : Interfaces.Integer_32;
      Imu_Pitch_Mrad : Interfaces.Integer_32;
      Body_Vx_Mm_S : Interfaces.Integer_32;
      Batt_Soc_Pct : Interfaces.Integer_32;
      Temp_Max_Mc : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Booster_Diag_Telemetry);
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
   -- Subsystem BoosterLocoModeClient (Booster_Loco_Mode_Client): booster::robot::b1::B1LocoClient::ChangeMode
   function Booster_Loco_Mode_Client_Change_Locomotion_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_booster_loco_mode_client_change_locomotion_mode";
   -- Subsystem BoosterLowMotorClient (Booster_Low_Motor_Client): booster_interface::msg::LowCmd
   function Booster_Low_Motor_Client_Publish_Low_Level_Motor_Cmd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_booster_low_motor_client_publish_low_level_motor_cmd";
   -- Subsystem BoosterHeadHandAuxClient (Booster_Head_Hand_Aux_Client): booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand
   function Booster_Head_Hand_Aux_Client_Rotate_Head_And_Control_Hand (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand";
   -- Subsystem BoosterDiagTelemetryClient (Booster_Diag_Telemetry_Client): booster_interface::msg::ImuState / LowState
   function Booster_Diag_Telemetry_Client_Decode_Imu_And_Motor_Diag (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag";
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
