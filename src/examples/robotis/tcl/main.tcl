source [file join [file dirname [info script]] uwrosv2 platform robotis observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 4 0] ne [list 3]} { error "bumper" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 11 0] ne [list 151 255 255 255]} { error "left_encoder" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 11 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 12 0] ne [list 44 1 0 0]} { error "right_encoder" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 12 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 13 0] ne [list 0 0 68 65]} { error "battery" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 13 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
