source [file join [file dirname [info script]] uwrosv2 platform universal_robots observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 3]} { error "status" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 3]
