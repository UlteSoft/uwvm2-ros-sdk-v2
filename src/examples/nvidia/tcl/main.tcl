source [file join [file dirname [info script]] uwrosv2 platform nvidia observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 3 0] ne [list 120 86 52 18]} { error "left_ticks" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 0] ne [list 177 203 116 0]} { error "right_ticks" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 5 0] ne [list 5 0 0 0 1 0 0 0]} { error "encoder_timestamp" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 5 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 6 102 114 97 109 101 0 0 0 18 52 86 120 0 116 203 177 0 0 0 0 0 0 0 1 0 0 0 5]
