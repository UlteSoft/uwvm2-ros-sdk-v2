source [file join [file dirname [info script]] uwrosv2 platform boston_dynamics observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 3] ne [list 0 0 0 191]} { error "x" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 3]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 4] ne [list 0 0 160 63]} { error "y" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 4]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 5] ne [list 0 0 64 63]} { error "z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 5]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
