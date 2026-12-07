source [file join [file dirname [info script]] uwrosv2 platform kuka observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 2]} { error "cycle_time" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 0] ne [list 1]} { error "drives_powered" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 0] ne [list 0]} { error "guard_stop" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 7 0] ne [list 3]} { error "operation_mode" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 7 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 2 1 0 0 0 0 3 0]
