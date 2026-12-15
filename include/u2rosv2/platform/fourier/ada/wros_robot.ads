--  Complete fourier RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.fourier.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 262401;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 2370013281;
   Profile_Count           : constant Interfaces.Unsigned_32 := 107;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 45;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 45;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 7172;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 229;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 6943;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_AURORA_CLIENT_0_1_1 : constant Interfaces.Unsigned_32 := 2892376631;
   PROFILE_AURORA_CLIENT_0_1_8 : constant Interfaces.Unsigned_32 := 2741378060;
   PROFILE_AURORA_1_3_0 : constant Interfaces.Unsigned_32 := 2011830247;
   PROFILE_AURORA_1_3_0_MAIN : constant Interfaces.Unsigned_32 := 2376261751;
   PROFILE_AURORA_4_0_6 : constant Interfaces.Unsigned_32 := 3978289731;
   PROFILE_AURORA_4_0_6_INTEGRATION : constant Interfaces.Unsigned_32 := 4240708892;
   PROFILE_AURORA_4_1_0 : constant Interfaces.Unsigned_32 := 2353235662;
   PROFILE_AURORA_4_1_1 : constant Interfaces.Unsigned_32 := 2370013281;
   PROFILE_AURORA_4_1_1_PREMERGE : constant Interfaces.Unsigned_32 := 3803469215;
   PROFILE_DEXHAND_0_2_2 : constant Interfaces.Unsigned_32 := 2943553531;
   PROFILE_DEXHAND_0_2_4 : constant Interfaces.Unsigned_32 := 3044219245;
   PROFILE_DHX_0_0_2 : constant Interfaces.Unsigned_32 := 1420821209;
   PROFILE_DYNALINK_GR1_0_0_0 : constant Interfaces.Unsigned_32 := 1436029982;
   PROFILE_DYNALINK_GR2_0_0_0 : constant Interfaces.Unsigned_32 := 1218649427;
   PROFILE_DYNALINK_M4_0_0_0 : constant Interfaces.Unsigned_32 := 1017925311;
   PROFILE_DYNALINK_N1_4_0_0 : constant Interfaces.Unsigned_32 := 3786196247;
   PROFILE_FSA_CPP_2_0_0_2 : constant Interfaces.Unsigned_32 := 1514622335;
   PROFILE_FSA_CPP_3_0_0_15 : constant Interfaces.Unsigned_32 := 411255628;
   PROFILE_FSA_0_1_1 : constant Interfaces.Unsigned_32 := 578879137;
   PROFILE_FSA_0_2_4 : constant Interfaces.Unsigned_32 := 3668693491;
   PROFILE_FSA_0_2_6 : constant Interfaces.Unsigned_32 := 3702248729;
   PROFILE_FSA_0_2_7 : constant Interfaces.Unsigned_32 := 3685471110;
   PROFILE_FSA_0_2_8 : constant Interfaces.Unsigned_32 := 3870024919;
   PROFILE_FSA_0_2_9 : constant Interfaces.Unsigned_32 := 3853247300;
   PROFILE_FSA_0_3_1 : constant Interfaces.Unsigned_32 := 4174293867;
   PROFILE_FSA_0_3_10 : constant Interfaces.Unsigned_32 := 139968577;
   PROFILE_FSA_0_3_11 : constant Interfaces.Unsigned_32 := 123190958;
   PROFILE_FSA_0_3_12 : constant Interfaces.Unsigned_32 := 106413339;
   PROFILE_FSA_0_3_13 : constant Interfaces.Unsigned_32 := 89635720;
   PROFILE_FSA_0_3_14 : constant Interfaces.Unsigned_32 := 207079053;
   PROFILE_FSA_0_3_15 : constant Interfaces.Unsigned_32 := 190301434;
   PROFILE_FSA_0_3_16 : constant Interfaces.Unsigned_32 := 173523815;
   PROFILE_FSA_0_3_17 : constant Interfaces.Unsigned_32 := 156746196;
   PROFILE_FSA_0_3_2 : constant Interfaces.Unsigned_32 := 4191071486;
   PROFILE_FSA_0_3_3 : constant Interfaces.Unsigned_32 := 4207849105;
   PROFILE_FSA_0_3_6 : constant Interfaces.Unsigned_32 := 4258181962;
   PROFILE_FSA_0_3_7 : constant Interfaces.Unsigned_32 := 4274959581;
   PROFILE_FSA_0_3_8 : constant Interfaces.Unsigned_32 := 4023295296;
   PROFILE_FSA_0_3_9 : constant Interfaces.Unsigned_32 := 4040072915;
   PROFILE_GRX_CLIENT_0_1_0 : constant Interfaces.Unsigned_32 := 2637727115;
   PROFILE_GRX_CLIENT_0_1_1 : constant Interfaces.Unsigned_32 := 2620949496;
   PROFILE_GRX_CLIENT_0_1_1_RC_3 : constant Interfaces.Unsigned_32 := 3537502543;
   PROFILE_GRX_CLIENT_0_1_1_RC_6 : constant Interfaces.Unsigned_32 := 3453614448;
   PROFILE_GRX_CLIENT_0_1_2 : constant Interfaces.Unsigned_32 := 2671282353;
   PROFILE_GRX_CLIENT_0_1_3 : constant Interfaces.Unsigned_32 := 2654504734;
   PROFILE_GRX_CLIENT_0_1_4 : constant Interfaces.Unsigned_32 := 2704837591;
   PROFILE_GRX_CLIENT_0_1_5 : constant Interfaces.Unsigned_32 := 2688059972;
   PROFILE_GRX_CLIENT_0_2_0_DEVEL : constant Interfaces.Unsigned_32 := 2570195493;
   PROFILE_GRX_CLIENT_0_2_0_MAIN : constant Interfaces.Unsigned_32 := 4250951320;
   PROFILE_GRX_CLIENT_0_2_0A1 : constant Interfaces.Unsigned_32 := 2055065136;
   PROFILE_GRX_CLIENT_0_2_0A3 : constant Interfaces.Unsigned_32 := 2088620374;
   PROFILE_GRX_CLIENT_0_2_0A4 : constant Interfaces.Unsigned_32 := 2138953231;
   PROFILE_GRX_CLIENT_0_2_0A5 : constant Interfaces.Unsigned_32 := 2122175612;
   PROFILE_GRX_CLIENT_0_2_0A6 : constant Interfaces.Unsigned_32 := 2172508469;
   PROFILE_GRX_CLIENT_0_2_0A7 : constant Interfaces.Unsigned_32 := 2155730850;
   PROFILE_GRX_CLIENT_0_2_0A8 : constant Interfaces.Unsigned_32 := 2206063707;
   PROFILE_GRX_DDS_0_1_0B0 : constant Interfaces.Unsigned_32 := 89502285;
   PROFILE_GRX_DDS_0_1_2B0 : constant Interfaces.Unsigned_32 := 3666791687;
   PROFILE_GRX_DDS_0_1_3B0 : constant Interfaces.Unsigned_32 := 3818782136;
   PROFILE_GRX_DDS_0_1_4B0 : constant Interfaces.Unsigned_32 := 1216222561;
   PROFILE_GRX_DDS_0_1_5B0 : constant Interfaces.Unsigned_32 := 3795812666;
   PROFILE_GRX_DDS_0_1_6B0 : constant Interfaces.Unsigned_32 := 2645976731;
   PROFILE_GRX_DDS_0_1_7B0 : constant Interfaces.Unsigned_32 := 660877708;
   PROFILE_GRX_DDS_0_1_8B0 : constant Interfaces.Unsigned_32 := 2353285429;
   PROFILE_GRX_DDS_0_1_9B0 : constant Interfaces.Unsigned_32 := 627565646;
   PROFILE_GRX_DDS_0_2_1A0 : constant Interfaces.Unsigned_32 := 2549930728;
   PROFILE_GRX_DDS_0_2_2A0 : constant Interfaces.Unsigned_32 := 1206630649;
   PROFILE_GRX_DDS_0_2_3A0 : constant Interfaces.Unsigned_32 := 986543986;
   PROFILE_GRX_DDS_0_2_3B0 : constant Interfaces.Unsigned_32 := 885731177;
   PROFILE_GRX_DDS_0_2_4A0 : constant Interfaces.Unsigned_32 := 1643297115;
   PROFILE_GRX_DDS_0_2_4B0 : constant Interfaces.Unsigned_32 := 3488290752;
   PROFILE_GRX_DDS_0_2_5_DEV1 : constant Interfaces.Unsigned_32 := 3026990059;
   PROFILE_GRX_DDS_0_2_5B0 : constant Interfaces.Unsigned_32 := 1178422479;
   PROFILE_GRX_DDS_0_2_6_DEV1 : constant Interfaces.Unsigned_32 := 3331445604;
   PROFILE_GRX_DDS_0_2_6_DEV2 : constant Interfaces.Unsigned_32 := 3381778461;
   PROFILE_GRX_DDS_0_2_6B0 : constant Interfaces.Unsigned_32 := 2328258414;
   PROFILE_GRX_DDS_0_2_7A0 : constant Interfaces.Unsigned_32 := 2007358942;
   PROFILE_GRX_DDS_0_2_7B0 : constant Interfaces.Unsigned_32 := 1906546133;
   PROFILE_GRX_DDS_0_2_8_DEV1 : constant Interfaces.Unsigned_32 := 962966290;
   PROFILE_GRX_DDS_0_2_8A0 : constant Interfaces.Unsigned_32 := 2622535367;
   PROFILE_GRX_DDS_0_2_8B0 : constant Interfaces.Unsigned_32 := 172561708;
   PROFILE_GRX_DEPLOY_0_0_0 : constant Interfaces.Unsigned_32 := 1209231448;
   PROFILE_NOETIC_0_0_0 : constant Interfaces.Unsigned_32 := 2478883527;
   PROFILE_NOETIC_0_0_0_FEATURE_STAND : constant Interfaces.Unsigned_32 := 3090560993;
   PROFILE_ROCS_1_1_3 : constant Interfaces.Unsigned_32 := 2261680913;
   PROFILE_ROCS_1_1_4 : constant Interfaces.Unsigned_32 := 2278458532;
   PROFILE_ROCS_1_2_0 : constant Interfaces.Unsigned_32 := 341653109;
   PROFILE_ROCS_1_2_1 : constant Interfaces.Unsigned_32 := 324875490;
   PROFILE_ROCS_1_2_2 : constant Interfaces.Unsigned_32 := 308097871;
   PROFILE_ROCS_1_2_3 : constant Interfaces.Unsigned_32 := 291320252;
   PROFILE_ROCS_1_2_4 : constant Interfaces.Unsigned_32 := 274542633;
   PROFILE_ROCS_1_2_6 : constant Interfaces.Unsigned_32 := 240987395;
   PROFILE_ROCS_1_2_7 : constant Interfaces.Unsigned_32 := 224209776;
   PROFILE_ROCS_1_2_8 : constant Interfaces.Unsigned_32 := 475874061;
   PROFILE_ROCS_1_3_0 : constant Interfaces.Unsigned_32 := 2910900622;
   PROFILE_ROCS_1_3_1 : constant Interfaces.Unsigned_32 := 2927678241;
   PROFILE_ROCS_1_3_10 : constant Interfaces.Unsigned_32 := 3318498243;
   PROFILE_ROCS_1_3_11 : constant Interfaces.Unsigned_32 := 3301720624;
   PROFILE_ROCS_1_3_2 : constant Interfaces.Unsigned_32 := 2877345384;
   PROFILE_ROCS_1_3_3 : constant Interfaces.Unsigned_32 := 2894123003;
   PROFILE_ROCS_1_3_4 : constant Interfaces.Unsigned_32 := 2978011098;
   PROFILE_ROCS_1_3_5 : constant Interfaces.Unsigned_32 := 2994788717;
   PROFILE_ROCS_1_3_6 : constant Interfaces.Unsigned_32 := 2944455860;
   PROFILE_ROCS_1_3_7 : constant Interfaces.Unsigned_32 := 2961233479;
   PROFILE_ROCS_1_3_8 : constant Interfaces.Unsigned_32 := 2776679670;
   PROFILE_ROCS_1_3_9 : constant Interfaces.Unsigned_32 := 2793457289;
   PROFILE_WEBOTS_0_0_1 : constant Interfaces.Unsigned_32 := 2437704512;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE_RESULT : constant Interfaces.Unsigned_32 := 55612778;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND : constant Interfaces.Unsigned_32 := 266683178;
   WIRE_TYPE_FOURIER_AURORA_MSG_LEASERESULT : constant Interfaces.Unsigned_32 := 291363906;
   WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES_RESULT : constant Interfaces.Unsigned_32 := 330320585;
   WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODEENTRY : constant Interfaces.Unsigned_32 := 365132990;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 439292324;
   WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTMATCHSTATUS : constant Interfaces.Unsigned_32 := 533032029;
   WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 576723152;
   WIRE_TYPE_FOURIER_AURORA_MSG_MESSAGEHEADER : constant Interfaces.Unsigned_32 := 769455799;
   WIRE_TYPE_FOURIER_BRIDGE_MSG_RESULT : constant Interfaces.Unsigned_32 := 869664793;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE_RESULT : constant Interfaces.Unsigned_32 := 995209720;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA : constant Interfaces.Unsigned_32 := 1180376929;
   WIRE_TYPE_FOURIER_AURORA_MSG_ERRORCODES : constant Interfaces.Unsigned_32 := 1188020143;
   WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANSTATEENTRY : constant Interfaces.Unsigned_32 := 1201726192;
   WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA : constant Interfaces.Unsigned_32 := 1260248895;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE : constant Interfaces.Unsigned_32 := 1520577427;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPCOMMAND : constant Interfaces.Unsigned_32 := 1602578552;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATE : constant Interfaces.Unsigned_32 := 1616528380;
   WIRE_TYPE_FOURIER_AURORA_MSG_ROBOTINFO : constant Interfaces.Unsigned_32 := 1764886989;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLLERPARAM : constant Interfaces.Unsigned_32 := 1799113704;
   WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA_RESULT : constant Interfaces.Unsigned_32 := 1983510070;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTROLGROUPSTATEENTRY : constant Interfaces.Unsigned_32 := 2112844464;
   WIRE_TYPE_FOURIER_AURORA_MSG_STATEINFO : constant Interfaces.Unsigned_32 := 2245434116;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONSTATE : constant Interfaces.Unsigned_32 := 2283311854;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPSTATE : constant Interfaces.Unsigned_32 := 2375212114;
   WIRE_TYPE_FOURIER_AURORA_MSG_CARTESIANCOMMAND : constant Interfaces.Unsigned_32 := 2486149816;
   WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE : constant Interfaces.Unsigned_32 := 2565791024;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 2728161305;
   WIRE_TYPE_FOURIER_AURORA_MSG_OPERATIONRESULT : constant Interfaces.Unsigned_32 := 2734410941;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONCOMMAND : constant Interfaces.Unsigned_32 := 2788916863;
   WIRE_TYPE_FOURIER_AURORA_MSG_AURORASTATE_RESULT : constant Interfaces.Unsigned_32 := 2954359500;
   WIRE_TYPE_FOURIER_AURORA_MSG_SUBCONTROLLERCOMMAND : constant Interfaces.Unsigned_32 := 3088926404;
   WIRE_TYPE_FOURIER_AURORA_MSG_ESTIMATORDATA_RESULT : constant Interfaces.Unsigned_32 := 3236017369;
   WIRE_TYPE_FOURIER_AURORA_MSG_GROUPOVERRIDEPARAM : constant Interfaces.Unsigned_32 := 3236428031;
   WIRE_TYPE_FOURIER_AURORA_MSG_ENDPOINTSTATUS : constant Interfaces.Unsigned_32 := 3326552388;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTIONCOMMAND_RESULT : constant Interfaces.Unsigned_32 := 3355762774;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONNECTIONOPTIONS : constant Interfaces.Unsigned_32 := 3577675531;
   WIRE_TYPE_FOURIER_AURORA_MSG_LEASEOPTION : constant Interfaces.Unsigned_32 := 3627151910;
   WIRE_TYPE_FOURIER_AURORA_MSG_AUTHORITYRESOURCESTATUS : constant Interfaces.Unsigned_32 := 4017605162;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONSTATE_RESULT : constant Interfaces.Unsigned_32 := 4069950077;
   WIRE_TYPE_FOURIER_AURORA_MSG_CONTACTDATA_RESULT : constant Interfaces.Unsigned_32 := 4158059459;
   WIRE_TYPE_FOURIER_AURORA_MSG_JOINTCOMMAND : constant Interfaces.Unsigned_32 := 4186617398;
   WIRE_TYPE_FOURIER_AURORA_MSG_MOTORCONFIGURATIONGROUPCOMMAND : constant Interfaces.Unsigned_32 := 4189478350;
   WIRE_TYPE_FOURIER_AURORA_MSG_BASEDATA : constant Interfaces.Unsigned_32 := 4255332106;
   WIRE_TYPE_FOURIER_BRIDGE_MSG_ARGUMENTS : constant Interfaces.Unsigned_32 := 4294830324;
   CONST_FOURIER_FSMSTATE_PASSIVE : constant Interfaces.Integer_32 := 0;
   CONST_FOURIER_FSMSTATE_PD_STAND : constant Interfaces.Integer_32 := 1;
   CONST_FOURIER_FSMSTATE_WALK : constant Interfaces.Integer_32 := 2;
   CONST_FOURIER_FSMSTATE_RL_LOCOMOTION : constant Interfaces.Integer_32 := 10;
   CONST_FOURIER_UPPERBODYMODE_IDLE : constant Interfaces.Integer_32 := 0;
   CONST_FOURIER_UPPERBODYMODE_ACTUATED : constant Interfaces.Integer_32 := 1;
   CONST_FOURIER_HANDSIDE_LEFT : constant Interfaces.Integer_32 := 0;
   CONST_FOURIER_HANDSIDE_RIGHT : constant Interfaces.Integer_32 := 1;
   CONST_FOURIER_CONTROLMODE_TORQUE : constant Interfaces.Integer_32 := 0;
   CONST_FOURIER_CONTROLMODE_VELOCITY : constant Interfaces.Integer_32 := 1;
   CONST_FOURIER_CONTROLMODE_POSITION : constant Interfaces.Integer_32 := 2;
   CONST_FOURIER_CONTROLMODE_PD_IMPEDANCE : constant Interfaces.Integer_32 := 3;
   CONST_FOURIER_AURORASTATUS_OK : constant Interfaces.Integer_32 := 0;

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
   Mujoco_Nq               : constant Interfaces.Integer_32 := 30;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 29;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 23;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "AuroraClient::Init";
   First_Native_Group      : constant String := "fourier_aurora";
   Fourier_Fsm_Passive : constant Interfaces.Integer_32 := 0;
   Fourier_Fsm_Stand_Up : constant Interfaces.Integer_32 := 1;
   Fourier_Fsm_Walk : constant Interfaces.Integer_32 := 2;
   Fourier_Fsm_Rl_Control : constant Interfaces.Integer_32 := 10;
   Fourier_Pd_Low_Level : constant Interfaces.Integer_32 := 1;
   Fourier_Hand_Left : constant Interfaces.Integer_32 := 0;
   Fourier_Hand_Right : constant Interfaces.Integer_32 := 1;
   Fourier_Upper_Active : constant Interfaces.Integer_32 := 1;
   -- Record FourierFsmStateCmd: Fourier Aurora FSM transition and upper-body enable command
   type Fourier_Fsm_State_Cmd is record
      Fsm_State_Code : Interfaces.Integer_32;
      Upper_Mode_Code : Interfaces.Integer_32;
      Vx_Cmd_Mm_S : Interfaces.Integer_32;
      Vyaw_Mrad_S : Interfaces.Integer_32;
      Safety_Stand_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fourier_Fsm_State_Cmd);
   -- Record FourierWholeBodyPdCmd: 500Hz Fourier whole-body joint PD target command
   type Fourier_Whole_Body_Pd_Cmd is record
      Body_Segment_Code : Interfaces.Integer_32;
      Joint_Index : Interfaces.Integer_32;
      Q_Des_Mrad : Interfaces.Integer_32;
      Dq_Des_Mrad_S : Interfaces.Integer_32;
      Kp_Gain_Milli : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fourier_Whole_Body_Pd_Cmd);
   -- Record FourierDexHandCmd: Fourier dexterous 6-DOF hand finger target command
   type Fourier_Dex_Hand_Cmd is record
      Hand_Side_Code : Interfaces.Integer_32;
      Finger_Idx : Interfaces.Integer_32;
      Angle_Permille : Interfaces.Integer_32;
      Force_Cap_Mn : Interfaces.Integer_32;
      Speed_Permille : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fourier_Dex_Hand_Cmd);
   -- Record FourierAuroraTelemetry: Fourier Aurora LCM simulator/hardware state telemetry
   type Fourier_Aurora_Telemetry is record
      Fsm_State_Code : Interfaces.Integer_32;
      Base_Vx_Mm_S : Interfaces.Integer_32;
      Joint_Q_Mrad : Interfaces.Integer_32;
      Imu_Pitch_Mrad : Interfaces.Integer_32;
      Batt_Soc_Pct : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Fourier_Aurora_Telemetry);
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
   -- Subsystem FourierFsmLifecycleClient (Fourier_Fsm_Lifecycle_Client): fourier_aurora::AuroraClient::SetFsmState
   function Fourier_Fsm_Lifecycle_Client_Set_Aurora_Fsm_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fourier_fsm_lifecycle_client_set_aurora_fsm_state";
   -- Subsystem FourierWholeBodyPdClient (Fourier_Whole_Body_Pd_Client): fourier_aurora::AuroraClient::SetJointCmd
   function Fourier_Whole_Body_Pd_Client_Set_Joint_Pd_Command (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fourier_whole_body_pd_client_set_joint_pd_command";
   -- Subsystem FourierDexHandClient (Fourier_Dex_Hand_Client): fourier_aurora::AuroraClient::SetDexHand
   function Fourier_Dex_Hand_Client_Set_Dex_Hand_Fingers (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fourier_dex_hand_client_set_dex_hand_fingers";
   -- Subsystem FourierAuroraTelemetryClient (Fourier_Aurora_Telemetry_Client): fourier::simulator_pub_msg
   function Fourier_Aurora_Telemetry_Client_Decode_Aurora_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_fourier_aurora_telemetry_client_decode_aurora_state";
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
