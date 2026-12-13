! Complete deep_robotics Fortran guest example exercising observation readers, DriverEnvelope, and RobotClient.
program main
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  use wros_platform_robot
  implicit none
  integer(c_int8_t), parameter :: sample(40) = [ &
    0_c_int8_t, 1_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -128_c_int8_t, 62_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 64_c_int8_t, -65_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, -64_c_int8_t, 63_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 24_c_int8_t, 65_c_int8_t &
  ]
  integer(c_int8_t), parameter :: big_sample(40) = [ &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 62_c_int8_t, -128_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, -65_c_int8_t, 64_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    63_c_int8_t, -64_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, &
    0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 0_c_int8_t, 65_c_int8_t, 24_c_int8_t, 0_c_int8_t, 0_c_int8_t &
  ]
  real(c_float) :: v_roll
  real(c_float) :: v_yaw
  real(c_float) :: v_omega_z
  real(c_float) :: v_acc_z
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
  if (wros_plat_read_roll(sample, 40_c_size_t, v_roll) /= 1 .or. v_roll /= 0.25_c_float) stop 1
  if (wros_plat_read_roll(sample, 39_c_size_t, v_roll) /= 0) stop 2
  if (wros_plat_read_roll(big_sample, 40_c_size_t, v_roll) /= 1 .or. v_roll /= 0.25_c_float) stop 3
  if (wros_plat_read_yaw(sample, 40_c_size_t, v_yaw) /= 1 .or. v_yaw /= -0.75_c_float) stop 1
  if (wros_plat_read_yaw(sample, 39_c_size_t, v_yaw) /= 0) stop 2
  if (wros_plat_read_yaw(big_sample, 40_c_size_t, v_yaw) /= 1 .or. v_yaw /= -0.75_c_float) stop 3
  if (wros_plat_read_omega_z(sample, 40_c_size_t, v_omega_z) /= 1 .or. v_omega_z /= 1.5_c_float) stop 1
  if (wros_plat_read_omega_z(sample, 39_c_size_t, v_omega_z) /= 0) stop 2
  if (wros_plat_read_omega_z(big_sample, 40_c_size_t, v_omega_z) /= 1 .or. v_omega_z /= 1.5_c_float) stop 3
  if (wros_plat_read_acc_z(sample, 40_c_size_t, v_acc_z) /= 1 .or. v_acc_z /= 9.5_c_float) stop 1
  if (wros_plat_read_acc_z(sample, 39_c_size_t, v_acc_z) /= 0) stop 2
  if (wros_plat_read_acc_z(big_sample, 40_c_size_t, v_acc_z) /= 1 .or. v_acc_z /= 9.5_c_float) stop 3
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
  f5_arr = [99_c_int32_t, 1_c_int32_t, 320_c_int32_t, 1_c_int32_t, 100_c_int32_t]
  if (wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 16
  f5_arr = [2_c_int32_t, 1_c_int32_t, 320_c_int32_t, 1_c_int32_t, 100_c_int32_t]
  dom_st = wros_plat_deep_robotics_gait_mode_client_set_locomotion_gait(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 26
  f5_arr = [12_c_int32_t, 2_c_int32_t, -780_c_int32_t, 1500_c_int32_t, 12000_c_int32_t]
  if (wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 17
  f5_arr = [0_c_int32_t, 2_c_int32_t, -780_c_int32_t, 1500_c_int32_t, 12000_c_int32_t]
  dom_st = wros_plat_deep_robotics_joint_torque_client_send_leg_joint_command(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 27
  f5_arr = [6_c_int32_t, 1_c_int32_t, 75_c_int32_t, 90_c_int32_t, 1_c_int32_t]
  if (wros_plat_deep_robotics_payload_io_client_configure_payload_rails(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 18
  f5_arr = [1_c_int32_t, 1_c_int32_t, 75_c_int32_t, 90_c_int32_t, 1_c_int32_t]
  dom_st = wros_plat_deep_robotics_payload_io_client_configure_payload_rails(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
  if (dom_st == 0_c_int32_t) stop 28
  f5_arr = [77_c_int32_t, 8_c_int32_t, 10_c_int32_t, 49500_c_int32_t, 43000_c_int32_t]
  if (wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr) /= 22_c_int32_t) stop 19
  f5_arr = [2_c_int32_t, 8_c_int32_t, 10_c_int32_t, 49500_c_int32_t, 43000_c_int32_t]
  dom_st = wros_plat_deep_robotics_state_telemetry_client_decode_imu_and_contact(0_c_int64_t, 1_c_int64_t, f5_arr, dom_rb, 32_c_size_t, dom_wr)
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
