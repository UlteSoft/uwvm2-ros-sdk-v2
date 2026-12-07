const obs = @import("boston_dynamics");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_x(data, 1) != -0.5) @trap();
    if (obs.read_x(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_x(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_y(data, 1) != 1.25) @trap();
    if (obs.read_y(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_y(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_z(data, 1) != 0.75) @trap();
    if (obs.read_z(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_z(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
