pub const Level = enum {
    Low,
    High,
};

pub const GpioPin = struct {
    level: Level,

    pub fn init() GpioPin {
        return GpioPin{ .level = .Low };
    }

    pub fn write(self: *GpioPin, level: Level) void {
        self.level = level;
    }

    pub fn toggle(self: *GpioPin) void {
        self.level = if (self.level == .Low) .High else .Low;
    }
};
