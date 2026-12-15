--  Complete robotis RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   use type Interfaces.Integer_32;
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.robotis.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 66054;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 169880558;
   Profile_Count           : constant Interfaces.Unsigned_32 := 2;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 16;
   Route_Count             : constant Interfaces.Unsigned_32 := 6;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 2;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 4;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 16;
   PROFILE_TURTLEBOT3_ROS2_2_2_6 : constant Interfaces.Unsigned_32 := 2017983292;
   PROFILE_TURTLEBOT3_1_2_6 : constant Interfaces.Unsigned_32 := 169880558;
   WIRE_TYPE_TURTLEBOT3_MSGS_SENSORSTATE : constant Interfaces.Unsigned_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_FORWARD : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUMPER_BACKWARD : constant Interfaces.Integer_32 := 2;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_CLIFF : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_SONAR : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_ILLUMINATION : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON0 : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_BUTTON1 : constant Interfaces.Integer_32 := 2;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_LEFT_MOTOR : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_ERROR_RIGHT_MOTOR : constant Interfaces.Integer_32 := 2;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ON : constant Interfaces.Integer_32 := 1;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_OFF : constant Interfaces.Integer_32 := 2;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_DISABLE : constant Interfaces.Integer_32 := 0;
   CONST_TURTLEBOT3_MSGS_SENSORSTATE_TORQUE_ENABLE : constant Interfaces.Integer_32 := 1;
   CONST_DYNAMIXEL_SDK_PROTOCOL_VERSION_2_0 : constant Interfaces.Integer_32 := 2;
   CONST_DYNAMIXEL_SDK_COMM_SUCCESS : constant Interfaces.Integer_32 := 0;
   CONST_DYNAMIXEL_SDK_COMM_TX_FAIL : constant Interfaces.Integer_32 := -1001;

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
   Mujoco_Nq               : constant Interfaces.Integer_32 := 27;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 26;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 20;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "PortHandler::openPort";
   First_Native_Group      : constant String := "dynamixel_sdk";
   Dxl_Torque_Disable : constant Interfaces.Integer_32 := 0;
   Dxl_Torque_Enable : constant Interfaces.Integer_32 := 1;
   Dxl_Mode_Current : constant Interfaces.Integer_32 := 0;
   Dxl_Mode_Velocity : constant Interfaces.Integer_32 := 1;
   Dxl_Mode_Position : constant Interfaces.Integer_32 := 3;
   Dxl_Mode_Ext_Position : constant Interfaces.Integer_32 := 4;
   Tb3_Bumper_None : constant Interfaces.Integer_32 := 0;
   Dxl_Comm_Success : constant Interfaces.Integer_32 := 0;
   -- Record DynamixelOperatingModeCmd: Dynamixel Protocol 2.0 TorqueEnable and OperatingMode setup
   type Dynamixel_Operating_Mode_Cmd is record
      Dxl_Motor_Id : Interfaces.Integer_32;
      Operating_Mode : Interfaces.Integer_32;
      Torque_Enable_Bit : Interfaces.Integer_32;
      Protocol_Ver : Interfaces.Integer_32;
      Baudrate_Code : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Dynamixel_Operating_Mode_Cmd);
   -- Record DynamixelSyncGoalCmd: 250Hz GroupSyncWrite GoalPosition / TurtleBot3 velocity command
   type Dynamixel_Sync_Goal_Cmd is record
      Servo_Count : Interfaces.Integer_32;
      Target_Motor_Id : Interfaces.Integer_32;
      Goal_Tick_Pos : Interfaces.Integer_32;
      Profile_Vel_Ticks : Interfaces.Integer_32;
      Goal_Current_Ma : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Dynamixel_Sync_Goal_Cmd);
   -- Record DynamixelRegisterIoCmd: Dynamixel control-table register R/W and TurtleBot3 LED/sound
   type Dynamixel_Register_Io_Cmd is record
      Reg_Addr : Interfaces.Integer_32;
      Reg_Width_Bytes : Interfaces.Integer_32;
      Reg_Val : Interfaces.Integer_32;
      Tb3_Sound_Id : Interfaces.Integer_32;
      Led_Status_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Dynamixel_Register_Io_Cmd);
   -- Record DynamixelBusTelemetry: TurtleBot3 SensorState encoders, bumper, cliff, and battery telemetry
   type Dynamixel_Bus_Telemetry is record
      Bumper_State_Mask : Interfaces.Integer_32;
      Batt_Voltage_Mv : Interfaces.Integer_32;
      Left_Enc_Ticks : Interfaces.Integer_32;
      Right_Enc_Ticks : Interfaces.Integer_32;
      Hw_Err_Status : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Dynamixel_Bus_Telemetry);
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
   -- Subsystem DynamixelTorqueModeClient (Dynamixel_Torque_Mode_Client): dynamixel::PacketHandler::write1ByteTxRx
   function Dynamixel_Torque_Mode_Client_Set_Operating_Mode_And_Torque (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dynamixel_torque_mode_client_set_operating_mode_and_torque";
   -- Subsystem DynamixelSyncWriteClient (Dynamixel_Sync_Write_Client): dynamixel::GroupSyncWrite::txPacket
   function Dynamixel_Sync_Write_Client_Group_Sync_Write_Goal_Positions (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dynamixel_sync_write_client_group_sync_write_goal_positions";
   -- Subsystem DynamixelControlTableClient (Dynamixel_Control_Table_Client): dynamixel_sdk_custom_interfaces::srv::SetPosition / Sound
   function Dynamixel_Control_Table_Client_Write_Control_Table_Register (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dynamixel_control_table_client_write_control_table_register";
   -- Subsystem DynamixelBusTelemetryClient (Dynamixel_Bus_Telemetry_Client): turtlebot3_msgs::msg::SensorState / SyncRead
   function Dynamixel_Bus_Telemetry_Client_Decode_Turtle_Bot3_Sensor_State (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_dynamixel_bus_telemetry_client_decode_turtle_bot3_sensor_state";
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
