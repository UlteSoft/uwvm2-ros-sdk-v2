source [file join [file dirname [info script]] uwrosv2 platform ubtech observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 14 0] ne [list 0 0 64 63]} { error "confidence" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 14 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 8 0] ne [list 0 0 0 0 0 0 192 63]} { error "pose_pose_position_z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 8 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 102 114 97 109 101 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 102 114 97 109 101 0 0 0 63 64 0 0 0 0 0 6 102 114 97 109 101 0]
