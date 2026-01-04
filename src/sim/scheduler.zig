const Clock = @import("./clock.zig").Clock;
const Timer = @import("./timer.zig").Timer;

pub const Scheduler = struct {
    clock: *Clock,
    timers: []Timer,

    pub fn init(clock: *Clock, timers: []Timer) Scheduler {
        return Scheduler{
            .clock = clock,
            .timers = timers,
        };
    }

    pub fn step(self: *Scheduler, delta_ms: u64) void {
        // advance global time
        self.clock.tick(delta_ms);

        // update all timers deterministically
        for (self.timers) |*t| {
            t.update(self.clock);
        }
    }
};
