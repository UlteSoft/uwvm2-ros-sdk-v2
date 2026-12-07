source [file join [file dirname [info script]] uwrosv2 platform unitree observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 3 0] ne [list 85]} { error "soc" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 0] ne [list 30 251 255 255]} { error "current" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 5 0] ne [list 42 0]} { error "cycle" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 5 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 8 1] ne [list 140 15]} { error "cell_vol" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 8 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 0 85 255 255 251 30 0 42 0 0 0 0 0 0 15 140 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
