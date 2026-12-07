source [file join [file dirname [info script]] uwrosv2 platform nvidia-groot observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 1] ne [list 0 0 0 62]} { error "eef_9d" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 0] ne [list 0 0 64 63]} { error "gripper_position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 1] ne [list 0 0 128 190]} { error "joint_position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
