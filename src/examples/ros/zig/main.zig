const obs = @import("ros");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_x(data) != 0.5) @trap();
    if (obs.read_x(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_y(data) != -0.5) @trap();
    if (obs.read_y(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_z(data) != 0.5) @trap();
    if (obs.read_z(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_w(data) != 0.5) @trap();
    if (obs.read_w(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    check(sample[4..]);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
