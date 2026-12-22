! Complete hello_robot Wasm extension, DriverEnvelope, and RobotClient bindings
module wros_platform_robot
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int32_t), parameter :: WROS_PROFILE_CNT = 175_c_int32_t
  integer(c_int32_t), parameter :: WROS_WIRE_TYPE_CNT = 120_c_int32_t
  integer(c_int32_t), parameter :: WROS_RECORD_CNT = 120_c_int32_t
  integer(c_int32_t), parameter :: WROS_CONST_CNT = 103_c_int32_t
  integer(c_int32_t), parameter :: WROS_ROUTE_CNT = 9280_c_int32_t
  integer(c_int32_t), parameter :: WROS_RT_OP_CNT = 0_c_int32_t
  integer(c_int32_t), parameter :: WROS_NATIVE_CNT = 1083_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_DOF = 5_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_HZ = 100_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_SUBMIT_BYTES = 288_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_RESULT_BYTES = 40_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NQ = 31_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NV = 29_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NU = 8_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_DIRECT_STEPS = 128_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_RUNSTOP_OFF = 0_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_RUNSTOP_ON = 1_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_MODE_POSITION = 1_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_MODE_NAVIGATION = 2_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_MODE_TRAJECTORY = 3_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_HOMED_TRUE = 1_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_GRIPPER_CLOSE = 0_c_int32_t
  integer(c_int32_t), parameter :: STRETCH_GRIPPER_OPEN = 1_c_int32_t
  ! Record StretchRunstopModeCmd: Stretch homing, runstop safety, and controller mode switch
  type, bind(c) :: wros_stretch_runstop_mode_cmd
    integer(c_int32_t) :: ctrl_mode_code
    integer(c_int32_t) :: runstop_engage_bit
    integer(c_int32_t) :: home_lift_arm_bit
    integer(c_int32_t) :: wacc_safety_flag
    integer(c_int32_t) :: watchdog_ms
  end type wros_stretch_runstop_mode_cmd
  ! Record StretchMobileArmCmd: Stretch base velocity plus telescoping lift and arm extension
  type, bind(c) :: wros_stretch_mobile_arm_cmd
    integer(c_int32_t) :: axis_group_code
    integer(c_int32_t) :: base_vx_mm_s
    integer(c_int32_t) :: lift_pos_mm
    integer(c_int32_t) :: arm_ext_mm
    integer(c_int32_t) :: base_wz_mrad_s
  end type wros_stretch_mobile_arm_cmd
  ! Record StretchDexWristGripperCmd: Stretch DexWrist roll/pitch/yaw, gripper, and Realsense head
  type, bind(c) :: wros_stretch_dex_wrist_gripper_cmd
    integer(c_int32_t) :: wrist_yaw_mrad
    integer(c_int32_t) :: wrist_pitch_mrad
    integer(c_int32_t) :: gripper_pct
    integer(c_int32_t) :: head_pan_mrad
    integer(c_int32_t) :: head_tilt_mrad
  end type wros_stretch_dex_wrist_gripper_cmd
  ! Record StretchRobotTelemetry: Stretch Wacc P0 status, battery voltage, and lift/arm feedback
  type, bind(c) :: wros_stretch_robot_telemetry
    integer(c_int32_t) :: runstop_active_bit
    integer(c_int32_t) :: homed_ready_bit
    integer(c_int32_t) :: pack_voltage_mv
    integer(c_int32_t) :: lift_meas_mm
    integer(c_int32_t) :: arm_meas_mm
  end type wros_stretch_robot_telemetry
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
    ! Subsystem StretchHomingModeClient: stretch_body.robot.Robot.home / switch_to_position_mode
    function wros_plat_stretch_homing_mode_client_home_and_set_runstop(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_stretch_homing_mode_client_home_and_set_runstop")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem StretchBaseLiftArmClient: stretch_body.robot.Robot.base / lift / arm
    function wros_plat_stretch_base_lift_arm_client_move_base_lift_and_arm(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_stretch_base_lift_arm_client_move_base_lift_and_arm")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem StretchWristGripperHeadClient: stretch_body.end_of_arm.EndOfArm / Head
    function wros_plat_stretch_wrist_gripper_head_client_set_dex__6d7b7efc43(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem StretchTelemetryClient: Wacc_Protocol_P0.unpack_status / stretch_body.robot.Robot.get_status
    function wros_plat_stretch_telemetry_client_unpack_wacc_status(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_stretch_telemetry_client_unpack_wacc_status")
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
