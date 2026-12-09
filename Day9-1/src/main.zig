const std = @import("std");
const Day9_1 = @import("Day9_1");
const Grid = @import("grid.zig");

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

    var grid: Grid = try Grid.construct(allocator, width, height);
    defer allocator.free(grid.array);

    spliterator.reset();
    var pos: u8 = 0;
    while (spliterator.next()) |line| {
        @memcpy(grid.array[pos..pos+width], line);
        pos += width;
    }

    std.debug.print("{s}\n", .{grid.array});
}

const Connections = packed struct {
    right: bool = false,
    up: bool = false,
    left: bool = false,
    down: bool = false
};

// Bit pattern is right, up, left, down
pub fn connectionsToChar(cons: Connections) u8 {
    return switch (cons) {
        .{ .right = true, .up   = true } => 'L',
        .{ .right = true, .left = true } => '-',
        .{ .right = true, .down = true } => 'F',
        .{ .up    = true, .left = true } => 'J',
        .{ .up    = true, .down = true } => '|',
        .{ .left  = true, .down = true } => '7',
        .{} => '.',
        else   => "#"
    };
}

pub fn charToBits(char: u8) u4 {
    return switch (char) {
        'L'  => .{ .right = true, .up   = true },
        '-'  => .{ .right = true, .left = true },
        'F'  => .{ .right = true, .down = true },
        'J'  => .{ .up    = true, .left = true },
        '|'  => .{ .up    = true, .down = true },
        '7'  => .{ .left  = true, .down = true },
        else => .{}
    };
}

pub fn charToBlocked(char: u8) u4 {
    return switch (char) {
        'L'  => .{ .left  = true, .down = true },
        '-'  => .{ .up    = true, .down = true },
        'F'  => .{ .up    = true, .left = true },
        'J'  => .{ .right = true, .down = true },
        '|'  => .{ .right = true, .left = true },
        '7'  => .{ .right = true, .up   = true },
        '#'  => .{ .right = true, .up   = true, .left = true, .down = true },
        else => .{}
    };
}