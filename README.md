# Embedded System Emulator

A deterministic software emulator for bare-metal embedded firmware,
designed to run microcontroller-style firmware **without physical hardware**.

This project simulates a minimal embedded system (clock, GPIO, timers, scheduler)
and provides an explicit, inspectable execution model for testing, debugging,
and reasoning about firmware behavior.

This is **not** a cycle-accurate hardware model.
It is a **firmware validation and systems reasoning tool**.

---

## Motivation

Embedded firmware is traditionally validated by:
- flashing hardware
- observing LEDs
- probing with logic analyzers

This workflow is slow, hardware-dependent, and poorly suited for:
- repeatable testing
- failure injection
- architectural experimentation

This project exists to answer a simple question:

> **Can we run real, bare-metal-style firmware logic unchanged, without a microcontroller, and still reason about correctness?**

---

## Design Goals

- Run embedded firmware logic without modification
- Deterministic execution (no hidden timing or sleeps)
- Explicit modeling of time, GPIO, and interrupts
- No Arduino-style abstractions
- Clear separation between:
  - firmware logic
  - peripheral behavior
  - simulation engine

This emulator prioritizes **clarity and correctness over completeness**.

---

## Non-Goals

This project intentionally does **not** aim to be:
- a cycle-accurate MCU simulator
- a vendor-specific emulator (AVR, STM32, RP2040, etc.)
- a replacement for QEMU or hardware-in-the-loop testing
- a graphical simulator

If you need exact hardware timing or peripheral fidelity,
this project is the wrong tool.

---

## System Model

The emulator models a minimal embedded system consisting of:

### Clock
- global monotonic time source
- explicit, fixed tick advancement

### GPIO
- configurable input/output pins
- explicit state transitions
- observable pin state

### Timers
- periodic timers
- callback-based interrupt simulation
- context-aware handlers

### Scheduler
- deterministic event loop
- explicit time advancement
- no blocking delays
- firmware progresses only through events

Interrupts are modeled as **scheduled callbacks**.
There is **no preemption**; all execution is explicit and inspectable.

---

## Firmware Compatibility

Firmware written for this emulator is expected to follow
bare-metal design principles:

- non-blocking logic
- timer-driven behavior
- explicit state machines
- no OS dependencies

The intent is that firmware written for:
- real microcontrollers
- bare-metal environments
- cooperative schedulers

can be compiled and executed inside the emulator
with **minimal or no changes**.

Firmware is **unaware it is being simulated**.

---

## Project Structure

```

embedded-system-emulator/
├── src/
│   ├── main.zig            # simulator entry point
│   ├── sim.zig             # simulator public API
│   ├── firmware.zig        # firmware public API
│   ├── sim/
│   │   ├── clock.zig       # global time source
│   │   ├── gpio.zig        # GPIO pin model
│   │   ├── timer.zig       # timer + interrupt model
│   │   └── scheduler.zig  # deterministic event loop
│   └── firmware/
│       ├── firmware.zig    # firmware context definition
│       └── led_timer.zig   # example firmware module
├── build.zig
├── build.zig.zon
└── README.md

```

The `sim/` directory contains **all simulation logic**.
The `firmware/` directory contains firmware modules that are
**unaware they are being simulated**.

---

## Example: LED Timer Firmware

The included example firmware:
- registers a periodic timer
- toggles a GPIO pin on each timer interrupt

This is functionally identical to firmware that would run on
a real microcontroller using a hardware timer interrupt.

The simulator logs GPIO state transitions,
allowing verification without hardware.

---

## Determinism and Correctness

The emulator guarantees:
- deterministic execution order
- deterministic timing
- reproducible runs

Given the same firmware and initial state,
the simulator will always produce the same behavior.

This makes it suitable for:
- regression testing
- fault analysis
- architectural experiments

---

## Planned Extensions (Explicitly Out of Scope for v1)

These features are intentionally deferred:
- UART simulation
- I²C / SPI buses
- fault injection
- clock jitter and drift
- visualization
- multi-node simulation

They will only be added if they preserve clarity
and do not compromise determinism.

---

## Why This Project Exists

This project is part of a broader focus on
embedded systems correctness, testability, and architecture.

It serves as:
- a validation tool for bare-metal firmware
- a bridge between firmware and system simulation
- a foundation for future CPU / MCU experimentation

---

## License

MIT
