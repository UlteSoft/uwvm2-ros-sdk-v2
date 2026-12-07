namespace eval telemetry {
    proc summarize {samples} {
        if {![llength $samples]} {error "expected at least one sample"}
        set sum 0
        foreach sample $samples {incr sum $sample}
        return [list [llength $samples] $sum]
    }
}
