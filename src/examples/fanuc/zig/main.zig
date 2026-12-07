const obs = @import("fanuc");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0xc0, 0x20, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x04, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbe, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02
};
fn check(data: []const u8) void {
    if (obs.read_force_x(data) != -2.5) @trap();
    if (obs.read_force_x(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_force_z(data) != 8.25) @trap();
    if (obs.read_force_z(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_moment_z(data) != -0.125) @trap();
    if (obs.read_moment_z(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_fs_type(data) != 2) @trap();
    if (obs.read_fs_type(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
