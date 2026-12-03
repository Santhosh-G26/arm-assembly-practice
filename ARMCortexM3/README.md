# Bare-Metal ARM Cortex-M3 Startup & C Abstraction Practice

Bare-metal ARMv7-M (`cortex-m3`) project demonstrating how a microcontroller boots from reset, initializes its Main Stack Pointer (`MSP`) via a hardware vector table, transitions from startup assembly into C, and how C statements abstract down to Thumb-2 assembly instructions and stack memory operations.

Emulated on `qemu-system-arm` (`lm3s6965evb`) and debugged step-by-step with `gdb-multiarch`.

## Prerequisites (Ubuntu / WSL)

Install the GNU ARM embedded toolchain, QEMU ARM emulator, and multi-architecture GDB:

```bash
sudo apt update
sudo apt install gcc-arm-none-eabi binutils-arm-none-eabi qemu-system-arm gdb-multiarch make
```

## Project Structure

- `startup.s` — Defines the Cortex-M vector table (initial `MSP` at `0x00000000`, `Reset_Handler` at `0x00000004`) and branches to `main()`
- `linker.ld` — Maps `FLASH` (`0x00000000`) and `SRAM` (`0x20000000`), places `.vectors` at the start of Flash, and defines `_estack` (`0x20010000`)
- `main.c` — Bare-metal C source file demonstrating local stack variables and arithmetic operations
- `Makefile` — Automates cross-compilation, QEMU launch, and GDB debugging with live C + assembly + register hooks

## How It Works Under the Hood

1. **Hardware Reset:** At power-on, QEMU's Cortex-M3 core reads word `0x00000000` (`_estack = 0x20010000`) into `MSP`/`SP` and loads word `0x00000004` (`Reset_Handler`) into `PC`.
2. **Startup Routine (`startup.s`):** `Reset_Handler` executes `bl main`, saving the return address in `LR` and transferring control to C.
3. **C Stack Frame Abstraction (`main.c`):** Compiling with `-O0` shows how C reserves stack space (`push {r7}`, `sub sp, #20`) in SRAM and translates C variables (`a`, `b`, `sum`) into `movs`, `str`, `ldr`, and `add` Thumb instructions.

## Build, Run, and Debug

### 1. Compile Firmware
Assembles `startup.s`, compiles `main.c`, links them using `linker.ld` into `firmware.elf`, and generates raw binary `firmware.bin`:
```bash
make comp
```

### 2. Start QEMU in Debug Mode (Terminal 1)
Launches the virtual `lm3s6965evb` board with the CPU halted at reset (`-S`) and GDB server active on port `1234` (`-s`):
```bash
make start
```

### 3. Connect GDB and Step Line-by-Line (Terminal 2)
Open a second terminal in this directory and start GDB:
```bash
make debug
```

GDB automatically displays the current C source line, next assembly instruction, and CPU registers on every step:
- **`si`** — Step one assembly instruction at a time (use once at startup to step into `main()`)
- **`n`** — Step one C source line at a time
- **`print sum`** — Inspect C variable values in SRAM
- **`x/8wx $sp`** — Inspect raw stack memory words in SRAM

### 4. Clean Exit
- **Inside GDB:** Run `kill` (confirm with `y`) to terminate QEMU, then `quit` to exit GDB.
- **From QEMU terminal:** Press `Ctrl + A`, release both keys, then press `X`.

## Binary Inspection Commands

- **Inspect the Vector Table in Flash (`0x00000000`):**
  ```bash
  arm-none-eabi-objdump -s -j .vectors firmware.elf
  ```
- **Disassemble C + Assembly Instructions:**
  ```bash
  arm-none-eabi-objdump -d -S firmware.elf
  ```
