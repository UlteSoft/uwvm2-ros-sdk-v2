const obs = @import("agilex");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_soc(data) != 73.5) @trap();
    if (obs.read_soc(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_battery_voltage(data) != 48.25) @trap();
    if (obs.read_battery_voltage(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_battery_current(data) != -1.5) @trap();
    if (obs.read_battery_current(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_alarm_status_1(data) != 2) @trap();
    if (obs.read_alarm_status_1(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
