const obs = @import("clearpath");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_state(data) != 3) @trap();
    if (obs.read_state(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
