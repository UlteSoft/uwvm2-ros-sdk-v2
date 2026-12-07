source [file join [file dirname [info script]] uwrosv2 platform agibot observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 0 0 0 0 0 0 224 63]} { error "position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 0] ne [list 0 0 0 0 0 0 208 191]} { error "velocity" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 3 0] ne [list 0 0 0 0 0 0 252 63]} { error "effort" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 0] ne [list 1 1]} { error "error_code" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 6 102 114 97 109 101 0 0 0 0 0 0 0 63 224 0 0 0 0 0 0 191 208 0 0 0 0 0 0 63 252 0 0 0 0 0 0 1 1]
