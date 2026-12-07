source [file join [file dirname [info script]] uwrosv2 platform fanuc observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 0 0 32 192]} { error "force_x" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 0] ne [list 0 0 4 65]} { error "force_z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 5 0] ne [list 0 0 0 190]} { error "moment_z" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 5 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 6 0] ne [list 2 0 0 0]} { error "fs_type" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 6 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 192 32 0 0 0 0 0 0 65 4 0 0 0 0 0 0 0 0 0 0 190 0 0 0 0 0 0 2]
