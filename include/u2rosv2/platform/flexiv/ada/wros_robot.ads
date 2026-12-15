--  Complete flexiv RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.flexiv.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 131328;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 4005340290;
   Profile_Count           : constant Interfaces.Unsigned_32 := 38;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 80;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 80;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 34;
   Route_Count             : constant Interfaces.Unsigned_32 := 4915;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 977;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 3938;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 55;
   PROFILE_FOXY_HEAD_0_9_0 : constant Interfaces.Unsigned_32 := 1266375369;
   PROFILE_FOXY_0_6_0 : constant Interfaces.Unsigned_32 := 1190304571;
   PROFILE_FOXY_0_6_1 : constant Interfaces.Unsigned_32 := 1173526952;
   PROFILE_FOXY_0_7_0 : constant Interfaces.Unsigned_32 := 1612016852;
   PROFILE_FOXY_0_8_0 : constant Interfaces.Unsigned_32 := 3464912213;
   PROFILE_FOXY_0_9_0 : constant Interfaces.Unsigned_32 := 3886624494;
   PROFILE_HUMBLE_V1_HEAD_1_9_4 : constant Interfaces.Unsigned_32 := 1920793017;
   PROFILE_HUMBLE_0_10_0 : constant Interfaces.Unsigned_32 := 2516920271;
   PROFILE_HUMBLE_0_8_0 : constant Interfaces.Unsigned_32 := 1324895238;
   PROFILE_HUMBLE_0_9_1 : constant Interfaces.Unsigned_32 := 3570721210;
   PROFILE_HUMBLE_1_4_0 : constant Interfaces.Unsigned_32 := 1633839325;
   PROFILE_HUMBLE_1_5_0 : constant Interfaces.Unsigned_32 := 1508325206;
   PROFILE_HUMBLE_1_5_1 : constant Interfaces.Unsigned_32 := 1525102825;
   PROFILE_HUMBLE_1_6_0 : constant Interfaces.Unsigned_32 := 3066256519;
   PROFILE_HUMBLE_1_7_0 : constant Interfaces.Unsigned_32 := 2956307872;
   PROFILE_HUMBLE_1_8_0 : constant Interfaces.Unsigned_32 := 353748297;
   PROFILE_HUMBLE_1_9_0 : constant Interfaces.Unsigned_32 := 775460578;
   PROFILE_HUMBLE_1_9_1 : constant Interfaces.Unsigned_32 := 792238197;
   PROFILE_HUMBLE_1_9_3 : constant Interfaces.Unsigned_32 := 758682959;
   PROFILE_HUMBLE_1_9_4 : constant Interfaces.Unsigned_32 := 708350102;
   PROFILE_HUMBLE_2_0_0 : constant Interfaces.Unsigned_32 := 3154917560;
   PROFILE_HUMBLE_2_1_0 : constant Interfaces.Unsigned_32 := 585670047;
   PROFILE_JAZZY_V1_HEAD_1_9_4 : constant Interfaces.Unsigned_32 := 2661580080;
   PROFILE_JAZZY_1_8_0 : constant Interfaces.Unsigned_32 := 3577699592;
   PROFILE_JAZZY_1_9_0 : constant Interfaces.Unsigned_32 := 998109487;
   PROFILE_JAZZY_1_9_1 : constant Interfaces.Unsigned_32 := 981331868;
   PROFILE_JAZZY_1_9_3 : constant Interfaces.Unsigned_32 := 1014887106;
   PROFILE_JAZZY_1_9_4 : constant Interfaces.Unsigned_32 := 930999011;
   PROFILE_JAZZY_2_0_0 : constant Interfaces.Unsigned_32 := 1436092777;
   PROFILE_JAZZY_2_1_0 : constant Interfaces.Unsigned_32 := 4005340290;
   PROFILE_LYRICAL_V1_HEAD_1_9_4 : constant Interfaces.Unsigned_32 := 84290;
   PROFILE_LYRICAL_1_9_4 : constant Interfaces.Unsigned_32 := 373838385;
   PROFILE_MAIN_HEAD_0_10_0 : constant Interfaces.Unsigned_32 := 284276998;
   PROFILE_NOETIC_0_10_0 : constant Interfaces.Unsigned_32 := 3574946932;
   PROFILE_NOETIC_0_6_1 : constant Interfaces.Unsigned_32 := 1762553342;
   PROFILE_NOETIC_0_7_0 : constant Interfaces.Unsigned_32 := 53611178;
   PROFILE_NOETIC_0_8_0 : constant Interfaces.Unsigned_32 := 2634148287;
   PROFILE_NOETIC_0_9_0 : constant Interfaces.Unsigned_32 := 3055860568;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUS : constant Interfaces.Unsigned_32 := 120001644;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_RESULT : constant Interfaces.Unsigned_32 := 190631043;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 197772519;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 233314272;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 278190254;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_VECTOR3 : constant Interfaces.Unsigned_32 := 330273489;
   WIRE_TYPE_CONTROL_MSGS_MSG_GRIPPERCOMMAND : constant Interfaces.Unsigned_32 := 386927652;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWISTSTAMPED : constant Interfaces.Unsigned_32 := 400168000;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GOAL : constant Interfaces.Unsigned_32 := 406361709;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTRAJECTORYCONTROLLERSTATE : constant Interfaces.Unsigned_32 := 444847766;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 504552599;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 584285883;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 619031929;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 674125851;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTCOMPONENTTOLERANCE : constant Interfaces.Unsigned_32 := 856739846;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_RESULT : constant Interfaces.Unsigned_32 := 946705105;
   WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_REQUEST : constant Interfaces.Unsigned_32 := 953873090;
   WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMAND : constant Interfaces.Unsigned_32 := 962767339;
   WIRE_TYPE_STD_MSGS_MSG_HEADER : constant Interfaces.Unsigned_32 := 1051438685;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 1082430533;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 1127843338;
   WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATE : constant Interfaces.Unsigned_32 := 1358283133;
   WIRE_TYPE_CONTROL_MSGS_MSG_JOINTTOLERANCE : constant Interfaces.Unsigned_32 := 1385888647;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSE : constant Interfaces.Unsigned_32 := 1403995258;
   WIRE_TYPE_FLEXIV_MSGS_MSG_ROBOTSTATES : constant Interfaces.Unsigned_32 := 1457557399;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 1468727807;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POINT : constant Interfaces.Unsigned_32 := 1571244019;
   WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMAND : constant Interfaces.Unsigned_32 := 1733319775;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 1788634425;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 1797818901;
   WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMANDS : constant Interfaces.Unsigned_32 := 1860562381;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_RESULT : constant Interfaces.Unsigned_32 := 1896446479;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 2062206021;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_DURATION : constant Interfaces.Unsigned_32 := 2076999440;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2078656193;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 2159287147;
   WIRE_TYPE_FLEXIV_RDK_MSG_ROBOTSTATES : constant Interfaces.Unsigned_32 := 2162092298;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_GETRESULT_REQUEST : constant Interfaces.Unsigned_32 := 2164356777;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_MULTIDOFJOINTTRAJECTORY : constant Interfaces.Unsigned_32 := 2170580265;
   WIRE_TYPE_FLEXIV_MSGS_MSG_MODE : constant Interfaces.Unsigned_32 := 2190926896;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCH : constant Interfaces.Unsigned_32 := 2294980202;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 2338475580;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_FEEDBACK : constant Interfaces.Unsigned_32 := 2443909577;
   WIRE_TYPE_FLEXIV_RDK_MSG_JOINTPOSITIONCOMMAND : constant Interfaces.Unsigned_32 := 2454548332;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_REQUEST : constant Interfaces.Unsigned_32 := 2478991880;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2481692989;
   WIRE_TYPE_CONTROL_MSGS_ACTION_GRIPPERCOMMAND_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 2612483939;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GOAL : constant Interfaces.Unsigned_32 := 2709551861;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 2710083051;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TWIST : constant Interfaces.Unsigned_32 := 2728878210;
   WIRE_TYPE_BUILTIN_INTERFACES_MSG_TIME : constant Interfaces.Unsigned_32 := 2749373673;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_RESPONSE : constant Interfaces.Unsigned_32 := 2792403301;
   WIRE_TYPE_CONTROL_MSGS_SRV_QUERYTRAJECTORYSTATE_RESPONSE : constant Interfaces.Unsigned_32 := 2793640100;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_GOAL : constant Interfaces.Unsigned_32 := 2814043129;
   WIRE_TYPE_SENSOR_MSGS_MSG_JOINTSTATE : constant Interfaces.Unsigned_32 := 2818941008;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_POSESTAMPED : constant Interfaces.Unsigned_32 := 2848275800;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_WRENCHSTAMPED : constant Interfaces.Unsigned_32 := 2868157576;
   WIRE_TYPE_STD_MSGS_MSG_BOOL : constant Interfaces.Unsigned_32 := 2889004680;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_MOVE_FEEDBACK : constant Interfaces.Unsigned_32 := 2896592893;
   WIRE_TYPE_FLEXIV_MSGS_MSG_JOINTPOSVEL : constant Interfaces.Unsigned_32 := 2917857312;
   WIRE_TYPE_ACTION_MSGS_SRV_CANCELGOAL_REQUEST : constant Interfaces.Unsigned_32 := 2975255862;
   WIRE_TYPE_FLEXIV_MSGS_MSG_DIGITAL : constant Interfaces.Unsigned_32 := 3018271517;
   WIRE_TYPE_FLEXIV_RDK_SRV_INVOKE_RESPONSE : constant Interfaces.Unsigned_32 := 3423280686;
   WIRE_TYPE_FLEXIV_RDK_MSG_CARTESIANCOMMANDS : constant Interfaces.Unsigned_32 := 3481344324;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACKMESSAGE : constant Interfaces.Unsigned_32 := 3490289368;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_GOAL : constant Interfaces.Unsigned_32 := 3495628699;
   WIRE_TYPE_STD_SRVS_SRV_TRIGGER_RESPONSE : constant Interfaces.Unsigned_32 := 3505427558;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_QUATERNION : constant Interfaces.Unsigned_32 := 3542516987;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALINFO : constant Interfaces.Unsigned_32 := 3610239674;
   WIRE_TYPE_GEOMETRY_MSGS_MSG_TRANSFORM : constant Interfaces.Unsigned_32 := 3634546013;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_GETRESULT_RESPONSE : constant Interfaces.Unsigned_32 := 3637406015;
   WIRE_TYPE_FLEXIV_MSGS_MSG_GPIOSTATES : constant Interfaces.Unsigned_32 := 3644633318;
   WIRE_TYPE_ACTION_MSGS_MSG_GOALSTATUSARRAY : constant Interfaces.Unsigned_32 := 3690838273;
   WIRE_TYPE_TRAJECTORY_MSGS_MSG_JOINTTRAJECTORYPOINT : constant Interfaces.Unsigned_32 := 3732943991;
   WIRE_TYPE_FLEXIV_RDK_MSG_JOINTTORQUECOMMANDS : constant Interfaces.Unsigned_32 := 3998284360;
   WIRE_TYPE_UNIQUE_IDENTIFIER_MSGS_MSG_UUID : constant Interfaces.Unsigned_32 := 4013926049;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_FEEDBACK : constant Interfaces.Unsigned_32 := 4103074159;
   WIRE_TYPE_CONTROL_MSGS_ACTION_FOLLOWJOINTTRAJECTORY_FEEDBACK : constant Interfaces.Unsigned_32 := 4103457345;
   WIRE_TYPE_FLEXIV_MSGS_ACTION_GRASP_SENDGOAL_REQUEST : constant Interfaces.Unsigned_32 := 4120596831;
   WIRE_TYPE_STD_SRVS_SRV_TRIGGER_REQUEST : constant Interfaces.Unsigned_32 := 4123542794;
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
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_IDLE : constant Interfaces.Integer_32 := 0;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_CARTESIAN_MOTION_FORCE : constant Interfaces.Integer_32 := 9;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_IMPEDANCE : constant Interfaces.Integer_32 := 3;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_JOINT_POSITION : constant Interfaces.Integer_32 := 5;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PLAN_EXECUTION : constant Interfaces.Integer_32 := 6;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_PRIMITIVE_EXECUTION : constant Interfaces.Integer_32 := 7;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_NRT_SUPER_PRIMITIVE : constant Interfaces.Integer_32 := 10;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_CARTESIAN_MOTION_FORCE : constant Interfaces.Integer_32 := 8;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_IMPEDANCE : constant Interfaces.Integer_32 := 2;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_POSITION : constant Interfaces.Integer_32 := 4;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_RT_JOINT_TORQUE : constant Interfaces.Integer_32 := 1;
   CONST_FLEXIV_MSGS_MSG_MODE_MODE_UNKNOWN : constant Interfaces.Integer_32 := -1;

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
   First_Native_Method     : constant String := "Gripper.getGripperStates";
   First_Native_Group      : constant String := "flexiv_rdk";
   Flexiv_Mode_Idle : constant Interfaces.Integer_32 := 0;
   Flexiv_Mode_Rt_Joint_Position : constant Interfaces.Integer_32 := 1;
   Flexiv_Mode_Rt_Joint_Torque : constant Interfaces.Integer_32 := 2;
   Flexiv_Mode_Nrt_Cartesian : constant Interfaces.Integer_32 := 4;
   Flexiv_Mode_Nrt_Plan_Exec : constant Interfaces.Integer_32 := 5;
   Flexiv_Gripper_Move : constant Interfaces.Integer_32 := 1;
   Flexiv_Gripper_Grasp : constant Interfaces.Integer_32 := 2;
   Flexiv_Fault_None : constant Interfaces.Integer_32 := 0;
   -- Record FlexivOperationalModeCmd: Flexiv RDK SetMode, Enable, and ClearFault command
   type Flexiv_Operational_Mode_Cmd is record
      Rdk_Mode_Code : Interfaces.Integer_32;
      Enable_Drive_Bit : Interfaces.Integer_32;
      Clear_Fault_Bit : Interfaces.Integer_32;
      Plan_Index_Id : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Flexiv_Operational_Mode_Cmd);
   -- Record FlexivRtJointTorqueCmd: 1kHz Flexiv RDK StreamJointTorque / StreamJointPosition
   type Flexiv_Rt_Joint_Torque_Cmd is record
      Control_Mode_Code : Interfaces.Integer_32;
      Axis_Index : Interfaces.Integer_32;
      Pos_Q_Mrad : Interfaces.Integer_32;
      Torque_Mnm : Interfaces.Integer_32;
      Max_Vel_Mrad_S : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Flexiv_Rt_Joint_Torque_Cmd);
   -- Record FlexivCartesianImpedanceCmd: Flexiv RDK Cartesian impedance stiffness and Gripper command
   type Flexiv_Cartesian_Impedance_Cmd is record
      Gripper_Op_Code : Interfaces.Integer_32;
      Width_Um : Interfaces.Integer_32;
      Force_Limit_Mn : Interfaces.Integer_32;
      Trans_Stiff_N_M : Interfaces.Integer_32;
      Do_Port_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Flexiv_Cartesian_Impedance_Cmd);
   -- Record FlexivRobotStatesTelemetry: Flexiv RDK RobotStates, digital IO, and external wrench telemetry
   type Flexiv_Robot_States_Telemetry is record
      Rdk_Mode_Code : Interfaces.Integer_32;
      Fault_State_Bit : Interfaces.Integer_32;
      Joint_Q_Mrad : Interfaces.Integer_32;
      Ext_Force_Mn : Interfaces.Integer_32;
      Digital_In_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Flexiv_Robot_States_Telemetry);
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
   -- Subsystem FlexivModeLifecycleClient (Flexiv_Mode_Lifecycle_Client): flexiv::rdk::Robot::Enable / SetMode / ClearFault
   function Flexiv_Mode_Lifecycle_Client_Enable_And_Set_Rdk_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_flexiv_mode_lifecycle_client_enable_and_set_rdk_mode";
   -- Subsystem FlexivRtTorqueMotionClient (Flexiv_Rt_Torque_Motion_Client): flexiv::rdk::Robot::StreamJointTorque
   function Flexiv_Rt_Torque_Motion_Client_Stream_Joint_Torque_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_flexiv_rt_torque_motion_client_stream_joint_torque_command";
   -- Subsystem FlexivCartesianGripperClient (Flexiv_Cartesian_Gripper_Client): flexiv::rdk::Gripper::Grasp / Robot::SetCartesianImpedance
   function Flexiv_Cartesian_Gripper_Client_Set_Cartesian_Stiffness_And_Gripper (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_flexiv_cartesian_gripper_client_set_cartesian_stiffness_and_gripper";
   -- Subsystem FlexivRobotStatesClient (Flexiv_Robot_States_Client): flexiv_msgs::msg::Digital / flexiv::rdk::RobotStates
   function Flexiv_Robot_States_Client_Decode_Robot_States_And_Digital_Io (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_flexiv_robot_states_client_decode_robot_states_and_digital_io";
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
