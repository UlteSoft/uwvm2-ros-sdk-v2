const obs = @import("fourier");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_timestamp(data) != 4294967302) @trap();
    if (obs.read_timestamp(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_q(data, 1) != -0.125) @trap();
    if (obs.read_q(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_q(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_q_dot(data, 1) != 0.5) @trap();
    if (obs.read_q_dot(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_q_dot(data, ~@as(usize, 0)) != null) @trap();
    if (obs.read_lf_touch(data) != 0.25) @trap();
    if (obs.read_lf_touch(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_rf_touch(data) != 0.75) @trap();
    if (obs.read_rf_touch(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
