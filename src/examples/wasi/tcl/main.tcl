source [file join [file dirname [info script]] uwrosv2 platform wasi observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 4]} { error "fs_filetype" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 1 0]} { error "fs_flags" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 4 0] ne [list 66 0 0 0 0 0 0 0]} { error "fs_rights_base" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 4 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 5 0] ne [list 1 0 0 0 1 0 0 0]} { error "fs_rights_inheriting" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 5 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
