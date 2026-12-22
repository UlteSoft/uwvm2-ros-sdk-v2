! Complete booster Wasm extension, DriverEnvelope, and RobotClient bindings
module wros_platform_robot
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int32_t), parameter :: WROS_PROFILE_CNT = 3_c_int32_t
  integer(c_int32_t), parameter :: WROS_WIRE_TYPE_CNT = 44_c_int32_t
  integer(c_int32_t), parameter :: WROS_RECORD_CNT = 44_c_int32_t
  integer(c_int32_t), parameter :: WROS_CONST_CNT = 22_c_int32_t
  integer(c_int32_t), parameter :: WROS_ROUTE_CNT = 256_c_int32_t
  integer(c_int32_t), parameter :: WROS_RT_OP_CNT = 0_c_int32_t
  integer(c_int32_t), parameter :: WROS_NATIVE_CNT = 16_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_DOF = 23_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_HZ = 500_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_SUBMIT_BYTES = 288_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_RESULT_BYTES = 40_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NQ = 30_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NV = 29_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NU = 23_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_DIRECT_STEPS = 128_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_MODE_DAMPING = 0_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_MODE_PREPARE = 1_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_MODE_WALKING = 2_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_MODE_CUSTOM = 3_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_HAND_LEFT = 0_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_HAND_RIGHT = 1_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_LED_READY = 2_c_int32_t
  integer(c_int32_t), parameter :: BOOSTER_SUBTITLE_EN = 1_c_int32_t
  ! Record BoosterLocoModeCmd: Booster locomotion FSM mode and fall-recovery command
  type, bind(c) :: wros_booster_loco_mode_cmd
    integer(c_int32_t) :: loco_mode_code
    integer(c_int32_t) :: prepare_height_mm
    integer(c_int32_t) :: gait_enable_bit
    integer(c_int32_t) :: recover_trigger_bit
    integer(c_int32_t) :: api_token_id
  end type wros_booster_loco_mode_cmd
  ! Record BoosterLowMotorCmd: 500Hz Booster low-level motor PD+torque command
  type, bind(c) :: wros_booster_low_motor_cmd
    integer(c_int32_t) :: motor_slot_idx
    integer(c_int32_t) :: pos_q_mrad
    integer(c_int32_t) :: vel_dq_mrad_s
    integer(c_int32_t) :: kp_gain_milli
    integer(c_int32_t) :: kd_gain_milli
  end type wros_booster_low_motor_cmd
  ! Record BoosterHeadHandAuxCmd: Booster head pitch/yaw, dexterous hand, and status LED
  type, bind(c) :: wros_booster_head_hand_aux_cmd
    integer(c_int32_t) :: hand_side_code
    integer(c_int32_t) :: head_pitch_mrad
    integer(c_int32_t) :: head_yaw_mrad
    integer(c_int32_t) :: hand_close_permille
    integer(c_int32_t) :: led_pattern_code
  end type wros_booster_head_hand_aux_cmd
  ! Record BoosterDiagTelemetry: Booster IMU quaternion, odometry, and motor health state
  type, bind(c) :: wros_booster_diag_telemetry
    integer(c_int32_t) :: loco_mode_code
    integer(c_int32_t) :: imu_pitch_mrad
    integer(c_int32_t) :: body_vx_mm_s
    integer(c_int32_t) :: batt_soc_pct
    integer(c_int32_t) :: temp_max_mc
  end type wros_booster_diag_telemetry
  interface
    function wros_plat_version() result(v) bind(c, name="wros_plat_version")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_profile() result(v) bind(c, name="wros_plat_profile")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_default_version() result(v) &
      bind(c, name="wros_plat_default_version")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_default_profile() result(v) &
      bind(c, name="wros_plat_default_profile")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_wire_type_count() result(v) &
      bind(c, name="wros_plat_wire_type_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_official_record_count() result(v) &
      bind(c, name="wros_plat_official_record_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_official_constant_count() result(v) &
      bind(c, name="wros_plat_official_constant_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_route_count() result(v) &
      bind(c, name="wros_plat_route_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_feedback_route_count() result(v) &
      bind(c, name="wros_plat_feedback_route_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_command_route_count() result(v) &
      bind(c, name="wros_plat_command_route_count")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_agp_page_count(total_len, page_cap) result(v) &
      bind(c, name="wros_plat_agp_page_count")
      import c_int64_t, c_int32_t
      integer(c_int64_t), value :: total_len
      integer(c_int32_t), value :: page_cap
      integer(c_int64_t) :: v
    end function
    function wros_plat_verify_robot() result(ok) &
      bind(c, name="wros_plat_verify_robot")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_verify_agp() result(ok) &
      bind(c, name="wros_plat_verify_agp")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_verify_parity() result(ok) &
      bind(c, name="wros_plat_verify_parity")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_driver_encode_cmd(seq, payload, plen, out_buf, cap) &
      result(n) bind(c, name="wros_plat_driver_encode_cmd")
      import c_int64_t, c_int8_t, c_size_t
      integer(c_int64_t), value :: seq
      integer(c_int8_t), intent(in) :: payload(*)
      integer(c_size_t), value :: plen
      integer(c_int8_t), intent(out) :: out_buf(*)
      integer(c_size_t), value :: cap
      integer(c_size_t) :: n
    end function
    function wros_plat_driver_decode_fb(frame, flen, seq_out) &
      result(ok) bind(c, name="wros_plat_driver_decode_fb")
      import c_int8_t, c_int32_t, c_int64_t, c_size_t
      integer(c_int8_t), intent(in) :: frame(*)
      integer(c_size_t), value :: flen
      integer(c_int64_t), intent(out) :: seq_out
      integer(c_int32_t) :: ok
    end function
    function wros_plat_encode_wire(type_id, big_e, src, slen, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_encode_wire")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int32_t), value :: type_id, big_e
      integer(c_int8_t), intent(in) :: src(*)
      integer(c_size_t), value :: slen
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    function wros_plat_decode_wire(type_id, rmw, src, slen, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_decode_wire")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int32_t), value :: type_id, rmw
      integer(c_int8_t), intent(in) :: src(*)
      integer(c_size_t), value :: slen
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    function wros_plat_submit_command_seq(cap, seq, payload, plen, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_submit_command_seq")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int8_t), intent(in) :: payload(*)
      integer(c_size_t), value :: plen
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    function wros_plat_submit_feedback_seq(cap, seq, payload, plen, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_submit_feedback_seq")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int8_t), intent(in) :: payload(*)
      integer(c_size_t), value :: plen
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    function wros_plat_dom_dof() result(v) bind(c, name="wros_plat_dom_dof")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_dom_control_hz() result(v) &
      bind(c, name="wros_plat_dom_control_hz")
      import c_int32_t
      integer(c_int32_t) :: v
    end function
    function wros_plat_verify_domain_workflow() result(ok) &
      bind(c, name="wros_plat_verify_domain_workflow")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_has_native_method_n(name, n) result(ok) &
      bind(c, name="wros_plat_has_native_method_n")
      import c_char, c_size_t, c_int32_t
      character(kind=c_char), intent(in) :: name(*)
      integer(c_size_t), value :: n
      integer(c_int32_t) :: ok
    end function
    function wros_plat_has_native_group_n(name, n) result(ok) &
      bind(c, name="wros_plat_has_native_group_n")
      import c_char, c_size_t, c_int32_t
      character(kind=c_char), intent(in) :: name(*)
      integer(c_size_t), value :: n
      integer(c_int32_t) :: ok
    end function
    function wros_plat_has_first_native_method() result(ok) &
      bind(c, name="wros_plat_has_first_native_method")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_verify_mujoco_protocol() result(ok) &
      bind(c, name="wros_plat_verify_mujoco_protocol")
      import c_int32_t
      integer(c_int32_t) :: ok
    end function
    function wros_plat_mujoco_admit_target_mrad(angle_mrad) result(ok) &
      bind(c, name="wros_plat_mujoco_admit_target_mrad")
      import c_int32_t
      integer(c_int32_t), value :: angle_mrad
      integer(c_int32_t) :: ok
    end function
    function wros_plat_mujoco_compute_pd_milli(target_mrad, qpos_mrad, &
      qvel_mrad_s) result(tau) &
      bind(c, name="wros_plat_mujoco_compute_pd_milli")
      import c_int32_t
      integer(c_int32_t), value :: target_mrad, qpos_mrad, qvel_mrad_s
      integer(c_int32_t) :: tau
    end function
    function wros_plat_mujoco_encode_driver_submit(seq, dl_ns, &
      angle_mrad, out_buf, cap) result(n) &
      bind(c, name="wros_plat_mujoco_encode_driver_submit")
      import c_int32_t, c_int64_t, c_int8_t, c_size_t
      integer(c_int64_t), value :: seq, dl_ns
      integer(c_int32_t), value :: angle_mrad
      integer(c_int8_t), intent(out) :: out_buf(*)
      integer(c_size_t), value :: cap
      integer(c_size_t) :: n
    end function
    function wros_plat_mujoco_decode_driver_result(frame, flen, st_out, &
      blen_out, seq_out) result(ok) &
      bind(c, name="wros_plat_mujoco_decode_driver_result")
      import c_int32_t, c_int64_t, c_int8_t, c_size_t
      integer(c_int8_t), intent(in) :: frame(*)
      integer(c_size_t), value :: flen
      integer(c_int64_t), intent(out) :: st_out, blen_out, seq_out
      integer(c_int32_t) :: ok
    end function
    ! Subsystem BoosterLocoModeClient: booster::robot::b1::B1LocoClient::ChangeMode
    function wros_plat_booster_loco_mode_client_change_locomotion_mode(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_booster_loco_mode_client_change_locomotion_mode")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem BoosterLowMotorClient: booster_interface::msg::LowCmd
    function wros_plat_booster_low_motor_client_publish_low_level_motor_cmd(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_booster_low_motor_client_publish_low_level_motor_cmd")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem BoosterHeadHandAuxClient: booster::robot::b1::B1LocoClient::RotateHead / ControlDexterousHand
    function wros_plat_booster_head_hand_aux_client_rotate_head_a_e68a25797a(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_booster_head_hand_aux_client_rotate_head_and_control_hand")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem BoosterDiagTelemetryClient: booster_interface::msg::ImuState / LowState
    function wros_plat_booster_diag_telemetry_client_decode_imu_a_1a58b2cbba(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_booster_diag_telemetry_client_decode_imu_and_motor_diag")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    function wros_plat_encode_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
    function wros_plat_decode_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
    function wros_plat_feedback_submit_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
    function wros_plat_feedback_take_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
    function wros_plat_command_submit_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
    function wros_plat_command_result_at(key, mem, req, n, dst, cap, wr) result(st) bind(c)
      import c_int32_t, c_int64_t
      integer(c_int64_t), value :: key, req, n, dst, cap, wr
      integer(c_int32_t), value :: mem
      integer(c_int32_t) :: st
    end function
  end interface
end module wros_platform_robot
