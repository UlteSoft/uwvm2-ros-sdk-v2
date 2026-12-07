const obs = @import("nvidia");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x06, 0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00,
    0x12, 0x34, 0x56, 0x78, 0x00, 0x74, 0xcb, 0xb1, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x05
};
fn check(data: []const u8) void {
    if (obs.read_left_ticks(data) != 305419896) @trap();
    if (obs.read_left_ticks(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_right_ticks(data) != 7654321) @trap();
    if (obs.read_right_ticks(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_encoder_timestamp(data) != 4294967301) @trap();
    if (obs.read_encoder_timestamp(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
