source [file join [file dirname [info script]] uwrosv2 platform leju observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 0] ne [list 110 190 0 0]} { error "voltage" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 204 247 255 255]} { error "current" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 5 0] ne [list 65]} { error "percentage" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 5 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 8 1] ne [list 253 255]} { error "temperatures" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 8 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
