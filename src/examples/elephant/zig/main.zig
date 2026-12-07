const obs = @import("elephant");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_status(data) != true) @trap();
    if (obs.read_status(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_pin1(data) != -1) @trap();
    if (obs.read_pin1(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_pin2(data) != 2) @trap();
    if (obs.read_pin2(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
