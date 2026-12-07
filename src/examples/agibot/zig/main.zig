const obs = @import("agibot");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d,
    0x65, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3f, 0xe0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xbf, 0xd0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xfc, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x01
};
fn check(data: []const u8) void {
    if (obs.read_position(data) != 0.5) @trap();
    if (obs.read_position(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_velocity(data) != -0.25) @trap();
    if (obs.read_velocity(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_effort(data) != 1.75) @trap();
    if (obs.read_effort(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_error_code(data) != 257) @trap();
    if (obs.read_error_code(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
