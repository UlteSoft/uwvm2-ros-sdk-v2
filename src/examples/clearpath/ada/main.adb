--  Complete clearpath Ada guest example verifying ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient.
with System;
with Interfaces;
with Interfaces.C; use Interfaces.C;
with Wros_Platform;
with Wros_Robot;
procedure Main is
   pragma Assert (Wros_Platform.Verify_Sample (0) = 1);
   pragma Assert (Wros_Platform.Verify_Sample (1) = 1);
   use type Interfaces.Integer_32;
   type Arr5 is array (1 .. 5) of Interfaces.Integer_32;
   pragma Convention (C, Arr5);
   F5 : Arr5;
   Rb : Interfaces.C.char_array (1 .. 32) := (others => Interfaces.C.nul);
   Wr : aliased Interfaces.Unsigned_64 := 0;
   St : Interfaces.Unsigned_32;
   Mj_Buf : Interfaces.C.char_array (0 .. 287) := (others => Interfaces.C.nul);
   Mj_R40 : Interfaces.C.char_array (0 .. 39) := (others => Interfaces.C.nul);
   Mj_St, Mj_Bl, Mj_Sq : aliased Interfaces.Unsigned_64 := 0;
   Mj_N : Interfaces.C.size_t;
   D_0 : Wros_Robot.Clearpath_Platform_Mode_Cmd;
   D_1 : Wros_Robot.Clearpath_Cmd_Vel_Drive_Cmd;
   D_2 : Wros_Robot.Clearpath_Dock_Light_Cmd;
   D_3 : Wros_Robot.Clearpath_Bms_Telemetry;
begin
   if Wros_Platform.Verify_Sample (0) /= 1 or else Wros_Platform.Verify_Sample (1) /= 1 then
      raise Program_Error;
   end if;
   if Interfaces."=" (Wros_Robot.Version, Wros_Robot.Default_Version) = False then
      raise Program_Error;
   end if;
   if Wros_Robot.Verify_Robot_Client /= 1 or else Wros_Robot.Verify_Agp /= 1 or else Wros_Robot.Verify_Parity /= 1 then
      raise Program_Error;
   end if;
   if Interfaces."=" (Wros_Robot.Domain_Dof_Query, Wros_Robot.Domain_Dof) = False
     or else Interfaces."=" (Wros_Robot.Domain_Hz_Query, Wros_Robot.Domain_Control_Hz) = False then
      raise Program_Error;
   end if;
   D_0.Platform_Mode_Code := 1;
   D_1.Kinematics_Mode := 1;
   D_2.Dock_Action_Code := 1;
   D_3.Dock_State_Code := 2;
   if Interfaces."=" (D_0.Platform_Mode_Code, 1) = False then raise Program_Error; end if;
   if Interfaces."=" (D_1.Kinematics_Mode, 1) = False then raise Program_Error; end if;
   if Interfaces."=" (D_2.Dock_Action_Code, 1) = False then raise Program_Error; end if;
   if Interfaces."=" (D_3.Dock_State_Code, 2) = False then raise Program_Error; end if;
   F5 (1) := 44;
   F5 (2) := 1;
   F5 (3) := 15;
   F5 (4) := 0;
   F5 (5) := 250;
   St := Wros_Robot.Clearpath_Platform_Mode_Client_Configure_Safety_And_Drive_Mode (0, 1, F5'Address, Rb'Address, 32, Wr'Address);
   if Interfaces."=" (St, 22) = False then raise Program_Error; end if;
   F5 (1) := 20;
   F5 (2) := 15;
   F5 (3) := 750;
   F5 (4) := 0;
   F5 (5) := 400;
   St := Wros_Robot.Clearpath_Drive_Motion_Client_Publish_Velocity_Twist (0, 1, F5'Address, Rb'Address, 32, Wr'Address);
   if Interfaces."=" (St, 22) = False then raise Program_Error; end if;
   F5 (1) := 30;
   F5 (2) := 2;
   F5 (3) := 0;
   F5 (4) := 220;
   F5 (5) := 120;
   St := Wros_Robot.Clearpath_Dock_Lighting_Client_Trigger_Dock_And_Lights (0, 1, F5'Address, Rb'Address, 32, Wr'Address);
   if Interfaces."=" (St, 22) = False then raise Program_Error; end if;
   F5 (1) := 77;
   F5 (2) := 88;
   F5 (3) := 27800;
   F5 (4) := 745;
   F5 (5) := 0;
   St := Wros_Robot.Clearpath_Bms_Telemetry_Client_Decode_Dock_And_Battery (0, 1, F5'Address, Rb'Address, 32, Wr'Address);
   if Interfaces."=" (St, 22) = False then raise Program_Error; end if;
   if Wros_Robot.Verify_Domain_Workflow /= 1 or else Wros_Robot.Has_First_Native_Method /= 1 or else Wros_Robot.Verify_Mujoco_Protocol /= 1 then
      raise Program_Error;
   end if;
   if Wros_Robot.Mujoco_Admit_Target_Mrad (500) /= 1 or else Wros_Robot.Mujoco_Admit_Target_Mrad (2000) /= 0 then
      raise Program_Error;
   end if;
   if Interfaces."=" (Wros_Robot.Mujoco_Compute_Pd_Milli (500, 100, 200), 780) = False then
      raise Program_Error;
   end if;
   Mj_N := Wros_Robot.Mujoco_Encode_Driver_Submit (7, 1_000_000, 500, Mj_Buf'Address, 288);
   if Mj_N /= 288 or else char'Pos (Mj_Buf (262)) /= 224 or else char'Pos (Mj_Buf (263)) /= 63 then
      raise Program_Error;
   end if;
   Mj_R40 (8) := char'Val (16); Mj_R40 (16) := char'Val (7);
   if Wros_Robot.Mujoco_Decode_Driver_Result (Mj_R40'Address, 40, Mj_St'Address, Mj_Bl'Address, Mj_Sq'Address) /= 1 then
      raise Program_Error;
   end if;
   if Interfaces."=" (Mj_St, 0) = False or else Interfaces."=" (Mj_Bl, 16) = False or else Interfaces."=" (Mj_Sq, 7) = False then
      raise Program_Error;
   end if;
end Main;
