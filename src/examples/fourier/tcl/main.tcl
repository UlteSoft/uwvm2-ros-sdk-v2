source [file join [file dirname [info script]] uwrosv2 platform fourier observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 2 0 0] ne [list 6 0 0 0 1 0 0 0]} { error "timestamp" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 2 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 2 2 1] ne [list 0 0 0 0 0 0 192 191]} { error "q" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 2 2 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 2 3 1] ne [list 0 0 0 0 0 0 224 63]} { error "q_dot" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 2 3 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 2 7 0] ne [list 0 0 0 0 0 0 208 63]} { error "lf_touch" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 2 7 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 2 8 0] ne [list 0 0 0 0 0 0 232 63]} { error "rf_touch" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 2 8 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
