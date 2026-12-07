const std = @import("std");
const clap = @import("clap");
const builtin = @import("builtin");

extern "c" fn puts([*:0]const u8) c_int;

const Worker = struct {
    slot: usize,
    id: std.Thread.Id = 0,
    result: usize = 0,
};

threadlocal var local_count: usize = 9;

fn worker(state: *Worker, completed: *std.atomic.Value(usize)) void {
    local_count += state.slot;
    state.result = local_count;
    state.id = std.Thread.getCurrentId();
    _ = completed.fetchAdd(1, .seq_cst);
}

fn runWorkers() bool {
    var completed = std.atomic.Value(usize).init(0);
    var states = [_]Worker{ .{ .slot = 1 }, .{ .slot = 2 }, .{ .slot = 3 } };
    var children: [states.len]std.Thread = undefined;
    var started: usize = 0;
    for (&states, &children) |*state, *child| {
        child.* = std.Thread.spawn(.{}, worker, .{ state, &completed }) catch {
            for (children[0..started]) |t| t.join();
            return false;
        };
        started += 1;
    }
    for (children) |t| t.join();
    for (states, 0..) |state, index| {
        if (state.result != 9 + state.slot or state.id == std.Thread.getCurrentId()) return false;
        for (states[0..index]) |other| if (state.id == other.id) return false;
    }
    return completed.load(.seq_cst) == states.len and local_count == 9;
}

pub fn main() u8 {
    const parameters = comptime clap.parseParamsComptime(
        \\-v, --verbose
        \\-n, --number <usize>...
        \\--name <str>
        \\
    );
    var iter = clap.args.SliceIterator{
        .args = &.{ "-vv", "--number=12", "-n", "30", "--name", "sensor" },
    };
    var parsed = clap.parseEx(clap.Help, &parameters, clap.parsers.default, &iter, .{
        .allocator = std.heap.page_allocator,
    }) catch return 1;
    defer parsed.deinit();
    if (parsed.args.verbose != 2 or parsed.args.number.len != 2) return 2;
    if (parsed.args.number[0] + parsed.args.number[1] != 42) return 3;
    if (!std.mem.eql(u8, parsed.args.name orelse return 4, "sensor")) return 5;
    var ts: std.c.timespec = undefined;
    if (std.c.clock_getres(std.c.CLOCK.MONOTONIC, &ts) != 0 or (ts.sec == 0 and ts.nsec == 0)) return 7;
    if (std.c.clock_gettime(std.c.CLOCK.REALTIME, &ts) != 0 or ts.sec <= 0) return 8;
    if (!builtin.single_threaded and !runWorkers()) return 9;
    if (puts("zig-clap verbose=2 number=42 name=sensor") < 0) return 6;
    return 0;
}
