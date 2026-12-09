const std = @import("std");
const Allocator = std.mem.Allocator;

width: u8,
height: u8,
array: []u8,

pub fn getAt(self: @This(), x: u8, y: u8) u8 {
    return self.array[x + y * self.width];
}

pub fn construct(allocator: Allocator, width: u8, height: u8) !@This() {
    return .{
        .width = width,
        .height = height,
        .array = try allocator.alloc(u8, width * height)
    };
}

pub fn within(self: @This(), x: u8, y: u8) bool {
    return x >= 0 and y >= 0 and x < self.width and y < self.width;
}