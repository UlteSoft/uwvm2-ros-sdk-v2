--  Complete limx RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.limx.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 65536;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 1313700722;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_LIMXSDK_ROS2_1_0_0 : constant Interfaces.Unsigned_32 := 3293243281;
   PROFILE_LIMXSDK_1_0_0 : constant Interfaces.Unsigned_32 := 1313700722;
   WIRE_TYPE_LIMXSDK_MSG_PERCEPTION_MSGS_HEIGHTESTIMATERESULT : constant Interfaces.Unsigned_32 := 1;
   CONST_LIMXSDK_MSG_ROBOTCMD_MODE_SET_ZERO : constant Interfaces.Integer_32 := 0;
   CONST_LIMXSDK_MSG_ROBOTCMD_MODE_STAND : constant Interfaces.Integer_32 := 1;
   CONST_LIMXSDK_MSG_ROBOTCMD_MODE_WALK : constant Interfaces.Integer_32 := 2;
   CONST_LIMXSDK_MSG_ROBOTCMD_MODE_DAMPING : constant Interfaces.Integer_32 := 3;
   CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_OK : constant Interfaces.Integer_32 := 0;
   CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_WARN : constant Interfaces.Integer_32 := 1;
   CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_ERROR : constant Interfaces.Integer_32 := 2;
   CONST_LIMXSDK_MSG_ROBOTSTATE_POINTFOOT_DOF : constant Interfaces.Integer_32 := 6;
   CONST_LIMXSDK_MSG_ROBOTCMD_MODE_CALIBRATION : constant Interfaces.Integer_32 := 4;
   CONST_LIMXSDK_MSG_DIAGNOSTICVALUE_DIAG_FATAL : constant Interfaces.Integer_32 := 3;
   CONST_LIMXSDK_MSG_ROBOTSTATE_HUMANOID_DOF : constant Interfaces.Integer_32 := 31;
   CONST_LIMXSDK_MSG_ROBOTSTATE_WHEELEDBIPED_DOF : constant Interfaces.Integer_32 := 8;
   CONST_LIMXSDK_MSG_SAFETYLIMIT_DEFAULT_CONTROL_HZ : constant Interfaces.Integer_32 := 500;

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
   Mujoco_Nq               : constant Interfaces.Integer_32 := 13;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 12;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 6;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "PointFoot::getInstance";
   First_Native_Group      : constant String := "limxsdk";
   Limx_Mode_Idle : constant Interfaces.Integer_32 := 0;
   Limx_Mode_Stand : constant Interfaces.Integer_32 := 1;
   Limx_Mode_Walk : constant Interfaces.Integer_32 := 2;
   Limx_Mode_Damping : constant Interfaces.Integer_32 := 3;
   Limx_Motor_Kp_Active : constant Interfaces.Integer_32 := 1;
   Limx_Percept_Flat : constant Interfaces.Integer_32 := 0;
   Limx_Percept_Stairs : constant Interfaces.Integer_32 := 1;
   Limx_Imu_Calib_Ok : constant Interfaces.Integer_32 := 1;
   -- Record LimxLocomotionModeCmd: LimX PointFoot/Tron1 stand/walk FSM transition command
   type Limx_Locomotion_Mode_Cmd is record
      Loco_Mode_Code : Interfaces.Integer_32;
      Percept_Mode_Code : Interfaces.Integer_32;
      Motor_Enable_Bit : Interfaces.Integer_32;
      Stand_Height_Mm : Interfaces.Integer_32;
      Watchdog_Ms : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Limx_Locomotion_Mode_Cmd);
   -- Record LimxPointFootMotorCmd: 1kHz LimX PointFoot low-level joint PD + torque setpoint
   type Limx_Point_Foot_Motor_Cmd is record
      Leg_Slot_Idx : Interfaces.Integer_32;
      Motor_Idx : Interfaces.Integer_32;
      Q_Des_Mrad : Interfaces.Integer_32;
      Dq_Des_Mrad_S : Interfaces.Integer_32;
      Tau_Ff_Mnm : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Limx_Point_Foot_Motor_Cmd);
   -- Record LimxSensorCalibCmd: LimX height-map perception and IMU bias calibration trigger
   type Limx_Sensor_Calib_Cmd is record
      Calib_Action_Code : Interfaces.Integer_32;
      Height_Grid_Hz : Interfaces.Integer_32;
      Imu_Rate_Hz : Interfaces.Integer_32;
      Frame_Width_Cells : Interfaces.Integer_32;
      Diag_Verbose_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Limx_Sensor_Calib_Cmd);
   -- Record LimxDiagnosticTelemetry: LimX PointFoot HeightEstimateResult, RobotState, and Diag
   type Limx_Diagnostic_Telemetry is record
      Loco_Mode_Code : Interfaces.Integer_32;
      Est_Height_Mm : Interfaces.Integer_32;
      Imu_Pitch_Mrad : Interfaces.Integer_32;
      Batt_Voltage_Mv : Interfaces.Integer_32;
      Diag_Fault_Mask : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Limx_Diagnostic_Telemetry);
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
   -- Subsystem LimxStandLifecycleClient (Limx_Stand_Lifecycle_Client): limxsdk::PointFoot::subscribeRobotCmd / switchMode
   function Limx_Stand_Lifecycle_Client_Switch_Locomotion_Mode (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_limx_stand_lifecycle_client_switch_locomotion_mode";
   -- Subsystem LimxLowLevelMotorClient (Limx_Low_Level_Motor_Client): limxsdk::PointFoot::publishRobotCmd
   function Limx_Low_Level_Motor_Client_Publish_Robot_Cmd (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_limx_low_level_motor_client_publish_robot_cmd";
   -- Subsystem LimxImuCalibrationClient (Limx_Imu_Calibration_Client): limxsdk::msg::perception_msgs::HeightEstimateCmd
   function Limx_Imu_Calibration_Client_Trigger_Perception_And_Calib (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_limx_imu_calibration_client_trigger_perception_and_calib";
   -- Subsystem LimxDiagnosticTelemetryClient (Limx_Diagnostic_Telemetry_Client): limxsdk::msg::perception_msgs::HeightEstimateResult
   function Limx_Diagnostic_Telemetry_Client_Decode_Height_And_Diag (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_limx_diagnostic_telemetry_client_decode_height_and_diag";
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
