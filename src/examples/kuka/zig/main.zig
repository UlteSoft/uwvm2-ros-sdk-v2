const obs = @import("kuka");
const sample = obs.sample_frame;
const big_sample = [_]u8{
    0x00, 0x00, 0x00, 0x00, 0x00, 0x02, 0x01, 0x00, 0x00, 0x00, 0x00, 0x03,
    0x00
};
fn check(data: []const u8) void {
    if (obs.read_cycle_time(data) != 2) @trap();
    if (obs.read_cycle_time(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_drives_powered(data) != true) @trap();
    if (obs.read_drives_powered(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_guard_stop(data) != false) @trap();
    if (obs.read_guard_stop(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_operation_mode(data) != 3) @trap();
    if (obs.read_operation_mode(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    check(&big_sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
