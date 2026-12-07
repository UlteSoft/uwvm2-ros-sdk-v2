source [file join [file dirname [info script]] uwrosv2 platform agilex observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 0 0 0 0 0 96 82 64]} { error "soc" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 0 0 0 0 0 32 72 64]} { error "battery_voltage" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 3 0] ne [list 0 0 0 0 0 0 248 191]} { error "battery_current" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 3 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 5 0] ne [list 2]} { error "alarm_status_1" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 5 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
