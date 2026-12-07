const obs = @import("flexiv");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x06, 0x01
};
fn check(data: []const u8) void {
    if (obs.read_pin(data) != 6) @trap();
    if (obs.read_pin(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_state(data) != true) @trap();
    if (obs.read_state(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
