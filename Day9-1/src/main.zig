const std = @import("std");
const Day9_1 = @import("Day9_1");

pub fn main() !void {
    var gpa: std.heap.DebugAllocator(.{}) = .init;
    const allocator = gpa.allocator();

    try Day9_1.bufferedPrint(try Day9_1.concat(allocator, "Hello", " World"));
}