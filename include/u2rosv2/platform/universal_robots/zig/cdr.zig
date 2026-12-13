//! Local XCDRv1 PLAIN_CDR codecs for the Universal Robots dashboard messages.
//! Decoded string slices borrow the immutable input frame. Writers use caller-provided storage.

pub const Endian = enum {
    big,
    little,
};

pub const Error = error{
    Encapsulation,
    Truncated,
    InvalidPadding,
    TrailingBytes,
    InvalidString,
    LengthOverflow,
    OutputTooSmall,
};

const Reader = struct {
    data: []const u8,
    pos: usize,
    order: Endian,
    tail: u8,

    fn frame(raw: []const u8) Error!Reader {
        if (raw.len < 4) return Error.Truncated;
        if (raw[0] != 0 or raw[1] > 1 or raw[2] != 0 or raw[3] > 3) return Error.Encapsulation;
        return .{
            .data = raw[4..],
            .pos = 0,
            .order = if (raw[1] == 0) .big else .little,
            .tail = raw[3],
        };
    }

    fn finish(self: Reader) Error!void {
        const tail: usize = self.tail;
        const pad = (0 -% self.pos) & 3;
        if (tail != 0 and tail != pad) return Error.InvalidPadding;
        const rem = self.data.len - self.pos;
        if (rem != 0 and rem != tail) return Error.TrailingBytes;
    }

    fn take(self: *Reader, count: usize) Error![]const u8 {
        const end = @addWithOverflow(self.pos, count);
        if (end[1] != 0) return Error.LengthOverflow;
        if (end[0] > self.data.len) return Error.Truncated;
        const slice = self.data[self.pos..end[0]];
        self.pos = end[0];
        return slice;
    }

    fn readUnsigned(self: *Reader, comptime U: type, comptime width: usize) Error!U {
        _ = try self.take((0 -% self.pos) & (width - 1));
        const bytes = try self.take(width);
        var v: U = 0;
        var i: usize = 0;
        while (i < width) : (i += 1) {
            const b = bytes[if (self.order == .big) width - 1 - i else i];
            if (width == 1) {
                v = b;
            } else {
                v |= (@as(U, b) << @intCast(8 * i));
            }
        }
        return v;
    }

    fn readField(self: *Reader, comptime F: type) Error!F {
        return switch (F) {
            u8 => self.readUnsigned(u8, 1),
            i8 => @bitCast(try self.readUnsigned(u8, 1)),
            u32 => self.readUnsigned(u32, 4),
            u64 => self.readUnsigned(u64, 8),
            []const u8 => blk: {
                const count_u32 = try self.readUnsigned(u32, 4);
                const count: usize = @as(usize, count_u32);
                if (count == 0) return Error.InvalidString;
                const raw = try self.take(count);
                if (raw[count - 1] != 0) return Error.InvalidString;
                break :blk raw[0 .. count - 1];
            },
            else => @compileError("unsupported UR dashboard CDR field type"),
        };
    }
};

const Writer = struct {
    out: ?[]u8,
    pos: usize,
    order: Endian,

    fn append(self: *Writer, bytes: []const u8) Error!void {
        const end = @addWithOverflow(self.pos, bytes.len);
        if (end[1] != 0) return Error.LengthOverflow;
        if (self.out) |buf| {
            if (end[0] > buf.len) return Error.OutputTooSmall;
            for (bytes, 0..) |b, idx| {
                buf[self.pos + idx] = b;
            }
        }
        self.pos = end[0];
    }

    fn writeUnsigned(self: *Writer, comptime U: type, comptime width: usize, value: U) Error!void {
        const pad = (0 -% self.pos) & (width - 1);
        const zeros = [_]u8{ 0, 0, 0, 0, 0, 0, 0 };
        try self.append(zeros[0..pad]);
        var bytes: [width]u8 = undefined;
        var i: usize = 0;
        while (i < width) : (i += 1) {
            const b: u8 = if (width == 1) @intCast(value) else @truncate(value >> @intCast(8 * i));
            bytes[if (self.order == .big) width - 1 - i else i] = b;
        }
        try self.append(bytes[0..]);
    }

    fn writeField(self: *Writer, comptime F: type, value: F) Error!void {
        switch (F) {
            u8 => try self.writeUnsigned(u8, 1, value),
            i8 => try self.writeUnsigned(u8, 1, @as(u8, @bitCast(value))),
            u32 => try self.writeUnsigned(u32, 4, value),
            u64 => try self.writeUnsigned(u64, 8, value),
            []const u8 => {
                if (value.len >= 0xffff_ffff) return Error.LengthOverflow;
                const count: u32 = @intCast(value.len + 1);
                try self.writeUnsigned(u32, 4, count);
                try self.append(value);
                const nul = [_]u8{0};
                try self.append(nul[0..]);
            },
            else => @compileError("unsupported UR dashboard CDR field type"),
        }
    }
};

pub fn decode(comptime T: type, frame: []const u8) Error!T {
    var cursor = try Reader.frame(frame);
    var value: T = undefined;
    inline for (@typeInfo(T).@"struct".fields) |f| {
        @field(value, f.name) = try cursor.readField(f.type);
    }
    try cursor.finish();
    return value;
}

pub fn encodedSize(value: anytype) Error!usize {
    const T = @TypeOf(value);
    var measure = Writer{ .out = null, .pos = 0, .order = .little };
    inline for (@typeInfo(T).@"struct".fields) |f| {
        try measure.writeField(f.type, @field(value, f.name));
    }
    const total = @addWithOverflow(measure.pos, @as(usize, 4));
    if (total[1] != 0) return Error.LengthOverflow;
    return total[0];
}

pub fn encode(value: anytype, order: Endian, out: []u8) Error!usize {
    const T = @TypeOf(value);
    const size = try encodedSize(value);
    if (out.len < size) return Error.OutputTooSmall;
    var cursor = Writer{ .out = out[4..size], .pos = 0, .order = order };
    inline for (@typeInfo(T).@"struct".fields) |f| {
        try cursor.writeField(f.type, @field(value, f.name));
    }
    out[0] = 0;
    out[1] = if (order == .little) 1 else 0;
    out[2] = 0;
    out[3] = 0;
    return size;
}
