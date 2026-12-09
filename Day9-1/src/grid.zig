const std = @import("std");
const Allocator = std.mem.Allocator;

const Grid = @This();
const Connections = @import("connections.zig");

width: u8,
height: u8,
array: []u8,

pub fn getAt(self: Grid, x: u8, y: u8) u8 {
    return self.array[@as(usize, @intCast(x)) + @as(usize, @intCast(y)) * @as(usize, @intCast(self.width))];
}

pub fn getConsAt(self: Grid, x: u8, y: u8) Connections.ConFlags {
    return Connections.fromChar(self.getAt(x, y));
}

pub fn getBlockedAt(self: Grid, x: u8, y: u8) Connections.ConFlags {
    return Connections.blockedFromChar(self.getAt(x, y));
}

pub fn construct(allocator: Allocator, width: u8, height: u8) !Grid {
    return .{
        .width = width,
        .height = height,
        .array = try allocator.alloc(u8, @as(usize, @intCast(width)) * @as(usize, @intCast(height)))
    };
}

pub fn within(self: Grid, x: u8, y: u8) bool {
    return x >= 0 and y >= 0 and x < self.width and y < self.width;
}

pub fn connectionsTo(self: Grid, x: u8, y: u8) Connections.ConFlags {
    if (!self.within(x, y)) {
        return .{};
    }

    var cons: Connections.ConFlags = .{};

    if (x > 0 and self.getConsAt(x-1, y).right) {
        cons.left = true;
    }

    if (y > 0 and self.getConsAt(x, y-1).down) {
        cons.up = true;
    }

    if (x < self.width - 1 and self.getConsAt(x+1, y).left) {
        cons.right = true;
    }

    if (y < self.height - 1 and self.getConsAt(x, y+1).up) {
        cons.down = true;
    }

    return cons;
}

pub fn blockedFrom(self: Grid, x: u8, y: u8) Connections.ConFlags {
    if (!self.within(x, y)) {
        return Connections.all();
    }

    var cons = Connections.all();

    if (x > 0 and !self.getBlockedAt(x-1, y).right) {
        cons.left = false;
    }

    if (y > 0 and !self.getBlockedAt(x, y-1).down) {
        cons.up = false;
    }

    if (x < self.width - 1 and !self.getBlockedAt(x+1, y).left) {
        cons.right = false;
    }

    if (y < self.height - 1 and !self.getBlockedAt(x, y+1).up) {
        cons.down = false;
    }

    return cons;
}

pub fn prettyPrint(self: Grid) void {
    for (0..self.height) |y| {
        const i = y * self.width;
        std.debug.print("{s}\n", .{self.array[i..i+self.width]});
    }
}

fn baseTime(tile: u8) u64 {
    return switch (tile) {
        '|' => 2,
        '-' => 3,
        'F' => 5,
        '7' => 7,
        'L' => 11,
        'J' => 13,
        else => 0
    };
}

pub fn calcPrintTime(self: Grid) u64 {
    var result: u64 = 0;

    for (self.array, 0..) |tile, i| {
        const x = @as(u8, @intCast(i % self.width));
        const y = @as(u8, @intCast(i / self.width));

        const base = baseTime(tile);

        result += base * (1 + @as(u64, @intCast(y)) + 1000 * @as(u64, @intCast(x)));
    }

    return result;
}