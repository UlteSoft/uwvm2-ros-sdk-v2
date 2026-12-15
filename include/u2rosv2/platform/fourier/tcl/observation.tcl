namespace eval ::uwrosv2_obs {
    variable layout [list {8 1 0} {4 1 2} {8 -1 0} {8 -1 0} {8 3 0} {8 3 0} {8 4 0} {8 1 0} {8 1 0} {8 3 0} {8 3 0}]
    variable lcm {74 190 197 47 23 237 209 31}
    proc u32 {b o big} {
        set b0 [lindex $b $o]; set b1 [lindex $b [expr {$o+1}]]; set b2 [lindex $b [expr {$o+2}]]; set b3 [lindex $b [expr {$o+3}]]
        if {$big} { return [expr {wide($b0)*16777216 + wide($b1)*65536 + wide($b2)*256 + wide($b3)}] }
        return [expr {wide($b0) + wide($b1)*256 + wide($b2)*65536 + wide($b3)*16777216}]
    }
    proc valid_utf8 {b start slen forbid_nul} {
        set i 0
        while {$i < $slen} {
            set c [lindex $b [expr {$start + $i}]]
            if {![string is integer -strict $c] || $c < 0 || $c > 255} { return 0 }
            if {$c < 0x80} {
                if {$forbid_nul && $c == 0} { return 0 }
                incr i
            } elseif {$c >= 0xc2 && $c <= 0xdf} {
                if {$i + 2 > $slen || ([lindex $b [expr {$start + $i + 1}]] & 0xc0) != 0x80} { return 0 }
                incr i 2
            } elseif {$c >= 0xe0 && $c <= 0xef} {
                if {$i + 3 > $slen} { return 0 }
                set b1 [lindex $b [expr {$start + $i + 1}]]
                if {($b1 & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 2}]] & 0xc0) != 0x80} { return 0 }
                if {($c == 0xe0 && $b1 < 0xa0) || ($c == 0xed && $b1 >= 0xa0)} { return 0 }
                incr i 3
            } elseif {$c >= 0xf0 && $c <= 0xf4} {
                if {$i + 4 > $slen} { return 0 }
                set b1 [lindex $b [expr {$start + $i + 1}]]
                if {($b1 & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 2}]] & 0xc0) != 0x80 || ([lindex $b [expr {$start + $i + 3}]] & 0xc0) != 0x80} { return 0 }
                if {($c == 0xf0 && $b1 < 0x90) || ($c == 0xf4 && $b1 > 0x8f)} { return 0 }
                incr i 4
            } else { return 0 }
        }
        return 1
    }
    proc project_bytes {data len fmt wanted index {loc {}}} {
        variable layout; variable lcm
        if {$index < 0 || $len < 0 || $len > [llength $data]} { return {} }
        set cdr [expr {($fmt == 1) || ($fmt == 3 && $len != 32)}]
        set big [expr {$fmt == 2}]; set prefix 0; set tail 0
        if {$cdr} {
            if {$len < 4 || [lindex $data 0] != 0 || [lindex $data 1] > 1 || [lindex $data 2] != 0 || [lindex $data 3] > 3} { return {} }
            set big [expr {[lindex $data 1] == 0}]; set prefix 4; set tail [lindex $data 3]
        } elseif {$fmt == 2} {
            if {$len < 8 || [lrange $data 0 7] ne $lcm} { return {} }
            set prefix 8
        }
        set blen [expr {$len - $prefix}]; set off 0; set saved 0; set found {}; set has_found 0; set j 0
        foreach f $layout {
            lassign $f fw fr fk; set count 0
            if {$fw ni {0 1 2 4 8}} { return {} }
            if {$fr > 0} { set count $fr } elseif {$fr == 0} {
                set pad [expr {$cdr ? ((4 - ($off % 4)) % 4) : 0}]
                if {$pad + 4 > $blen - $off} { return {} }
                incr off $pad; set count [u32 $data [expr {$prefix + $off}] $big]; incr off 4
                if {$count > 0x7fffffff} { return {} }
            } elseif {$fr == -1} { set count $saved } else {
                if {$fw == 0 || $fr < -32767} { return {} }
                set stride [expr {(-1 - $fr) * $fw}]
                if {$stride <= 0 || ($blen - $off) % $stride != 0} { return {} }
                set count [expr {($blen - $off) / $fw}]
            }
            if {$fw == 0} {
                for {set s 0} {$s < $count} {incr s} {
                    set pad [expr {$cdr ? ((4 - ($off % 4)) % 4) : 0}]
                    if {$pad + 4 > $blen - $off} { return {} }
                    incr off $pad; set slen [u32 $data [expr {$prefix + $off}] $big]; incr off 4
                    if {$slen > $blen - $off} { return {} }
                    if {$cdr} {
                        if {$slen == 0 || [lindex $data [expr {$prefix + $off + $slen - 1}]] != 0 || ![valid_utf8 $data [expr {$prefix + $off}] [expr {$slen - 1}] 1]} { return {} }
                    } elseif {![valid_utf8 $data [expr {$prefix + $off}] $slen 0]} { return {} }
                    incr off $slen
                }
                incr j; continue
            }
            if {$count > 0} {
                set pad [expr {$cdr ? (($fw - ($off % $fw)) % $fw) : 0}]
                if {$pad > $blen - $off || $count > ($blen - $off - $pad) / $fw} { return {} }
                incr off $pad; set base [expr {$prefix + $off}]; incr off [expr {$count * $fw}]
                if {$fk == 2} { if {$fw != 4} { return {} }; set saved [u32 $data $base $big]; if {$saved > 0x7fffffff} { return {} } } elseif {$fk == 1} {
                    for {set k 0} {$k < $count * $fw} {incr k} { if {[lindex $data [expr {$base + $k}]] > 1} { return {} } }
                }
                if {$j == $wanted && $index < $count} {
                    set slice [lrange $data [expr {$base + $index * $fw}] [expr {$base + ($index + 1) * $fw - 1}]]
                    set found [expr {$big ? [lreverse $slice] : $slice}]; set has_found 1
                    if {$loc ne {}} { upvar 1 $loc here; set here [list [expr {$base + $index * $fw}] $big] }
                }
            }
            incr j
        }
        set left [expr {$blen - $off}]; set exp [expr {(4 - ($off % 4)) % 4}]
        if {!$has_found || $left != $tail || ($tail != 0 && $tail != $exp)} { return {} }
        return $found
    }
    variable sample [list 74 190 197 47 23 237 209 31 0 0 0 1 0 0 0 6 0 0 0 2 0 0 0 0 0 0 0 0 191 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 224 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 63 208 0 0 0 0 0 0 63 232 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0]
}
