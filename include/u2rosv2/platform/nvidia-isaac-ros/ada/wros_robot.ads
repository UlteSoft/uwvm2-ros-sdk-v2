--  Complete nvidia-isaac-ros RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.nvidia-isaac-ros.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 196864;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3259767355;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_ISAAC_ROS_3_1_0 : constant Interfaces.Unsigned_32 := 3259767355;
   WIRE_TYPE_ISAAC_ROS_TENSOR_LIST_INTERFACES_TENSORSHAPE : constant Interfaces.Unsigned_32 := 1;
   CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_SUCCESS : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_FAILED : constant Interfaces.Integer_32 := 2;
   CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT32 : constant Interfaces.Integer_32 := 9;
   CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_UINT8 : constant Interfaces.Integer_32 := 2;
   CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_UNKNOWN_COST : constant Interfaces.Integer_32 := 1000;
   CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_RANK_DEFAULT : constant Interfaces.Integer_32 := 2;
   CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_ENABLED : constant Interfaces.Integer_32 := 1;
   CONST_ISAAC_ROS_VISUAL_SLAM_INTERFACES_MSG_VISUALSLAMSTATUS_VO_TRACKING_LOST : constant Interfaces.Integer_32 := 3;
   CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_FLOAT64 : constant Interfaces.Integer_32 := 10;
   CONST_ISAAC_ROS_TENSOR_LIST_INTERFACES_MSG_TENSOR_INT32 : constant Interfaces.Integer_32 := 5;
   CONST_NVIDIA_ISAAC_ROS_NITROS_NITROS_ZERO_COPY_DISABLED : constant Interfaces.Integer_32 := 0;
   CONST_NVBLOX_MSGS_MSG_DISTANCEMAPSLICE_FREE_COST : constant Interfaces.Integer_32 := 0;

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
   Domain_Dof              : constant Interfaces.Unsigned_32 := 8;
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 120;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 7;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 7;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "NitrosNode::onConfigure";
   First_Native_Group      : constant String := "isaac_ros_nitros";
   Nitros_Graph_Unconfigured : constant Interfaces.Integer_32 := 1;
   Nitros_Graph_Active : constant Interfaces.Integer_32 := 3;
   Nitros_Gpu_Zero_Copy : constant Interfaces.Integer_32 := 1;
   Vslam_Tracking_Ok : constant Interfaces.Integer_32 := 1;
   Vslam_Tracking_Lost : constant Interfaces.Integer_32 := 2;
   Nvblox_Esdf_Ready : constant Interfaces.Integer_32 := 1;
   Apriltag_Detector_On : constant Interfaces.Integer_32 := 1;
   Isaac_Ros_Success : constant Interfaces.Integer_32 := 0;
   -- Record NitrosGraphConfigCmd: Isaac ROS NITROS GXF graph node configuration command
   type Nitros_Graph_Config_Cmd is record
      Graph_State_Req : Interfaces.Integer_32;
      Zero_Copy_Gpu_Bit : Interfaces.Integer_32;
      Pool_Slots_Cnt : Interfaces.Integer_32;
      Cuda_Device_Idx : Interfaces.Integer_32;
      Fps_Target_Hz : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nitros_Graph_Config_Cmd);
   -- Record VisualSlamPoseQueryCmd: Isaac ROS cuVSLAM stereo tracking & odometry reset command
   type Visual_Slam_Pose_Query_Cmd is record
      Tracking_Op_Code : Interfaces.Integer_32;
      Imu_Fusion_Bit : Interfaces.Integer_32;
      Init_X_Mm : Interfaces.Integer_32;
      Init_Y_Mm : Interfaces.Integer_32;
      Init_Yaw_Mrad : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Visual_Slam_Pose_Query_Cmd);
   -- Record NvbloxMeshSliceCmd: Isaac ROS nvblox 3D TSDF/ESDF slice update command
   type Nvblox_Mesh_Slice_Cmd is record
      Esdf_Slice_Enable : Interfaces.Integer_32;
      Voxel_Size_Mm : Interfaces.Integer_32;
      Slice_Height_Mm : Interfaces.Integer_32;
      Clear_Radius_Mm : Interfaces.Integer_32;
      Mesh_Rate_Hz : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nvblox_Mesh_Slice_Cmd);
   -- Record NitrosPerfTelemetry: Isaac ROS TensorShape, VSLAM tracking state, and ESDF telemetry
   type Nitros_Perf_Telemetry is record
      Vslam_State_Code : Interfaces.Integer_32;
      Tracked_Features : Interfaces.Integer_32;
      Tensor_Height_Px : Interfaces.Integer_32;
      Tensor_Width_Px : Interfaces.Integer_32;
      Pipeline_Lat_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Nitros_Perf_Telemetry);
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
   -- Subsystem NitrosGraphLifecycleClient (Nitros_Graph_Lifecycle_Client): nvidia::isaac_ros::nitros::NitrosNode
   function Nitros_Graph_Lifecycle_Client_Activate_Nitros_Pipeline (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nitros_graph_lifecycle_client_activate_nitros_pipeline";
   -- Subsystem VisualSlamTrackingClient (Visual_Slam_Tracking_Client): isaac_ros_visual_slam::VisualSlamNode
   function Visual_Slam_Tracking_Client_Run_Visual_Slam_Reset (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_visual_slam_tracking_client_run_visual_slam_reset";
   -- Subsystem NvbloxReconstructionClient (Nvblox_Reconstruction_Client): nvblox::NvbloxNode
   function Nvblox_Reconstruction_Client_Update_Nvblox_Esdf_Slice (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nvblox_reconstruction_client_update_nvblox_esdf_slice";
   -- Subsystem NitrosPerfTelemetryClient (Nitros_Perf_Telemetry_Client): isaac_ros_tensor_list_interfaces::msg::TensorShape
   function Nitros_Perf_Telemetry_Client_Decode_Tensor_And_Slam_Metrics (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_nitros_perf_telemetry_client_decode_tensor_and_slam_metrics";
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
