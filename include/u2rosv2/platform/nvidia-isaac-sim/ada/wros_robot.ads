--  Complete nvidia-isaac-sim RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.nvidia-isaac-sim.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 262656;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 3884460128;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 19;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_ISAAC_SIM_4_2_0 : constant Interfaces.Unsigned_32 := 3884460128;
   WIRE_TYPE_ROSGRAPH_MSGS_CLOCK : constant Interfaces.Unsigned_32 := 1;
   CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STOPPED : constant Interfaces.Integer_32 := 0;
   CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PLAYING : constant Interfaces.Integer_32 := 1;
   CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_PAUSED : constant Interfaces.Integer_32 := 2;
   CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_QUITTING : constant Interfaces.Integer_32 := 3;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_PHYSX_GPU_PIPELINE : constant Interfaces.Integer_32 := 1;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_PHYSICS_HZ : constant Interfaces.Integer_32 := 240;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_LIDAR_ENABLED : constant Interfaces.Integer_32 := 1;
   CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_SEC_WIDTH : constant Interfaces.Integer_32 := 4;
   CONST_SIMULATION_INTERFACES_MSG_SIMULATIONSTATE_STATE_STEPPING : constant Interfaces.Integer_32 := 4;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_DEFAULT_RENDER_HZ : constant Interfaces.Integer_32 := 60;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_RTX_CAMERA_ENABLED : constant Interfaces.Integer_32 := 1;
   CONST_OMNI_ISAAC_ROS2_BRIDGE_ISAAC_HUMANOID_DOF : constant Interfaces.Integer_32 := 21;
   CONST_ROSGRAPH_MSGS_MSG_CLOCK_CLOCK_NSEC_WIDTH : constant Interfaces.Integer_32 := 4;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 240;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 28;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 27;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 21;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "SimulationContext::play";
   First_Native_Group      : constant String := "simulation_interfaces";
   Isaac_Sim_Timeline_Stop : constant Interfaces.Integer_32 := 0;
   Isaac_Sim_Timeline_Play : constant Interfaces.Integer_32 := 1;
   Isaac_Sim_Timeline_Pause : constant Interfaces.Integer_32 := 2;
   Isaac_Sim_Ctrl_Position : constant Interfaces.Integer_32 := 1;
   Isaac_Sim_Ctrl_Velocity : constant Interfaces.Integer_32 := 2;
   Isaac_Sim_Sensor_Rgbd : constant Interfaces.Integer_32 := 1;
   Isaac_Sim_Physx_Gpu : constant Interfaces.Integer_32 := 1;
   Isaac_Sim_Step_Ok : constant Interfaces.Integer_32 := 0;
   -- Record IsaacSimStepModeCmd: Isaac Sim simulation timeline Play/Pause/Step command
   type Isaac_Sim_Step_Mode_Cmd is record
      Timeline_State_Code : Interfaces.Integer_32;
      Physx_Gpu_Bit : Interfaces.Integer_32;
      Physics_Dt_Us : Interfaces.Integer_32;
      Substeps_Cnt : Interfaces.Integer_32;
      Step_Frames_Cnt : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Isaac_Sim_Step_Mode_Cmd);
   -- Record IsaacSimArticulationCmd: Isaac Sim ArticulationRoot joint position/velocity command
   type Isaac_Sim_Articulation_Cmd is record
      Drive_Mode_Code : Interfaces.Integer_32;
      Joint_Index : Interfaces.Integer_32;
      Target_Pos_Mrad : Interfaces.Integer_32;
      Target_Vel_Mrad_S : Interfaces.Integer_32;
      Max_Effort_Mnm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Isaac_Sim_Articulation_Cmd);
   -- Record IsaacSimSensorRigCmd: Isaac Sim RTX LiDAR, depth camera, and contact sensor toggle
   type Isaac_Sim_Sensor_Rig_Cmd is record
      Rtx_Lidar_Enable : Interfaces.Integer_32;
      Rgbd_Camera_Enable : Interfaces.Integer_32;
      Render_Width_Px : Interfaces.Integer_32;
      Render_Height_Px : Interfaces.Integer_32;
      Publish_Fps_Hz : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Isaac_Sim_Sensor_Rig_Cmd);
   -- Record IsaacSimPhysicsTelemetry: Isaac Sim rosgraph/Clock time and PhysX contact telemetry
   type Isaac_Sim_Physics_Telemetry is record
      Timeline_State_Code : Interfaces.Integer_32;
      Sim_Sec : Interfaces.Integer_32;
      Sim_Subsec_Us : Interfaces.Integer_32;
      Physx_Step_Us : Interfaces.Integer_32;
      Active_Contacts : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Isaac_Sim_Physics_Telemetry);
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
   -- Subsystem IsaacSimTimelineClient (Isaac_Sim_Timeline_Client): simulation_interfaces::srv::SetSimulationState / StepSimulation
   function Isaac_Sim_Timeline_Client_Set_Simulation_Timeline (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_isaac_sim_timeline_client_set_simulation_timeline";
   -- Subsystem IsaacSimArticulationClient (Isaac_Sim_Articulation_Client): omni.isaac.ros2_bridge / JointStateCmd
   function Isaac_Sim_Articulation_Client_Command_Articulation_Joints (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_isaac_sim_articulation_client_command_articulation_joints";
   -- Subsystem IsaacSimSensorCaptureClient (Isaac_Sim_Sensor_Capture_Client): omni.isaac.sensor.RtxLidar / Camera
   function Isaac_Sim_Sensor_Capture_Client_Configure_Rtx_Sensor_Rig (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_isaac_sim_sensor_capture_client_configure_rtx_sensor_rig";
   -- Subsystem IsaacSimPhysicsTelemetryClient (Isaac_Sim_Physics_Telemetry_Client): rosgraph_msgs::msg::Clock
   function Isaac_Sim_Physics_Telemetry_Client_Decode_Sim_Clock_Telemetry (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_isaac_sim_physics_telemetry_client_decode_sim_clock_telemetry";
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
