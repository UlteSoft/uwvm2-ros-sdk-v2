const obs = @import("trossen");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_temps(data, 1) != 41) @trap();
    if (obs.read_temps(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_temps(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
