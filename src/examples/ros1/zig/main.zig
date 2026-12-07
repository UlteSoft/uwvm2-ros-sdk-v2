const obs = @import("ros1");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_data_sec(data) != 301) @trap();
    if (obs.read_data_sec(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_data_nsec(data) != 750000000) @trap();
    if (obs.read_data_nsec(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
