const obs = @import("ufactory");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_digital_1(data) != 1) @trap();
    if (obs.read_digital_1(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_digital_2(data) != 0) @trap();
    if (obs.read_digital_2(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_analog_1(data) != 1.25) @trap();
    if (obs.read_analog_1(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_analog_2(data) != 3.5) @trap();
    if (obs.read_analog_2(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
