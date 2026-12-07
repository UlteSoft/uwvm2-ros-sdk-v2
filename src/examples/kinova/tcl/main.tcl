source [file join [file dirname [info script]] uwrosv2 platform kinova observation.tcl]
proc check {d} {
    set n [llength $d]
    if {[::uwrosv2_obs::project_bytes $d $n 0 0 0] ne [list 210 4 0 0]} { error "feedback_id_identifier" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 0 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 2 0] ne [list 150 0 0 0]} { error "jitter_comm" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 2 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 7 0] ne [list 0 0 62 66]} { error "voltage" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 7 0]] != 0} { error "trunc" }
    if {[::uwrosv2_obs::project_bytes $d $n 0 8 0] ne [list 0 0 41 66]} { error "temperature_motor" }
    if {[llength [::uwrosv2_obs::project_bytes $d [expr {$n - 1}] 0 8 0]] != 0} { error "trunc" }
}
check $::uwrosv2_obs::sample
