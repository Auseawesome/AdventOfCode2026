pub const ConFlags = packed struct {
    right: bool = false,
    up: bool = false,
    left: bool = false,
    down: bool = false,

    pub fn toChar(self: ConFlags) u8 {
        if (self.right) {
            if (self.up) {
                return 'L';
            }
            if (self.left) {
                return '-';
            }
            if (self.down) {
                return 'F';
            }
        }
        if (self.up) {
            if (self.left) {
                return 'J';
            }
            if (self.down) {
                return '|';
            }
        }
        if (self.left) {
            if (self.down) {
                return '7';
            }
        }

        if (self.flagSum() == 0) {
            return '.';
        }

        return '#';
    }

    pub fn flagSum(self: ConFlags) u3 {
        return @as(u3, @intCast(@intFromBool(self.right)))
             + @as(u3, @intCast(@intFromBool(self.up)))
             + @as(u3, @intCast(@intFromBool(self.left)))
             + @as(u3, @intCast(@intFromBool(self.down)));
    }

    pub fn invert(self: ConFlags) ConFlags {
        return @as(ConFlags, @bitCast(~@as(u4, @bitCast(self))));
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