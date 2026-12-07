const obs = @import("ros2");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe, 0x11, 0xe1, 0xa3, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_sec(data) != -2) @trap();
    if (obs.read_sec(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_nanosec(data) != 300000000) @trap();
    if (obs.read_nanosec(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
