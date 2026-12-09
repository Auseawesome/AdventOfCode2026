//! By convention, root.zig is the root source file when making a library.
const std = @import("std");

pub fn bufferedPrint(string: []const u8) !void {
    const stdout_file = std.fs.File.stdout().deprecatedWriter();
    var bw = std.io.bufferedWriter(stdout_file);
    const stdout = bw.writer();

    try stdout.print("{s}\n", .{string});

    try bw.flush();
}