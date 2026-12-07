const obs = @import("leju");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_voltage(data) != 48750) @trap();
    if (obs.read_voltage(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_current(data) != -2100) @trap();
    if (obs.read_current(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_percentage(data) != 65) @trap();
    if (obs.read_percentage(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_temperatures(data, 1) != -3) @trap();
    if (obs.read_temperatures(data[0 .. data.len - 1], 1) != null) @trap();
    if (obs.read_temperatures(data, ~@as(usize, 0)) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
