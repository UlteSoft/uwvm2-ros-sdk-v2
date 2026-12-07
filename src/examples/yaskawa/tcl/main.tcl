source [file join [file dirname [info script]] uwrosv2 platform yaskawa observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 3 4 0 0]} { error "number" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 0] ne [list 254 255 255 255]} { error "sub_code" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 3 0] ne [list 255 255 255 255]} { error "datetime_sec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 0] ne [list 232 3 0 0]} { error "datetime_nanosec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 0 0 4 3 0 0 0 6 102 114 97 109 101 0 0 0 255 255 255 254 255 255 255 255 0 0 3 232]
