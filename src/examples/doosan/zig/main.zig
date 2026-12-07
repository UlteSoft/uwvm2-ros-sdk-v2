const obs = @import("doosan");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_level(data) != 2) @trap();
    if (obs.read_level(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_group(data) != 3) @trap();
    if (obs.read_group(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_index(data) != -7) @trap();
    if (obs.read_index(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
