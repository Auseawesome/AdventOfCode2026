const std = @import("std");
const Day9_1 = @import("Day9_1");

const Grid = struct {
    width: u8,
    height: u8,
    array: []u8,

    pub fn getAt(x: u8, y: u8) u8 {
        return .array[x + y * .width];
    }
};

pub fn main() !void {
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    const allocator = gpa.allocator();

    const data = try std.fs.cwd().readFileAlloc(allocator, "data.txt", 1024*1024);

    try Day9_1.bufferedPrint(data);

    var spliterator = std.mem.splitSequence(u8, data, "\n");

    var height: u8 = 0;
    var width: u8 = 0;
    while (spliterator.next()) |line| {
        if (width == 0) {
            width = @intCast(line.len);
        }
        height += 1;
    }

    var grid: Grid = .{
        .width = width,
        .height = height,
        .array = try allocator.alloc(u8, width * height)
    };

    spliterator.reset();
    var pos: u8 = 0;
    while (spliterator.next()) |line| {
        @memcpy(grid.array[pos..pos+width], line);
        pos += width;
    }

    std.debug.print("{s}\n", .{grid.array});
}

// Bit pattern is right, up, left, down
pub fn bitsToChar(bits: u4) u8 {
    return switch (bits) {
        0b1100 => 'L',
        0b1010 => '-',
        0b1001 => 'F',
        0b0110 => 'J',
        0b0101 => '|',
        0b0011 => '7',
        0b0000 => '.',
        else   => "#"
    };
}

pub fn charToBits(char: u8) u4 {
    return switch (char) {
        'L'  => 0b1100,
        '-'  => 0b1010,
        'F'  => 0b1001,
        'J'  => 0b0110,
        '|'  => 0b0101,
        '7'  => 0b0011,
        else => 0b0000
    };
}

pub fn charToBlocked(char: u8) u4 {
    return switch (char) {
        'L'  => 0b0011,
        '-'  => 0b0101,
        'F'  => 0b0110,
        'J'  => 0b1001,
        '|'  => 0b1010,
        '7'  => 0b1100,
        '#'  => 0b1111,
        else => 0b0000
    };
}