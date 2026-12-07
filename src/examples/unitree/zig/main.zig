const obs = @import("unitree");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x55, 0xff, 0xff, 0xfb, 0x1e,
    0x00, 0x2a, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x0f, 0x8c, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
    0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00
};
fn check(data: []const u8) void {
    if (obs.read_soc(data) != 85) @trap();
    if (obs.read_soc(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_current(data) != -1250) @trap();
    if (obs.read_current(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_cycle(data) != 42) @trap();
    if (obs.read_cycle(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_cell_vol(data, 1) != 3980) @trap();
    if (obs.read_cell_vol(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_cell_vol(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
