! Complete nvidia-groot Wasm extension, DriverEnvelope, and RobotClient bindings
module wros_platform_robot
  use, intrinsic :: iso_c_binding
  use wros_platform_obs
  implicit none
  integer(c_int32_t), parameter :: WROS_PROFILE_CNT = 1_c_int32_t
  integer(c_int32_t), parameter :: WROS_WIRE_TYPE_CNT = 1_c_int32_t
  integer(c_int32_t), parameter :: WROS_RECORD_CNT = 18_c_int32_t
  integer(c_int32_t), parameter :: WROS_CONST_CNT = 13_c_int32_t
  integer(c_int32_t), parameter :: WROS_ROUTE_CNT = 3_c_int32_t
  integer(c_int32_t), parameter :: WROS_RT_OP_CNT = 0_c_int32_t
  integer(c_int32_t), parameter :: WROS_NATIVE_CNT = 16_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_DOF = 16_c_int32_t
  integer(c_int32_t), parameter :: WROS_DOMAIN_HZ = 100_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_SUBMIT_BYTES = 288_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_RESULT_BYTES = 40_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NQ = 36_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NV = 35_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_NU = 29_c_int32_t
  integer(c_int32_t), parameter :: WROS_MUJOCO_DIRECT_STEPS = 128_c_int32_t
  integer(c_int32_t), parameter :: GROOT_POLICY_IDLE = 0_c_int32_t
  integer(c_int32_t), parameter :: GROOT_POLICY_WARMUP = 1_c_int32_t
  integer(c_int32_t), parameter :: GROOT_POLICY_INFER = 2_c_int32_t
  integer(c_int32_t), parameter :: GROOT_EMBODIMENT_GR1 = 1_c_int32_t
  integer(c_int32_t), parameter :: GROOT_EMBODIMENT_FRANKA = 2_c_int32_t
  integer(c_int32_t), parameter :: GROOT_DIFFUSION_STEPS_4 = 4_c_int32_t
  integer(c_int32_t), parameter :: GROOT_CHUNK_READY = 1_c_int32_t
  integer(c_int32_t), parameter :: GROOT_SAFETY_CLAMP_ON = 1_c_int32_t
  ! Record GrootPolicyConfigCmd: GR00T embodiment, diffusion denoising step, and horizon setup
  type, bind(c) :: wros_groot_policy_config_cmd
    integer(c_int32_t) :: policy_mode_code
    integer(c_int32_t) :: embodiment_id
    integer(c_int32_t) :: denoising_steps
    integer(c_int32_t) :: action_horizon
    integer(c_int32_t) :: safety_clamp_bit
  end type wros_groot_policy_config_cmd
  ! Record GrootActionChunkCmd: GR00T predicted 16-DOF bimanual/arm action chunk delta
  type, bind(c) :: wros_groot_action_chunk_cmd
    integer(c_int32_t) :: horizon_step_idx
    integer(c_int32_t) :: dof_channel_idx
    integer(c_int32_t) :: delta_q_mrad
    integer(c_int32_t) :: eef_vel_mm_s
    integer(c_int32_t) :: confidence_permille
  end type wros_groot_action_chunk_cmd
  ! Record GrootObservationTokenCmd: GR00T multi-view camera + proprioceptive observation packet
  type, bind(c) :: wros_groot_observation_token_cmd
    integer(c_int32_t) :: camera_rig_mask
    integer(c_int32_t) :: img_width_px
    integer(c_int32_t) :: img_height_px
    integer(c_int32_t) :: proprio_dim
    integer(c_int32_t) :: prompt_hash_id
  end type wros_groot_observation_token_cmd
  ! Record GrootInferenceTelemetry: GR00T TensorRT inference latency, denoising, and action chunk status
  type, bind(c) :: wros_groot_inference_telemetry
    integer(c_int32_t) :: policy_state_code
    integer(c_int32_t) :: infer_latency_us
    integer(c_int32_t) :: active_horizon_len
    integer(c_int32_t) :: proprio_q_mrad
    integer(c_int32_t) :: clamp_triggered_bit
  end type wros_groot_inference_telemetry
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
    ! Subsystem GrootPolicyLifecycleClient: gr00t.model.policy.Gr00tPolicy
    function wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_groot_policy_lifecycle_client_load_and_warmup_policy")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem GrootActionChunkClient: gr00t.model.policy.Gr00tPolicy.get_action
    function wros_plat_groot_action_chunk_client_validate_and_dis_7f87707284(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_groot_action_chunk_client_validate_and_dispatch_action_chunk")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem GrootObservationTokenClient: gr00t.data.embodiment_tags / observation.state
    function wros_plat_groot_observation_token_client_encode_mult_4edefed5dc(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_groot_observation_token_client_encode_multi_modal_observation")
      import c_int32_t, c_int8_t, c_int64_t, c_size_t
      integer(c_int64_t), value :: cap, seq
      integer(c_int32_t), intent(in) :: f5(*)
      integer(c_int8_t), intent(out) :: dst(*)
      integer(c_size_t), value :: dcap
      integer(c_int64_t), intent(out) :: wr
      integer(c_int32_t) :: st
    end function
    ! Subsystem GrootInferenceTelemetryClient: gr00t.eval.service.RobotInferenceClient
    function wros_plat_groot_inference_telemetry_client_monitor_p_4d5a659a93(cap, seq, f5, dst, dcap, wr) &
      result(st) bind(c, name="wros_plat_groot_inference_telemetry_client_monitor_policy_latency")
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
