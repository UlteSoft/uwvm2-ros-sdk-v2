source [file join [file dirname [info script]] uwrosv2 platform hello_robot observation.tcl]
source [file join [file dirname [info script]] uwrosv2 platform hello_robot robot.tcl]
proc check_obs {frame} {
    set expected [::uwrosv2_robot::sample_observation]
    set actual [::uwrosv2_robot::decode_observation $frame]
    if {[llength $actual] == 0 || [dict get $actual ax] ne [dict get $expected ax]} { error "decode" }
    if {[llength [::uwrosv2_robot::decode_observation [lrange $frame 0 end-1]]] != 0} { error "trunc" }
}
check_obs $::uwrosv2_robot::sample_frame
set reenc [::uwrosv2_robot::encode_observation [::uwrosv2_robot::sample_observation]]
if {$reenc ne $::uwrosv2_robot::sample_frame} { error "encode" }
set env [::uwrosv2_robot::encode_command_envelope 42 {17 34 51 68}]
set fb [::uwrosv2_robot::decode_feedback_envelope $env]
if {[llength $fb] != 2 || [lindex $fb 0] != 42 || [lindex $fb 1] ne {17 34 51 68}} { error "env" }
if {[llength [::uwrosv2_robot::decode_feedback_envelope {1 2 3}]] != 0} { error "short" }
if {[::uwrosv2_robot::version] != $::uwrosv2_robot::default_version} { error "ver" }
if {[::uwrosv2_robot::profile] != $::uwrosv2_robot::default_profile_id} { error "prof" }
if {$::uwrosv2_robot::domain_dof != 5 || $::uwrosv2_robot::domain_control_hz != 100 || $::uwrosv2_robot::domain_enums(STRETCH_RUNSTOP_OFF) != 0} { error "dom_meta" }
if {$::uwrosv2_robot::wire_type_count != 120 || $::uwrosv2_robot::official_record_count != 120 || $::uwrosv2_robot::route_count != 9280} { error "parity" }
if {[::uwrosv2_robot::has_official_record "__wros_nonexistent__"] || [::uwrosv2_robot::has_route "/__wros_nonexistent__"]} { error "neg" }
if {![::uwrosv2_robot::has_official_record {action_msgs/msg/GoalInfo}]} { error "rec" }
if {![::uwrosv2_robot::has_route {/aruco/axes}]} { error "route" }
set _wros_nm0 "AbstractRobotClient.at_goal"
if {![::uwrosv2_robot::has_native_method $_wros_nm0] || [::uwrosv2_robot::has_native_method "__wros_nonexistent__"]} { error "nm" }
set _wros_ng0 "vendor_native"
if {![::uwrosv2_robot::has_native_group $_wros_ng0]} { error "ng" }
set cmd [::uwrosv2_robot::stretch_runstop_mode_cmd_sample]
set bad [::uwrosv2_robot::stretch_runstop_mode_cmd_sample]; dict set bad ctrl_mode_code 32
if {[::uwrosv2_robot::stretch_runstop_mode_cmd_validate $bad] || [llength [::uwrosv2_robot::stretch_runstop_mode_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::stretch_homing_mode_client_home_and_set_runstop $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::stretch_runstop_mode_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::stretch_runstop_mode_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec ctrl_mode_code] != [dict get $cmd ctrl_mode_code]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::stretch_runstop_mode_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::stretch_homing_mode_client_home_and_set_runstop $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::stretch_runstop_mode_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::stretch_mobile_arm_cmd_sample]
set bad [::uwrosv2_robot::stretch_mobile_arm_cmd_sample]; dict set bad axis_group_code 15
if {[::uwrosv2_robot::stretch_mobile_arm_cmd_validate $bad] || [llength [::uwrosv2_robot::stretch_mobile_arm_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::stretch_base_lift_arm_client_move_base_lift_and_arm $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::stretch_mobile_arm_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::stretch_mobile_arm_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec axis_group_code] != [dict get $cmd axis_group_code]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::stretch_mobile_arm_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::stretch_base_lift_arm_client_move_base_lift_and_arm $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::stretch_mobile_arm_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_sample]
set bad [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_sample]; dict set bad wrist_yaw_mrad 9000
if {[::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_validate $bad] || [llength [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec wrist_yaw_mrad] != [dict get $cmd wrist_yaw_mrad]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::stretch_wrist_gripper_head_client_set_dex_wrist_and_gripper $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::stretch_dex_wrist_gripper_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::stretch_robot_telemetry_sample]
set bad [::uwrosv2_robot::stretch_robot_telemetry_sample]; dict set bad runstop_active_bit 8
if {[::uwrosv2_robot::stretch_robot_telemetry_validate $bad] || [llength [::uwrosv2_robot::stretch_robot_telemetry_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::stretch_telemetry_client_unpack_wacc_status $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::stretch_robot_telemetry_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::stretch_robot_telemetry_decode $w24]; if {[llength $dec] == 0 || [dict get $dec runstop_active_bit] != [dict get $cmd runstop_active_bit]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::stretch_robot_telemetry_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::stretch_telemetry_client_unpack_wacc_status $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::stretch_robot_telemetry_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set bw1 [::uwrosv2_robot::stretch_mobile_arm_cmd_encode [::uwrosv2_robot::stretch_mobile_arm_cmd_sample]]
set bw3 [::uwrosv2_robot::stretch_robot_telemetry_encode [::uwrosv2_robot::stretch_robot_telemetry_sample]]
if {[::uwrosv2_robot::agp_page_count 48 24] != 2} { error "agp cnt" }
set ap0 [::uwrosv2_robot::agp_encode_page 1 48 0 $bw1]
set ap1 [::uwrosv2_robot::agp_encode_page 1 48 24 $bw3]
if {[llength $ap0] != 48 || [llength $ap1] != 48} { error "agp enc" }
if {[llength [::uwrosv2_robot::agp_encode_page 1 48 25 $bw1]] != 0} { error "agp ovf" }
set dp0 [::uwrosv2_robot::agp_decode_page $ap0]; set dp1 [::uwrosv2_robot::agp_decode_page $ap1]
if {[llength $dp0] != 5 || [llength $dp1] != 5 || [lindex $dp0 0] != 1 || [lindex $dp0 1] != 48 || [lindex $dp1 2] != 24} { error "agp dec" }
set d1 [::uwrosv2_robot::stretch_mobile_arm_cmd_decode [lindex $dp0 4]]; set d3 [::uwrosv2_robot::stretch_robot_telemetry_decode [lindex $dp1 4]]
if {[llength $d1] == 0 || [llength $d3] == 0} { error "agp pay" }
set agp_bad [lreplace $ap0 0 0 66]
if {[llength [::uwrosv2_robot::agp_decode_page $agp_bad]] != 0} { error "agp magic" }
if {$::uwrosv2_robot::mujoco_submit_bytes != 288 || $::uwrosv2_robot::mujoco_result_bytes != 40} { error "mj_meta" }
if {![::uwrosv2_robot::mujoco_admit_target_mrad 500] || [::uwrosv2_robot::mujoco_admit_target_mrad 2000]} { error "mj_adm" }
if {[::uwrosv2_robot::mujoco_compute_pd_milli 500 100 200] != 780 || [::uwrosv2_robot::mujoco_compute_pd_milli -500 100 200] != -1000} { error "mj_pd" }
if {[llength [::uwrosv2_robot::mujoco_encode_driver_submit 7 1000000 2000]] != 0} { error "mj_rej" }
set mj [::uwrosv2_robot::mujoco_encode_driver_submit 7 1000000 500]
if {[llength $mj] != 288 || [lindex $mj 262] != 0xe0 || [lindex $mj 263] != 0x3f} { error "mj_enc" }
set mj_r40 {}; for {set _i 0} {$_i < 40} {incr _i} { lappend mj_r40 0 }; lset mj_r40 8 16; lset mj_r40 16 7
set mj_dec [::uwrosv2_robot::mujoco_decode_driver_result $mj_r40]
if {[llength $mj_dec] == 0 || [dict get $mj_dec remote_status] != 0 || [dict get $mj_dec body_len] != 16 || [dict get $mj_dec echoed_seq] != 7} { error "mj_dec" }
