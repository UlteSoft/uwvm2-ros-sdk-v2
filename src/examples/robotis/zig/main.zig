const obs = @import("robotis");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_bumper(data) != 3) @trap();
    if (obs.read_bumper(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_left_encoder(data) != -105) @trap();
    if (obs.read_left_encoder(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_right_encoder(data) != 300) @trap();
    if (obs.read_right_encoder(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_battery(data) != 12.25) @trap();
    if (obs.read_battery(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
