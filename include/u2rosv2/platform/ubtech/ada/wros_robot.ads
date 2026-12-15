--  Complete ubtech RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.ubtech.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 4288009472;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_TK_SDK_1_0_0 : constant Interfaces.Unsigned_32 := 4288009472;
   WIRE_TYPE_GRAB_DEMO_MSGS_GRASPCANDIDATE : constant Interfaces.Unsigned_32 := 1;
   CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STAND : constant Interfaces.Integer_32 := 0;
   CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_WALK : constant Interfaces.Integer_32 := 1;
   CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_CROUCH : constant Interfaces.Integer_32 := 2;
   CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_LEFT : constant Interfaces.Integer_32 := 0;
   CONST_GRAB_DEMO_MSGS_MSG_GRASPCANDIDATE_HAND_RIGHT : constant Interfaces.Integer_32 := 1;
   CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_POSITION : constant Interfaces.Integer_32 := 1;
   CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_ON : constant Interfaces.Integer_32 := 1;
   CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_CONFIRMED : constant Interfaces.Integer_32 := 1;
   CONST_WALKER_MSGS_MSG_WALKCOMMAND_GAIT_STOP : constant Interfaces.Integer_32 := 3;
   CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_VELOCITY : constant Interfaces.Integer_32 := 2;
   CONST_WALKER_MSGS_MSG_JOINTCOMMAND_MODE_TORQUE : constant Interfaces.Integer_32 := 3;
   CONST_WALKER_MSGS_MSG_POWERSTATE_SERVO_POWER_OFF : constant Interfaces.Integer_32 := 0;
   CONST_WALKER_MSGS_MSG_HANDSTATUS_GRASP_IDLE : constant Interfaces.Integer_32 := 0;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 32;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 500;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 27;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 26;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 20;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "WalkerSdk::Connect";
   First_Native_Group      : constant String := "grab_demo_msgs";
   Walker_Gait_Stand : constant Interfaces.Integer_32 := 0;
   Walker_Gait_Walk : constant Interfaces.Integer_32 := 1;
   Walker_Gait_Crouch : constant Interfaces.Integer_32 := 2;
   Walker_Limb_Upper : constant Interfaces.Integer_32 := 1;
   Walker_Limb_Lower : constant Interfaces.Integer_32 := 2;
   Walker_Hand_Left : constant Interfaces.Integer_32 := 0;
   Walker_Hand_Right : constant Interfaces.Integer_32 := 1;
   Walker_Servo_Enabled : constant Interfaces.Integer_32 := 1;
   -- Record WalkerGaitModeCmd: Walker bipedal gait mode and servo enable transition command
   type Walker_Gait_Mode_Cmd is record
      Gait_Mode_Code : Interfaces.Integer_32;
      Servo_Power_Bit : Interfaces.Integer_32;
      Walk_Step_Hz_X10 : Interfaces.Integer_32;
      Step_Length_Mm : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Walker_Gait_Mode_Cmd);
   -- Record WalkerLimbJointCmd: 500Hz Walker upper/lower limb joint trajectory command
   type Walker_Limb_Joint_Cmd is record
      Limb_Group_Code : Interfaces.Integer_32;
      Joint_Index : Interfaces.Integer_32;
      Pos_Q_Mrad : Interfaces.Integer_32;
      Vel_Dq_Mrad_S : Interfaces.Integer_32;
      Stiffness_Permille : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Walker_Limb_Joint_Cmd);
   -- Record WalkerHandGraspCmd: UBTECH Walker GraspCandidate pose score and finger grasp
   type Walker_Hand_Grasp_Cmd is record
      Hand_Side_Code : Interfaces.Integer_32;
      Candidate_Score_Permille : Interfaces.Integer_32;
      Grasp_Width_Um : Interfaces.Integer_32;
      Grasp_Force_Mn : Interfaces.Integer_32;
      Object_Class_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Walker_Hand_Grasp_Cmd);
   -- Record WalkerHumanoidTelemetry: Walker servo temperature, gait phase, and grasp telemetry
   type Walker_Humanoid_Telemetry is record
      Gait_Mode_Code : Interfaces.Integer_32;
      Batt_Soc_Pct : Interfaces.Integer_32;
      Joint_Q_Mrad : Interfaces.Integer_32;
      Servo_Temp_Mc : Interfaces.Integer_32;
      Grasp_Contact_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Walker_Humanoid_Telemetry);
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
   -- Subsystem WalkerGaitLifecycleClient (Walker_Gait_Lifecycle_Client): walker_msgs::srv::TaskCall / GaitMode
   function Walker_Gait_Lifecycle_Client_Switch_Walker_Gait_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_walker_gait_lifecycle_client_switch_walker_gait_mode";
   -- Subsystem WalkerLimbMotionClient (Walker_Limb_Motion_Client): walker_msgs::msg::JointCommand / MoveL
   function Walker_Limb_Motion_Client_Publish_Limb_Joint_Target (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_walker_limb_motion_client_publish_limb_joint_target";
   -- Subsystem WalkerHandGraspClient (Walker_Hand_Grasp_Client): grab_demo_msgs::msg::GraspCandidate
   function Walker_Hand_Grasp_Client_Execute_Grasp_Candidate (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_walker_hand_grasp_client_execute_grasp_candidate";
   -- Subsystem WalkerHumanoidTelemetryClient (Walker_Humanoid_Telemetry_Client): grab_demo_msgs::msg::GraspCandidate / JointState
   function Walker_Humanoid_Telemetry_Client_Decode_Walker_Telemetry (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_walker_humanoid_telemetry_client_decode_walker_telemetry";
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
