//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const mem = std.mem;

pub fn bufferedPrint(string: []const u8) !void {
    const stdout_file = std.fs.File.stdout().deprecatedWriter();
    var bw = std.io.bufferedWriter(stdout_file);
    const stdout = bw.writer();

    try stdout.print("{s}\n", .{string});

    try bw.flush();
}

pub fn concat(alloc: std.mem.Allocator, str1: []const u8, str2: []const u8) ![]const u8{
    const result = try std.fmt.allocPrint(alloc, "{s}{s}", .{str1, str2});

    return result;
}