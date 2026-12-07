const obs = @import("hello_robot");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_ax(data) != 0.5) @trap();
    if (obs.read_ax(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_az(data) != 9.5) @trap();
    if (obs.read_az(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_a0(data) != -120) @trap();
    if (obs.read_a0(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_single_tap_count(data) != 513) @trap();
    if (obs.read_single_tap_count(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_timestamp(data) != 305419896) @trap();
    if (obs.read_timestamp(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
