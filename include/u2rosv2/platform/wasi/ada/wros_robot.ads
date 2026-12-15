--  Complete wasi RobotClient, ObservationRecord, Official Parity, and DriverEnvelope Ada bindings.
with System;
with Interfaces;
with Interfaces.C;
package Wros_Robot is
   Extension_Module        : constant String := "uwvm_ros_v2.platform_extension.wasi.v1";
   Default_Version         : constant Interfaces.Unsigned_32 := 256;
   Default_Profile_Id      : constant Interfaces.Unsigned_32 := 127807053;
   Profile_Count           : constant Interfaces.Unsigned_32 := 1;
   Wire_Type_Count         : constant Interfaces.Unsigned_32 := 1;
   Official_Record_Count   : constant Interfaces.Unsigned_32 := 18;
   Official_Constant_Count : constant Interfaces.Unsigned_32 := 13;
   Route_Count             : constant Interfaces.Unsigned_32 := 3;
   Feedback_Route_Count    : constant Interfaces.Unsigned_32 := 1;
   Command_Route_Count     : constant Interfaces.Unsigned_32 := 2;
   Rt_Op_Count             : constant Interfaces.Unsigned_32 := 0;
   Native_Method_Count     : constant Interfaces.Unsigned_32 := 18;
   PROFILE_WASIP1_0_1_0 : constant Interfaces.Unsigned_32 := 127807053;
   WIRE_TYPE_WASI_FDSTAT_T : constant Interfaces.Unsigned_32 := 1;
   CONST_WASI_FDSTAT_T_FILETYPE_UNKNOWN : constant Interfaces.Integer_32 := 0;
   CONST_WASI_FDSTAT_T_FILETYPE_BLOCK_DEVICE : constant Interfaces.Integer_32 := 1;
   CONST_WASI_FDSTAT_T_FILETYPE_CHARACTER_DEVICE : constant Interfaces.Integer_32 := 2;
   CONST_WASI_FDSTAT_T_FILETYPE_DIRECTORY : constant Interfaces.Integer_32 := 3;
   CONST_WASI_FDSTAT_T_FILETYPE_REGULAR_FILE : constant Interfaces.Integer_32 := 4;
   CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_DGRAM : constant Interfaces.Integer_32 := 5;
   CONST_WASI_FDSTAT_T_FILETYPE_SOCKET_STREAM : constant Interfaces.Integer_32 := 6;
   CONST_WASI_FDSTAT_T_FILETYPE_SYMBOLIC_LINK : constant Interfaces.Integer_32 := 7;
   CONST_WASI_FDSTAT_T_FDFLAG_APPEND : constant Interfaces.Integer_32 := 1;
   CONST_WASI_FDSTAT_T_FDFLAG_DSYNC : constant Interfaces.Integer_32 := 2;
   CONST_WASI_FDSTAT_T_FDFLAG_NONBLOCK : constant Interfaces.Integer_32 := 4;
   CONST_WASI_FDSTAT_T_FDFLAG_RSYNC : constant Interfaces.Integer_32 := 8;
   CONST_WASI_FDSTAT_T_FDFLAG_SYNC : constant Interfaces.Integer_32 := 16;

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
   Domain_Control_Hz       : constant Interfaces.Unsigned_32 := 1000;
   Mujoco_Submit_Bytes     : constant Interfaces.Integer_32 := 288;
   Mujoco_Result_Bytes     : constant Interfaces.Integer_32 := 40;
   Mujoco_Status_Out_Range : constant Interfaces.Integer_32 := 13;
   Mujoco_Nq               : constant Interfaces.Integer_32 := 28;
   Mujoco_Nv               : constant Interfaces.Integer_32 := 27;
   Mujoco_Nu               : constant Interfaces.Integer_32 := 21;
   Mujoco_Direct_Steps     : constant Interfaces.Integer_32 := 128;
   First_Native_Method     : constant String := "wasi::args_get";
   First_Native_Group      : constant String := "wasi_snapshot_preview1";
   Wasi_Right_Fd_Read : constant Interfaces.Integer_32 := 2;
   Wasi_Right_Fd_Seek : constant Interfaces.Integer_32 := 4;
   Wasi_Right_Fd_Write : constant Interfaces.Integer_32 := 64;
   Wasi_Right_Path_Open : constant Interfaces.Integer_32 := 8192;
   Wasi_Clock_Realtime : constant Interfaces.Integer_32 := 0;
   Wasi_Clock_Monotonic : constant Interfaces.Integer_32 := 1;
   Wasi_Event_Clock : constant Interfaces.Integer_32 := 0;
   Wasi_Errno_Success : constant Interfaces.Integer_32 := 0;
   -- Record WasiRightsModeCmd: WASI descriptor rights & capability preopen verification command
   type Wasi_Rights_Mode_Cmd is record
      Fd_Num : Interfaces.Integer_32;
      Filetype_Code : Interfaces.Integer_32;
      Fdflags_Mask : Interfaces.Integer_32;
      Rights_Base_Mask : Interfaces.Integer_32;
      Noinherit_Env_Bit : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Wasi_Rights_Mode_Cmd);
   -- Record WasiFdReadWriteCmd: WASI fd_read / fd_write / fd_seek scatter-gather operation descriptor
   type Wasi_Fd_Read_Write_Cmd is record
      Fd_Num : Interfaces.Integer_32;
      Io_Op_Code : Interfaces.Integer_32;
      Iov_Len_Bytes : Interfaces.Integer_32;
      Seek_Whence_Code : Interfaces.Integer_32;
      Seek_Offset : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Wasi_Fd_Read_Write_Cmd);
   -- Record WasiClockPollSubCmd: WASI clock_time_get and poll_oneoff monotonic timer subscription
   type Wasi_Clock_Poll_Sub_Cmd is record
      Clock_Id : Interfaces.Integer_32;
      Timeout_Us : Interfaces.Integer_32;
      Precision_Us : Interfaces.Integer_32;
      Abs_Time_Bit : Interfaces.Integer_32;
      Sub_Tag_Id : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Wasi_Clock_Poll_Sub_Cmd);
   -- Record WasiFdStatTelemetry: WASI __wasi_fdstat_t filetype, fdflags, and rights telemetry
   type Wasi_Fd_Stat_Telemetry is record
      Fs_Filetype_Code : Interfaces.Integer_32;
      Fs_Flags_Mask : Interfaces.Integer_32;
      Bytes_Xferred : Interfaces.Integer_32;
      Errno_Code : Interfaces.Integer_32;
      Monotonic_Ticks_Us : Interfaces.Integer_32;
   end record;
   pragma Convention (C, Wasi_Fd_Stat_Telemetry);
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
   -- Subsystem WasiCapabilityGrantClient (Wasi_Capability_Grant_Client): wasi_snapshot_preview1::fd_fdstat_get / fd_prestat_get
   function Wasi_Capability_Grant_Client_Verify_Preopen_Fd_Stat (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_wasi_capability_grant_client_verify_preopen_fd_stat";
   -- Subsystem WasiDescriptorIoClient (Wasi_Descriptor_Io_Client): wasi_snapshot_preview1::fd_read / fd_write / fd_seek
   function Wasi_Descriptor_Io_Client_Execute_Bounded_Fd_Io (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_wasi_descriptor_io_client_execute_bounded_fd_io";
   -- Subsystem WasiClockPollClient (Wasi_Clock_Poll_Client): wasi_snapshot_preview1::clock_time_get / poll_oneoff
   function Wasi_Clock_Poll_Client_Sample_Clock_And_Poll (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_wasi_clock_poll_client_sample_clock_and_poll";
   -- Subsystem WasiFdStatTelemetryClient (Wasi_Fd_Stat_Telemetry_Client): __wasi_fdstat_t
   function Wasi_Fd_Stat_Telemetry_Client_Decode_Fd_Stat_Struct (Cap : Interfaces.Unsigned_64; Seq : Interfaces.Unsigned_64; F5 : System.Address; Dst : System.Address; Dcap : Interfaces.C.size_t; Wr : System.Address) return Interfaces.Unsigned_32
     with Import, Convention => C, External_Name => "wros_plat_wasi_fd_stat_telemetry_client_decode_fd_stat_struct";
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
