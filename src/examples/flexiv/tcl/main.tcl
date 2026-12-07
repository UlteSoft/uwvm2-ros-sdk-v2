source [file join [file dirname [info script]] uwrosv2 platform flexiv observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 6]} { error "pin" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 1]} { error "state" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 6 1]
