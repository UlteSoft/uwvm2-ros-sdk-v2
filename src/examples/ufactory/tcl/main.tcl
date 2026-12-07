source [file join [file dirname [info script]] uwrosv2 platform ufactory observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 1 0 0 0]} { error "digital_1" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 0] ne [list 0 0 0 0]} { error "digital_2" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 0 0 160 63]} { error "analog_1" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 3 0] ne [list 0 0 96 64]} { error "analog_2" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 3 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
