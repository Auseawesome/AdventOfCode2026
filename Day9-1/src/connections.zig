pub const ConFlags = packed struct {
    right: bool = false,
    up: bool = false,
    left: bool = false,
    down: bool = false,

    pub fn toChar(self: ConFlags) u8 {
        return switch (self) {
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

    pub fn flagSum(self: ConFlags) u3 {
        return @as(u3, @intCast(@intFromBool(self.right)))
             + @as(u3, @intCast(@intFromBool(self.up)))
             + @as(u3, @intCast(@intFromBool(self.left)))
             + @as(u3, @intCast(@intFromBool(self.down)));
    }
};

pub fn all() ConFlags {
    return .{ .right = true, .up = true, .left = true, .down = true };
}

pub fn fromChar(char: u8) ConFlags {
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

pub fn blockedFromChar(char: u8) ConFlags {
    return switch (char) {
        'L'  => .{ .left  = true, .down = true },
        '-'  => .{ .up    = true, .down = true },
        'F'  => .{ .up    = true, .left = true },
        'J'  => .{ .right = true, .down = true },
        '|'  => .{ .right = true, .left = true },
        '7'  => .{ .right = true, .up   = true },
        '#'  => all(),
        else => .{}
    };
}