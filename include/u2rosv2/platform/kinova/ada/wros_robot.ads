--  Complete kinova RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.kinova.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 518;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1530776326;
   Profile_Count           : constant Interfaces.Unsigned_32 := 55;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 55;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 55;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 22;
   Route_Count             : constant Interfaces.Unsigned_32 := 11489;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1921;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 9568;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 601;
   PROFILE_JACO_1_0_0_1_0_0 : constant Interfaces.Unsigned_32 := 996754363;
   PROFILE_JACO_1_0_1_1_0_1 : constant Interfaces.Unsigned_32 := 4252020531;
   PROFILE_JACO_INDIGO_0_0_1 : constant Interfaces.Unsigned_32 := 2517841796;
   PROFILE_JACO_JACO_0_0_1_0_0_1 : constant Interfaces.Unsigned_32 := 1537690239;
   PROFILE_JACO_KINETIC_0_0_1 : constant Interfaces.Unsigned_32 := 1110659435;
   PROFILE_JACO_MELODIC_0_0_1 : constant Interfaces.Unsigned_32 := 2070572997;
   PROFILE_JACO_NOETIC_0_0_1 : constant Interfaces.Unsigned_32 := 1004187800;
   PROFILE_JACO_V1_1_0_1_1_0 : constant Interfaces.Unsigned_32 := 2626538407;
   PROFILE_JACO_V1_1_1_1_1_1 : constant Interfaces.Unsigned_32 := 3778592903;
   PROFILE_JACO_V1_2_1_1_2_1 : constant Interfaces.Unsigned_32 := 237490063;
   PROFILE_KORTEX_2_0_0 : constant Interfaces.Unsigned_32 := 1316056010;
   PROFILE_KORTEX_2_1_0 : constant Interfaces.Unsigned_32 := 894343729;
   PROFILE_KORTEX_2_2_0 : constant Interfaces.Unsigned_32 := 2764038676;
   PROFILE_KORTEX_2_3_0 : constant Interfaces.Unsigned_32 := 2342326395;
   PROFILE_KORTEX_2_5_0 : constant Interfaces.Unsigned_32 := 161479101;
   PROFILE_KORTEX_2_6_0 : constant Interfaces.Unsigned_32 := 3631379712;
   PROFILE_KORTEX_2_7_0 : constant Interfaces.Unsigned_32 := 3762116711;
   PROFILE_KORTEX_2_8_0 : constant Interfaces.Unsigned_32 := 3618856002;
   PROFILE_KORTEX_3_2_0 : constant Interfaces.Unsigned_32 := 654712647;
   PROFILE_KORTEX_3_3_0 : constant Interfaces.Unsigned_32 := 544764000;
   PROFILE_KORTEX_3_4_0 : constant Interfaces.Unsigned_32 := 4250127377;
   PROFILE_LINK6_HUMBLE_1_0_0 : constant Interfaces.Unsigned_32 := 1324670092;
   PROFILE_LINK6_JAZZY_1_0_0 : constant Interfaces.Unsigned_32 := 1330559455;
   PROFILE_MOVO_KINETIC_1_0_0 : constant Interfaces.Unsigned_32 := 1002977135;
   PROFILE_MOVO_MASTER_1_0_0 : constant Interfaces.Unsigned_32 := 551253184;
   PROFILE_MOVO_V1_0_0_1_0_0 : constant Interfaces.Unsigned_32 := 395688067;
   PROFILE_MOVO_V1_1_0_1_1_0 : constant Interfaces.Unsigned_32 := 1701847651;
   PROFILE_ROS1_1_1_4_1_1_4 : constant Interfaces.Unsigned_32 := 2728073951;
   PROFILE_ROS1_KINETIC_2_2_2 : constant Interfaces.Unsigned_32 := 233354514;
   PROFILE_ROS1_MELODIC_2_2_2 : constant Interfaces.Unsigned_32 := 3908212288;
   PROFILE_ROS1_NOETIC_2_2_2 : constant Interfaces.Unsigned_32 := 1737363909;
   PROFILE_ROS1_V1_1_6_1_1_6 : constant Interfaces.Unsigned_32 := 1224086875;
   PROFILE_ROS1_V2_0_0_2_0_0 : constant Interfaces.Unsigned_32 := 2412909835;
   PROFILE_ROS1_V2_1_0_2_1_0 : constant Interfaces.Unsigned_32 := 3121615379;
   PROFILE_ROS1_V2_1_1_2_1_1 : constant Interfaces.Unsigned_32 := 1120935907;
   PROFILE_ROS1_V2_2_0_2_2_0 : constant Interfaces.Unsigned_32 := 523281883;
   PROFILE_ROS1_V2_2_1_2_2_1 : constant Interfaces.Unsigned_32 := 1445346019;
   PROFILE_ROS1_V2_2_2_2_2_2 : constant Interfaces.Unsigned_32 := 3150080011;
   PROFILE_ROS1_V2_3_0_2_3_0 : constant Interfaces.Unsigned_32 := 3458421539;
   PROFILE_ROS1_V2_5_2_2_5_2 : constant Interfaces.Unsigned_32 := 3913900867;
   PROFILE_ROS2_0_1_0_0_1_0 : constant Interfaces.Unsigned_32 := 1953192282;
   PROFILE_ROS2_0_2_0_0_2_0 : constant Interfaces.Unsigned_32 := 2493831218;
   PROFILE_ROS2_0_2_1_0_2_1 : constant Interfaces.Unsigned_32 := 532909482;
   PROFILE_ROS2_0_2_2_0_2_2 : constant Interfaces.Unsigned_32 := 1078484162;
   PROFILE_ROS2_0_2_3_0_2_3 : constant Interfaces.Unsigned_32 := 3236675610;
   PROFILE_ROS2_0_2_4_0_2_4 : constant Interfaces.Unsigned_32 := 3299391026;
   PROFILE_ROS2_0_2_5_0_2_5 : constant Interfaces.Unsigned_32 := 462246282;
   PROFILE_ROS2_0_2_6_0_2_6 : constant Interfaces.Unsigned_32 := 1379672706;
   PROFILE_ROS2_04_24_2023_FREEZE_0_1_0 : constant Interfaces.Unsigned_32 := 957899054;
   PROFILE_ROS2_HUMBLE_0_2_3 : constant Interfaces.Unsigned_32 := 3128152166;
   PROFILE_ROS2_JAZZY_0_2_6 : constant Interfaces.Unsigned_32 := 1530776326;
   PROFILE_ROS2_MAIN_0_2_5 : constant Interfaces.Unsigned_32 := 826630046;
   PROFILE_VISION1_1_1_4_1_1_4 : constant Interfaces.Unsigned_32 := 3432281237;
   PROFILE_VISION1_MASTER_1_0_0 : constant Interfaces.Unsigned_32 := 2160365658;
   PROFILE_VISION2_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 1004327165;
   WIRE_TYPE_EXAMPLE_INTERFACES_MSG_BOOL : constant Interfaces.Unsigned_32 := 73513993;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS : constant Interfaces.Unsigned_32 := 120001644;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT : constant Interfaces.Unsigned_32 := 190631043;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 233314272;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 384301588;
   WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND : constant Interfaces.Unsigned_32 := 386927652;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL : constant Interfaces.Unsigned_32 := 406361709;
   WIRE_TYPE_STD_MSGS_MSG_FLOAT64 : constant Interfaces.Unsigned_32 := 429464344;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE : constant Interfaces.Unsigned_32 := 444847766;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 504552599;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 674125851;
   WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_RESPONSE : constant Interfaces.Unsigned_32 := 676667939;
   WIRE_TYPE_EXAMPLE_INTERFACES_SRV_TRIGGER_REQUEST : constant Interfaces.Unsigned_32 := 828386813;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE : constant Interfaces.Unsigned_32 := 856739846;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 966192562;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 1082430533;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 1127843338;
   WIRE_TYPE_STD_MSGS_MSG_FLOAT64MULTIARRAY : constant Interfaces.Unsigned_32 := 1303890382;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE : constant Interfaces.Unsigned_32 := 1385888647;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 1468727807;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 1954551322;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYDIMENSION : constant Interfaces.Unsigned_32 := 2007778622;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 2062206021;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION : constant Interfaces.Unsigned_32 := 2076999440;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2078656193;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 2159287147;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2164356777;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 2170580265;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK : constant Interfaces.Unsigned_32 := 2443909577;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST : constant Interfaces.Unsigned_32 := 2478991880;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2481692989;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 2612483939;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL : constant Interfaces.Unsigned_32 := 2709551861;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2793640100;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2795060334;
   WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE : constant Interfaces.Unsigned_32 := 2818941008;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_GOAL : constant Interfaces.Unsigned_32 := 2875813468;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2975255862;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 2989102479;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_FEEDBACK : constant Interfaces.Unsigned_32 := 3026667480;
   WIRE_TYPE_STD_MSGS_MSG_MULTIARRAYLAYOUT : constant Interfaces.Unsigned_32 := 3073711352;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 3490289368;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_CONTROL_MSGS_ACTION_PARALLELGRIPPERCOMMAND_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 3604609272;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO : constant Interfaces.Unsigned_32 := 3610239674;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 3637406015;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY : constant Interfaces.Unsigned_32 := 3690838273;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 3732943991;
   WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID : constant Interfaces.Unsigned_32 := 4013926049;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK : constant Interfaces.Unsigned_32 := 4103457345;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ABORTED : constant Interfaces.Integer_32 := 6;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_ACCEPTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELED : constant Interfaces.Integer_32 := 5;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_CANCELING : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_EXECUTING : constant Interfaces.Integer_32 := 2;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_SUCCEEDED : constant Interfaces.Integer_32 := 4;
   CONST_ACTION_MSGS_MSG_GOALSTATUS_STATUS_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_GOAL_TERMINATED : constant Interfaces.Integer_32 := 3;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_NONE : constant Interfaces.Integer_32 := 0;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_REJECTED : constant Interfaces.Integer_32 := 1;
   CONST_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE_ERROR_UNKNOWN_GOAL_ID : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_GOAL_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -5;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_GOAL : constant Interfaces.Integer_32 := -1;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_INVALID_JOINTS : constant Interfaces.Integer_32 := -2;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_OLD_HEADER_TIMESTAMP : constant Interfaces.Integer_32 := -3;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_PATH_TOLERANCE_VIOLATED : constant Interfaces.Integer_32 := -4;
   CONST_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT_SUCCESSFUL : constant Interfaces.Integer_32 := 0;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_ROTATION : constant Interfaces.Integer_32 := 5;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_TRANSLATION : constant Interfaces.Integer_32 := 4;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_X_AXIS : constant Interfaces.Integer_32 := 1;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Y_AXIS : constant Interfaces.Integer_32 := 2;
   CONST_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE_Z_AXIS : constant Interfaces.Integer_32 := 3;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 1000;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 7;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "ethcomm.Ethernet_Communication_BroadcastSendPacket";
   First_Native_Group      : constant String := "kinova_classic";
   Kortex_Servo_Single_Level : constant Interfaces.Integer_32 := 2;
   Kortex_Servo_Low_Level : constant Interfaces.Integer_32 := 3;
   Kortex_Arm_Ready : constant Interfaces.Integer_32 := 3;
   Kortex_Fault_Clear : constant Interfaces.Integer_32 := 1;
   Kortex_Ctrl_Position : constant Interfaces.Integer_32 := 1;
   Kortex_Ctrl_Torque : constant Interfaces.Integer_32 := 3;
   Kortex_Gripper_Position : constant Interfaces.Integer_32 := 3;
   Kortex_Tool_Twist : constant Interfaces.Integer_32 := 2;
   -- Record KortexServoingModeCmd: Kortex SetServoingMode, ClearFaults, and ActuatorConfig mode
   type Kortex_Servoing_Mode_Cmd is record
      Servoing_Mode_Code : Interfaces.Integer_32;
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Clear_Faults_Bit : Interfaces.Integer_32;
      Brake_Engage_Bit : Interfaces.Integer_32;
      Session_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kortex_Servoing_Mode_Cmd);
   -- Record KortexCyclicActuatorCmd: 1kHz Kinova BaseCyclic actuator position/velocity/torque command
   type Kortex_Cyclic_Actuator_Cmd is record
      Actuator_Idx : Interfaces.Integer_32;
      Cmd_Flags : Interfaces.Integer_32;
      Position_Mdeg : Interfaces.Integer_32;
      Velocity_Mdeg_S : Interfaces.Integer_32;
      Torque_Mnm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kortex_Cyclic_Actuator_Cmd);
   -- Record KortexGripperFingerCmd: Kinova Robotiq 2F-85 gripper finger position/speed/force
   type Kortex_Gripper_Finger_Cmd is record
      Gripper_Mode_Code : Interfaces.Integer_32;
      Finger_Id : Interfaces.Integer_32;
      Position_Permille : Interfaces.Integer_32;
      Speed_Permille : Interfaces.Integer_32;
      Force_Permille : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kortex_Gripper_Finger_Cmd);
   -- Record KortexCyclicTelemetry: Kortex ActuatorCyclic_Feedback voltage, current, and torque
   type Kortex_Cyclic_Telemetry is record
      Arm_State_Code : Interfaces.Integer_32;
      Bus_Voltage_Mv : Interfaces.Integer_32;
      Actuator_Pos_Mdeg : Interfaces.Integer_32;
      Motor_Current_Ma : Interfaces.Integer_32;
      Fault_Bank_A : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Kortex_Cyclic_Telemetry);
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
   -- Subsystem KortexBaseConfigClient (Kortex_Base_Config_Client): Kinova::Api::Base::BaseClient / ActuatorConfigClient
   function Kortex_Base_Config_Client_Configure_Servoing_And_Faults (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kortex_base_config_client_configure_servoing_and_faults";
   -- Subsystem KortexBaseCyclicClient (Kortex_Base_Cyclic_Client): Kinova::Api::BaseCyclic::BaseCyclicClient::Refresh
   function Kortex_Base_Cyclic_Client_Refresh_Cyclic_Actuator_Cmd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kortex_base_cyclic_client_refresh_cyclic_actuator_cmd";
   -- Subsystem KortexGripperClient (Kortex_Gripper_Client): Kinova::Api::Base::SendGripperCommand
   function Kortex_Gripper_Client_Send_Gripper_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kortex_gripper_client_send_gripper_command";
   -- Subsystem KortexFeedbackTelemetryClient (Kortex_Feedback_Telemetry_Client): kortex_driver::ActuatorCyclic_Feedback
   function Kortex_Feedback_Telemetry_Client_Decode_Actuator_Cyclic_Feedback (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_kortex_feedback_telemetry_client_decode_actuator_cyclic_feedback";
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
