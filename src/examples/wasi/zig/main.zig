const obs = @import("wasi");
const sample = obs.sample_frame;
fn check(data: []const u8) void {
    if (obs.read_fs_filetype(data) != 4) @trap();
    if (obs.read_fs_filetype(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_fs_flags(data) != 1) @trap();
    if (obs.read_fs_flags(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_fs_rights_base(data) != 66) @trap();
    if (obs.read_fs_rights_base(data[0 .. data.len - 1]) != null) @trap();
    if (obs.read_fs_rights_inheriting(data) != 4294967297) @trap();
    if (obs.read_fs_rights_inheriting(data[0 .. data.len - 1]) != null) @trap();
}
pub fn main() void {
    check(&sample);
    var out_buf: [sample.len]u8 = undefined;
    if (obs.encodeSample(&out_buf) != sample.len) @trap();
}
