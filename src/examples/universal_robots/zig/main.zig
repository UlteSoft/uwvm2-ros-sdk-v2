const ur = @import("universal_robots");
const frames = @import("frames.zig");
pub fn main() void {
    const info_le = ur.ProgramInformation.decode(&frames.little) catch @trap();
    const info_be = ur.ProgramInformation.decode(&frames.big) catch @trap();
    if (info_le.created_date != info_be.created_date or info_le.last_saved_date != info_be.last_saved_date) @trap();
    if (ur.ProgramInformation.decode(frames.little[0 .. frames.little.len - 1])) |_| @trap() else |_| {}
}
