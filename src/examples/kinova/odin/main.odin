package main
import "wros:platform"
check :: proc(data: []u8) {
    v_feedback_id_identifier, ok_feedback_id_identifier := platform.read_feedback_id_identifier(data)
    if !ok_feedback_id_identifier || v_feedback_id_identifier != 1234 do panic("feedback_id_identifier")
    _, bad_feedback_id_identifier := platform.read_feedback_id_identifier(data[:len(data)-1])
    if bad_feedback_id_identifier do panic("trunc")
    v_jitter_comm, ok_jitter_comm := platform.read_jitter_comm(data)
    if !ok_jitter_comm || v_jitter_comm != 150 do panic("jitter_comm")
    _, bad_jitter_comm := platform.read_jitter_comm(data[:len(data)-1])
    if bad_jitter_comm do panic("trunc")
    v_voltage, ok_voltage := platform.read_voltage(data)
    if !ok_voltage || v_voltage != 47.5 do panic("voltage")
    _, bad_voltage := platform.read_voltage(data[:len(data)-1])
    if bad_voltage do panic("trunc")
    v_temperature_motor, ok_temperature_motor := platform.read_temperature_motor(data)
    if !ok_temperature_motor || v_temperature_motor != 42.25 do panic("temperature_motor")
    _, bad_temperature_motor := platform.read_temperature_motor(data[:len(data)-1])
    if bad_temperature_motor do panic("trunc")
}
main :: proc() {
    s := platform.SAMPLE_FRAME
    check(s[:])
}
