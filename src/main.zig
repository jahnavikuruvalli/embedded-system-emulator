const std = @import("std");

const sim = @import("sim.zig");
const firmware = @import("firmware.zig");

const Firmware = firmware.Firmware;
const led_timer = firmware.led_timer;

pub fn main() void {
    var clock = sim.Clock.init();
    var led = sim.GpioPin.init();
    const timer = sim.Timer.init(&clock, 100);

    var timers = [_]sim.Timer{timer};
    var scheduler = sim.Scheduler.init(&clock, timers[0..]);

    var fw = Firmware.init(&clock, &timers[0], &led);
    led_timer.setup(&fw);

    var i: usize = 0;
    while (i < 5) : (i += 1) {
        scheduler.step(100);
        std.debug.print("LED = {any}\n", .{led.level});
    }
}
