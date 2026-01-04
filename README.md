# Embedded System Emulator

A software-based emulator for bare-metal embedded firmware, designed to run
microcontroller-style firmware **without physical hardware**.

This project simulates core embedded peripherals (GPIO, timers, clock)
and provides a deterministic execution environment for testing,
debugging, and reasoning about firmware behavior.

The emulator is not a cycle-accurate hardware model.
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

> *Can we run real, bare-metal-style firmware logic unchanged,
> without a microcontroller, and still reason about correctness?*

---

## Design Goals

- Run embedded firmware logic **without modification**
- Deterministic execution (no hidden timing)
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

- **Clock**
  - global monotonic time source
  - fixed tick resolution

- **GPIO**
  - configurable input/output pins
  - explicit state transitions
  - observable pin history

- **Timers**
  - periodic and one-shot timers
  - callback-based interrupt simulation

- **Event Loop**
  - deterministic execution
  - no blocking delays
  - firmware progresses only through events

Interrupts are modeled as scheduled callbacks.
There is no preemption; all execution is explicit and inspectable.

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

can be **compiled and executed inside the emulator with minimal or no changes**.

---

## Project Structure

```

embedded-system-emulator/
├── sim/
│   ├── clock.zig        # global time source
│   ├── gpio.zig         # GPIO pin model
│   ├── timer.zig        # timer + interrupt model
│   ├── scheduler.zig   # event loop
│   └── sim.zig          # simulator entry point
├── firmware/
│   └── led_timer/
│       ├── main.zig     # example firmware (unchanged logic)
│       └── firmware.zig
├── docs/
│   └── design.md        # design rationale and invariants
└── README.md

```

The `sim/` directory contains **all simulation logic**.
The `firmware/` directory contains firmware that is unaware it is being simulated.

---

## Example: LED Timer Firmware

The included example firmware:
- configures a GPIO pin
- registers a periodic timer
- toggles the pin every fixed interval

This is functionally identical to firmware that would run on
a real microcontroller using a hardware timer interrupt.

The simulator logs GPIO transitions, allowing verification
without hardware.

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
- jitter and clock drift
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
