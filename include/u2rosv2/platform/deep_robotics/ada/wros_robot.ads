--  Complete deep_robotics RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.deep_robotics.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65792;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 247606524;
   Profile_Count           : constant Interfaces.Unsigned_32 := 21;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 44;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 44;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 14;
   Route_Count             : constant Interfaces.Unsigned_32 := 435;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 197;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 238;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_DR02_MONITOR_1_0_0 : constant Interfaces.Unsigned_32 := 1560655757;
   PROFILE_DR02_PRO_SIM_1_2_0 : constant Interfaces.Unsigned_32 := 4030549708;
   PROFILE_DR02_PRO_1_4_0 : constant Interfaces.Unsigned_32 := 2278995488;
   PROFILE_DR02_STD_SIM_1_2_0 : constant Interfaces.Unsigned_32 := 4005795130;
   PROFILE_DR02_STD_1_3_0 : constant Interfaces.Unsigned_32 := 2332643467;
   PROFILE_DRDDS_1_1_0 : constant Interfaces.Unsigned_32 := 247606524;
   PROFILE_LITE3_TRANSFER_0_0_0 : constant Interfaces.Unsigned_32 := 3410881450;
   PROFILE_LITE3_UDP_0_1_0 : constant Interfaces.Unsigned_32 := 2832499959;
   PROFILE_LITE3_1_3_0 : constant Interfaces.Unsigned_32 := 3602970516;
   PROFILE_M20_MONITOR_1_0_0 : constant Interfaces.Unsigned_32 := 2963382702;
   PROFILE_M20_PRO_1_4_1 : constant Interfaces.Unsigned_32 := 2960084068;
   PROFILE_M20_1_4_1 : constant Interfaces.Unsigned_32 := 1139889934;
   PROFILE_M20S_MONITOR_1_0_0 : constant Interfaces.Unsigned_32 := 3213968151;
   PROFILE_M20S_1_4_1 : constant Interfaces.Unsigned_32 := 13283751;
   PROFILE_ROBOTSERVER_SDK_MONITOR_0_1_0 : constant Interfaces.Unsigned_32 := 749285645;
   PROFILE_S10_MONITOR_1_0_0 : constant Interfaces.Unsigned_32 := 3586260183;
   PROFILE_S10_PIPER_1_0_0 : constant Interfaces.Unsigned_32 := 1476170863;
   PROFILE_S10_1_4_1 : constant Interfaces.Unsigned_32 := 422194407;
   PROFILE_X30_MONITOR_3_0_26 : constant Interfaces.Unsigned_32 := 4011931858;
   PROFILE_X30_ROS1_4_0_0 : constant Interfaces.Unsigned_32 := 3741754872;
   PROFILE_X30_UDP_2_2_90 : constant Interfaces.Unsigned_32 := 83968907;
   WIRE_TYPE_DRDDS_MSG_JOINTSDATACMD : constant Interfaces.Unsigned_32 := 6503542;
   WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_RESPONSE : constant Interfaces.Unsigned_32 := 88451506;
   WIRE_TYPE_DRDDS_MSG_NAVSAT : constant Interfaces.Unsigned_32 := 320355540;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_DRDDS_SRV_STDSRVINT32_RESPONSE : constant Interfaces.Unsigned_32 := 455343043;
   WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHT : constant Interfaces.Unsigned_32 := 500446598;
   WIRE_TYPE_DRDDS_MSG_BATTERYDATAVALUE : constant Interfaces.Unsigned_32 := 898730677;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_DRDDS_MSG_FAULTEVENTARRAY : constant Interfaces.Unsigned_32 := 1169682312;
   WIRE_TYPE_STD_MSGS_MSG_STRING : constant Interfaces.Unsigned_32 := 1195749121;
   WIRE_TYPE_SENSOR_MSGS_MSG_IMU : constant Interfaces.Unsigned_32 := 1719955074;
   WIRE_TYPE_DRDDS_MSG_IMUDATA : constant Interfaces.Unsigned_32 := 1833565664;
   WIRE_TYPE_DRDDS_MSG_MOTIONINFO : constant Interfaces.Unsigned_32 := 2075917733;
   WIRE_TYPE_DRDDS_MSG_GAITVALUE : constant Interfaces.Unsigned_32 := 2079150903;
   WIRE_TYPE_DRDDS_MSG_STDMSGINT32 : constant Interfaces.Unsigned_32 := 2207489839;
   WIRE_TYPE_DRDDS_MSG_NAVCMDVALUE : constant Interfaces.Unsigned_32 := 2261145161;
   WIRE_TYPE_DRDDS_MSG_JOINTSCMD : constant Interfaces.Unsigned_32 := 2305776406;
   WIRE_TYPE_DRDDS_MSG_IMUDATAVALUE : constant Interfaces.Unsigned_32 := 2431855057;
   WIRE_TYPE_DRDDS_MSG_JOINTS : constant Interfaces.Unsigned_32 := 2447685958;
   WIRE_TYPE_DRDDS_MSG_STEERVALUE : constant Interfaces.Unsigned_32 := 2508219293;
   WIRE_TYPE_DRDDS_MSG_JOINTDATACMD : constant Interfaces.Unsigned_32 := 2528055727;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_DRDDS_MSG_JOINTSDATA : constant Interfaces.Unsigned_32 := 2828764262;
   WIRE_TYPE_DRDDS_MSG_STEER : constant Interfaces.Unsigned_32 := 2889427812;
   WIRE_TYPE_DRDDS_MSG_STDMSGFLOAT32 : constant Interfaces.Unsigned_32 := 2891988608;
   WIRE_TYPE_DRDDS_MSG_BATTERYDATA : constant Interfaces.Unsigned_32 := 2960186268;
   WIRE_TYPE_DRDDS_MSG_MOTIONINFOVALUE : constant Interfaces.Unsigned_32 := 2985065866;
   WIRE_TYPE_DRDDS_MSG_MOTIONSTATEVALUE : constant Interfaces.Unsigned_32 := 3040727479;
   WIRE_TYPE_DRDDS_MSG_NAVSATVALUE : constant Interfaces.Unsigned_32 := 3047259309;
   WIRE_TYPE_DRDDS_MSG_JOINTCMDVALUE : constant Interfaces.Unsigned_32 := 3090543092;
   WIRE_TYPE_DRDDS_MSG_JOINTDATA : constant Interfaces.Unsigned_32 := 3199845825;
   WIRE_TYPE_DRDDS_MSG_STDSTATUS : constant Interfaces.Unsigned_32 := 3224625190;
   WIRE_TYPE_DRDDS_MSG_JOINTVALUE : constant Interfaces.Unsigned_32 := 3412194622;
   WIRE_TYPE_DRDDS_MSG_NAVCMD : constant Interfaces.Unsigned_32 := 3535129880;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_DRDDS_MSG_FAULTEVENT : constant Interfaces.Unsigned_32 := 3551257139;
   WIRE_TYPE_DRDDS_MSG_JOINTSDATACMDVALUE : constant Interfaces.Unsigned_32 := 3644397911;
   WIRE_TYPE_DRDDS_MSG_GAIT : constant Interfaces.Unsigned_32 := 3723199382;
   WIRE_TYPE_DRDDS_MSG_METATYPE : constant Interfaces.Unsigned_32 := 3852858626;
   WIRE_TYPE_DRDDS_MSG_MOTIONSTATE : constant Interfaces.Unsigned_32 := 3862930198;
   WIRE_TYPE_DRDDS_SRV_STDSRVINT32_REQUEST : constant Interfaces.Unsigned_32 := 3865500445;
   WIRE_TYPE_DRDDS_MSG_LEDSTATUSLIGHTVALUE : constant Interfaces.Unsigned_32 := 3920556359;
   WIRE_TYPE_DRDDS_MSG_JOINTSDATAVALUE : constant Interfaces.Unsigned_32 := 4030343271;
   WIRE_TYPE_DRDDS_SRV_STDSRVSTRING_REQUEST : constant Interfaces.Unsigned_32 := 4082438254;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ALERT : constant Interfaces.Integer_32 := 6;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_CRITICAL : constant Interfaces.Integer_32 := 5;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_DEBUG : constant Interfaces.Integer_32 := 0;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_EMERG : constant Interfaces.Integer_32 := 7;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_ERROR : constant Interfaces.Integer_32 := 4;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_INFO : constant Interfaces.Integer_32 := 1;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_NOTICE : constant Interfaces.Integer_32 := 2;
   CONST_DRDDS_MSG_FAULTEVENT_SEVERITY_WARN : constant Interfaces.Integer_32 := 3;
   CONST_DRDDS_MSG_FAULTEVENT_TYPE_START : constant Interfaces.Integer_32 := 1;
   CONST_DRDDS_MSG_FAULTEVENT_TYPE_STOP : constant Interfaces.Integer_32 := 2;
   CONST_DRDDS_MSG_GAIT_GAIT_TROT : constant Interfaces.Integer_32 := 1;
   CONST_DRDDS_MSG_GAIT_GAIT_PRONK : constant Interfaces.Integer_32 := 2;
   CONST_DRDDS_MSG_ROBOTSTATE_MODE_STAND : constant Interfaces.Integer_32 := 1;
   CONST_DRDDS_MSG_ROBOTSTATE_MODE_DAMPING : constant Interfaces.Integer_32 := 0;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 12;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 1000;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 19;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 18;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 12;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "Sender::SendCmd";
   First_Native_Group      : constant String := "drdds";
   Dr_Mode_Passive : constant Interfaces.Integer_32 := 0;
   Dr_Mode_Stand_Up : constant Interfaces.Integer_32 := 1;
   Dr_Mode_Trot : constant Interfaces.Integer_32 := 2;
   Dr_Mode_Joint_Rt : constant Interfaces.Integer_32 := 4;
   Dr_Gait_Normal : constant Interfaces.Integer_32 := 0;
   Dr_Gait_Stairs : constant Interfaces.Integer_32 := 1;
   Dr_Payload_Power_On : constant Interfaces.Integer_32 := 1;
   Dr_Imu_Nominal : constant Interfaces.Integer_32 := 0;
   -- Record DeepRoboticsGaitModeCmd: Deep Robotics locomotion posture and gait mode command
   type Deep_Robotics_Gait_Mode_Cmd is record
      Robot_Mode_Code : Interfaces.Integer_32;
      Gait_Type_Code : Interfaces.Integer_32;
      Body_Height_Mm : Interfaces.Integer_32;
      Stand_Enable_Bit : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Deep_Robotics_Gait_Mode_Cmd);
   -- Record DeepRoboticsJointTorqueCmd: 1kHz Deep Robotics quadruped 12-DOF leg joint torque setpoint
   type Deep_Robotics_Joint_Torque_Cmd is record
      Leg_Index : Interfaces.Integer_32;
      Joint_Index : Interfaces.Integer_32;
      Pos_Q_Mrad : Interfaces.Integer_32;
      Vel_Dq_Mrad_S : Interfaces.Integer_32;
      Torque_Ff_Mnm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Deep_Robotics_Joint_Torque_Cmd);
   -- Record DeepRoboticsPayloadIoCmd: Deep Robotics payload rail, LiDAR power, and obstacle lighting
   type Deep_Robotics_Payload_Io_Cmd is record
      Payload_Rail_Bit : Interfaces.Integer_32;
      Lidar_Power_Bit : Interfaces.Integer_32;
      Headlight_Pct : Interfaces.Integer_32;
      Gait_Step_Height_Mm : Interfaces.Integer_32;
      Aux_Port_Idx : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Deep_Robotics_Payload_Io_Cmd);
   -- Record DeepRoboticsStateTelemetry: Deep Robotics IMU orientation, contact force, and leg telemetry
   type Deep_Robotics_State_Telemetry is record
      Robot_Mode_Code : Interfaces.Integer_32;
      Imu_Roll_Mrad : Interfaces.Integer_32;
      Foot_Contact_Mask : Interfaces.Integer_32;
      Batt_Voltage_Mv : Interfaces.Integer_32;
      Joint_Temp_Mc : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Deep_Robotics_State_Telemetry);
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
   -- Subsystem DeepRoboticsGaitModeClient (Deep_Robotics_Gait_Mode_Client): drdds::RobotCommand::SetMode
   function Deep_Robotics_Gait_Mode_Client_Set_Locomotion_Gait (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait";
   -- Subsystem DeepRoboticsJointTorqueClient (Deep_Robotics_Joint_Torque_Client): drdds::LowCmd::Publish
   function Deep_Robotics_Joint_Torque_Client_Send_Leg_Joint_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command";
   -- Subsystem DeepRoboticsPayloadIoClient (Deep_Robotics_Payload_Io_Client): drdds::AuxControl::SetPayloadPower
   function Deep_Robotics_Payload_Io_Client_Configure_Payload_Rails (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_deep_robotics_payload_io_client_configure_payload_rails";
   -- Subsystem DeepRoboticsStateTelemetryClient (Deep_Robotics_State_Telemetry_Client): drdds::ImuDataValue / RobotState
   function Deep_Robotics_State_Telemetry_Client_Decode_Imu_And_Contact (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact";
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
