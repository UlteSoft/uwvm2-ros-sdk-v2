source [file join [file dirname [info script]] uwrosv2 platform hello_robot observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 0 0 0 63]} { error "ax" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 0 0 24 65]} { error "az" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 3 0] ne [list 136 255]} { error "a0" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 8 0] ne [list 1 2 0 0]} { error "single_tap_count" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 8 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 10 0] ne [list 120 86 52 18]} { error "timestamp" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 10 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
