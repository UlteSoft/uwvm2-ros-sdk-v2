const obs = @import("kinova");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_feedback_id_identifier(data) != 1234) @trap();
    if (obs.read_feedback_id_identifier(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_jitter_comm(data) != 150) @trap();
    if (obs.read_jitter_comm(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_voltage(data) != 47.5) @trap();
    if (obs.read_voltage(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_temperature_motor(data) != 42.25) @trap();
    if (obs.read_temperature_motor(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
