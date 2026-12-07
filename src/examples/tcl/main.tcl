source [file join [file dirname [info script]] telemetry.tcl]
set summary [telemetry::summarize {12 8 -3 7}]
if {$summary ne {4 24}} {error "unexpected summary: $summary"}
puts $summary
