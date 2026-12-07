const obs = @import("realman");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x01, 0x02,
    0x02
};
fn check(data: []const u8) void {
    if (obs.read_joint_error(data, 1) != 258) @trap();
    if (obs.read_joint_error(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_joint_error(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_dof(data) != 2) @trap();
    if (obs.read_dof(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
