const obs = @import("limx");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_estimate_height(data) != 0.625) @trap();
    if (obs.read_estimate_height(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_header_seq(data) != 524) @trap();
    if (obs.read_header_seq(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
