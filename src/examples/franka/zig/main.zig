const obs = @import("franka");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf2, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xe8, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xf0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xf0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xa0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xb0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_position(data, 1) != -1.0) @trap();
    if (obs.read_position(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_position(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_desired_position(data, 1) != 1.0) @trap();
    if (obs.read_desired_position(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_desired_position(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_commanded_position(data, 1) != -1.0) @trap();
    if (obs.read_commanded_position(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_commanded_position(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_commanded_velocity(data, 1) != -0.0625) @trap();
    if (obs.read_commanded_velocity(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_commanded_velocity(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_commanded_acceleration(data, 1) != -0.25) @trap();
    if (obs.read_commanded_acceleration(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_commanded_acceleration(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
