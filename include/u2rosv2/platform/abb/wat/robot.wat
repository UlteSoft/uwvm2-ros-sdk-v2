;; Complete Wasm64 / Memory64 platform extension bindings and envelope module for abb (uwvm_ros_v2.platform_extension.abb.v1).
(module
  (import "uwvm_ros_v2.platform_extension.abb.v1" "version" (func $ext_version (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "profile" (func $ext_profile (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "wire.decode" (func $ext_decode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "wire.encode" (func $ext_encode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "feedback.submit" (func $ext_feedback_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "feedback.take" (func $ext_feedback_take (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "command.submit" (func $ext_command_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.abb.v1" "command.result" (func $ext_command_result (param i64 i32 i64 i64 i64 i64 i64) (result i32)))

  (memory (export "memory") i64 1)
  (data (i64.const 0) "\00\00\48\41\00\00\30\c0\00\00\00\3f")

  (func (export "robot_version") (result i32) (call $ext_version))
  (func (export "robot_profile") (result i32) (call $ext_profile))
  (func (export "robot_profile_count") (result i32) (i32.const 2))
  (func (export "robot_wire_type_count") (result i32) (i32.const 3))
  (func (export "robot_official_record_count") (result i32) (i32.const 139))
  (func (export "robot_official_constant_count") (result i32) (i32.const 127))
  (func (export "robot_route_count") (result i32) (i32.const 6))
  (func (export "robot_route_sample_count") (result i32) (i32.const 6))
  (func (export "robot_feedback_route_count") (result i32) (i32.const 2))
  (func (export "robot_command_route_count") (result i32) (i32.const 4))
  (func (export "robot_rt_op_count") (result i32) (i32.const 0))
  (func (export "robot_native_method_count") (result i32) (i32.const 286))
  (func (export "robot_encode_wire") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_encode (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))
  (func (export "robot_decode_wire") (param $sel i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_decode (local.get $sel) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))
  (func (export "robot_feedback_submit") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_feedback_submit (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))
  (func (export "robot_feedback_take") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_feedback_take (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))
  (func (export "robot_command_submit") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))
  (func (export "robot_command_result") (param $c i64) (param $mem i32) (param $src i64) (param $sz i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (call $ext_command_result (local.get $c) (local.get $mem) (local.get $src) (local.get $sz) (local.get $dst) (local.get $cap) (local.get $wr)))

  (func (export "observation_sample_len") (result i64) (i64.const 12))
  (func (export "observation_write_sample") (param $dst i64) (param $cap i64) (result i64)
    (if (i64.lt_u (local.get $cap) (i64.const 12)) (then (return (i64.const 0))))
    (memory.copy (local.get $dst) (i64.const 0) (i64.const 12))
    (i64.const 12))
  (func (export "robot_encode_command_envelope") (param $seq i64) (param $payload i64) (param $plen i64) (param $dst i64) (param $cap i64) (result i64)
    (if (i64.lt_u (local.get $cap) (i64.const 8)) (then (return (i64.const 0))))
    (if (i64.gt_u (local.get $plen) (i64.sub (local.get $cap) (i64.const 8))) (then (return (i64.const 0))))
    (i64.store (local.get $dst) (local.get $seq))
    (if (i64.gt_u (local.get $plen) (i64.const 0))
      (then (memory.copy (i64.add (local.get $dst) (i64.const 8)) (local.get $payload) (local.get $plen))))
    (i64.add (i64.const 8) (local.get $plen)))
  (func (export "robot_decode_feedback_seq") (param $frame i64) (param $flen i64) (result i64)
    (if (i64.lt_u (local.get $flen) (i64.const 8)) (then (return (i64.const 0))))
    (i64.load (local.get $frame)))
  (func (export "agp_encode_page") (param $flags i32) (param $total_len i64) (param $page_offset i32) (param $payload i64) (param $page_len i32) (param $dst i64) (param $cap i64) (result i64)
    (local $off64 i64) (local $plen64 i64) (local $need i64)
    (local.set $off64 (i64.extend_i32_u (local.get $page_offset)))
    (local.set $plen64 (i64.extend_i32_u (local.get $page_len)))
    (if (i64.gt_u (i64.add (local.get $off64) (local.get $plen64)) (local.get $total_len)) (then (return (i64.const 0))))
    (local.set $need (i64.add (i64.const 24) (local.get $plen64)))
    (if (i64.lt_u (local.get $cap) (local.get $need)) (then (return (i64.const 0))))
    (i32.store (local.get $dst) (i32.const 0x01504741))
    (i32.store offset=4 (local.get $dst) (local.get $flags))
    (i64.store offset=8 (local.get $dst) (local.get $total_len))
    (i32.store offset=16 (local.get $dst) (local.get $page_offset))
    (i32.store offset=20 (local.get $dst) (local.get $page_len))
    (if (i64.gt_u (local.get $plen64) (i64.const 0))
      (then (memory.copy (i64.add (local.get $dst) (i64.const 24)) (local.get $payload) (local.get $plen64))))
    (local.get $need))
  (func (export "agp_decode_page_check") (param $frame i64) (param $flen i64) (result i32)
    (local $tlen i64) (local $off64 i64) (local $plen64 i64)
    (if (i64.lt_u (local.get $flen) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $frame)) (i32.const 0x01504741)) (then (return (i32.const 0))))
    (local.set $tlen (i64.load offset=8 (local.get $frame)))
    (local.set $off64 (i64.load32_u offset=16 (local.get $frame)))
    (local.set $plen64 (i64.load32_u offset=20 (local.get $frame)))
    (if (i64.ne (i64.add (i64.const 24) (local.get $plen64)) (local.get $flen)) (then (return (i32.const 0))))
    (if (i64.gt_u (i64.add (local.get $off64) (local.get $plen64)) (local.get $tlen)) (then (return (i32.const 0))))
    (i32.const 1))
  (func (export "agp_page_count") (param $total_len i64) (param $page_cap i32) (result i64)
    (local $c i64)
    (if (i64.eq (local.get $total_len) (i64.const 0)) (then (return (i64.const 0))))
    (if (i32.eq (local.get $page_cap) (i32.const 0)) (then (return (i64.const 0))))
    (local.set $c (i64.extend_i32_u (local.get $page_cap)))
    (i64.add (i64.div_u (i64.sub (local.get $total_len) (i64.const 1)) (local.get $c)) (i64.const 1)))
  ;; Vendor Domain SDK: ABB RobotWare abb_libegm + abb_librws (6 DOF @ 250 Hz)
  ;; Domain Records: AbbRwsStateCmd, AbbEgmJointCmd, AbbRapidIoCmd, AbbEgmControllerTelemetry
  ;; Domain Subsystems: AbbRwsStateMachineClient, AbbEgmGuidanceClient, AbbRapidIoClient, AbbControllerMonitorClient
  (func (export "robot_domain_dof") (result i32) (i32.const 6))
  (func (export "robot_domain_control_hz") (result i32) (i32.const 250))
  (func (export "domain_primary_magic") (result i32) (i32.const 1464992001))
  (func $domain_span (param $ptr i64) (param $n i64) (result i32)
    (local $end i64)
    (local.set $end (i64.shl (memory.size) (i64.const 16)))
    (i32.and (i64.le_u (local.get $ptr) (local.get $end))
      (i64.le_u (local.get $n) (i64.sub (local.get $end) (local.get $ptr)))))
  (func (export "domain_validate_frame24") (param $p i64) (param $len i64) (param $magic i32) (result i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (local.get $magic)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_abb_rws_state_cmd_validate (export "domain_abb_rws_state_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464992001)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 4)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 2)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 8)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 7)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_abb_egm_joint_cmd_validate (export "domain_abb_egm_joint_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464992002)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 3)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 5)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -180000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 180000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -120000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 120000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 5000)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_abb_rapid_io_cmd_validate (export "domain_abb_rapid_io_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464992003)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 63)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -10000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 10000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 7)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 99999)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_abb_egm_controller_telemetry_validate (export "domain_abb_egm_controller_telemetry_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464992004)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 4)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 100)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -180000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 180000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -120000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 120000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_abb_rws_state_machine_client_set_auto_motors_and_rapid (export "domain_abb_rws_state_machine_client_set_auto_motors_and_rapid") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_abb_rws_state_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_abb_egm_guidance_client_send_egm_joint_reference (export "domain_abb_egm_guidance_client_send_egm_joint_reference") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_abb_egm_joint_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_abb_rapid_io_client_write_signal_and_symbol (export "domain_abb_rapid_io_client_write_signal_and_symbol") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_abb_rapid_io_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_abb_controller_monitor_client_monitor_controller_state (export "domain_abb_controller_monitor_client_monitor_controller_state") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_abb_egm_controller_telemetry_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_feedback_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $mujoco_submit_bytes (export "mujoco_submit_bytes") (result i32) (i32.const 288))
  (func $mujoco_result_bytes (export "mujoco_result_bytes") (result i32) (i32.const 40))
  (func $mujoco_status_out_of_range (export "mujoco_status_out_of_range") (result i64) (i64.const 13))
  (func $mujoco_nq (export "mujoco_nq") (result i32) (i32.const 6))
  (func $mujoco_nv (export "mujoco_nv") (result i32) (i32.const 6))
  (func $mujoco_nu (export "mujoco_nu") (result i32) (i32.const 0))
  (func $mujoco_direct_steps (export "mujoco_direct_steps") (result i32) (i32.const 128))
  (func $mujoco_native_method_count (export "mujoco_native_method_count") (result i32) (i32.const 286))
  (func $mujoco_native_group_count (export "mujoco_native_group_count") (result i32) (i32.const 9))
  (func $has_first_native_method (export "has_first_native_method") (result i32) (i32.const 1))
  (func $wros_fnv1a64 (param $p i64) (param $len i64) (result i64)
    (local $h i64) (local $i i64)
    (local.set $h (i64.const -3750763034362895579))
    (local.set $i (i64.const 0))
    (block $brk
      (loop $lp
        (br_if $brk (i64.ge_u (local.get $i) (local.get $len)))
        (local.set $h (i64.mul (i64.xor (local.get $h) (i64.load8_u (i64.add (local.get $p) (local.get $i)))) (i64.const 1099511628211)))
        (local.set $i (i64.add (local.get $i) (i64.const 1)))
        (br $lp)
      )
    )
    (local.get $h))
  (func $lookup_method_0 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -144321194438850816))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7017857768140468837))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1113808868772128032))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8247338241771784005)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723911514516591))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5580645236656922999))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1634956133))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25959))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8412414975176462048))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8099005331234517093))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020393216522678881))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634682732))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5045693492429556608))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310298161430032485))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6011865051301891444))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2775044918975628192))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7301023708559991610))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27760))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6777928828887726496))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2003790914))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 20274))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1386946648742667616))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1769097076))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 18800))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3320077981900972992))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8100131176265708883)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030873965246245236))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7005976437624894069))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7955443073306682468))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2202426465414813280))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021767559181580858))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952671082))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29295))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1591577700366377888))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7526475325201857082))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8018486966131717203))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5514319087558281536))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8454211350812047988))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598822069473866594))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8662379280675903488))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316291872322108020))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8390044912756876660))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702057317))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7333240915869942944))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876208521951860))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7311670154626089298))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769239907))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_1 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8489097365881108001))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019269490406406714))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702521196))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4450516797360581377))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387236574970857285)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8315736636167316819))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4516023900847107841))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7453010239743738740))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25964))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6622204418464718047))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5725045374338420084))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3897674171861596353))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7378672113368919106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3620964895412480351))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639177543108980))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 31337))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -224775321920003519))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021786293846096442))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391737126161442164))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4590260849656691423))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4213526922521048149)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310293558200985402))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1835102790))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_2 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 1491522923393256770))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5288760198977898309)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957653233783487034))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7598805615504746854))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -770754904948520542))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5288760198977898309)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357042702203450))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1768710505))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25978))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1997306327485453186))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103229620548695150))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30032))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6446998463551887170))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6008476415618085998))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7162221442273862511))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7881706469550614885))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1546691125951414722))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7954828339303375206))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598244868551693156))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869182064))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5815961241843261726))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7955443210392323923)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5928799168336391265))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1769239919))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25966))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 88305983045397858))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7235142152873261626))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26479))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4488741790378031778))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020331416842233697))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1635013488))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5089989255819565922))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020331416842233697))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111882623538032))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5114498136224575454))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8462095953107237492))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_3 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 974811888705402339))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209851276657256515)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7521967185978550074))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7950379882727960161))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5652146653869077609))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28001))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1246776677634617091))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5288761333657319994))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953853550))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4994095652958569987))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5288760198977898309)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957419927100013114))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702126437))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 658034197510993923))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996586821)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211551147186220912))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021803705895053114))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4157622150927463165))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575217677726565))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6081386101960954724))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28009))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5889475234462624387))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8392569318791924852))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3073639711406514109))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8238333242364869178))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8751179571608775265))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_4 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2629291497296207908))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7451613752384636741)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8382128299969372526))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1349808737))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3565160627800204412))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8742406383326024308))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022344665482355309))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7994035326043275396))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7947009913257620069))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5937260953739617652))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2036621669))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 316051685893505988))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247371229010)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5288754736418480461))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7163386916009884218))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29541))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3178872451789214396))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391443414807565172))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936158313))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5776593767202146556))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8100131176265708883)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030873965246245236))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7438322001852461685))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8247620834010756197))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25955))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3442898188519120196))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305808843307104884))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7094668483185568835))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075836918883187))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7078087678752318980))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8021601865172662900))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6009335040200437602))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702130553))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_5 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4350488380962278981))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7451613752384636741)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8382128299969372526))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7018141438268699233))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8609245952783105979))
         (i64.eq (local.get $len) (i64.const 49))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7311142548648781170))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8028075858292209733))) (i64.eq (i64.load offset=40 align=1 (local.get $p)) (i64.const 8315178075586449518))) (i64.eq (i64.load8_u offset=48 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2012447737117523963))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022329478577747059))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1197697396))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 24943))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7771876209146528837))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7080051648551022197))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 19059))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6967075191389476965))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316242209399857510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7948698802665582413))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1291159954395491717))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7023146166391103846))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7094668538950349929))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075836918883187))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1702249838))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29806))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4891913443769732165))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2003790914))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 20273))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -9185652770404982171))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391700824898815860))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 849886616897682245))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021022461236375635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639147579013484))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022638359808129594))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_6 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 3832077163569125030))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953066601))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 24937))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2544753774417259898))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020662571184114036))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7686975495945237062))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316242209399857510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306086873874855233))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8460244247037456486))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8458434531303256677))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2019906663))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 346212518417200454))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706744029079888214))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5418351195998253370))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8447128305716784211)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1952539760))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7328770101837676474))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4213526922521048149)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7596553613810689850))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6083922645338911330))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701278305))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8631691072039970842))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8093940934187301492))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028075772107580773))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4404216218793584794))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8387236760592726644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8030569339773010258))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7956012607949861479))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_7 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5512354724602177113))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7451613752384636741)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8382128299969372526))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7881692365127381103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4031617782269682855))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8316242209551245645)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7810448353860351059))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5329617548107108967))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7164775612281090874))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1836404325))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25954))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2994228821595022183))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7948626256372449908))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6376787028734578361))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1987005812))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 21605))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8247875235512699399))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3633689621396805236))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28239))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -321367755187651353))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642854209377))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7453010313414529140))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952543827))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7838367338868035399))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7008847202608183635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243121628067684724))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598244868600904250))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869182064))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2900511348096889607))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081095765608528242))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937412990722418))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8234396986257657977))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28271))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1584378074724908345))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6013557165337557562))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7020908836390461812))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2258773632672934247))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7299618549909830260))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809632533311744099))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386111882924748373))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1850303337))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 28518))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_8 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 146413158342204584))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247370831685)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741990951317315))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7017857768140468837))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7820415272995095784))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8737665439796260469))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 24918))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4292236647140079528))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389754702135447668))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8241964950661263186))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8317708060515651429))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6224945771501448808))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7012777956425618292))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 26996))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -526681921003500536))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391443414807562100))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936158313))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 450216608845032360))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1634548282))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28265))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7625038539457763240))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8750616547950229874))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28500))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3263322417170572888))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209862275330830932)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8029473307272374586))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28279))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 869996574353806472))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539427977844))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8458716092364507472))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_9 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5439762127536782825))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7665533747750466675))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1869898597))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 31090))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6600207486153950537))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310589493356687461))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028075772544512114))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075772645557358))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7234303152485651054))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4751010734429014569))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8303012927973114194)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8093924514662806629))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25957))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3047188689264002807))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7521967185221534580))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7950379882727960161))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8318277633272411241))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1217904066428370345))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1634875962))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 26992))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1136138063126952087))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103447127224837985))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111882673807716))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2299600615189065303))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8387229063776451188))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1818838629))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_10 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2865022738068391242))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996586821)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211551147186220912))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386113089492641082))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -999790244425899606))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835304261)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8388361637357843045))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 240925469272489354))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8238321139163817330))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8751179571608775265))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7533446312861340778))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7594879245759047027))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957695015158969703))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2152452934332818410))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7236837539015455854))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7956016061204297043))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8389754706581209959))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -696961463883458486))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5220909413601801326))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026942210011321428))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6476782828489301142))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598826449821525331))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26478))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_11 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 487812638024287371))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7306922648151082821)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8458723690664311410))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308613581492478316))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1734831948))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5925932726647792373))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835304261)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7233174017811313253))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9112667150063499755))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5581212773448577897))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634956133))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25959))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1076847809532117803))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809653405977833573))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310589356642951541))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8245937404518559858))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1715252237179828693))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8099005331234517093))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4931561856732328545))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1198421871))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 24943))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2635128508542137813))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1867345525))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25974))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 74))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7366306139636282453))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306028517985313126))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308332046386226540))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3443170281707405141))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5290996688058143604))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 26222))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7065533062484824277))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1885958727))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 30031))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5999992569031576501))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386109748141646147))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 284982830420299307))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7372165504069026420))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -521297155989011637))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3633689621396805236))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26191))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2943664827240589707))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8247328358899808626))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6085621372986685033))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8245937412990722418))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1768902777))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29806))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5465054340599610603))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7012232598688250484))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338241773823342))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022329469770427503))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7863291220028268075))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5076798547286440564))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8242558609730531951))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8522339294658195561))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28261))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_12 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5672385959896763988))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5721106897884887610))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970304117))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2433416417777413612))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309969167659262310))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4920552309365433715))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5795395439485219408))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1953393007))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29285))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6964380849798149844))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706744029079888214))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3489392896898880428))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7161068905197561697))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8382154881992386932))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7449356622836888673))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29285))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7134379037994626356))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575179140512314))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8247611994986671939))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1869182049))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29550))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4359171614500115124))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453286307829408087)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598807604041169466))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25974))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6672942383407353556))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539427977844))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8316867998732536144))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_13 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 792213962868089453))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247370831685)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741990951317315))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241996831311688293))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1735289204))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8727168772379793075))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247370831685)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741990951317315))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8101822292909781605))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1735289200))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 572507110822160941))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1885696570))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 31084))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2895456107472053683))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8022148395601587829))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109748141646147))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8388362702882238313))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 143112831546534381))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706462554103177558))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2791080083073393741))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7312272888608487794))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_14 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 6561718738441664334))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8382158176365996390))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7809645581238367329))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1286299227014471250))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8316242209551245645)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020671367831974995))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 31090))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6314647543783918738))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7521967185221534580))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7950379882727960161))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29801))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2580637708064945934))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6011871686049821285))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1769370213))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2543102888127570350))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386109748141646147))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5185839527094087694))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598826449821525319))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26478))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1949806323418654962))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702260557))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28500))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1497335296470882962))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8019913015312398964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386068044260398183))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8389754714483618661))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6714051574503807474))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539629304436))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026097853783099728))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952531564))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_15 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 3859480389082567503))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209851276657256515)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1769109306))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2391269266748628399))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387223380831323973)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4716516091754607939))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869182051))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3788349455949207313))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319678385385468528))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2980576022734388751))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5793164457327752506))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769366898))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 30063))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3206823820123030033))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8317429711517401972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2848272242904809841))
         (i64.eq (local.get $len) (i64.const 49))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8100131176265708883)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030873965246245236))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7005976437624894069))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5783828430492689508))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7953766455952241253))) (i64.eq (i64.load offset=40 align=1 (local.get $p)) (i64.const 7809911809332303476))) (i64.eq (i64.load8_u offset=48 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 356059145480640975))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022329478360807994))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1197697396))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 24943))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7654652913332869521))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311156824597611605)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7597090381456095858))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7234322969649047924))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2961064855479108977))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453286307829408087)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8392534271825492538))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022329443933647461))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7020662571186484596))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_16 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5170208059834682960))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7236844123200319589))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8387195017758340201))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9107099616439984048))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462954688905438010))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1699902563))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 27760))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2092347665747909616))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7953764123211613044))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695011165400435))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -428226978370756144))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597116722392681844))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5365028978705588579))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7454127348610132335))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 29797))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5846627607912611088))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8742406383326024308))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022344665482355309))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3158222185030826448))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7021782973953426292))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6081200018204378224))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5713225581168573044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852270931))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_17 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -8909369040175240271))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7598805623525107059))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1634682723))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5207645616764409711))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7956012581540742004))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8988589851107423471))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8020141593086481012))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7380917599278495076))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8727673145045965999))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706462554103177558))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1119959646960094543))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209862275330830932)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310305785202043194))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7985795365024213393))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8019913015312398964))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2019906663))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_18 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8470674516426757746))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5288760198977898309)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022329478360021562))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 30068))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1188128733178248658))
         (i64.eq (local.get $len) (i64.const 44))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8449990351378477173))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7009411294838415730))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1919906915))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1759345057670017298))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6008476415618085998))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957653233783759727))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952671086))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3877821090798340558))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026322983387881830))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022329478326348908))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1231251828))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 26222))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3073014034738956466))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391114553204892006))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4920552309365437025))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075858292209733))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1310612074263063378))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391114553204892006))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4991194896075485295))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695015493526904))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8706601867818998258))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1885958727))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28233))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4847196862224465618))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706462554103177558))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4047800176859086382))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7378672113368919106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2316735193147154290))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8017379740522003060))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109829712275054))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022364636493016937))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1936024430))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4023730466012067890))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7299618549909830260))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809632533311744099))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7956012582298021461))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1918981236))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25959))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5704270949500645134))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310312382972705396))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936942413))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 26465))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_19 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -8764403707322878829))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8453085395074300474))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953853556))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5004600322915199181))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103229620548695150))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25927))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3160223312097404019))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103229620548695150))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953722192))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_20 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5348333561980524684))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209851276657256515)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1634038330))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3891070298076333964))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996586821)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211551147186220912))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1685091642))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8198451381121191980))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835304261)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8388342945660170853))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022083122928971590))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25959))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7492970190377864876))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5797367890515884133))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7380917534854443617))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957695015158641263))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5886109718341074452))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8303012927973114194)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7959358541891790697))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462072678093701458))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701734772))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -473233862854942156))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026322983387881830))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7959358576284494956))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8027224647347825012))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2874102229997907220))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7012777956425618292))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 26996))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7076960748912459444))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7012232598688250484))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021786302067271022))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306086873857747316))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_21 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -543631179169253611))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026099885101433716))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -193311132433898347))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1885958727))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28233))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4185032259476958389))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7299618549909830260))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809632533311744099))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6080544846834658901))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1701278305))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_22 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -2785824385337109674))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5288760198977898309)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305790113158886510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957653233784273466))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7598805615504746854))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6540381419345046826))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8247338241771784005)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723911514516591))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953067639))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6842027444657318774))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8237195268985221237))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869182565))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29557))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3187441682704573238))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7306872943066833229)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389754698058777460))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1952543827))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3095707184629229258))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103229620548695150))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701602628))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -318905803107297258))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6008476415618085998))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8460103659398325103))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2003788916))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1743468742060025098))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5795698903936037477))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6014966773570300274))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769370213))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2498222633573886518))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7948627355884077684))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7751869047491563734))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3561632027358877300))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28239))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6720465517497394122))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209862275330830932)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1416849722))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 30066))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8021513192610220118))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7299618549909830260))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809632533311744099))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7020682204034985557))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1231251821))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 26222))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_23 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 9209642957562290327))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7451613752384636741)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8382128299969372526))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389759082549244513))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5173286323453261321))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7451613752384636741)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8382128299969372526))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28783))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8648482162659319895))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8247338241771784005)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723911514516591))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1684104562))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8652493658390804489))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247370831685)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741990951317315))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357179181789797))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3104767878547772439))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7017857768140468325))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451599682960319860))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8317708060514677365))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3731001516967592279))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307490906733760336)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6008476415618085998))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7599900737407771503))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5558232617874259703))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7596553777019711049))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25978))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5417764266643493737))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598826449821525319))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26478))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8035812135288611369))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539427977844))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026097853783099728))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8390880589325160556))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25961))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_24 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2518192864547913464))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8018224182535338554))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306916068917071218))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8041181256762569960))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1818838644))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6931315590016986760))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8392569318791924852))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8522345908840718668))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28261))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -186108490677704648))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741925550322277))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8094486329975661413))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8389772152587706724))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1147497833))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5132929402601518616))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706462554103177558))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4826901772513892584))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2003790914))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 20273))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1395389819970416008))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7372166603580654196))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2201669806379726952))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7523097641869789011)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3561632027358877300))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26191))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3729668939015392296))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1734687290))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7185480323878536888))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7294206801109937235)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1970037110))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8038329488945137256))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8101238311477473107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310575179140512314))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 85946602291703128))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872943133681505))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1635013492))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6885497858712820248))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8100131176265708883)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030873965246245236))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7005976437624894069))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25700))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_25 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -6778164585872330087))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7017857768140468325))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8102650230333859188))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952541807))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29295))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2478626725678881529))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597116722392681844))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6013547325046940003))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7380917530626646388))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2870282728521247207))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8103447127006601574))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308332046368206700))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5488200939285504473))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702260557))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28500))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6247079578184056249))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706744029079888214))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2647917460899495751))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7378672117663886402))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4552358843242438791))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311095067784341345))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111883008436594))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7855489757669879527))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5713225581168573044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852270931))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27745))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -126220955561450183))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876208521951860))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8100131176265708883))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_26 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2355618419441694266))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391425125))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7946993386948540986))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1937012080))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5283850157202843898))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7307760489032082529))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1919906915))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8348336048574711802))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308345369539997301))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1684107084))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5631329936325259066))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8027167408318013798))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310309130930316146))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8100131176265708883))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8453007534170104730))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7013305601392464500))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27507))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3896273753186251930))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020662571184114036))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8010056439569120070))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7378672117663886402))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7730327965074076326))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539427977844))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026097853783099728))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952531564))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2020488560292727846))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8093940934388628084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028075772107580773))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_27 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 1665798226507743451))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7812741990951317315)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7164208186046181989))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1952541813))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3050248997442518885))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7306922648151082821)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1631206002))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25700))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1264771131997491803))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1920103779))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28261))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4281128035484471579))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8315177976128226164))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075836482809445))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29550))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3669783334185456315))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597116722392681844))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 5941489731009012067))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8387223622004269679))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4891103876906731259))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598826449821525331))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 26478))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1572253381867718971))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081095765608528242))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937412990722418))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7008291987706040441))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 27491))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1956635071507414331))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453286307829408087)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809644619266996794))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462656579553948755))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29541))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6241204063944375291))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4706952539427977844))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7815263157571832144))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1850307429))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28518))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8550766920554953605))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316291872322108020))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809632558512235892))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1919251285))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2139345039465477531))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8020194490490436212))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936879476))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28239))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4659370403021865477))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020949574352779892))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1818838628))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_28 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -8671538026975814116))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310012280541966394))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886680399))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29813))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4143476423235455484))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872942915445094))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597116722392681844))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 4932683414478020963))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7946992321929768569))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 28518))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5179269437770660964))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7596553777019711049))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25978))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8937885625797741924))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017363286539137107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8317708060515198062))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957653233784273466))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769236836))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28271))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7092049557955671940))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306872943133681505))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111882623538036))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -9041192151995944260))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7953723515052586067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309969167877498721))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575247373395315))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634623821))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25959))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2281713197245596356))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308626908775856698))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8031153322736054868))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 31090))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6078718636875675964))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575179140512314))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695015158969668))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1952670022))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29295))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4096536340598758268))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5713225581369899636))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852270931))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3319325856840343324))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5940370454441769588))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7162263021296373825))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869182069))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_29 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -4029700392971653347))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387223380831323973)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8315736636167316819))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 59657453351671229))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8382164756256288589)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8099005331234517093))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598805623524127329))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634682723))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5252147671990496669))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8230955333935186258)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308345369539997301))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869377109))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25697))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1366298337493825021))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309969167659262310))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8019910816510994791))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1433166179))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25971))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5463666891599512253))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7883925326677690484))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953853285))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4187217132125881629))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310250642635972966))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5725045374338420084))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1526974684041685827))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622835701586)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7812741925550322277))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7012215044523189093))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7310595060056552306))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1952531565))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3400317879821247005))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809652302171227987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5706744029079888214))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6559513295294164195))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2003790914))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 20274))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7456206114985091357))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8017379740522003060))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6012979968843150446))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769370213))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_30 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -6717288166187698978))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7306922648151082821)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7526488510698240626))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 346962213244802494))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7307760489030567749)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389723941797590115))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4195777480359309925))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7594879245759047015))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957695015158969703))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4078968886553063166))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8030558487097532784))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1920090477))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 31073))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -465855612094021570))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7957653234052525641)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4195791782818701684))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7732525964799865971))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 619469944382141630))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462098182081507386))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5874804542789832382))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8303012927973114194)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956018264454362213))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1835093605))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -817581095315843170))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309969167659262310))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7301023725991979367))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8243121503583104877))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6263561581680804770))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387502871531898707)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1885958727))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 30031))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3399280335733526082))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8101238311477473107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022638359808129594))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2469821709227132866))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4209862275330830932)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956016060668277818))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6031208004639961314))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7585878601224567412))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25964))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_31 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8204605825905663967))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8017379809396290895)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4211540126433637486))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109761109976890))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391700820670104677))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1937012080))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2728891611859888575))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316242209399857510))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7959358369688469842))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1735289198))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -805830662950710689))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122709996984146)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391114553204892006))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7166179688127427169))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953524082))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3338636023362014239))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1735604794))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5603806169325766209))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315161591619413331)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8388354981135465018))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 204440625090833215))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021022461236375635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639147579013484))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575179140512314))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6391351288941439295))
         (i64.eq (local.get $len) (i64.const 43))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031153322736054868)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957695015391426930))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7307497714629098042))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391722768135447926))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8243680179691351913))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 29541))) (i64.eq (i64.load8_u offset=42 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1761729556735124255))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453286307829408087)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245421311015482))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310600334612523371))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386111882790006386))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29557))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4018401950694349921))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7954880230526768978)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8020194490490436212))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936879476))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 26191))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $has_native_method (export "has_native_method") (param $p i64) (param $len i64) (result i32)
    (local $h i64)
    (if (i64.gt_u (local.get $len) (i64.const 49)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (local.set $h (call $wros_fnv1a64 (local.get $p) (local.get $len)))
    (block $b31
    (block $b30
    (block $b29
    (block $b28
    (block $b27
    (block $b26
    (block $b25
    (block $b24
    (block $b23
    (block $b22
    (block $b21
    (block $b20
    (block $b19
    (block $b18
    (block $b17
    (block $b16
    (block $b15
    (block $b14
    (block $b13
    (block $b12
    (block $b11
    (block $b10
    (block $b9
    (block $b8
    (block $b7
    (block $b6
    (block $b5
    (block $b4
    (block $b3
    (block $b2
    (block $b1
    (block $b0
    (br_table $b0 $b1 $b2 $b3 $b4 $b5 $b6 $b7 $b8 $b9 $b10 $b11 $b12 $b13 $b14 $b15 $b16 $b17 $b18 $b19 $b20 $b21 $b22 $b23 $b24 $b25 $b26 $b27 $b28 $b29 $b30 $b31 (i32.and (i32.wrap_i64 (local.get $h)) (i32.const 31)))
    ) (return (call $lookup_method_0 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_1 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_2 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_3 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_4 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_5 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_6 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_7 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_8 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_9 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_10 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_11 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_12 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_13 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_14 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_15 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_16 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_17 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_18 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_19 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_20 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_21 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_22 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_23 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_24 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_25 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_26 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_27 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_28 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_29 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_30 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_31 (local.get $p) (local.get $len) (local.get $h)))
  )
  (func $lookup_group_0 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -4627513809817697655))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315742150551958643)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9209842956554669475))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876265891154256481)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1936159597))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2906883984363523764))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7597679715228476001)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1936547684))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29543))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3642921735494767240))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7597679715228476001)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234013963949924196))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1834970729))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 26483))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2562821080453713338))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8026100022944883297)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1936547700))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29543))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1488543432267941845))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7305517459726033505)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28007))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6902315484862671252))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8242266182219096673)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 29559))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6111149507016680884))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876265891154256481)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020655991497914226))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936876903))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2308476270536714942))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8026100022944883297)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243124888234385268))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $has_native_group (export "has_native_group") (param $p i64) (param $len i64) (result i32)
    (local $h i64)
    (if (i64.gt_u (local.get $len) (i64.const 23)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (local.set $h (call $wros_fnv1a64 (local.get $p) (local.get $len)))
    (block $b0
    (br_table $b0 (i32.and (i32.wrap_i64 (local.get $h)) (i32.const 0)))
    ) (return (call $lookup_group_0 (local.get $p) (local.get $len) (local.get $h)))
  )
  (func $mujoco_admit_target_mrad (export "mujoco_admit_target_mrad") (param $angle_mrad i32) (result i32)
    (if (i32.lt_s (local.get $angle_mrad) (i32.const -1000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $angle_mrad) (i32.const 1000)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $mujoco_compute_pd_milli (export "mujoco_compute_pd_milli") (param $target_mrad i32) (param $qpos_mrad i32) (param $qvel_mrad_s i32) (result i32)
    (local $diff i64) (local $num i64) (local $q i64)
    (local.set $diff (i64.sub (i64.extend_i32_s (local.get $target_mrad)) (i64.extend_i32_s (local.get $qpos_mrad))))
    (local.set $num (i64.sub (i64.mul (i64.const 2000) (local.get $diff)) (i64.mul (i64.const 100) (i64.extend_i32_s (local.get $qvel_mrad_s)))))
    (local.set $q (i64.div_s (local.get $num) (i64.const 1000)))
    (if (i64.gt_s (local.get $q) (i64.const 1000)) (then (return (i32.const 1000))))
    (if (i64.lt_s (local.get $q) (i64.const -1000)) (then (return (i32.const -1000))))
    (i32.wrap_i64 (local.get $q)))
  (func $mujoco_encode_driver_submit (export "mujoco_encode_driver_submit") (param $seq i64) (param $deadline_ns i64) (param $angle_mrad i32) (param $out i64) (param $cap i64) (result i64)
    (if (i64.lt_u (local.get $cap) (i64.const 288)) (then (return (i64.const 0))))
    (if (i32.eqz (call $mujoco_admit_target_mrad (local.get $angle_mrad))) (then (return (i64.const 0))))
    (i64.store offset=0 (local.get $out) (i64.const 0))
    (i64.store offset=8 (local.get $out) (i64.const 0))
    (i64.store offset=16 (local.get $out) (i64.const 264))
    (i64.store offset=24 (local.get $out) (i64.const 1))
    (i64.store offset=32 (local.get $out) (i64.const 1))
    (i64.store offset=40 (local.get $out) (i64.const 1))
    (i64.store offset=48 (local.get $out) (i64.const 1))
    (i64.store offset=56 (local.get $out) (i64.const 1))
    (i64.store offset=64 (local.get $out) (i64.const 1))
    (i64.store offset=72 (local.get $out) (i64.const 19))
    (i64.store offset=80 (local.get $out) (i64.const 7598805589735336307))
    (i64.store offset=88 (local.get $out) (i64.const 8388362703414914671))
    (i64.store offset=96 (local.get $out) (i64.const 544108393))
    (i64.store offset=104 (local.get $out) (i64.const 4794246378496720896))
    (i64.store offset=112 (local.get $out) (i64.const -5657529929703088047))
    (i64.store offset=120 (local.get $out) (i64.const 1574543861325854567))
    (i64.store offset=128 (local.get $out) (i64.const 7616139466889179112))
    (i64.store offset=136 (local.get $out) (i64.const 432323710))
    (i64.store offset=144 (local.get $out) (i64.const 7815273028039737344))
    (i64.store offset=152 (local.get $out) (i64.const 7021725820874486881))
    (i64.store offset=160 (local.get $out) (i64.const 7453294854997633380))
    (i64.store offset=168 (local.get $out) (i64.const 139257275241))
    (i64.store offset=176 (local.get $out) (i64.const -4499548077345996800))
    (i64.store offset=184 (local.get $out) (i64.const 2381916447815240672))
    (i64.store offset=192 (local.get $out) (i64.const 3884048584288749858))
    (i64.store offset=200 (local.get $out) (i64.const 4198914496929086463))
    (i64.store offset=208 (local.get $out) (i64.const 69334598688))
    (i64.store offset=216 (local.get $out) (i64.const 8461535217541185536))
    (i64.store offset=224 (local.get $out) (i64.const 7651174241738711404))
    (i64.store offset=232 (local.get $out) (i64.const 19133262191))
    (i64.store offset=240 (local.get $out) (i64.const 3762306053245501440))
    (i64.store offset=248 (local.get $out) (i64.const 8))
    (i64.store offset=256 (local.get $out) (i64.const 0))
    (i64.store offset=264 (local.get $out) (i64.const 0))
    (i64.store offset=272 (local.get $out) (i64.const 0))
    (i64.store offset=280 (local.get $out) (i64.const 0))
    (i64.store offset=0 (local.get $out) (local.get $seq))
    (i64.store offset=8 (local.get $out) (local.get $deadline_ns))
    (i64.store offset=32 (local.get $out) (local.get $seq))
    (f64.store offset=256 (local.get $out) (f64.div (f64.convert_i32_s (local.get $angle_mrad)) (f64.const 1000.0)))
    (i64.store offset=280 (local.get $out) (local.get $deadline_ns))
    (i64.const 288))
  (func $mujoco_decode_driver_result (export "mujoco_decode_driver_result") (param $frame i64) (param $len i64) (param $status_out i64) (param $body_len_out i64) (param $seq_out i64) (result i32)
    (if (i64.lt_u (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (i64.store (local.get $status_out) (i64.load offset=0 (local.get $frame)))
    (i64.store (local.get $body_len_out) (i64.load offset=8 (local.get $frame)))
    (i64.store (local.get $seq_out) (i64.load offset=16 (local.get $frame)))
    (i32.const 1))
)
