const std = @import("std");
const Day9_1 = @import("Day9_1");
const Grid = @import("grid.zig");
const Connections = @import("connections.zig");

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

    std.debug.print("\n", .{});
    grid.prettyPrint();

    while (true) {
        if (fillGrid(grid) == 0) {
            break;
        }
    }

    std.debug.print("\n", .{});
    grid.prettyPrint();
    std.debug.print("{d}\n", .{grid.calcPrintTime()});
}

pub fn fillGrid(grid: Grid) u32 {
    var changesMade: u32 = 0;

    for (grid.array, 0..) |tile, i| {
        const x = @as(u8, @intCast(i % grid.width));
        const y = @as(u8, @intCast(i / grid.width));

        if (tile != '.') {
            continue;
        }

        const cons = grid.connectionsTo(x, y);

        if (cons.flagSum() == 2) {
            grid.array[i] = cons.toChar();
            changesMade += 1;
            continue;
        }

        const blocked = grid.blockedFrom(x, y);

        if (blocked.flagSum() == 2) {
            grid.array[i] = blocked.invert().toChar();
            changesMade += 1;
        }
    }

    return changesMade;
}