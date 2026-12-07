const obs = @import("booster");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xbf, 0xc0, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x41, 0x1c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_rpy(data, 1) != 0.25) @trap();
    if (obs.read_rpy(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_rpy(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_gyro(data, 1) != -1.5) @trap();
    if (obs.read_gyro(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_gyro(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_acc(data, 1) != 9.75) @trap();
    if (obs.read_acc(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_acc(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
