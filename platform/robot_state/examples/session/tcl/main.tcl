namespace eval ::wros_guest {
    while {[set status [connect 3985133563 8192]] == 11} {}
    if {$status != 0} { error "connect" }
    while {[set status [poll]] == 11} {}
    set ok [expr {$status == 0 && [size] > 0 && [byte_at 0] == 87 && [read 0 0 0] == 2.0}]
    while {[set status [disconnect]] == 11} {}
    if {!$ok || $status != 0 || [size] != 0} { error "session" }
}
