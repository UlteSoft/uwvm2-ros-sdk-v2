const obs = @import("yaskawa");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x04, 0x03, 0x00, 0x00, 0x00, 0x06,
    0x66, 0x72, 0x61, 0x6d, 0x65, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xfe,
    0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x03, 0xe8
};
fn check(data: []const u8) void {
    if (obs.read_number(data) != 1027) @trap();
    if (obs.read_number(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_sub_code(data) != -2) @trap();
    if (obs.read_sub_code(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_datetime_sec(data) != -1) @trap();
    if (obs.read_datetime_sec(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_datetime_nanosec(data) != 1000) @trap();
    if (obs.read_datetime_nanosec(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
