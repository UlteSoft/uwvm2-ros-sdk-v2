source [file join [file dirname [info script]] uwrosv2 platform nvidia-isaac-sim observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 5 0 0 0]} { error "clock_sec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 160 172 185 3]} { error "clock_nanosec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 5 3 185 172 160]
