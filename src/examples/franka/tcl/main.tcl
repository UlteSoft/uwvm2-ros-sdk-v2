source [file join [file dirname [info script]] uwrosv2 platform franka observation.tcl]
source [file join [file dirname [info script]] uwrosv2 platform franka robot.tcl]
proc check_obs {frame} {
    set expected [::uwrosv2_robot::sample_observation]
    set actual [::uwrosv2_robot::decode_observation $frame]
    if {[llength $actual] == 0 || [dict get $actual position] ne [dict get $expected position]} { error "decode" }
    if {[llength [::uwrosv2_robot::decode_observation [lrange $frame 0 end-1]]] != 0} { error "trunc" }
}
check_obs $::uwrosv2_robot::sample_frame
check_obs [list 0 0 0 0 63 242 0 0 0 0 0 0 191 240 0 0 0 0 0 0 191 232 0 0 0 0 0 0 63 240 0 0 0 0 0 0 63 208 0 0 0 0 0 0 191 240 0 0 0 0 0 0 63 160 0 0 0 0 0 0 191 176 0 0 0 0 0 0 63 192 0 0 0 0 0 0 191 208 0 0 0 0 0 0]
set reenc [::uwrosv2_robot::encode_observation [::uwrosv2_robot::sample_observation]]
if {$reenc ne $::uwrosv2_robot::sample_frame} { error "encode" }
set env [::uwrosv2_robot::encode_command_envelope 42 {17 34 51 68}]
set fb [::uwrosv2_robot::decode_feedback_envelope $env]
if {[llength $fb] != 2 || [lindex $fb 0] != 42 || [lindex $fb 1] ne {17 34 51 68}} { error "env" }
if {[llength [::uwrosv2_robot::decode_feedback_envelope {1 2 3}]] != 0} { error "short" }
if {[::uwrosv2_robot::version] != $::uwrosv2_robot::default_version} { error "ver" }
if {[::uwrosv2_robot::profile] != $::uwrosv2_robot::default_profile_id} { error "prof" }
if {$::uwrosv2_robot::domain_dof != 7 || $::uwrosv2_robot::domain_control_hz != 1000 || $::uwrosv2_robot::domain_enums(FRANKA_MODE_OTHER) != 0} { error "dom_meta" }
if {$::uwrosv2_robot::wire_type_count != 172 || $::uwrosv2_robot::official_record_count != 200 || $::uwrosv2_robot::route_count != 13431} { error "parity" }
if {[::uwrosv2_robot::has_official_record "__wros_nonexistent__"] || [::uwrosv2_robot::has_route "/__wros_nonexistent__"]} { error "neg" }
if {![::uwrosv2_robot::has_official_record {unique_identifier_msgs/msg/UUID}]} { error "rec" }
if {![::uwrosv2_robot::has_route {/libfranka/Gripper/readOnce_2f7ea1253d54}]} { error "route" }
set _wros_nm0 "franka::Torques::Torques"
if {![::uwrosv2_robot::has_native_method $_wros_nm0] || [::uwrosv2_robot::has_native_method "__wros_nonexistent__"]} { error "nm" }
set _wros_ng0 "franka::ControllerMode"
if {![::uwrosv2_robot::has_native_group $_wros_ng0]} { error "ng" }
set cmd [::uwrosv2_robot::franka_mode_cmd_sample]
set bad [::uwrosv2_robot::franka_mode_cmd_sample]; dict set bad robot_mode_req 99
if {[::uwrosv2_robot::franka_mode_cmd_validate $bad] || [llength [::uwrosv2_robot::franka_mode_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::franka_mode_recovery_client_recover_and_set_collision $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::franka_mode_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::franka_mode_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec robot_mode_req] != [dict get $cmd robot_mode_req]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::franka_mode_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::franka_mode_recovery_client_recover_and_set_collision $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::franka_mode_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::franka_joint_motion_cmd_sample]
set bad [::uwrosv2_robot::franka_joint_motion_cmd_sample]; dict set bad motion_type_code 25
if {[::uwrosv2_robot::franka_joint_motion_cmd_validate $bad] || [llength [::uwrosv2_robot::franka_joint_motion_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::franka_arm_motion_client_send_rt_joint_command $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::franka_joint_motion_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::franka_joint_motion_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec motion_type_code] != [dict get $cmd motion_type_code]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::franka_joint_motion_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::franka_arm_motion_client_send_rt_joint_command $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::franka_joint_motion_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::franka_gripper_grasp_cmd_sample]
set bad [::uwrosv2_robot::franka_gripper_grasp_cmd_sample]; dict set bad gripper_op_code 16
if {[::uwrosv2_robot::franka_gripper_grasp_cmd_validate $bad] || [llength [::uwrosv2_robot::franka_gripper_grasp_cmd_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::franka_gripper_client_execute_grasp_action $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::franka_gripper_grasp_cmd_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::franka_gripper_grasp_cmd_decode $w24]; if {[llength $dec] == 0 || [dict get $dec gripper_op_code] != [dict get $cmd gripper_op_code]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::franka_gripper_grasp_cmd_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::franka_gripper_client_execute_grasp_action $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::franka_gripper_grasp_cmd_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set cmd [::uwrosv2_robot::franka_model_telemetry_sample]
set bad [::uwrosv2_robot::franka_model_telemetry_sample]; dict set bad robot_mode_state 99
if {[::uwrosv2_robot::franka_model_telemetry_validate $bad] || [llength [::uwrosv2_robot::franka_model_telemetry_encode $bad]] != 0} { error "bad_val" }
set br [::uwrosv2_robot::franka_model_telemetry_client_decode_robot_state_and_elbow $bad]; if {[lindex $br 0] != 22} { error "sub_bad" }
set w24 [::uwrosv2_robot::franka_model_telemetry_encode $cmd]; if {[llength $w24] != 24} { error "cmd_enc" }
set dec [::uwrosv2_robot::franka_model_telemetry_decode $w24]; if {[llength $dec] == 0 || [dict get $dec robot_mode_state] != [dict get $cmd robot_mode_state]} { error "cmd_dec" }
set bm [lreplace $w24 0 0 [expr {([lindex $w24 0] ^ 0xff) & 0xff}]]; if {[llength [::uwrosv2_robot::franka_model_telemetry_decode $bm]] != 0} { error "magic24" }
set or [::uwrosv2_robot::franka_model_telemetry_client_decode_robot_state_and_elbow $cmd]; if {[lindex $or 0] != 0} { error "sub_ok" }
set ofb [::uwrosv2_robot::decode_feedback_envelope [lindex $or 1]]; if {[llength $ofb] != 2 || [lindex $ofb 0] != 1 || [llength [::uwrosv2_robot::franka_model_telemetry_decode [lindex $ofb 1]]] == 0} { error "sub_env" }
set bw1 [::uwrosv2_robot::franka_joint_motion_cmd_encode [::uwrosv2_robot::franka_joint_motion_cmd_sample]]
set bw3 [::uwrosv2_robot::franka_model_telemetry_encode [::uwrosv2_robot::franka_model_telemetry_sample]]
if {[::uwrosv2_robot::agp_page_count 48 24] != 2} { error "agp cnt" }
set ap0 [::uwrosv2_robot::agp_encode_page 1 48 0 $bw1]
set ap1 [::uwrosv2_robot::agp_encode_page 1 48 24 $bw3]
if {[llength $ap0] != 48 || [llength $ap1] != 48} { error "agp enc" }
if {[llength [::uwrosv2_robot::agp_encode_page 1 48 25 $bw1]] != 0} { error "agp ovf" }
set dp0 [::uwrosv2_robot::agp_decode_page $ap0]; set dp1 [::uwrosv2_robot::agp_decode_page $ap1]
if {[llength $dp0] != 5 || [llength $dp1] != 5 || [lindex $dp0 0] != 1 || [lindex $dp0 1] != 48 || [lindex $dp1 2] != 24} { error "agp dec" }
set d1 [::uwrosv2_robot::franka_joint_motion_cmd_decode [lindex $dp0 4]]; set d3 [::uwrosv2_robot::franka_model_telemetry_decode [lindex $dp1 4]]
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
