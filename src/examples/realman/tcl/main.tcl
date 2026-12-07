source [file join [file dirname [info script]] uwrosv2 platform realman observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 1] ne [list 2 1]} { error "joint_error" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 2]} { error "dof" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 2 0 0 1 2 2]
