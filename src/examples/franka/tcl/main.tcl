source [file join [file dirname [info script]] uwrosv2 platform franka observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 1 0 1] ne [list 0 0 0 0 0 0 240 191]} { error "position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 0 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 1 1] ne [list 0 0 0 0 0 0 240 63]} { error "desired_position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 1 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 2 1] ne [list 0 0 0 0 0 0 240 191]} { error "commanded_position" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 2 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 3 1] ne [list 0 0 0 0 0 0 176 191]} { error "commanded_velocity" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 3 1]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 1 4 1] ne [list 0 0 0 0 0 0 208 191]} { error "commanded_acceleration" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 1 4 1]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
check [list 0 0 0 0 63 242 0 0 0 0 0 0 191 240 0 0 0 0 0 0 191 232 0 0 0 0 0 0 63 240 0 0 0 0 0 0 63 208 0 0 0 0 0 0 191 240 0 0 0 0 0 0 63 160 0 0 0 0 0 0 191 176 0 0 0 0 0 0 63 192 0 0 0 0 0 0 191 208 0 0 0 0 0 0]
