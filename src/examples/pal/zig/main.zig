const obs = @import("pal");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_charge_state(data) != 3) @trap();
    if (obs.read_charge_state(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_battery_percentage(data) != 67.5) @trap();
    if (obs.read_battery_percentage(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
