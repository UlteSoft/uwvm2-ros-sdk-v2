const obs = @import("nvidia-isaac-ros");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x80
};
fn check(data: []const u8) void {
    if (obs.read_rank(data) != 2) @trap();
    if (obs.read_rank(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_dims(data, 1) != 640) @trap();
    if (obs.read_dims(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_dims(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
