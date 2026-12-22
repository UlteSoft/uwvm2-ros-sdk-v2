! Complete kuka Wasm extension, DriverEnvelope, and RobotClient bindings
module wros_platform_robot
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int32_t), parameter :: WROS_PROFILE_CNT = 104_c_int32_t
  integer(c_int32_t), parameter :: WROS_WIRE_TYPE_CNT = 67_c_int32_t
  integer(c_int32_t), parameter :: WROS_RECORD_CNT = 67_c_int32_t
  integer(c_int32_t), parameter :: WROS_CONST_CNT = 76_c_int32_t
  integer(c_int32_t), parameter :: WROS_ROUTE_CNT = 3575_c_int32_t
  integer(c_int32_t), parameter :: WROS_RT_OP_CNT = 0_c_int32_t
  integer(c_int32_t), parameter :: WROS_NATIVE_CNT = 24_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_DOF = 7_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_HZ = 1000_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_SUBMIT_BYTES = 288_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_RESULT_BYTES = 40_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NQ = 7_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NV = 7_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NU = 7_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_DIRECT_STEPS = 128_c_int32_t
  integer(c_int32_t), parameter :: KUKA_FRI_SESSION_IDLE = 1_c_int32_t
  integer(c_int32_t), parameter :: KUKA_FRI_MONITORING_READY = 2_c_int32_t
  integer(c_int32_t), parameter :: KUKA_FRI_COMMANDING_WAIT = 3_c_int32_t
  integer(c_int32_t), parameter :: KUKA_FRI_COMMANDING_ACTIVE = 4_c_int32_t
  integer(c_int32_t), parameter :: KUKA_CTRL_POSITION = 10_c_int32_t
  integer(c_int32_t), parameter :: KUKA_CTRL_JOINT_IMPEDANCE = 20_c_int32_t
  integer(c_int32_t), parameter :: KUKA_SAFETY_NORMAL = 0_c_int32_t
  integer(c_int32_t), parameter :: KUKA_DRIVES_ENABLE = 1_c_int32_t
  ! Record KukaFriSessionModeCmd: KUKA FRI/KSS session arming and control-mode configuration
  type, bind(c) :: wros_kuka_fri_session_mode_cmd
    integer(c_int32_t) :: session_state_req
    integer(c_int32_t) :: ctrl_mode_code
    integer(c_int32_t) :: drives_enable_bit
    integer(c_int32_t) :: safety_ack_bit
    integer(c_int32_t) :: sample_rate_ms
  end type wros_kuka_fri_session_mode_cmd
  ! Record KukaFriJointTorqueCmd: 1kHz KUKA LBR iiwa FRI joint position + stiffness + torque overlay
  type, bind(c) :: wros_kuka_fri_joint_torque_cmd
    integer(c_int32_t) :: axis_index
    integer(c_int32_t) :: pos_q_mrad
    integer(c_int32_t) :: stiffness_nm_rad
    integer(c_int32_t) :: damping_permille
    integer(c_int32_t) :: torque_overlay_mnm
  end type wros_kuka_fri_joint_torque_cmd
  ! Record KukaRsiCartesianCmd: KUKA RSI Cartesian correction and KRC IO output command
  type, bind(c) :: wros_kuka_rsi_cartesian_cmd
    integer(c_int32_t) :: rsi_frame_id
    integer(c_int32_t) :: dx_um
    integer(c_int32_t) :: dy_um
    integer(c_int32_t) :: dz_um
    integer(c_int32_t) :: krc_dout_mask
  end type wros_kuka_rsi_cartesian_cmd
  ! Record KukaFriMonitorTelemetry: KUKA KssStatus, tracking quality, and measured joint torque telemetry
  type, bind(c) :: wros_kuka_fri_monitor_telemetry
    integer(c_int32_t) :: session_state_code
    integer(c_int32_t) :: tracking_perf_pct
    integer(c_int32_t) :: meas_q_mrad
    integer(c_int32_t) :: ext_tau_mnm
    integer(c_int32_t) :: kss_drives_on_bit
  end type wros_kuka_fri_monitor_telemetry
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
    ! Subsystem KukaFriSessionClient: KUKA::FRI::ClientApplication / kuka_drivers::KssController
    function wros_plat_kuka_fri_session_client_configure_fri_session_mode(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_kuka_fri_session_client_configure_fri_session_mode")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem KukaFriJointOverlayClient: KUKA::FRI::LBRCommand::setJointPosition / setTorque
    function wros_plat_kuka_fri_joint_overlay_client_send_fri_joi_51b9a57831(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_kuka_fri_joint_overlay_client_send_fri_joint_impedance_cmd")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem KukaRsiCartesianIoClient: kuka_drivers::RsiDriver / KRL IO
    function wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_kuka_rsi_cartesian_io_client_send_rsi_cartesian_corr")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem KukaFriMonitorClient: kuka_driver_interfaces::msg::KssStatus / LBRState
    function wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_kuka_fri_monitor_client_read_kss_and_fri_telemetry")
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
