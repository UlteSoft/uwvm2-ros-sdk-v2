source [file join [file dirname [info script]] uwrosv2 platform booster observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 1] ne [list 0 0 128 62]} { error "rpy" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 1] ne [list 0 0 192 191]} { error "gyro" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 1] ne [list 0 0 28 65]} { error "acc" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 0 62 128 0 0 0 0 0 0 0 0 0 0 191 192 0 0 0 0 0 0 0 0 0 0 65 28 0 0 0 0 0 0]
