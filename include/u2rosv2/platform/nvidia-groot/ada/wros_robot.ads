--  Complete nvidia-groot RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.nvidia-groot.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3366076661;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_GROOT_1_0_0 : constant Interfaces.Unsigned_32 := 3366076661;
   WIRE_TYPE_DROID_OBSERVATION_STATE : constant Interfaces.Unsigned_32 := 1;
   CONST_GR00T_EMBODIMENTTAG_GR1 : constant Interfaces.Integer_32 := 1;
   CONST_GR00T_EMBODIMENTTAG_OXE_DROID : constant Interfaces.Integer_32 := 2;
   CONST_GR00T_EMBODIMENTTAG_NEW_EMBODIMENT : constant Interfaces.Integer_32 := 31;
   CONST_GR00T_POLICYMETADATA_DEFAULT_HORIZON : constant Interfaces.Integer_32 := 16;
   CONST_GR00T_POLICYMETADATA_DENOISING_STEPS_FAST : constant Interfaces.Integer_32 := 4;
   CONST_GR00T_POLICYMETADATA_DROID_OBS_BYTES : constant Interfaces.Integer_32 := 68;
   CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_ACTIVE : constant Interfaces.Integer_32 := 1;
   CONST_GR00T_ACTIONCHUNK_MAX_DOF : constant Interfaces.Integer_32 := 32;
   CONST_GR00T_EMBODIMENTTAG_B1K_HUMANOID : constant Interfaces.Integer_32 := 24;
   CONST_GR00T_EMBODIMENTTAG_UNITREE_G1 : constant Interfaces.Integer_32 := 28;
   CONST_GR00T_ACTIONCHUNK_DEFAULT_CHUNK_STEPS : constant Interfaces.Integer_32 := 16;
   CONST_GR00T_POLICYMETADATA_INFERENCE_HZ : constant Interfaces.Integer_32 := 50;
   CONST_GR00T_SAFETYACTIONCLAMP_CLAMP_NONE : constant Interfaces.Integer_32 := 0;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 16;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 100;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 36;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 35;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 29;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "Gr00tPolicy::load_from_pretrained";
   First_Native_Group      : constant String := "gr00t.model.policy";
   Groot_Policy_Idle : constant Interfaces.Integer_32 := 0;
   Groot_Policy_Warmup : constant Interfaces.Integer_32 := 1;
   Groot_Policy_Infer : constant Interfaces.Integer_32 := 2;
   Groot_Embodiment_Gr1 : constant Interfaces.Integer_32 := 1;
   Groot_Embodiment_Franka : constant Interfaces.Integer_32 := 2;
   Groot_Diffusion_Steps_4 : constant Interfaces.Integer_32 := 4;
   Groot_Chunk_Ready : constant Interfaces.Integer_32 := 1;
   Groot_Safety_Clamp_On : constant Interfaces.Integer_32 := 1;
   -- Record GrootPolicyConfigCmd: GR00T embodiment, diffusion denoising step, and horizon setup
   type Groot_Policy_Config_Cmd is record
      Policy_Mode_Code : Interfaces.Integer_32;
      Embodiment_Id : Interfaces.Integer_32;
      Denoising_Steps : Interfaces.Integer_32;
      Action_Horizon : Interfaces.Integer_32;
      Safety_Clamp_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Groot_Policy_Config_Cmd);
   -- Record GrootActionChunkCmd: GR00T predicted 16-DOF bimanual/arm action chunk delta
   type Groot_Action_Chunk_Cmd is record
      Horizon_Step_Idx : Interfaces.Integer_32;
      Dof_Channel_Idx : Interfaces.Integer_32;
      Delta_Q_Mrad : Interfaces.Integer_32;
      Eef_Vel_Mm_S : Interfaces.Integer_32;
      Confidence_Permille : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Groot_Action_Chunk_Cmd);
   -- Record GrootObservationTokenCmd: GR00T multi-view camera + proprioceptive observation packet
   type Groot_Observation_Token_Cmd is record
      Camera_Rig_Mask : Interfaces.Integer_32;
      Img_Width_Px : Interfaces.Integer_32;
      Img_Height_Px : Interfaces.Integer_32;
      Proprio_Dim : Interfaces.Integer_32;
      Prompt_Hash_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Groot_Observation_Token_Cmd);
   -- Record GrootInferenceTelemetry: GR00T TensorRT inference latency, denoising, and action chunk status
   type Groot_Inference_Telemetry is record
      Policy_State_Code : Interfaces.Integer_32;
      Infer_Latency_Us : Interfaces.Integer_32;
      Active_Horizon_Len : Interfaces.Integer_32;
      Proprio_Q_Mrad : Interfaces.Integer_32;
      Clamp_Triggered_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Groot_Inference_Telemetry);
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
   -- Subsystem GrootPolicyLifecycleClient (Groot_Policy_Lifecycle_Client): gr00t.model.policy.Gr00tPolicy
   function Groot_Policy_Lifecycle_Client_Load_And_Warmup_Policy (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy";
   -- Subsystem GrootActionChunkClient (Groot_Action_Chunk_Client): gr00t.model.policy.Gr00tPolicy.get_action
   function Groot_Action_Chunk_Client_Validate_And_Dispatch_Action_Chunk (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk";
   -- Subsystem GrootObservationTokenClient (Groot_Observation_Token_Client): gr00t.data.embodiment_tags / observation.state
   function Groot_Observation_Token_Client_Encode_Multi_Modal_Observation (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_groot_observation_token_client_encode_multi_modal_observation";
   -- Subsystem GrootInferenceTelemetryClient (Groot_Inference_Telemetry_Client): gr00t.eval.service.RobotInferenceClient
   function Groot_Inference_Telemetry_Client_Monitor_Policy_Latency (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_groot_inference_telemetry_client_monitor_policy_latency";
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
