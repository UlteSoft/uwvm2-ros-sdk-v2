const obs = @import("nvidia-groot");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_eef_9d(data, 1) != 0.125) @trap();
    if (obs.read_eef_9d(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_eef_9d(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_gripper_position(data) != 0.75) @trap();
    if (obs.read_gripper_position(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_joint_position(data, 1) != -0.25) @trap();
    if (obs.read_joint_position(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_joint_position(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
