--  Complete universal_robots RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.universal_robots.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 459520;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3501097133;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 3;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 96;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 114;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_UR_ROS2_7_3_0 : constant Interfaces.Unsigned_32 := 3501097133;
   WIRE_TYPE_UR_DASHBOARD_MSGS_SAFETYSTATUS : constant Interfaces.Unsigned_32 := 1;
   WIRE_TYPE_UR_DASHBOARD_MSGS_ROBOTMODE : constant Interfaces.Unsigned_32 := 2;
   WIRE_TYPE_UR_DASHBOARD_MSGS_PROGRAMSTATE : constant Interfaces.Unsigned_32 := 3;
   CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_MANUAL : constant String := "MANUAL";
   CONST_UR_DASHBOARD_MSGS_MSG_OPERATIONALMODE_AUTOMATIC : constant String := "AUTOMATIC";
   CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_DRAFT : constant String := "DRAFT";
   CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMINFORMATION_PROGRAM_STATE_FINAL : constant String := "FINAL";
   CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_STOPPED : constant String := "STOPPED";
   CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PLAYING : constant String := "PLAYING";
   CONST_UR_DASHBOARD_MSGS_MSG_PROGRAMSTATE_PAUSED : constant String := "PAUSED";
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_NO_CONTROLLER : constant Interfaces.Integer_32 := -1;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_DISCONNECTED : constant Interfaces.Integer_32 := 0;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_CONFIRM_SAFETY : constant Interfaces.Integer_32 := 1;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BOOTING : constant Interfaces.Integer_32 := 2;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_OFF : constant Interfaces.Integer_32 := 3;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_POWER_ON : constant Interfaces.Integer_32 := 4;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_IDLE : constant Interfaces.Integer_32 := 5;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_BACKDRIVE : constant Interfaces.Integer_32 := 6;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_RUNNING : constant Interfaces.Integer_32 := 7;
   CONST_UR_DASHBOARD_MSGS_MSG_ROBOTMODE_UPDATING_FIRMWARE : constant Interfaces.Integer_32 := 8;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_NORMAL : constant Interfaces.Integer_32 := 1;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_REDUCED : constant Interfaces.Integer_32 := 2;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_PROTECTIVE_STOP : constant Interfaces.Integer_32 := 3;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_RECOVERY : constant Interfaces.Integer_32 := 4;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 5;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_EMERGENCY_STOP : constant Interfaces.Integer_32 := 6;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_ROBOT_EMERGENCY_STOP : constant Interfaces.Integer_32 := 7;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VIOLATION : constant Interfaces.Integer_32 := 8;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_FAULT : constant Interfaces.Integer_32 := 9;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_VALIDATE_JOINT_ID : constant Interfaces.Integer_32 := 10;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_UNDEFINED_SAFETY_MODE : constant Interfaces.Integer_32 := 11;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_AUTOMATIC_MODE_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 12;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYMODE_SYSTEM_THREE_POSITION_ENABLING_STOP : constant Interfaces.Integer_32 := 13;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_NORMAL : constant Interfaces.Integer_32 := 1;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_REDUCED : constant Interfaces.Integer_32 := 2;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROTECTIVE_STOP : constant Interfaces.Integer_32 := 3;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_RECOVERY : constant Interfaces.Integer_32 := 4;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 5;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_EMERGENCY_STOP : constant Interfaces.Integer_32 := 6;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_ROBOT_EMERGENCY_STOP : constant Interfaces.Integer_32 := 7;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VIOLATION : constant Interfaces.Integer_32 := 8;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_FAULT : constant Interfaces.Integer_32 := 9;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_VALIDATE_JOINT_ID : constant Interfaces.Integer_32 := 10;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_UNDEFINED_SAFETY_MODE : constant Interfaces.Integer_32 := 11;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_AUTOMATIC_MODE_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 12;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SYSTEM_THREE_POSITION_ENABLING_STOP : constant Interfaces.Integer_32 := 13;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_TP_THREE_POSITION_ENABLING_STOP : constant Interfaces.Integer_32 := 14;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_EMERGENCY_STOP : constant Interfaces.Integer_32 := 15;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IMMI_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 16;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_WAITING_FOR_PARAMETERS : constant Interfaces.Integer_32 := 17;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_AUTOMATIC_MODE_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 18;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 19;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_PROFISAFE_EMERGENCY_STOP : constant Interfaces.Integer_32 := 20;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_SAFETY_API_SAFEGUARD_STOP : constant Interfaces.Integer_32 := 22;
   CONST_UR_DASHBOARD_MSGS_MSG_SAFETYSTATUS_IO_PLANE_STOP : constant Interfaces.Integer_32 := 23;
   CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_PROGRAMMER : constant String := "PROGRAMMER";
   CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_OPERATOR : constant String := "OPERATOR";
   CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_NONE : constant String := "NONE";
   CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_LOCKED : constant String := "LOCKED";
   CONST_UR_DASHBOARD_MSGS_MSG_USERROLE_RESTRICTED : constant String := "RESTRICTED";
   CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_CONTROLLER : constant String := "controller";
   CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SOFTWARE : constant String := "software";
   CONST_UR_DASHBOARD_MSGS_SRV_GENERATEFLIGHTREPORT_REQUEST_SYSTEM : constant String := "system";
   CONST_UR_MSGS_MSG_ANALOG_CURRENT : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_MSG_ANALOG_VOLTAGE : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_CURRENT : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_MSG_TOOLDATAMSG_ANALOG_INPUT_RANGE_VOLTAGE : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_BOOTLOADER_MODE : constant Interfaces.Integer_32 := 249;
   CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_RUNNING_MODE : constant Interfaces.Integer_32 := 253;
   CONST_UR_MSGS_MSG_TOOLDATAMSG_TOOL_IDLE_MODE : constant Interfaces.Integer_32 := 255;
   CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_TO_ORIGIN : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_NO_TRANSFORM : constant Interfaces.Integer_32 := 2;
   CONST_UR_MSGS_SRV_SETFORCEMODE_REQUEST_TCP_VELOCITY_TO_X_Y : constant Interfaces.Integer_32 := 3;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT0 : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_AOUT1 : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT0 : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT1 : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT2 : constant Interfaces.Integer_32 := 2;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT3 : constant Interfaces.Integer_32 := 3;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT4 : constant Interfaces.Integer_32 := 4;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT5 : constant Interfaces.Integer_32 := 5;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT6 : constant Interfaces.Integer_32 := 6;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_DOUT7 : constant Interfaces.Integer_32 := 7;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT0 : constant Interfaces.Integer_32 := 8;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT1 : constant Interfaces.Integer_32 := 9;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT2 : constant Interfaces.Integer_32 := 10;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT3 : constant Interfaces.Integer_32 := 11;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT4 : constant Interfaces.Integer_32 := 12;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT5 : constant Interfaces.Integer_32 := 13;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT6 : constant Interfaces.Integer_32 := 14;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_CONF_OUT7 : constant Interfaces.Integer_32 := 15;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT0 : constant Interfaces.Integer_32 := 16;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_DOUT1 : constant Interfaces.Integer_32 := 17;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT0 : constant Interfaces.Integer_32 := 18;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT1 : constant Interfaces.Integer_32 := 19;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT2 : constant Interfaces.Integer_32 := 20;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_PIN_TOOL_T1_DOUT3 : constant Interfaces.Integer_32 := 21;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_DIGITAL_OUT : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_FLAG : constant Interfaces.Integer_32 := 2;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_ANALOG_OUT : constant Interfaces.Integer_32 := 3;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE : constant Interfaces.Integer_32 := 4;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_FUN_SET_TOOL_VOLTAGE_T2 : constant Interfaces.Integer_32 := 5;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_OFF : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_ON : constant Interfaces.Integer_32 := 1;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_0V : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_12V : constant Interfaces.Integer_32 := 12;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_24V : constant Interfaces.Integer_32 := 24;
   CONST_UR_MSGS_SRV_SETIO_REQUEST_STATE_TOOL_VOLTAGE_48V : constant Interfaces.Integer_32 := 48;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_GOAL_TOOL_CONTACT : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_SUCCESSFUL : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_GOAL : constant Interfaces.Integer_32 := -1;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_INVALID_JOINTS : constant Interfaces.Integer_32 := -2;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_OLD_HEADER_TIMESTAMP : constant Interfaces.Integer_32 := -3;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_PATH_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -4;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_GOAL_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -5;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_TRIGGERED : constant Interfaces.Integer_32 := 0;
   CONST_UR_MSGS_ACTION_FOLLOWJOINTTRAJECTORYUNTIL_RESULT_NOT_TRIGGERED : constant Interfaces.Integer_32 := 1;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 6;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "RTDEControlInterface::moveJ";
   First_Native_Group      : constant String := "ur_dashboard_msgs";
   Ur_Mode_Power_Off : constant Interfaces.Integer_32 := 3;
   Ur_Mode_Idle : constant Interfaces.Integer_32 := 5;
   Ur_Mode_Running : constant Interfaces.Integer_32 := 7;
   Ur_Safety_Normal : constant Interfaces.Integer_32 := 1;
   Ur_Safety_Protective_Stop : constant Interfaces.Integer_32 := 3;
   Ur_Prog_Stopped : constant Interfaces.Integer_32 := 0;
   Ur_Prog_Playing : constant Interfaces.Integer_32 := 1;
   Ur_Tool_Voltage_24_V : constant Interfaces.Integer_32 := 24;
   -- Record UrDashboardModeCmd: UR Dashboard PowerOn, BrakeRelease, LoadProgram, and Play command
   type Ur_Dashboard_Mode_Cmd is record
      Dashboard_Op_Code : Interfaces.Integer_32;
      Robot_Mode_Target : Interfaces.Integer_32;
      Safety_Reset_Bit : Interfaces.Integer_32;
      Program_Slot_Id : Interfaces.Integer_32;
      Speed_Slider_Pct : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ur_Dashboard_Mode_Cmd);
   -- Record UrRtdeServoJCmd: 500Hz UR RTDE servoJ joint angle, velocity, and lookahead frame
   type Ur_Rtde_Servo_J_Cmd is record
      Axis_Index : Interfaces.Integer_32;
      Q_Des_Mrad : Interfaces.Integer_32;
      Dq_Des_Mrad_S : Interfaces.Integer_32;
      Lookahead_Ms : Interfaces.Integer_32;
      Gain_P : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ur_Rtde_Servo_J_Cmd);
   -- Record UrToolIoPayloadCmd: UR tool 24V power, digital/analog outputs, and payload mass
   type Ur_Tool_Io_Payload_Cmd is record
      Tool_Voltage_V : Interfaces.Integer_32;
      Dout_Pin_Idx : Interfaces.Integer_32;
      Dout_Level_Bit : Interfaces.Integer_32;
      Payload_Mass_G : Interfaces.Integer_32;
      Aout_Permille : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ur_Tool_Io_Payload_Cmd);
   -- Record UrRtdeReceiveTelemetry: UR Dashboard SafetyStatus, RobotMode, and actual RTDE q telemetry
   type Ur_Rtde_Receive_Telemetry is record
      Robot_Mode_Code : Interfaces.Integer_32;
      Safety_Mode_Code : Interfaces.Integer_32;
      Program_Running : Interfaces.Integer_32;
      Actual_Q_Mrad : Interfaces.Integer_32;
      Speed_Scaling_Pct : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Ur_Rtde_Receive_Telemetry);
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
   -- Subsystem UrDashboardClient (Ur_Dashboard_Client): ur_dashboard_msgs::srv::RawRequest / Load / Play
   function Ur_Dashboard_Client_Power_On_And_Release_Brakes (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ur_dashboard_client_power_on_and_release_brakes";
   -- Subsystem UrRtdeControlClient (Ur_Rtde_Control_Client): ur_rtde::RTDEControlInterface::servoJ / moveJ
   function Ur_Rtde_Control_Client_Send_Rtde_Servo_J (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ur_rtde_control_client_send_rtde_servo_j";
   -- Subsystem UrToolIoClient (Ur_Tool_Io_Client): ur_msgs::srv::SetIO / SetPayload
   function Ur_Tool_Io_Client_Set_Tool_Voltage_And_Payload (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ur_tool_io_client_set_tool_voltage_and_payload";
   -- Subsystem UrRtdeReceiveClient (Ur_Rtde_Receive_Client): ur_dashboard_msgs::msg::SafetyStatus / RTDE
   function Ur_Rtde_Receive_Client_Read_Rtde_And_Safety_Status (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_ur_rtde_receive_client_read_rtde_and_safety_status";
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
