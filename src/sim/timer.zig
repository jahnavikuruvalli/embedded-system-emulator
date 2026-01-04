const Clock = @import("./clock.zig").Clock;

pub const Timer = struct {
    interval_ms: u64,
    next_fire: u64,

    ctx: ?*anyopaque,
    callback: ?*const fn (*anyopaque) void,

    pub fn init(
        clock: *Clock,
        interval_ms: u64,
    ) Timer {
        return Timer{
            .interval_ms = interval_ms,
            .next_fire = clock.now() + interval_ms,
            .ctx = null,
            .callback = null,
        };
    }

    pub fn register(
        self: *Timer,
        ctx: *anyopaque,
        callback: *const fn (*anyopaque) void,
    ) void {
        self.ctx = ctx;
        self.callback = callback;
    }

    pub fn update(self: *Timer, clock: *Clock) void {
        if (clock.now() >= self.next_fire) {
            if (self.callback) |cb| {
                cb(self.ctx.?);
            }
            self.next_fire += self.interval_ms;
        }
    }
};
