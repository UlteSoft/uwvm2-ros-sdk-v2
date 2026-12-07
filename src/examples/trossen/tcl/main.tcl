source [file join [file dirname [info script]] uwrosv2 platform trossen observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 1] ne [list 41 0 0 0]} { error "temps" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
