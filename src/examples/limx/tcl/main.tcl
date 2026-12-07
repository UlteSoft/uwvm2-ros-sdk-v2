source [file join [file dirname [info script]] uwrosv2 platform limx observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 4 0] ne [list 0 0 0 0 0 0 228 63]} { error "estimate_height" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 12 2 0 0]} { error "header_seq" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
