const std = @import("std");
const Allocator = std.mem.Allocator;

const Grid = @This();
const Connections = @import("connections.zig");

width: u8,
height: u8,
array: []u8,

pub fn getAt(self: Grid, x: u8, y: u8) u8 {
    return self.array[x + y * self.width];
}

pub fn getConsAt(self: Grid, x: u8, y: u8) Connections.ConFlags {
    return Connections.fromChar(self.getAt(x, y));
}

pub fn construct(allocator: Allocator, width: u8, height: u8) !Grid {
    return .{
        .width = width,
        .height = height,
        .array = try allocator.alloc(u8, width * height)
    };
}

pub fn within(self: Grid, x: u8, y: u8) bool {
    return x >= 0 and y >= 0 and x < self.width and y < self.width;
}

pub fn connectionsTo(self: Grid, x: u8, y: u8) Connections.ConFlags {
    if (!self.within(x, y)) {
        return .{};
    }

    var cons: Connections = .{};

    if (x > 0 and self.getConsAt(x-1, y).right) {
        cons.left = true;
    }

    if (y > 0 and self.getConsAt(x, y-1).down) {
        cons.up = true;
    }

    if (x < self.width - 1 and self.getConsAt(x-1, y).left) {
        cons.right = true;
    }

    if (y < self.height - 1 and self.getConsAt(x, y-1).up) {
        cons.down = true;
    }

    return cons;
}