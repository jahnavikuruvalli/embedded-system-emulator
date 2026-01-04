const Firmware = @import("firmware.zig").Firmware;

fn on_timer(ctx: *anyopaque) void {
    const fw: *Firmware = @ptrCast(@alignCast(ctx));
    fw.led.toggle();
}

pub fn setup(fw: *Firmware) void {
    fw.timer.register(
        fw,
        on_timer,
    );
}
