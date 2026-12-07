const obs = @import("abb");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_x(data) != 12.5) @trap();
    if (obs.read_x(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_y(data) != -2.75) @trap();
    if (obs.read_y(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_z(data) != 0.5) @trap();
    if (obs.read_z(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
