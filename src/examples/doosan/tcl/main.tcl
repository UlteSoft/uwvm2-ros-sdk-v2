source [file join [file dirname [info script]] uwrosv2 platform doosan observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 2 0 0 0]} { error "level" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 0] ne [list 3 0 0 0]} { error "group" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 249 255 255 255]} { error "index" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
