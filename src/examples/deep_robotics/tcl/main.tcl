source [file join [file dirname [info script]] uwrosv2 platform deep_robotics observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 0 0 128 62]} { error "roll" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 0] ne [list 0 0 64 191]} { error "yaw" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 5 0] ne [list 0 0 192 63]} { error "omega_z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 5 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 8 0] ne [list 0 0 24 65]} { error "acc_z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 8 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 62 128 0 0 0 0 0 0 191 64 0 0 0 0 0 0 0 0 0 0 63 192 0 0 0 0 0 0 0 0 0 0 65 24 0 0]
