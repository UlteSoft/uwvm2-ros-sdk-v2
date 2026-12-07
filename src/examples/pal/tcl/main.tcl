source [file join [file dirname [info script]] uwrosv2 platform pal observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 3]} { error "charge_state" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 1 0] ne [list 0 0 135 66]} { error "battery_percentage" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 1 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
