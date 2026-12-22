;; Complete Wasm64 / Memory64 platform extension bindings and envelope module for doosan (uwvm_ros_v2.platform_extension.doosan.v1).
(module
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "version" (func $ext_version (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "profile" (func $ext_profile (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "wire.decode" (func $ext_decode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "wire.encode" (func $ext_encode (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "feedback.submit" (func $ext_feedback_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "feedback.take" (func $ext_feedback_take (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "command.submit" (func $ext_command_submit (param i64 i32 i64 i64 i64 i64 i64) (result i32)))
  (import "uwvm_ros_v2.platform_extension.doosan.v1" "command.result" (func $ext_command_result (param i64 i32 i64 i64 i64 i64 i64) (result i32)))

  (memory (export "memory") i64 1)
  (data (i64.const 0) "\02\00\00\00\03\00\00\00\f9\ff\ff\ff\06\00\00\00\6a\6f\69\6e\74\30\06\00\00\00\6a\6f\69\6e\74\31\06\00\00\00\6a\6f\69\6e\74\32")

  (func (export "robot_version") (result i32) (call $ext_version))
  (func (export "robot_profile") (result i32) (call $ext_profile))
  (func (export "robot_profile_count") (result i32) (i32.const 15))
  (func (export "robot_wire_type_count") (result i32) (i32.const 356))
  (func (export "robot_official_record_count") (result i32) (i32.const 356))
  (func (export "robot_official_constant_count") (result i32) (i32.const 27))
  (func (export "robot_route_count") (result i32) (i32.const 3854))
  (func (export "robot_route_sample_count") (result i32) (i32.const 16))
  (func (export "robot_feedback_route_count") (result i32) (i32.const 302))
  (func (export "robot_command_route_count") (result i32) (i32.const 3552))
  (func (export "robot_rt_op_count") (result i32) (i32.const 0))
  (func (export "robot_native_method_count") (result i32) (i32.const 688))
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

  (func (export "observation_sample_len") (result i64) (i64.const 42))
  (func (export "observation_write_sample") (param $dst i64) (param $cap i64) (result i64)
    (if (i64.lt_u (local.get $cap) (i64.const 42)) (then (return (i64.const 0))))
    (memory.copy (local.get $dst) (i64.const 0) (i64.const 42))
    (i64.const 42))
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
  ;; Vendor Domain SDK: Doosan Robotics DRFL C++ / dsr_msgs ROS SDK (6 DOF @ 1000 Hz)
  ;; Domain Records: DoosanAccessModeCmd, DoosanMoveJRtCmd, DoosanForceControlCmd, DoosanMonitoringTelemetry
  ;; Domain Subsystems: DoosanAccessControlClient, DoosanRtMotionClient, DoosanForceComplianceClient, DoosanMonitoringTelemetryClient
  (func (export "robot_domain_dof") (result i32) (i32.const 6))
  (func (export "robot_domain_control_hz") (result i32) (i32.const 1000))
  (func (export "domain_primary_magic") (result i32) (i32.const 1464994049))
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
  (func $domain_doosan_access_mode_cmd_validate (export "domain_doosan_access_mode_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464994049)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 3)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 2)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 4)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 100)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_doosan_move_j_rt_cmd_validate (export "domain_doosan_move_j_rt_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464994050)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 3)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 5)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -360000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 360000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 100)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 180000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 100)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 360000)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_doosan_force_control_cmd_validate (export "domain_doosan_force_control_cmd_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464994051)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 63)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -80000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 80000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 100)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 20000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 6)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_doosan_monitoring_telemetry_validate (export "domain_doosan_monitoring_telemetry_validate") (param $p i64) (param $len i64) (result i32)
    (local $v i32)
    (if (i64.ne (local.get $len) (i64.const 24)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (if (i32.ne (i32.load (local.get $p)) (i32.const 1464994052)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=4 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 10)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=8 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 3)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=12 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -360000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 360000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=16 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const -250000)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 250000)) (then (return (i32.const 0))))
    (local.set $v (i32.load offset=20 (local.get $p)))
    (if (i32.lt_s (local.get $v) (i32.const 0)) (then (return (i32.const 0))))
    (if (i32.gt_s (local.get $v) (i32.const 1)) (then (return (i32.const 0))))
    (i32.const 1))
  (func $domain_doosan_access_control_client_request_access_and_mode (export "domain_doosan_access_control_client_request_access_and_mode") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_doosan_access_mode_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_doosan_rt_motion_client_send_rt_servo_joint (export "domain_doosan_rt_motion_client_send_rt_servo_joint") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_doosan_move_j_rt_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_doosan_force_compliance_client_configure_task_compliance (export "domain_doosan_force_compliance_client_configure_task_compliance") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_doosan_force_control_cmd_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $req) (i64.const 32))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $dst) (local.get $cap))) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_span (local.get $wr) (i64.const 8))) (then (return (i32.const 22))))
    (memory.copy (i64.add (local.get $req) (i64.const 8)) (local.get $p) (i64.const 24))
    (i64.store (local.get $req) (local.get $seq))
    (call $ext_command_submit (local.get $c) (local.get $mem) (local.get $req) (i64.const 32)
      (local.get $dst) (local.get $cap) (local.get $wr)))
  (func $domain_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm (export "domain_doosan_monitoring_telemetry_client_poll_monitoring_and_alarm") (param $c i64) (param $mem i32) (param $seq i64)
    (param $p i64) (param $len i64) (param $req i64) (param $dst i64) (param $cap i64) (param $wr i64) (result i32)
    (if (local.get $mem) (then (return (i32.const 22))))
    (if (i32.eqz (call $domain_doosan_monitoring_telemetry_validate (local.get $p) (local.get $len))) (then (return (i32.const 22))))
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
  (func $mujoco_nu (export "mujoco_nu") (result i32) (i32.const 6))
  (func $mujoco_direct_steps (export "mujoco_direct_steps") (result i32) (i32.const 128))
  (func $mujoco_native_method_count (export "mujoco_native_method_count") (result i32) (i32.const 688))
  (func $mujoco_native_group_count (export "mujoco_native_group_count") (result i32) (i32.const 1))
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
    (if (i32.and (i64.eq (local.get $h) (i64.const -670853039851913792))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304215121763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8317955497775166066))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5658885448756873792))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864638213987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234299909551452002))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701080909))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 549579055383115904))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4934081984593866595)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1951624306))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29281))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 220082085955800448))
         (i64.eq (local.get $len) (i64.const 7))) (then
      (if (i32.and (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1717514083)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 26987))) (i64.eq (i64.load8_u offset=6 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6272604773236252352))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878251656650776428))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8316297343829041508))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5070185289722763840))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604099891043)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308620264360797555))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5434481881184336128))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7453295065485827950))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6794208405744001536))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8319104461522233716))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 863395704))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3432596601687753920))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3474590022502410853))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 959538278))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1258970896004521344))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3558234450462468723))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 912351590))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6818531191641691712))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241978054657012597))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6873744754209939316))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 3919648332669597279))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 55))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_1 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -3144473682667701887))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909475))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -817899980827369279))
         (i64.eq (local.get $len) (i64.const 44))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3633665410767085413))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8031159958545194866))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1735289202))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1161175771624573185))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001551546625891)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639168886398821))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869374303))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25971))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8089320006406936959))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022364572789989999))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2339064996381356159))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7376740494727145831))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952542572))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8394503027870901183))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6877119176937254755)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7723706106223395713))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3978706186758215754))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 845230177))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6736586317001429313))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8746391042979808588))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7887337201421021764))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1853026127049201345))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25445))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6475758805821317503))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419465109364))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8101528638247236713))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8940570565773280257))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7594317370334998623))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_2 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5077144468069730558))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7664973069682683747)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8245937396062775663))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30065))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1332730926041051970))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7598817722882797411)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1735354975))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5296634571005082686))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247326079030552946))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869176684))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25951))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 753220398352164034))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8317692706006445923)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5264833076406080002))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575183465768809))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1819242324))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8961238789705139582))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485164822021452))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306369474216551023))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1685015908))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2422717692365517310))
         (i64.eq (local.get $len) (i64.const 49))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389754659403685739))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8026363888824579169))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 6876556179756639342))) (i64.eq (i64.load offset=40 align=1 (local.get $p)) (i64.const 7076392194531276127))) (i64.eq (i64.load8_u offset=48 align=1 (local.get $p)) (i64.const 56))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4866044806976031490))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1785488758))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1991182767252068990))
         (i64.eq (local.get $len) (i64.const 44))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7161109780334473839))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957688328196941155))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1819243124))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2353162523161106818))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241988044566980979))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7956009395331098719))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1868980071))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25458))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2749000634759280130))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7885636231699460981))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_3 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4752009876962204931))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 25951))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9176861734180142659))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864839540579)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1299476322))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7407105187749795325))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8022164814792961891)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022353611846085743))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953845100))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3038590261867747517))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -365287412162595069))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875418150509505637))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874584755139798391))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7020655931451928419))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28524))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1928585232935954557))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7592915475644755811)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7450486912855666798))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7955995161659732841))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7983657269673456067))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7666664161616539491)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 25951))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1366390131608048323))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695015494119283))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1634759519))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1835938838207122493))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3690473834921552499))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1714763826))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -867897601894406397))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8025260008996630381))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970304117))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_4 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -3306516569177566076))
         (i64.eq (local.get $len) (i64.const 6))) (then
      (if (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1247752035)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 26479))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 720887149766194628))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7304666446753382730))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1344125451286136444))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4934081984593866595)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1951624306))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28783))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5165986883911435204))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7592906662590637929))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953853550))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8399504026071325508))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881145851796467555)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7955995166221952111))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8712662267109425732))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7088510118575434087))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29801))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8831393107299409092))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1970496850))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25965))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3748085825917223300))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243124912881419596))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319660775986262647))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6878248293506183781))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1919905635))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1614054256258109884))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310298161249535308))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597690710614564724))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7451598621837189989))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29800))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_5 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -8160742261210126779))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313482675715256163)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953653108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1187291082615054021))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7592915475644755811)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7450486912855666798))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7593736866633118569))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 347936993875292997))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7810780380384881010))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386094342060534116))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5895112741511854213))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310595060593012579)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7232627574192693101))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30575))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3302907291716606843))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872320882525815114))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7220175518218466406))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 696390515412234629))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310587259793196364))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957695015393517426))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5161795075656582021))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308321184664351859))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970429796))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25964))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1963810127781767163))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020655931586211700))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462385098680397676))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9161876487197440773))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7016440472723746415))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1836212588))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1648855412845553029))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306913857025306223))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7592913276824280948))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1953853550))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_6 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4794825212241319622))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4934081984593866595)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1632660594))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29557))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4685903792930581190))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7955443180984282979)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1769496927))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 12659))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1873956868269627450))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097301041909429093))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1327626370040909766))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026363936152839777))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109829712275054))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7271176008241740858))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8388342946518216547)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2819943968607851578))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621254253102412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8021038953844077173))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25971))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5574803835680578490))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621305792709964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4851630716082090613))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 80))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 882773908674970950))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7220452587298384485))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 878786101))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5699994309699323962))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310010098966883945))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7376740494727145831))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1952542572))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4698896979399694534))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7021781903484667212))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7599931433656085612))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7234296563233677171))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 12899))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_7 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 6530776955476270151))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8020194489754660707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8461244823854473828))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1299768426941365881))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1853453121))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1941337516811063367))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3635072785650638693))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1702125421))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1134253829578434247))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001551546625891)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639168886398821))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701867359))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8734972189387829561))
         (i64.eq (local.get $len) (i64.const 7))) (then
      (if (i32.and (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1767845731)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 26987))) (i64.eq (i64.load8_u offset=6 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7555551281487015239))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8026645385174789987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878241756549178734))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7597121172062824820))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 26478))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6114247816157413959))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1717989215))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5913107646213334151))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5881065558630202233))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8601712979121629033))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7881131596833909861))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7956016039746694767))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1869438823))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25956))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6674164930293687111))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8601712979121629033))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313477161061477477))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462087143948183401))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1953853556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9041509338690424007))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604301217635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876135175644531))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869570911))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25714))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 50))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2402280502486265479))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 66))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1347754634029157511))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873458924201269322))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3774357565655495519))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1869034382660142329))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3760613669505818442))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 13369))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6274472965783910279))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1886352467))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1057667725795096199))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391155484410933106))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 797653913493044615))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 98))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2738445704524152313))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3760613669505818474))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 13369))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1880437066807111751))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308327836412560716))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7165912442577711969))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7530636152650375993))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27247))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6472816690030553991))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8241996831131190604))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957688328213651316))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1819243124))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_8 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2040936560308704904))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5576991675230864231))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1969382511))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8038961547095059848))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3635072785650638693))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8315161617321975661))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2102977505413248840))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315182507957890915)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9088762193163515848))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2037596483))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6438136628311685816))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306634455361799500))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872293356029824351))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3979269149644044081))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7625743778288325880))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957420064538969198))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702126437))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1441594165350163576))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386938774641722700))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4172067421658905080))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702063984))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8914729627362077432))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875977875111048031))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7378411738458502751))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 55))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4181833373068003384))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308327836412560716))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8390050457776911201))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8313474996399006565))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28532))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_9 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8045003251727066697))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1700751987))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8228913175874125705))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7595155176402218863))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8103230750749122932))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7810779306725962869))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8032799609064506121))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7595155176402218863))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8103230750749122932))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952412789))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28793))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -676037988331564343))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2037596482))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2402269507369983369))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 76))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6882437206015084297))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5581197246171989324))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809618282727761007))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25973))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5805033700332260023))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6085600404437484876))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388349482771443567))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391737126161443937))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5043339006427780617))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6873729299845236044))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25460))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2473223528092841975))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7164208185865684300))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869570911))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25714))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -947994692093068151))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8029178664361029490))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25956))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8260173794732647945))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241978054657012597))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1868783476))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29295))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 797642918376762505))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5681584265291940919))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386112019207046476))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310010029978705765))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25971))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_10 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -6904703514632903798))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710177193827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020620854635687026))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737099655016300))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6533742500299408630))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875977875111048031))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30821))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3357705770416871690))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7089074184950591331)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243122701810492780))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953459551))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1196888904616121034))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8529664236760232565))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27749))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7985935525658456694))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876549591091588963)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243122688892363873))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8027793215336248415))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25708))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1731028412105754058))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7592913276840929639))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29806))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4123733250739465910))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621254253102412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 4851630716082090613))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 80))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3505636351156855862))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306369610498458956))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918856292))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_11 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 1545343995795608459))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001534316425059)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316297399897382757))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8317697107996602217))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1986622569))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29801))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1154752792934458869))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309469049034859119))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1834968165))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3046842758867509173))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7520843630955671395)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 29234))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6973345691476399499))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723542658915)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8462087122708095342))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953853556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7065875139991688907))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7234299910086930275)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1300802780562340491))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937438911843694))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7234299909550599785))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1701080909))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2863248801555524107))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7596551625156751218))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1767861102))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 26222))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7714647661808768181))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8751443454600572786))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1835365491))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5888821877989122123))
         (i64.eq (local.get $len) (i64.const 46))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462391747557682287))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8028074745930342260))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1768709998))) (i64.eq (i64.load16_u offset=44 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3188837021051832523))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8029764613696679789))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7453295074040962924))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1886284127))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6514303419395084107))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026363914593922930))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869771886))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_12 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 7694358430296762316))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5650719444658499427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306930285139359589))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8637029506368833652))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304215121763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5783559205518930546))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2042420936601658828))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8028075807021690975))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388346206432223086))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1601073001))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25970))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -247754857457739508))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026363936152839777))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109829712275054))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8529668596051111785))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 51))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3278680703448824844))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6873726019612651363)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1635017060))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29279))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2200358884664274316))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723542658915)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306634593605481589))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874030627199351156))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886352499))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7037535296553085132))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7377304518203959666))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8101822293534667877))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1887007839))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8112836074465551092))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7237970075337057893))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8706699778060722956))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604301217635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308620264360797555))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4701800082828654796))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391162011688912204))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 259800699962179084))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022072123014792524))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310587260597267554))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695015393517426))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3752163986320025036))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7236281194541237580))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1853190706))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6221357085760373492))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8315173673093395571))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 30835))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_13 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -4437145174481327091))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319664070140454766))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6877013879240131853))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8025252226818205545))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1970304117))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -440988561133610483))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097868449720332143))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1519159485246972429))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8462670997825204067)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953652581))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2595476476549185677))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310010098966883945))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7592913276840929639))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29806))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_14 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 1581379382121678222))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957688327944824183))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022353611848179556))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2265157281084411250))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953652588))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1853025027537573134))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25189))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3942317487170909390))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918855791))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_15 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 9129067322614593359))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864638213987)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1299476322))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4406944858371593039))
         (i64.eq (local.get $len) (i64.const 7))) (then
      (if (i32.and (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1214197603)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 28015))) (i64.eq (i64.load8_u offset=6 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3796406746339941199))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 88))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9055824900983707471))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7304666446753382744))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4779807928659902735))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4934081984593866595)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308626908773772402))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8325352451227200655))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953459551))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -259991416425262129))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8097309893601472355)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702065505))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 249181338798572431))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7595155176402218863))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462385098680721780))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2710985469521503217))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1919512691))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6174850526691919473))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7309469049034859119))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1834968165))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4252794956817066993))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575183465768809))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 17236))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 80))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6950156567876842929))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7017559706623964005))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1633773105))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 54))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 459819671631774927))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875977883700390244))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886680431))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_16 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -1770694549507204528))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5793166716093542243)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4711725515246498405))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1668184435))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3038591361379375728))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 98))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1873941475106832496))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097301041909429093))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5284858046533824720))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247326079030552946))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3636768159667150700))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2780509685533850224))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598242639781523049))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7810489018409253236))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28265))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8399578204608755312))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621305792709964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7944763636909372020))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462384961376185441))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1886999668))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1467338807295061296))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874009749397331819))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8028075806769966947))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5746306013502853360))
         (i64.eq (local.get $len) (i64.const 45))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391737100191362159))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957695011148363359))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1936288863))) (i64.eq (i64.load8_u offset=44 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5935737024280752240))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8243121546700551521))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1868525430))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 26214))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5599577997855880560))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7448795953009018188))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6877671127513003109))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7310010098966883945))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1852797043))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25971))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_17 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -1224733482182198895))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974447538019)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702260557))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 22602))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5392026723846901969))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974447538019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8675445030333607757))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4488030160067700271))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 30835))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9163597315534394833))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956009373957841519))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852399467))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28518))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5938506011345573969))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737126163537772))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7596551543636190303))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7289236873203382737))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8025252226818205545))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1970304117))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7209197273908645935))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8320808640356246127))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4571306716864422063))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621254253102412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8022164853750919797))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4605575774058929839))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809649026020892517))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7305509527002439519))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 14182))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4489506679426849711))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957420063399101772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7160569967118934885))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1920233071))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7262362333696746065))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875996505706612044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1937072496))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6247601144923677201))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953757603051881804))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019267274286523751))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701994348))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25697))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_18 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -8334478923766195566))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7886473015060819788))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2685643752171558830))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5713216841128830830))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2033943418977424302))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1768977247))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 24946))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2047753250009105042))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3633665410767085413))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8315161617321975666))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 12915))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6638459516305706130))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957688413927530350))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1952671086))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 549809697203779026))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7163367111982736720))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_19 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5995047384944714899))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304215121763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8029729519669965426))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2985945474891506797))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8020194489955987299)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8461244823854473828))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -657171376496447213))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385531413480288099)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28771))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4685902693418952979))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7955443180984282979)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1769496927))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 12915))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6087311985432724397))
         (i64.eq (local.get $len) (i64.const 39))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3633665410767085413))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1953455986))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25960))) (i64.eq (i64.load8_u offset=38 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5460163999600223213))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8530210732592360549))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8817877020892684133))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1635411817))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3081660912494943789))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6873456621832318819)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1919905635))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -237651837891017517))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7018134777293123427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7813865678663804275))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386651820158509417))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27762))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5269404814788848429))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5797369976746165580))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8382163596765261682))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4015790687502315091))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875982212055450956))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313490385148342125))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634625385))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8372769512382383981))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7018986872935247732))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25968))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9081233811380054675))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2019779425))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29279))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4584632515169607917))
         (i64.eq (local.get $len) (i64.const 44))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7955995153320078959))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7600503235352818793))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7813865678663804782))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 1684370533))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6762233025065098963))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8174718818434172236))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918854517))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_20 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5558045847373785940))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6011568221599003216))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1886416756))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7070365725796892052))
         (i64.eq (local.get $len) (i64.const 43))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3635072785650638693))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8388346206432223085))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=42 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1196904297778915988))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8529664236760232565))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27749))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9041508239178795796))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604301217635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876135175644531))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869570911))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25714))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 51))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2402279402974637268))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 67))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6750080463696045740))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809649026020892517))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3702577245243727711))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 26212))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1020280583380426836))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959311095678284))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8243680180227237737))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7521983764602252641))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7809911809332311647))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2085418689199779796))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7020098479190929268))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8679403435300579182))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7285247428539945580))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7160575473366753651))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7021803856034426479))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7007203552235273004))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956008316238841164))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1919905375))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 797652813981416404))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4171130882619768980))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 845700970))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4833099682205341140))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30835))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_21 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5949063572379864085))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4784360399562551139)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5484694561072952085))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909464))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8026758286946788011))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864839540579)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8247338241774350178))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2307213739618198251))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7089068670129040485))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388349483307459948))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4193304035396678187))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7304676286405374067))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1319371292025066709))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7090203409313116003)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1810661826378409323))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7022364572571822450))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5498591081148746069))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7021788497383022446))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7309465819219713901))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1310879971714504363))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7597125480050089838))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7956024809935169908))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7308339910638002023))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4172068521170533291))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1785950064))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 33667059705015125))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875977875111048031))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7220222596157026911))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_22 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -2046921843457351466))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4856417993600479075)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1853453121))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3420469871236987286))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031154417801572195)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1568278285299252650))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243122731876179822))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7234299901161991785))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2267552126217660330))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3846694443384004426))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 14644))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 55))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8203335873346558250))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598814415792660331))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7594316296341122671))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7810774882944248180))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6812268825146754006))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7018141364650526028))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4138953500292530646))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875982212055450956))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819242356))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3426720163398035882))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875996505706612044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1970496882))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25965))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4538557880289102570))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25460))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4936756191145650218))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 796411212))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28522))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3136963448081670314))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3846694443384004458))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 14644))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 55))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7714432935583758294))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020655931468050285))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462385098680397676))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_23 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8815290087133969687))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7089068670129040485))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028899362402690412))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5053164174426949161))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8247343696935071587)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390032861614274927))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7813589722905666399))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1885631839))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3440246155953594985))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4505048825380464553))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873458924201265747))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3834870278256748127))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5308871471255821591))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485216361629004))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391183930064069231))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28005))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5472328424691180265))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8246195854308765295))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701996399))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29555))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 309989632306616471))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419465109364))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391735936305689705))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7311142561214920048))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_24 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5081242828197760472))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909450))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3563701994318100248))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909482))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7239403289895039656))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7881137098839060079))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1086191979718238808))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261039872323427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7088510118575434087))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29801))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5100779849558336216))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356623373348707)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8319104414226931557))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7813589722905666399))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 836036783415986200))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809648991659831139)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316310546524431724))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 49))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4768725403470312472))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386094342060534130))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2019909473))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4289619330598823016))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6877666699402243689))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7453010347607089512))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1919903327))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9141272371079399960))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956008316238841164))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3919039211803729759))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 12898))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6455656893454838680))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1734306419))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8561545187984906472))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389209317692687692))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869242217))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2360998825274717592))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386651828932670063))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8675445189312998514))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4085353124474425128))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28265))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 922431684928073688))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8031170889068732787))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6878234077199228784))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1701869940))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_25 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -7608773196694431335))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5076804079121870691)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1634885968))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7231979867516719897))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7011106698246958947)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1816228979))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29281))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6148459918275539801))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1970496882))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25965))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6981134021158044071))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881145851997794147)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7813586424118469743))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874585867486126431))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970302569))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5259462331205567335))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310579611359012713))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1650749261))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29557))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4299420818593469799))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621305792709964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7944763636909372020))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8103230613444586593))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 883657138011212057))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598814415792660331))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7594316296341122671))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8314314924581939572))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5898889573348144999))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020092981767266668))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28018))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4923238416357988761))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6874585858057979212))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 12904))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6368520913269872665))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311138192428123468))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8030604640531084127))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1835102823))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4754521852893742887))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8102925108259221362))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306087011044320613))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_26 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 235098484472196762))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8022164814591635299)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022353611846085743))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1886275948))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4722673470671919974))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5937281904169398115)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1836413797))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4320327973401942054))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319104414224836462))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953394499))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6601984449804350566))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7594317370334998623))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3038575968216580774))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2398145998656955034))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7160553410338448991))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957695015292268143))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7382505094862021158))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723341332323)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7955995114582335854))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7190797058900994470))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 3631146425315700579)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 30066))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8912763044321317978))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7018134777293123427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310590632431412595))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391155420104324195))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28783))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6482781663157000090))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601721792377073507)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7160555656454630501))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313491433355699055))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769239653))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 26478))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -9197987764723680038))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7234299910086930275)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953652586))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -568064345388255526))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8317986072591615308))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386658456067588965))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4707111143781217178))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1919512659))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1608480068324087066))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7089853708546046058))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 859059001))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7884010986510301222))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7021781903484667212))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7599931433656085612))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3546638819658784627))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 13619))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2045366904671122790))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7017839017188749935))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 24948))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3678549716978172250))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25460))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8845634125455248858))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8101822292729283916))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_27 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8676493135291848411))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710378520419)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020620854635687026))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462391747021336428))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4488014766904905317))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 27251))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8485894960475247579))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957699323329929070))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874584755374879849))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1635017060))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3655781996901382747))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310584035479072611)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390873927913661535))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7958623424286079963))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872320882525815114))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 4121185524079147319))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6319439541553786203))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598247072153816430))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1699637102))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6830071732515369691))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937438911843694))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8458433479357984361))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1686670280613591515))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485216361629004))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389765491344761455))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1238491151185773413))
         (i64.eq (local.get $len) (i64.const 49))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389754659403685739))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8026363888824579169))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 6876556179756639342))) (i64.eq (i64.load offset=40 align=1 (local.get $p)) (i64.const 4048845158806335583))) (i64.eq (i64.load8_u offset=48 align=1 (local.get $p)) (i64.const 48))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2668307607393814811))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1785488758))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29279))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_28 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -4128216907345346404))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081394850792817767))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 20547))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7455374797855563876))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1951623022))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4966654919481539620))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7592906662590637929))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953853550))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25951))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5303858461881459740))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315182507957890915)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 24440))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4847717848091438492))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7093013692214569330))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7310595060593030255))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7749803936015916196))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234307533420388724))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819239263))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29295))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3128056902199136604))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7237119066256727909))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25449))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1853018430467803868))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27749))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5008965243569747932))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241978054657012597))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6873744754209939316))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 4134643344573227871))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_29 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -1817473125308155939))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5793166716093542243)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702065505))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2188687965744058659))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385540213918609251)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28771))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7950298818985150557))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8097318633910251363)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8313483702447861618))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1702125940))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2317323064347139485))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 24428))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 715635716090611421))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723542658915)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1601725283))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29810))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -887701138936398243))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5581197194632381772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809618282727761007))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25973))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8506079355130688099))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621305792709964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8022164853750919797))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4837695220116032925))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485216361629004))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306086873958408815))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6633548302520356259))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957695015393517419))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7747580183755631965))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7089068669325034828))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8243122701810492780))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953459551))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5031033131219188003))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953757603051881804))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019267274286523751))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886347116))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28261))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5175855222354435549))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245922002765836148))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6744239924112756259))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1734306415))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4361338339229634013))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8025246789254868577))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970304117))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 719953758097334813))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462391747557682287))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8824977964681450595))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7162246713962557303))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8388068008349097829))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 300902429763594845))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8388361637177345356))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241412995589365605))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_30 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 3772474776245031198))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 88))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2051206004692727198))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710378520419)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020620854635687026))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737099655016300))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701869908))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3084063731779772702))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8530210732592360549))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7160552358020341605))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1969451625))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 24940))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1146189995085132002))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8097318634111577955)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7600503269779860577))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1834968942))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1451266207650711522))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8746391042979808588))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1399616068))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28532))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6112295144427968674))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956008303353939276))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7775055502871682082))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873730473344066916))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2020831088))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2748477788355488354))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419465109364))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391735936305689705))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7790436274917556510))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7233174017630815564))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8390873927913661535))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4544611735263012510))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022061141839409775))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7022364572874204518))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -37575025499280930))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308321184664351859))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1868783460))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28524))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_31 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -9129263975555763425))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4784360399562551139)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1853453121))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7394355888705536225))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304416448355)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8029729519669965426))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5696391601231235871))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8243122701810478947)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953459551))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3785252995416281311))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8026385857397075811)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390874009233092206))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7813589722905666399))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2778318661524292703))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7237123382950453871))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5489104689477926561))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8025252226818205545))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8675445210990277749))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8459732853164238495))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809628126692794222))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29281))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8273804702901660385))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953757603051881804))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019267274286523751))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1818451820))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1583357103328778145))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310010098966883945))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7088510118575434087))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29801))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5421817734767749089))
         (i64.eq (local.get $len) (i64.const 43))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462391747557682287))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7809067431361798004))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 29545))) (i64.eq (i64.load8_u offset=42 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_32 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 7691827804131373472))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022072123818798181))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7595155176401759330))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 24948))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3318075101844861344))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385540213918609251)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7197791529550944032))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261039872323427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598805623977109874))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245935278391258735))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -48696435034733344))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7595155176402218863))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8103230750749122932))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7098063829957273184))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7453295065552805742))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1634492767))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28018))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 607682192160986144))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28771))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8150725158913529120))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3558234450462460499))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 912351590))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1793932254628905376))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8746391042979808588))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310315680974008900))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4458115410360385248))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3977353980730307429))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 892875315))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4401656396554206304))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953753192120468812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021786302603289959))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7309469048934197620))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_33 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4258791218501722977))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7587567450550382435)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243089772581581410))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852795251))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2506696243987166239))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2037596504))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5913105447190077729))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8386040451246294559))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7453010352053110894))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7310579611546251075))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5980401150261643361))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875996505706612044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1886352499))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3571803127941731359))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875993268458254179))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1667330163))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2602816240516505823))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873730473344066916))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2020369782))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5874882884149853663))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3978706186758223978))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 845230177))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7530638351673632415))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5274749977044667615))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819242356))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_34 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5949062472868235874))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4856417993600479075)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7599233833704250530))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2037596504))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5990532506776322334))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957688327944824183))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7453295074040962916))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -20995669152918878))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723341332323)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7955995114582335854))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1601467760))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 30821))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5160105873354303134))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097318672532664949))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1319370192513438498))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7162261003351043939)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3853592762091250974))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7237123382732286322))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 30050))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2281266551843641250))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7162245557610104140))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598814415792660331))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7594316296341122671))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6251273589844165790))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7592914444769062765))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953853550))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4274706907123963170))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020655990692922700))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8315161565496042855))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8030609103219023731))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8269189084775396706))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 845700972))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3394192678526455006))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1734310003))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3550390157307496290))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7017839017188749935))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1700749684))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5131074399455251486))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419465109364))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391735936305689705))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_35 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4516557181121693731))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081394850792817767))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2083505464486269283))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710378520419)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020620854635687026))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462391747021336428))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886999668))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 783672833658616867))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1631872878))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 24948))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8344537866590045661))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8028075807021690975))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388346206432223086))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1601073001))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25185))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6507525456492297693))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7308900669956501347)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026363914644059235))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869771886))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4183936229648244515))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8025252226818205545))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8675445210990277749))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3604233104171992029))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809088257758539619)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8241987958533813089))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8088099888064301213))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809088257758539619)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8529669751431127657))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1769173605))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 468519946233125603))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234307533420388724))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819636319))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5639847401852237603))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7237123382950453871))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4298472309518234845))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737126163537772))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4525435530555369123))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3690473834921544275))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1714763826))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6997837673532771357))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8317986210030568780))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7162252202996883301))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1852795252))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1161305782326274781))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6876259350054138480))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952543859))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_36 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 4653881221072065572))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864839540579)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234299909551452002))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701080909))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6844280566645649572))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310298162053540965))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7382074289956675444))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25441))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1718962513511338524))
         (i64.eq (local.get $len) (i64.const 6))) (then
      (if (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1784622947)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 26479))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 581746533433588644))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953652586))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4021234839424139484))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881145851997794147)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809644593328514159))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737100191360879))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3821673772038735516))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010263289699)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7595155176402218863))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8103230750749122932))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5117467982328000284))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621254253102412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7944763636909372020))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8462384961376185441))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -36440705359237404))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873458924201265747))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7017002056693277023))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 54))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7188105605814607844))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8245931914527524172))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7382365579001487204))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29295))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3109813797796664420))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956008316238841164))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7221016443538923359))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 14132))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6788939826712087268))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918856303))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -354958123699668956))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8026385857397091951))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1667591790))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2051974999391240740))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8820709324141388144))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306087011044519529))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_37 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8357754724064622821))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864638213987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310595060057534306))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4781561408163637211))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974447538019)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702260557))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 76))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1025584575539615899))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6879655668641589612))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1936876918))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 484169974514101797))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8102925108259221362))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306087011044320613))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_38 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5844466248980168538))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308900669957826884))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1684370531))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6338729117711531110))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878251656650776428))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6876556179740452214))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1953720684))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8250157388577626266))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8026363936152839777))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386109829712275054))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1601073001))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 30821))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1185455659375257562))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876549591091588963)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1836216174))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3708337857694961242))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1852399468))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2271327865805492826))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7163367111982736720))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1853453121))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5623019873517654246))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953063255))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 587058563982239590))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485216361629004))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306369474216551023))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1685015908))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -923487433166320218))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6013542810399556940))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5940370453907727969))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7309475598859334501))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7886551226956663706))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3702579457943366245))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1681078113))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3081215171576438438))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 26978))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 19071618379181158))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7885636231699460981))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3922312542595958490))
         (i64.eq (local.get $len) (i64.const 46))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7022061141839409775))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8031170889405195622))) (i64.eq (i64.load32_u offset=40 align=1 (local.get $p)) (i64.const 2037669744))) (i64.eq (i64.load16_u offset=44 align=1 (local.get $p)) (i64.const 25968))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8398607434999821990))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8030023072194981487))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_39 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2620213177620231335))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022359100817305439))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957688328112793972))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8241427267900959076))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 27749))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6969499641281762343))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8241433860608520821))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29807))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8322208136583122983))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505455116131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8529646606136996709))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27749))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5011074484799009945))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8463215213013839715)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7594314054703736178))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1952409454))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28771))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1080467040936771431))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8031732765514739555)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 24426))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4434972034703488103))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8103511083599212387)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8245937438911851871))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8318823020787887721))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1932736759877540953))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485164822021452))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111882925138543))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7899075587361425177))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306634455361799500))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1987005791))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 19045))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 88))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1618729807574190297))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7451606223125235020))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872338453219073902))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3688792458418729272))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7504927062995710311))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7954887939659941196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386658456067597151))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7981095947523124313))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1734306927))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4512673689971303399))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873730473344066916))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1668444006))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -9219083468516148889))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8751443454600572786))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1835365491))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4093720847297094119))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8101822292729283916))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389765628431725151))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_40 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 3772490169407826152))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 74))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6535383516642916312))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1634888048))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1673284340173032))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 4858932581021724515)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8028075781016940143))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3830429225605437352))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304416448355)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5783559205518930546))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3038582565286350040))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1298796328165875560))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8530210732592360549))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313473862627188581))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7017850046749437545))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8050718695170965656))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022359100817305439))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957688328112793972))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7016448169256184164))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29538))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5523363046920301928))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7592915475644755811)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7450486912855666798))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7811035548653745001))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 24943))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3104369403283562392))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020655931502258546))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7236270264653672300))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7022344802702683753))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 935310036960946728))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386094342060534130))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3472633071123936664))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1933662291))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28281))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5984384876665876072))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241987821228739694))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7775040109708887128))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873730473344066916))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1785950064))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5992880139232809576))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7593481757554918732))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3554949165007786328))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386651828932670063))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1767861362))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 111))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3209789451758006312))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306369610498458956))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918855780))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_41 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5482370373803074263))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8386095522571562851)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8017379783391269477))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869771886))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3882108893662073385))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956015996797673805))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701138023))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1697844508254450263))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875418150509505637))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874584755139798391))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7451597419330826083))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1818326121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4688701434215385943))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8751168581021937507)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6877970121377148255))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8316297343829041508))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1203869112889515863))
         (i64.eq (local.get $len) (i64.const 43))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601721792377073507)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7160555656454630501))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313491433355699055))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8385534755100456037))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8391443551894203753))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 28265))) (i64.eq (i64.load8_u offset=42 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2342708925894445865))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485164822021452))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306086873958408815))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5758703192666439081))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6873729299845236044))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8313490385148342125))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634625385))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 727069900467848105))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308327836412560716))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8101253777302319969))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7160553410270423404))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29300))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_42 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8633146356075741034))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8385549048684376693))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7953757603856412527))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1885300071))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4153286397154210966))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8101822293533353569))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8385549010263700063))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28793))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1437920241057491242))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7306913857025290083)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7592913276824280948))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8315178041310802030))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1936617328))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8999955511627554966))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310579611359012713))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 17236))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 80))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4352685953108189078))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6873458924201269322))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7076052633574859615))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1622504648808654890))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391737100191362159))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7596551543636190303))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7587387256793077098))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7377304518338573665))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7311153560626492517))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1869902687))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_43 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 8612334786536604203))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7598817722345926499)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28490))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7389904186004330837))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4856972122228879176))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7234316355400396143))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3362203520245364971))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8313482663066627695))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701011824))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8979941959327881173))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6876556179757427823))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1667330163))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8144618952817372885))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8029178685919946337))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25956))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6303473194697523499))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8529664198339145571)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1601727589))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29810))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 156896238453322987))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601721792377073507)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305794524057137775))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1768257375))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 26727))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8146682743425653867))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5509139600594453836))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7302157377995956841))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869181810))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3229703015640201237))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5941485164822021452))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391183930064069231))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28005))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -338973401655538453))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29541))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3731964148774767915))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875977883700390244))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886680431))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5424855015213601003))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7018141387281364082))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7598258020009664356))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 31092))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_44 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -753078276969309908))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310309130929909603)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598807758576447299))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4385813984418186604))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081394833496359783))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7256787882902765100))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5793166716093542243)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1869181541))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 26980))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 901023786146601196))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28771))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4866025015766723692))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2020369782))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6899282653002502868))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953764260251190604))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_45 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5949072368472889773))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6221361226935899347))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5504936339941830499)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1853453121))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3734213325232809453))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598258067103182669))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 5576693724942133102))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6715637599818721171))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7948699845871480675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7019269490404323412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8017365485563308396))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701605485))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1319380088118092397))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7666664161616539491)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8185438245635172883))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881145851997794147)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809644593328514159))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462391747557681007))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -18723899584717011))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7233174018586861428))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388361603790303327))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 121))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7249261549976990931))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8529664198339145571)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1600810085))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29810))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6714063497365058733))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8390876208524373859)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389765628431725151))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7419777499695457875))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953753192120468812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7596565897131550055))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7954891170531731827))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8751735933184010611))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1233542566026725075))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819242356))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6902484421170892051))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8029178664361029490))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25956))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8767618888561625235))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306369610498458956))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27236))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9041754926638028077))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7742639336020526412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019260724361782111))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7814436273592296302))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_46 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -6171111919142534802))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710177193827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7451562342514584690))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8462384961459156073))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5045495343707468142))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3635072785650638693))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7957695015410425709))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -904316175560516370))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001534316425059)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386109761144184677))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7306369611303120745))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2805612675476445998))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001551546625891)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639168886398821))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1769109343))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1742240969350787474))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7954887802220987724))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598807758576447299))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8156911873964483666))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937438911843694))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7310575247372545641))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -722219696804045394))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875977883700390244))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1970302569))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3798903481428655790))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7596848471703776879))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7813865678663804782))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1684370533))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8490080556613384302))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245931915331659122))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_47 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2154208147246794799))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5576991692527322215))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1969382511))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4355582322403475473))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8377667710378520419)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7451562342514584690))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8103230613527557225))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -196403017205324433))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7453001551546625891)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809639168886398821))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1634038367))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6134589712610499183))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416024035171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311135968540783481))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869181810))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1057667926101923665))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7809644593328975727))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737100191360879))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2126894082345363887))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7666664161616539491)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5884592030719906863))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030567170453347)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7453301735283651955))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 24946))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 539760198401540655))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310575247908876131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8315178041041316959))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29797))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6620892516607074449))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1634692198))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7267269081593574545))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8243680180227239535))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8102098275582045537))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25701))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_48 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -7752807286377060688))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6297569874359037795)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 26977))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4466081708949704464))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 30826))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4377530309775119856))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7311153560658325347)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1700755562))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3712319115121889968))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7738140083770830691)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8028075807021690975))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388346206432223086))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4460237285941563536))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974984408931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3632258010047737709))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7731334993337905872))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956010533514665838))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308339910638002023))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6509485190197793488))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419381156210))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7810780380467917929))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8386094342060534116))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7209232836877099600))
         (i64.eq (local.get $len) (i64.const 7))) (then
      (if (i32.and (i32.and (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1935617891)) (i64.eq (i64.load16_u offset=4 align=1 (local.get $p)) (i64.const 28532))) (i64.eq (i64.load8_u offset=6 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4779297974330019504))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7020655853253969228))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319104414224835943))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953394499))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4883334305692513136))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7592901225027300961))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1953853550))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4138143673640070896))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8029178608510136943))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1937072740))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_49 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -666768510844938255))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864638213987)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310575247373397858))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7123666950392224241))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8021601864839540579)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310595060057534306))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7127963163681684593))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875418150509505637))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8025254485787176813))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702061670))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5160117967982213455))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097318672532664949))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1738384151543730417))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7304685099493044067)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875977858081453176))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1903325044))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25973))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -28582675896645711))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1701670760))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5782398041673950863))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876545214620577635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598807758576447331))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 836040081950870833))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809648991659831139)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8316310546524431724))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 50))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1678135513838179407))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7376725101530149733))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701016175))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 30303))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 51))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3082371442062491919))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310579611359012713))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1819242324))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7930006662865816847))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6013542758859949388))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8243089720825115513))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1852795251))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4126340128917019087))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8389209180253734220))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1735346793))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7156079174702124977))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306634455361799500))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872293356029824351))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7220458998894572852))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7175075411896496177))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621305792709964))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7944763636909372020))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8103230613444586593))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 2035577973))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25968))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5497405260139297871))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8529656501775858035))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1769173605))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3777957959682131663))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7162246713962557303))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8388068008349097829))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6483480837304207857))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7881151413746033011))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2507393589799413233))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8463501145128060236))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8031159958545194864))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8243124845100820850))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1852795251))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_50 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -391989474359072718))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876549591091588963)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243122688892363873))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8027793215336248415))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1700750444))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3347429935238181106))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8319104461522233716))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1659651562303496626))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7956008316238841164))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3834923257416474463))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 13669))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1129867735347766578))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1969320031))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25971))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7268645529119577330))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028897189434453615))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1818320743))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29281))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8618601034665249906))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 26978))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9172073129938314866))
         (i64.eq (local.get $len) (i64.const 36))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241988044566980979))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7236828752137253993))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1735289196))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_51 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -4781568005233406477))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974447538019)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1702260557))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 74))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5616423935758747533))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881128255214792547)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598521945799418991))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1818324583))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5263633143723747635))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8008910707347727987))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604099891043)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876135175644531))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869570911))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25714))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 133990072718151283))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2037596492))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3628878502085443725))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306634455361799500))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1987005791))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 19557))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6570967197024665395))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875982212055450956))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25460))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6431476852419806989))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6875996505706612044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1918989427))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7544729794324925773))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936028255))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28021))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1017779846631602701))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7020655931468050285))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8103230750748798828))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29813))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6687143705926771379))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1634692198))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6483112265975866995))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097314299350369612))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8315178041243693167))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1936617328))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_52 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -884610659245853196))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8449725304215121763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7813555638044553842))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7021203552851293301))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8124400766509953844))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241425081677328227)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1836413797))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3486500018868277044))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 22611))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6664439597459930036))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8245937438911843694))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8315161564959698537))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7813589722905658227))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -628491546928446476))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8031148989181685610))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1702195570))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1338525804041383628))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433890857973103))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6877671131775068005))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28265))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -480764399752403468))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247338242309846130))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391737100191362159))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_53 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -714187347123231371))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8237211696798576483)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7022329448228874095))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -539503980614926347))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28532))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2589892661756106955))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7310309131466780515)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8386658456067597151))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8268217470022903797))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881137055653113699)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7598521945799418991))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1818324583))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1982941658098378891))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8320808640356246127))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25972))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 109))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1591938639462474571))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433821986107235)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8391737126163537772))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7957695011148363359))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1936288863))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 801733804377415349))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7666664161616539491)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909496))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7289270493128872395))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7018134777293123427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305808843309540723))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5697270806921024181))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7232627505656442723)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7376725101530149733))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1701016175))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3572233893688998325))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8030604640765894510))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1936028263))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 115))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -583964852220423755))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8241433822187433827)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7957688328213455471))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819243124))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -535641713491172875))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8030023072194965347)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8102931696471537008))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1702063727))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5433959251394533579))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1836347250))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7760065683658419509))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1784898401))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29279))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_54 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 690552289873291958))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7449356622836477795)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860355302159237477))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1920233071))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4609098878806561226))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385531413480288099)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28527))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5719256132015719626))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261039872323427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7592913276840929639))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 29806))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4362487017434262090))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315182507957890915)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 24426))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2007966689768117814))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8387236760595148643)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7307495477169059679))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7523097587061056867))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8319020819010250))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874012974984408931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 3632258018637672301))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1827495715864100662))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860621254253102412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8021883378774209141))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8093934380104578412))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 25441))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3593803890289312970))
         (i64.eq (local.get $len) (i64.const 15))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 796411212))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28490))) (i64.eq (i64.load8_u offset=14 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4649932667232895626))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8746391042979808588))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8390876207988372036))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7520540599074180042))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7881706611452039278))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1886352467))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25968))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_55 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -2154645339232018313))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6157667989690789731)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1918980163))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 28001))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7141080045498670473))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313482675715256163)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 28532))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1886002320877052919))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7165912442578169711))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9188110267764173687))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153559821108556))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1836017759))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2337752722902156425))
         (i64.eq (local.get $len) (i64.const 26))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7018986872935247732))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25968))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_56 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -5806501342483217352))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7013077023285260131)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7301021569916298598))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1416914291))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28793))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7081982490924388616))
         (i64.eq (local.get $len) (i64.const 13))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1937072496))) (i64.eq (i64.load8_u offset=12 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5463293591496549896))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315182507957890915)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2019909482))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7267929855023517176))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161674894834297202))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8389765628431659877))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28530))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 692827624500459256))
         (i64.eq (local.get $len) (i64.const 12))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7234299910086930275)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1953652588))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -931624992450854152))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953757603051881804))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7019267274286523751))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1920425836))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29801))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8433973572856419528))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310594957413150319))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7306367326514735474))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 100))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_57 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 5623194847535164281))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879245757656931)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6081394833496359783))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 20547))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8719633820036398343))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8386095523108433763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878244999468834661))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875993268458254179))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 25717))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 112))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -518976741233599623))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8313491454646448757))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6876556179757427823))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1667330163))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4871415619130224761))
         (i64.eq (local.get $len) (i64.const 17))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8385549010061963107)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097868449720332143))) (i64.eq (i64.load8_u offset=16 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7821566344585506489))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7881145851997794147)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8462087174347711599))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1953853556))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 771319703453367865))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7957695015494119283))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1634759519))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25955))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -7303520600989478087))
         (i64.eq (local.get $len) (i64.const 37))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8029178664411164271))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7453010373561837934))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1952539743))) (i64.eq (i64.load8_u offset=36 align=1 (local.get $p)) (i64.const 97))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_58 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -356579671327886790))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7594879246294527843)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7021788497383022439))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6874854182683631469))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7308324465835925878))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1512447268494572742))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7237970075337043811)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8027230303752975455))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28018))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2142957282237910790))
         (i64.eq (local.get $len) (i64.const 11))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7162261003351043939)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 25951))) (i64.eq (i64.load8_u offset=10 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8786167216611564218))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8247326079030552946))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1869176684))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 9041510438202052218))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8457606604301217635)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8390876135175644531))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1869570911))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 25714))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 49))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5836215753488931270))
         (i64.eq (local.get $len) (i64.const 30))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7380959173656724812))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7310575183465768809))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1650749261))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 29557))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5996369934047463430))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7089853708546037834))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 859059001))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4295590561324680646))
         (i64.eq (local.get $len) (i64.const 42))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8030585983393690223))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 8391184067151032162))) (i64.eq (i64.load16_u offset=40 align=1 (local.get $p)) (i64.const 28005))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -9193495687326351814))
         (i64.eq (local.get $len) (i64.const 41))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241978054657012597))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 6873744754209939316))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 4122539903478282079))) (i64.eq (i64.load8_u offset=40 align=1 (local.get $p)) (i64.const 55))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_59 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -2980537930789364549))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8247343696398200675)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 4860632366404761967))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1920233071))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 27759))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5949065771403120507))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5504936339941830499)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5160102574819418501))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7160569911417188195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8097318672532664949))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 29551))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 106))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8867514312981373957))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6874030627199332195)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7163367111982736752))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1319373491048323131))
         (i64.eq (local.get $len) (i64.const 8))) (then
      (if (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7810779349692395363)) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5212474905098345723))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723542658915)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 1600807779))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 29810))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4347516082844656571))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8387223540653645678))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7955995161659667807))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4667121829100732037))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6875716118512611171)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7953754331376611171))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1667196259))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29300))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7842160305530116027))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5725312434247845196))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7598814393680286830))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 4856972122446720097))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7234316355400396143))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8629548743010109307))
         (i64.eq (local.get $len) (i64.const 32))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7451606223125235020))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6872338453219073902))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7365974982786101858))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2501787172247715067))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534160083066045772))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 3761177900082555493))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1647521889))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 5871603492299969659))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7809644666444609637))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1919906911))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 30065))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 4034082602185086779))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8243123821959726412))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8319664070142549881))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7596551543636190303))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29811))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8767625485631394501))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7306369610498458956))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 27748))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_60 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 3755303354683542844))
         (i64.eq (local.get $len) (i64.const 14))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load32_u offset=8 align=1 (local.get $p)) (i64.const 2037596490))) (i64.eq (i64.load16_u offset=12 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8460620489816295548))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6009339498207326051)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8751410434658167152))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 25454))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8741132762385363324))
         (i64.eq (local.get $len) (i64.const 38))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234077097651301))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7161117524010233449))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 3635072785650638693))) (i64.eq (i64.load32_u offset=32 align=1 (local.get $p)) (i64.const 1869438829))) (i64.eq (i64.load16_u offset=36 align=1 (local.get $p)) (i64.const 25956))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8467740101700983172))
         (i64.eq (local.get $len) (i64.const 34))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601717441273212771)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8530210732592360549))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8385531456665116517))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7235436847825969522))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 27745))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6920282470188567100))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7377304518203959666))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8386112020012430437))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -6388104637707519620))
         (i64.eq (local.get $len) (i64.const 18))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8101817809873690478))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28789))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1008889829410054404))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6085600352897877324))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388349482771443567))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1850305633))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 30064))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6214997098818325436))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6873729299845236044))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1819242356))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 1006967726368957820))
         (i64.eq (local.get $len) (i64.const 29))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7308321184664351859))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1718574948))) (i64.eq (i64.load8_u offset=28 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_61 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 6500862112877253437))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5360821151865974627)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8675445137858982721))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8386150708130544771))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261039872323427)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310010098966885493))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7376740494727145831))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1952542572))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8506937411094337155))
         (i64.eq (local.get $len) (i64.const 10))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 6876549591091588963)) (i64.eq (i64.load16_u offset=8 align=1 (local.get $p)) (i64.const 30821))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7065881737061458173))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7234299910086930275)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2676347847452698429))
         (i64.eq (local.get $len) (i64.const 16))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7308620126116922700))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5262156976624829827))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7166187311090648396))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8241433813363617391))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8030609103219023732))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 108))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -517749301611971587))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7232626422185477452))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8389202674182352495))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 7954892308580234335))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 28265))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 7408295187041474173))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995789212566860))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1718574959))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4373839115535879875))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8102925052408328815))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7306087011044320613))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1828813056590741507))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 2020369782))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 29279))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_62 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const 2102962112250453886))
         (i64.eq (local.get $len) (i64.const 9))) (then
      (if (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8315182507957890915)) (i64.eq (i64.load8_u offset=8 align=1 (local.get $p)) (i64.const 120))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5631088781376390018))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8607053397207494499)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7310315672736917874))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7160569967151374194))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1685221231))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 3956401327451674238))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7016454723542658915)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8534995790017295477))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1718574959))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 102))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 8143476417662877182))
         (i64.eq (local.get $len) (i64.const 20))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8313491416225361763)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7234307533420388724))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1717989215))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3472273414740280642))
         (i64.eq (local.get $len) (i64.const 27))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8305038353635045459))) (i64.eq (i64.load16_u offset=24 align=1 (local.get $p)) (i64.const 28281))) (i64.eq (i64.load8_u offset=26 align=1 (local.get $p)) (i64.const 99))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -2826645811073055426))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6875993268458254179))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1701080941))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1058157090279874882))
         (i64.eq (local.get $len) (i64.const 33))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8386111998637208175))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8030606865273352041))) (i64.eq (i64.load8_u offset=32 align=1 (local.get $p)) (i64.const 114))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1577343804167800322))
         (i64.eq (local.get $len) (i64.const 25))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8028897172288138863))) (i64.eq (i64.load8_u offset=24 align=1 (local.get $p)) (i64.const 103))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $lookup_method_63 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -2690492740188429889))
         (i64.eq (local.get $len) (i64.const 19))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8742459279994204003)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8318822883583685747))) (i64.eq (i64.load16_u offset=16 align=1 (local.get $p)) (i64.const 28521))) (i64.eq (i64.load8_u offset=18 align=1 (local.get $p)) (i64.const 110))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -8888719080651499265))
         (i64.eq (local.get $len) (i64.const 22))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 7809911830588895075)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6877671131657101157))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1769238381))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 28271))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 381962228248080959))
         (i64.eq (local.get $len) (i64.const 23))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8601721792175746915)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7305794524057137775))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1768257375))) (i64.eq (i64.load16_u offset=20 align=1 (local.get $p)) (i64.const 26727))) (i64.eq (i64.load8_u offset=22 align=1 (local.get $p)) (i64.const 116))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -1805021552084928449))
         (i64.eq (local.get $len) (i64.const 31))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 8025261040073650019)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8031159958545194862))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7309469048816691570))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1834968165))) (i64.eq (i64.load16_u offset=28 align=1 (local.get $p)) (i64.const 25711))) (i64.eq (i64.load8_u offset=30 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 2918145068010067071))
         (i64.eq (local.get $len) (i64.const 24))) (then
      (if (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 5509139600594453836))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7886473015061672801))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const 6341672736172513471))
         (i64.eq (local.get $len) (i64.const 21))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 7311153422382155084))) (i64.eq (i64.load32_u offset=16 align=1 (local.get $p)) (i64.const 1937072464))) (i64.eq (i64.load8_u offset=20 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -4172088312379841089))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234024754038092))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878243912892446051))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 2020831088))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -3582632845861031361))
         (i64.eq (local.get $len) (i64.const 35))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 8388357205809655407))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391155428560040559))) (i64.eq (i64.load16_u offset=32 align=1 (local.get $p)) (i64.const 29793))) (i64.eq (i64.load8_u offset=34 align=1 (local.get $p)) (i64.const 101))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5456698586608782977))
         (i64.eq (local.get $len) (i64.const 40))) (then
      (if (i32.and (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 6878234076293645644))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 7451597419465109364))) (i64.eq (i64.load offset=24 align=1 (local.get $p)) (i64.const 8391735936305689705))) (i64.eq (i64.load offset=32 align=1 (local.get $p)) (i64.const 7309475735946950000))) (then (return (i32.const 1))))))
    (if (i32.and (i64.eq (local.get $h) (i64.const -5059830931374055297))
         (i64.eq (local.get $len) (i64.const 28))) (then
      (if (i32.and (i32.and (i32.and (i64.eq (i64.load offset=0 align=1 (local.get $p)) (i64.const 5067187586094624867)) (i64.eq (i64.load offset=8 align=1 (local.get $p)) (i64.const 8391184066345977164))) (i64.eq (i64.load offset=16 align=1 (local.get $p)) (i64.const 6878251622374272357))) (i64.eq (i64.load32_u offset=24 align=1 (local.get $p)) (i64.const 1853321060))) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $has_native_method (export "has_native_method") (param $p i64) (param $len i64) (result i32)
    (local $h i64)
    (if (i64.gt_u (local.get $len) (i64.const 49)) (then (return (i32.const 0))))
    (if (i32.eqz (call $domain_span (local.get $p) (local.get $len))) (then (return (i32.const 0))))
    (local.set $h (call $wros_fnv1a64 (local.get $p) (local.get $len)))
    (block $b63
    (block $b62
    (block $b61
    (block $b60
    (block $b59
    (block $b58
    (block $b57
    (block $b56
    (block $b55
    (block $b54
    (block $b53
    (block $b52
    (block $b51
    (block $b50
    (block $b49
    (block $b48
    (block $b47
    (block $b46
    (block $b45
    (block $b44
    (block $b43
    (block $b42
    (block $b41
    (block $b40
    (block $b39
    (block $b38
    (block $b37
    (block $b36
    (block $b35
    (block $b34
    (block $b33
    (block $b32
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
    (br_table $b0 $b1 $b2 $b3 $b4 $b5 $b6 $b7 $b8 $b9 $b10 $b11 $b12 $b13 $b14 $b15 $b16 $b17 $b18 $b19 $b20 $b21 $b22 $b23 $b24 $b25 $b26 $b27 $b28 $b29 $b30 $b31 $b32 $b33 $b34 $b35 $b36 $b37 $b38 $b39 $b40 $b41 $b42 $b43 $b44 $b45 $b46 $b47 $b48 $b49 $b50 $b51 $b52 $b53 $b54 $b55 $b56 $b57 $b58 $b59 $b60 $b61 $b62 $b63 (i32.and (i32.wrap_i64 (local.get $h)) (i32.const 63)))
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
    ) (return (call $lookup_method_32 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_33 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_34 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_35 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_36 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_37 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_38 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_39 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_40 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_41 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_42 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_43 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_44 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_45 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_46 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_47 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_48 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_49 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_50 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_51 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_52 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_53 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_54 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_55 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_56 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_57 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_58 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_59 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_60 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_61 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_62 (local.get $p) (local.get $len) (local.get $h)))
    ) (return (call $lookup_method_63 (local.get $p) (local.get $len) (local.get $h)))
  )
  (func $lookup_group_0 (param $p i64) (param $len i64) (param $h i64) (result i32)
    (if (i32.and (i64.eq (local.get $h) (i64.const -1041842900620492903))
         (i64.eq (local.get $len) (i64.const 4))) (then
      (if (i64.eq (i64.load32_u offset=0 align=1 (local.get $p)) (i64.const 1818653284)) (then (return (i32.const 1))))))
    (i32.const 0))
  (func $has_native_group (export "has_native_group") (param $p i64) (param $len i64) (result i32)
    (local $h i64)
    (if (i64.gt_u (local.get $len) (i64.const 4)) (then (return (i32.const 0))))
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
