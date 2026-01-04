pub const Clock = struct {
    time_ms: u64,

    pub fn init() Clock {
        return Clock{ .time_ms = 0 };
    }

    pub fn tick(self: *Clock, delta_ms: u64) void {
        self.time_ms += delta_ms;
    }

    pub fn now(self: *Clock) u64 {
        return self.time_ms;
    }
};
