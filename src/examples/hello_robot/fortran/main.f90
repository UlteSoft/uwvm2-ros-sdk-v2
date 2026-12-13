! Complete hello_robot Fortran guest example exercising observation readers, DriverEnvelope, and RobotClient.
program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  use wros_platform_robot
  implicit none
  integer(c_int8_t), parameter :: sample(34) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 24_c_int8_t, 65_c_int8_t, -120_c_int8_t, -1_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 1_c_int8_t, 2_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 120_c_int8_t, 86_c_int8_t, 52_c_int8_t, 18_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_ax
  real(c_float) :: v_az
  integer(c_int16_t) :: v_a0
  integer(c_int32_t) :: v_single_tap_count
  integer(c_int32_t) :: v_timestamp
  integer(c_int8_t) :: cmd_p(4) = [1_c_int8_t, 2_c_int8_t, 3_c_int8_t, 4_c_int8_t]
  integer(c_int8_t) :: env_b(12)
  integer(c_int64_t) :: seq_out
  integer(c_size_t) :: elen
  integer(c_int32_t) :: f5_arr(5), dom_st
  integer(c_int8_t) :: dom_rb(32)
  integer(c_int64_t) :: dom_wr
  integer(c_int8_t) :: mj_buf(288), mj_r40(40)
  integer(c_int64_t) :: mj_st, mj_bl, mj_sq
  integer(c_size_t) :: mj_n
  if (wros_plat_read_ax(sample, 34_c_size_t, v_ax) /= 1 .or. v_ax /= 0.5_c_float) stop 1
  if (wros_plat_read_ax(sample, 33_c_size_t, v_ax) /= 0) stop 2
  if (wros_plat_read_az(sample, 34_c_size_t, v_az) /= 1 .or. v_az /= 9.5_c_float) stop 1
  if (wros_plat_read_az(sample, 33_c_size_t, v_az) /= 0) stop 2
  if (wros_plat_read_a0(sample, 34_c_size_t, v_a0) /= 1 .or. v_a0 /= -120_c_int16_t) stop 1
  if (wros_plat_read_a0(sample, 33_c_size_t, v_a0) /= 0) stop 2
  if (wros_plat_read_single_tap_count(sample, 34_c_size_t, v_single_tap_count) /= 1 .or. v_single_tap_count /= 513_c_int32_t) stop 1
  if (wros_plat_read_single_tap_count(sample, 33_c_size_t, v_single_tap_count) /= 0) stop 2
  if (wros_plat_read_timestamp(sample, 34_c_size_t, v_timestamp) /= 1 .or. v_timestamp /= 305419896_c_int32_t) stop 1
  if (wros_plat_read_timestamp(sample, 33_c_size_t, v_timestamp) /= 0) stop 2
  elen = wros_plat_driver_encode_cmd(42_c_int64_t, cmd_p, 4_c_size_t, env_b, 12_c_size_t)
  if (elen /= 12_c_size_t) stop 4
  if (wros_plat_driver_decode_fb(env_b, elen, seq_out) /= 1 .or. seq_out /= 42_c_int64_t) stop 5
  if (wros_plat_version() /= wros_plat_default_version()) stop 6
  if (wros_plat_profile() /= wros_plat_default_profile()) stop 7
  if (wros_plat_verify_robot() /= 1) stop 8
  if (wros_plat_wire_type_count() /= WROS_WIRE_TYPE_CNT) stop 9
  if (wros_plat_official_record_count() /= WROS_RECORD_CNT) stop 10
  if (wros_plat_route_count() /= WROS_ROUTE_CNT) stop 11
  if (wros_plat_verify_agp() /= 1) stop 12
  if (wros_plat_verify_parity() /= 1) stop 13
  if (wros_plat_dom_dof() /= WROS_DOMAIN_DOF) stop 14
  if (wros_plat_dom_control_hz() /= WROS_DOMAIN_HZ) stop 15
  f5_arr = [32_c_int32_t, 0_c_int32_t, 1_c_int32_t, 1_c_int32_t, 200_c_int32_t]
  if (wros_plat_stretch_homing_mode_client_home_and_set_runstop(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 16
  f5_arr = [1_c_int32_t, 0_c_int32_t, 1_c_int32_t, 1_c_int32_t, 200_c_int32_t]
  dom_st = wros_plat_stretch_homing_mode_client_home_and_set_runstop(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 26
  f5_arr = [15_c_int32_t, 220_c_int32_t, 620_c_int32_t, 280_c_int32_t, 0_c_int32_t]
  if (wros_plat_stretch_base_lift_arm_client_move_base_lift_and_arm(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 17
  f5_arr = [1_c_int32_t, 220_c_int32_t, 620_c_int32_t, 280_c_int32_t, 0_c_int32_t]
  dom_st = wros_plat_stretch_base_lift_arm_client_move_base_lift_and_arm(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 27
  f5_arr = [9000_c_int32_t, -250_c_int32_t, 50_c_int32_t, 0_c_int32_t, -400_c_int32_t]
  if (wros_plat_stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 18
  f5_arr = [120_c_int32_t, -250_c_int32_t, 50_c_int32_t, 0_c_int32_t, -400_c_int32_t]
  dom_st = wros_plat_stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 28
  f5_arr = [8_c_int32_t, 1_c_int32_t, 12800_c_int32_t, 618_c_int32_t, 279_c_int32_t]
  if (wros_plat_stretch_telemetry_client_unpack_wacc_status(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 19
  f5_arr = [0_c_int32_t, 1_c_int32_t, 12800_c_int32_t, 618_c_int32_t, 279_c_int32_t]
  dom_st = wros_plat_stretch_telemetry_client_unpack_wacc_status(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 29
  if (wros_plat_verify_domain_workflow() /= 1) stop 30
  if (wros_plat_has_first_native_method() /= 1) stop 31
  if (wros_plat_verify_mujoco_protocol() /= 1) stop 32
  if (wros_plat_mujoco_admit_target_mrad(500_c_int32_t) /= 1) stop 33
  if (wros_plat_mujoco_admit_target_mrad(2000_c_int32_t) /= 0) stop 34
  if (wros_plat_mujoco_compute_pd_milli(500_c_int32_t, 100_c_int32_t, &
    200_c_int32_t) /= 780_c_int32_t) stop 35
  mj_n = wros_plat_mujoco_encode_driver_submit(7_c_int64_t, &
    1000000_c_int64_t, 500_c_int32_t, mj_buf, 288_c_size_t)
  if (mj_n /= 288_c_size_t) stop 36
  if (mj_buf(263) /= -32_c_int8_t .or. mj_buf(264) /= 63_c_int8_t) stop 37
  mj_r40 = 0_c_int8_t; mj_r40(9) = 16_c_int8_t; mj_r40(17) = 7_c_int8_t
  if (wros_plat_mujoco_decode_driver_result(mj_r40, 40_c_size_t, &
    mj_st, mj_bl, mj_sq) /= 1) stop 38
  if (mj_st /= 0_c_int64_t .or. mj_bl /= 16_c_int64_t .or. &
    mj_sq /= 7_c_int64_t) stop 39
end program main
