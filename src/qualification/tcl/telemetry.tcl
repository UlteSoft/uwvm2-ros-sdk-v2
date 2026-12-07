# Exercise three Tcllib packages on the same project files in native Tcl and WASIp1.
# Place modules/ from the pinned Tcllib checkout beside this script.
set root [file dirname [info script]]
foreach dir {csv base64 sha1} {
    lappend auto_path [file join $root modules $dir]
}
package require -exact csv 0.10
package require -exact base64 2.6.1
package require -exact sha256 1.0.6

proc equal {name actual expected} {
    if {$actual ne $expected} {
        error "$name returned [list $actual], expected [list $expected]"
    }
}
set bytes [binary decode hex 00017f80ffff1000]
equal base64 [base64::encode -maxlen 0 $bytes] AAF/gP//EAA=
equal binary [base64::decode AAF/gP//EAA=] $bytes
equal sha256 [sha2::sha256 -hex abc] ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
equal hmac [sha2::hmac -hex -key Jefe {what do ya want for nothing?}] \
    5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843

# The file API reads in chunks through fileevent/vwait, including the end-of-file notification.
set source [file join $root modules csv csv.tcl]
set expected 0747b76dcc049d2ac0c2d5c1ac6ce598b59c36c24a63ead6b680950b8cd1a676
equal file [sha2::sha256 -hex -filename $source -chunksize 997] $expected
set channel [open $source rb]
try {
    equal channel [sha2::sha256 -hex -channel $channel -chunksize 4091] $expected
} finally {
    close $channel
}
set label [encoding convertfrom utf-8 [binary decode hex e6b8a9e5baa62cf09f8c8d]]
set start [clock clicks -microseconds]
set state [sha2::SHA256Init]
for {set i 0} {$i < 16} {incr i} {
    set fields [list $i $label {say "ready"} "a\nb" "\t"]
    set row [csv::join $fields , \" always]
    equal "csv-$i" [csv::split -alternate $row] $fields
    set encoded [base64::encode -maxlen 0 [encoding convertto utf-8 $row]]
    equal "utf8-$i" [encoding convertfrom utf-8 [base64::decode $encoded]] $row
    sha2::SHA256Update $state "$encoded\n"
}
set digest [binary encode hex [sha2::SHA256Final $state]]
set elapsed [expr {[clock clicks -microseconds] - $start}]
equal pipeline $digest d796a945cdee536755e3a1a7bf78d325f464115bb3d02ca20e345fff8251c353
puts [list rows 16 sha256 $digest]
puts [list workload_us $elapsed]
