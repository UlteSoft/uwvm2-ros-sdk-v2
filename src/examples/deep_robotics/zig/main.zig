const obs = @import("deep_robotics");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x3e, 0x80, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0xbf, 0x40, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x3f, 0xc0, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x41, 0x18, 0x00, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_roll(data) != 0.25) @trap();
    if (obs.read_roll(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_yaw(data) != -0.75) @trap();
    if (obs.read_yaw(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_omega_z(data) != 1.5) @trap();
    if (obs.read_omega_z(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_acc_z(data) != 9.5) @trap();
    if (obs.read_acc_z(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
