# SUSHiBITS One

SUSHiBITS One is an STM32 development board in an Arduino-compatible form
factor. This repository contains the KiCad designs for the v9 and v10 boards
and an STM32F103 firmware starting point.

## Board versions

Both designs use an STM32F103CB target microcontroller:

| Board | Design | USB interface |
| --- | --- | --- |
| One Pro v9.1 (r9p1) | [KiCad project](hardware/pro-v9/M193v9.kicad_pro) | Onboard STM32F042 running [dap042](https://github.com/SushiBits/dap042): CMSIS-DAP debugging and USB serial |
| One v10 | [KiCad project](hardware/one-v10/M193v10.kicad_pro) | USB-to-UART bridge; no onboard CMSIS-DAP debugger |

The [docs](docs) directory contains schematic PDFs for v9 and v10, including
the current [v9.1 (r9p1) schematic](docs/M193v9-r9p1.pdf) and the earlier
v9.0 schematic. The older v6 EAGLE design is available in the repository history.

## History

SUSHiBITS One is a project more than a decade in the making; the repository
history reaches back to 2017. An onboard USB-serial and CMSIS-DAP interface
appeared in the v4 development history, and the debugger was brought back in
the v6 EAGLE design. With One Pro v9.1, the onboard dap042 debugger finally
works on the hardware. One v10 takes a simpler approach, using USB-to-UART
instead of an onboard debugger.

## Firmware

The root firmware targets the STM32F103CB. It is currently a starting point:
`main()` initializes SysTick and repeatedly delays; despite the output filename,
it does not yet configure or blink an LED.

Clone with submodules, or initialize them in an existing checkout:

```sh
git clone --recurse-submodules https://github.com/SushiBits/SushiBitsOne.git
# In an existing checkout instead:
git submodule update --init --recursive
```

Building requires GNU Make, Python 3, and an Arm GNU toolchain providing
`arm-none-eabi-gcc` and `arm-none-eabi-objcopy`. From the repository root:

```sh
make          # sbone-blink.elf
make hex      # sbone-blink.ihx
make bin      # sbone-blink.bin
make size     # report memory usage
```

`make clean` removes build outputs; `make distclean` also removes generated
interrupt-handler headers.

## Debugging

The VS Code Cortex-Debug OpenOCD launch configuration uses
[share/dap042.cfg](share/dap042.cfg), which selects CMSIS-DAP and JTAG for the
STM32F103. It lets OpenOCD discover the probe. For v9, use the onboard dap042;
v10 needs a separate compatible debug probe. The J-Link launch configuration
contains machine-specific settings that may need adjustment.

If OpenOCD does not discover the v9 probe, the
[dap042 instructions](https://github.com/SushiBits/dap042#using-it-with-openocd) show how
to select its USB VID and PID explicitly. That document also covers building
the onboard probe firmware.

## Repository layout

- [hardware](hardware): KiCad schematics, boards, and projects.
- [docs](docs): schematic PDFs.
- [src](src), [include](include), and [Makefile](Makefile): target firmware.
- [contrib](contrib): platform support and third-party submodules, including
  the dap042 firmware.
- [share](share): OpenOCD configuration.

## License

The project is licensed under the [3-clause BSD license](LICENSE.md).
Third-party components may have their own licenses; see their source and
documentation.
