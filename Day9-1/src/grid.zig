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

pub fn getBlockedAt(self: Grid, x: u8, y: u8) Connections.ConFlags {
    return Connections.blockedFromChar(self.getAt(x, y));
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