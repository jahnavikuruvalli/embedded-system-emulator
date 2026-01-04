const sim = @import("../sim.zig");

pub const Firmware = struct {
    clock: *sim.Clock,
    timer: *sim.Timer,
    led: *sim.GpioPin,

    pub fn init(
        clock: *sim.Clock,
        timer: *sim.Timer,
        led: *sim.GpioPin,
    ) Firmware {
        return Firmware{
            .clock = clock,
            .timer = timer,
            .led = led,
        };
    }
};
