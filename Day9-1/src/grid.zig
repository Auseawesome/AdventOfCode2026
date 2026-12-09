const std = @import("std");
const Allocator = std.mem.Allocator;

width: u8,
height: u8,
array: []u8,

pub fn getAt(x: u8, y: u8) u8 {
    return .array[x + y * .width];
}

pub fn construct(allocator: Allocator, width: u8, height: u8) !@This() {
    return .{
        .width = width,
        .height = height,
        .array = try allocator.alloc(u8, width * height)
    };
}