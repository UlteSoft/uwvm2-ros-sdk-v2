--  Complete abb RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.abb.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 1280;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 66756009;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 3;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 139;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 127;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 286;
   PROFILE_ABB_ROBOT_DRIVER_0_5_0 : constant Interfaces.Unsigned_32 := 66756009;
   PROFILE_ABB_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 1147717684;
   WIRE_TYPE_ABB_RAPID_MSGS_POS : constant Interfaces.Unsigned_32 := 1;
   WIRE_TYPE_ABB_RAPID_MSGS_ORIENT : constant Interfaces.Unsigned_32 := 2;
   WIRE_TYPE_ABB_RAPID_MSGS_POSE : constant Interfaces.Unsigned_32 := 3;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_UNDEFINED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_ERROR : constant Interfaces.Integer_32 := 2;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_STOPPED : constant Interfaces.Integer_32 := 3;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_EGM_RUNNING : constant Interfaces.Integer_32 := 4;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_UNDEFINED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_ON : constant Interfaces.Integer_32 := 2;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_MOTORS_OFF : constant Interfaces.Integer_32 := 3;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_UNDEFINED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_STOPPED : constant Interfaces.Integer_32 := 2;
   CONST_ABB_EGM_MSGS_EGMCHANNELSTATE_RAPID_RUNNING : constant Interfaces.Integer_32 := 3;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_UNKNOWN : constant Interfaces.Integer_32 := 1;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_IDLE : constant Interfaces.Integer_32 := 2;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_INITIALIZE : constant Interfaces.Integer_32 := 3;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_RAPID_ROUTINE : constant Interfaces.Integer_32 := 4;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_SM_STATE_RUN_EGM_ROUTINE : constant Interfaces.Integer_32 := 5;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_UNKNOWN : constant Interfaces.Integer_32 := 1;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_NONE : constant Interfaces.Integer_32 := 2;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_JOINT : constant Interfaces.Integer_32 := 3;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_RUN_POSE : constant Interfaces.Integer_32 := 4;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP : constant Interfaces.Integer_32 := 5;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_START_STREAM : constant Interfaces.Integer_32 := 6;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_STATEMACHINESTATE_EGM_ACTION_STOP_STREAM : constant Interfaces.Integer_32 := 7;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_UNKNOWN : constant Interfaces.Integer_32 := 1;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_NONE : constant Interfaces.Integer_32 := 2;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_INITIALIZE : constant Interfaces.Integer_32 := 3;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_CALIBRATE : constant Interfaces.Integer_32 := 4;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_MOVE_TO : constant Interfaces.Integer_32 := 5;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_IN : constant Interfaces.Integer_32 := 6;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_GRIP_OUT : constant Interfaces.Integer_32 := 7;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_1 : constant Interfaces.Integer_32 := 8;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_ON_2 : constant Interfaces.Integer_32 := 9;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_1 : constant Interfaces.Integer_32 := 10;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_BLOW_OFF_2 : constant Interfaces.Integer_32 := 11;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_1 : constant Interfaces.Integer_32 := 12;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_ON_2 : constant Interfaces.Integer_32 := 13;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_1 : constant Interfaces.Integer_32 := 14;
   CONST_ABB_RAPID_SM_ADDIN_MSGS_SETSGCOMMANDREQUEST_SG_COMMAND_VACUUM_OFF_2 : constant Interfaces.Integer_32 := 15;
   CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNKNOWN : constant Interfaces.Integer_32 := 1;
   CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_READY : constant Interfaces.Integer_32 := 2;
   CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STOPPED : constant Interfaces.Integer_32 := 3;
   CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_STARTED : constant Interfaces.Integer_32 := 4;
   CONST_ABB_ROBOT_MSGS_RAPIDTASKSTATE_EXECUTION_STATE_UNINITIALIZED : constant Interfaces.Integer_32 := 5;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SUCCESS : constant String := "";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SUCCESS : constant Interfaces.Integer_32 := 1;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_FAILED : constant String := "Service failed (e.g. timeout or resource not found, see the DEBUG log for details)";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_FAILED : constant Interfaces.Integer_32 := 2;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SERVER_IS_BUSY : constant String := "Server is busy";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SERVER_IS_BUSY : constant Interfaces.Integer_32 := 1001;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_FILENAME : constant String := "Filename is empty";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_FILENAME : constant Interfaces.Integer_32 := 2001;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_SIGNAL_NAME : constant String := "Signal name is empty";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_SIGNAL_NAME : constant Interfaces.Integer_32 := 2002;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_TASK_NAME : constant String := "RAPID task name is empty";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_TASK_NAME : constant Interfaces.Integer_32 := 2003;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_MODULE_NAME : constant String := "RAPID module name is empty";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_MODULE_NAME : constant Interfaces.Integer_32 := 2004;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_EMPTY_RAPID_SYMBOL_NAME : constant String := "RAPID symbol name is empty";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_EMPTY_RAPID_SYMBOL_NAME : constant Interfaces.Integer_32 := 2005;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_NOT_IN_AUTO_MODE : constant String := "Robot controller is not in AUTO mode";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_NOT_IN_AUTO_MODE : constant Interfaces.Integer_32 := 3001;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_OFF : constant String := "Motors are off";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_OFF : constant Interfaces.Integer_32 := 3002;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_MOTORS_ARE_ON : constant String := "Motors are on";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_MOTORS_ARE_ON : constant Interfaces.Integer_32 := 3003;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_STOPPED : constant String := "RAPID has not been stopped";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_STOPPED : constant Interfaces.Integer_32 := 3004;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RAPID_NOT_RUNNING : constant String := "RAPID is not running";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_RAPID_NOT_RUNNING : constant Interfaces.Integer_32 := 3005;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_RUNTIME_STATES_MISSING : constant String := "No runtime states received for any StateMachine Add-In instance";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_RUNTIME_STATES_MISSING : constant Interfaces.Integer_32 := 4001;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNKNOWN_RAPID_TASK : constant String := "RAPID task not found among known StateMachine Add-In instances";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNKNOWN_RAPID_TASK : constant Interfaces.Integer_32 := 4002;
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_SM_UNINITIALIZED : constant String := "StateMachine Add-In instance has not been initialized";
   CONST_ABB_ROBOT_MSGS_SERVICERESPONSES_RC_SM_UNINITIALIZED : constant Interfaces.Integer_32 := 4003;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_NONE : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_TCP_ROBOT : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_ROBOT : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_TYPE_SINGLE : constant Interfaces.Integer_32 := 4;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_DEACTIVATED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_ROBOT_MECHANICALUNIT_MODE_ACTIVATED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNKNOWN : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_READY : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STOPPED : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_STARTED : constant Interfaces.Integer_32 := 4;
   CONST_ABB_PROTO_ABB_ROBOT_RAPIDTASK_EXECUTIONSTATE_UNINITIALIZED : constant Interfaces.Integer_32 := 5;
   CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_COMMAND : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_DATA : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_CORRECTION : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_EGM_EGMHEADER_MESSAGETYPE_MSGTYPE_PATH_CORRECTION : constant Interfaces.Integer_32 := 4;
   CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_ON : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_EGMMOTORSTATE_MOTORSTATETYPE_MOTORS_OFF : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_ERROR : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_STOPPED : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_EGMMCISTATE_MCISTATETYPE_MCI_RUNNING : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_STOPPED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_EGMRAPIDCTRLEXECSTATE_RAPIDCTRLEXECSTATETYPE_RAPID_RUNNING : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_MESSAGETYPE_DATA : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_6_10_AND_NEWER : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_AND_6_06_03 : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_RWVERSION_RW_BETWEEN_6_07_AND_6_09_02 : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_0 : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_HEADER_EGMVERSION_EGM_1_1 : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_ERROR : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_STOPPED : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_EGMSTATE_EGM_RUNNING : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_ON : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_MOTORSTATE_MOTORS_OFF : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_STOPPED : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_STATUS_RAPIDEXECUTIONSTATE_RAPID_RUNNING : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_UNDEFINED : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_NORMAL : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_RAMP_DOWN : constant Interfaces.Integer_32 := 2;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_STATE_STATIC_GOAL : constant Interfaces.Integer_32 := 3;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_NONE : constant Interfaces.Integer_32 := 0;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_RUNNING : constant Interfaces.Integer_32 := 1;
   CONST_ABB_PROTO_ABB_EGM_WRAPPER_TRAJECTORY_EXECUTIONPROGRESS_SUBSTATE_FINISHED : constant Interfaces.Integer_32 := 2;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 250;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 6;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 0;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "Channel::getMechanicalUnitGroupName";
   First_Native_Group      : constant String := "std_msgs";
   Abb_Rws_Opmode_Init : constant Interfaces.Integer_32 := 0;
   Abb_Rws_Opmode_Auto : constant Interfaces.Integer_32 := 1;
   Abb_Rws_Opmode_Manual_Reduced : constant Interfaces.Integer_32 := 2;
   Abb_Egm_State_Stopped : constant Interfaces.Integer_32 := 0;
   Abb_Egm_State_Running : constant Interfaces.Integer_32 := 2;
   Abb_Motors_Off : constant Interfaces.Integer_32 := 0;
   Abb_Motors_On : constant Interfaces.Integer_32 := 1;
   Abb_Rapid_Exec_Running : constant Interfaces.Integer_32 := 1;
   -- Record AbbRwsStateCmd: RWS state machine and motor power transition command
   type Abb_Rws_State_Cmd is record
      Op_Mode_Code : Interfaces.Integer_32;
      Motors_State : Interfaces.Integer_32;
      Rapid_Exec_Flag : Interfaces.Integer_32;
      Sm_Addin_State : Interfaces.Integer_32;
      Mech_Unit_Idx : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Abb_Rws_State_Cmd);
   -- Record AbbEgmJointCmd: 250Hz EGM joint position and speed reference
   type Abb_Egm_Joint_Cmd is record
      Egm_Channel_Idx : Interfaces.Integer_32;
      Axis_Index : Interfaces.Integer_32;
      Joint_Target_Mdeg : Interfaces.Integer_32;
      Speed_Ref_Mdeg_S : Interfaces.Integer_32;
      Cond_Min_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Abb_Egm_Joint_Cmd);
   -- Record AbbRapidIoCmd: RAPID symbol write and digital/analog signal command
   type Abb_Rapid_Io_Cmd is record
      Signal_Port_Idx : Interfaces.Integer_32;
      Digital_Out_Val : Interfaces.Integer_32;
      Analog_Mv_Out : Interfaces.Integer_32;
      Rapid_Task_Idx : Interfaces.Integer_32;
      Symbol_Tag_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Abb_Rapid_Io_Cmd);
   -- Record AbbEgmControllerTelemetry: ABB controller EGM utilization and RWS motor telemetry
   type Abb_Egm_Controller_Telemetry is record
      Ctrl_Mode_Code : Interfaces.Integer_32;
      Egm_Util_Pct : Interfaces.Integer_32;
      Axis_Pos_Mdeg : Interfaces.Integer_32;
      Axis_Vel_Mdeg_S : Interfaces.Integer_32;
      Motors_On_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Abb_Egm_Controller_Telemetry);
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
   -- Subsystem AbbRwsStateMachineClient (Abb_Rws_State_Machine_Client): abb::rws::RWSStateMachineInterface::services
   function Abb_Rws_State_Machine_Client_Set_Auto_Motors_And_Rapid (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_abb_rws_state_machine_client_set_auto_motors_and_rapid";
   -- Subsystem AbbEgmGuidanceClient (Abb_Egm_Guidance_Client): abb::egm::EGMControllerInterface::write
   function Abb_Egm_Guidance_Client_Send_Egm_Joint_Reference (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_abb_egm_guidance_client_send_egm_joint_reference";
   -- Subsystem AbbRapidIoClient (Abb_Rapid_Io_Client): abb::rws::RWSInterface::setIOSignal
   function Abb_Rapid_Io_Client_Write_Signal_And_Symbol (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_abb_rapid_io_client_write_signal_and_symbol";
   -- Subsystem AbbControllerMonitorClient (Abb_Controller_Monitor_Client): abb::egm::EGMControllerInterface::read
   function Abb_Controller_Monitor_Client_Monitor_Controller_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_abb_controller_monitor_client_monitor_controller_state";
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
