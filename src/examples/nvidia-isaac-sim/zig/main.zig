const obs = @import("nvidia-isaac-sim");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x05, 0x03, 0xb9, 0xac, 0xa0
};
fn check(data: []const u8) void {
    if (obs.read_clock_sec(data) != 5) @trap();
    if (obs.read_clock_sec(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_clock_nanosec(data) != 62500000) @trap();
    if (obs.read_clock_nanosec(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
