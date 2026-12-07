source [file join [file dirname [info script]] uwrosv2 platform ros2 observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 0] ne [list 254 255 255 255]} { error "sec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 0] ne [list 0 163 225 17]} { error "nanosec" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 255 255 255 254 17 225 163 0]
