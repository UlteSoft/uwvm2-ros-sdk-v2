{ Complete nvidia-isaac-sim Pascal example verifying ObservationRecord, DriverEnvelope, Domain SDK, and RobotClient. }
program RobotTest;
{$i wros_platform.inc}
function wros_pas_verify_sample(truncate_one: Integer): Integer; external;
function wros_plat_verify_robot: Integer; external;
function wros_plat_verify_agp: Integer; external;
function wros_plat_verify_parity: Integer; external;
function wros_plat_version: LongWord; external;
function wros_plat_default_version: LongWord; external;
procedure VerifyDomainRecords;
var
  d0: IsaacSimStepModeCmd;
  d1: IsaacSimArticulationCmd;
  d2: IsaacSimSensorRigCmd;
  d3: IsaacSimPhysicsTelemetry;
begin
  d0.TimelineStateCode := 1;
  d1.DriveModeCode := 1;
  d2.RtxLidarEnable := 1;
  d3.TimelineStateCode := 1;
  if (d0.TimelineStateCode <> 1) or (d1.DriveModeCode <> 1) or (d2.RtxLidarEnable <> 1) or (d3.TimelineStateCode <> 1) then Halt(10);
end;
procedure VerifyMujocoProtocol;
var
  mj_buf, mj_r40: WrosMujocoBuf;
  mj_st, mj_bl, mj_sq: Integer;
  mj_i: Integer;
begin
  if wros_plat_has_first_native_method <> 1 then Halt(11);
  if wros_plat_verify_mujoco_protocol <> 1 then Halt(12);
  if (WrosMujocoSubmitBytes <> 288) or (WrosMujocoResultBytes <> 40) then Halt(13);
  if (wros_plat_mujoco_admit_target_mrad(500) <> 1) or (wros_plat_mujoco_admit_target_mrad(2000) <> 0) then Halt(14);
  if (wros_plat_mujoco_compute_pd_milli(500, 100, 200) <> 780) or (wros_plat_mujoco_compute_pd_milli(-500, 100, 200) <> -1000) then Halt(15);
  if wros_plat_mujoco_encode_driver_submit_32(7, 1000000, 0, 500, mj_buf, 288) <> 288 then Halt(16);
  if (Ord(mj_buf[262]) <> 224) or (Ord(mj_buf[263]) <> 63) then Halt(17);
  for mj_i := 0 to 39 do mj_r40[mj_i] := Chr(0);
  mj_r40[8] := Chr(16); mj_r40[16] := Chr(7);
  if wros_plat_mujoco_decode_driver_result_32(mj_r40, 40, mj_st, mj_bl, mj_sq) <> 1 then Halt(18);
  if (mj_st <> 0) or (mj_bl <> 16) or (mj_sq <> 7) then Halt(19);
end;
begin
  if wros_pas_verify_sample(0) <> 1 then Halt(1);
  if wros_pas_verify_sample(1) <> 1 then Halt(2);
  if wros_plat_version <> wros_plat_default_version then Halt(3);
  if wros_plat_verify_robot <> 1 then Halt(4);
  if wros_plat_verify_agp <> 1 then Halt(5);
  if wros_plat_verify_parity <> 1 then Halt(6);
  if wros_plat_dom_dof <> WrosDomainDof then Halt(7);
  if wros_plat_dom_control_hz <> WrosDomainControlHz then Halt(8);
  VerifyDomainRecords;
  if wros_plat_verify_domain_workflow <> 1 then Halt(9);
  VerifyMujocoProtocol;
end.
