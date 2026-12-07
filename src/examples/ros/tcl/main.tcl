source [file join [file dirname [info script]] uwrosv2 platform ros observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 3 0 0] ne [list 0 0 0 0 0 0 224 63]} { error "x" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 3 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 3 1 0] ne [list 0 0 0 0 0 0 224 191]} { error "y" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 3 1 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 3 2 0] ne [list 0 0 0 0 0 0 224 63]} { error "z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 3 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 3 3 0] ne [list 0 0 0 0 0 0 224 63]} { error "w" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 3 3 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 63 224 0 0 0 0 0 0 191 224 0 0 0 0 0 0 63 224 0 0 0 0 0 0 63 224 0 0 0 0 0 0]
