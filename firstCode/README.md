# ARM Assembly Practice (QEMU + GDB)

Bare-metal ARMv5 (`arm926ej-s`) assembly programming practice using the GNU ARM cross-toolchain, emulated on `qemu-system-arm` (`versatilepb`), and debugged step-by-step with `gdb-multiarch`.

## Prerequisites (Ubuntu / WSL)

Install the ARM assembler/linker, QEMU ARM emulator, and multi-architecture GDB:

```bash
sudo apt update
sudo apt install binutils-arm-none-eabi qemu-system-arm gdb-multiarch make
```

## Project Structure

- `sa.s` — ARMv5 assembly source file
- `Makefile` — Build, emulation, and debugging automation
- `.gitignore` — Excludes generated build artifacts (`*.o`, `*.elf`, `*.bin`)

## How to Build, Run, and Debug

### 1. Assemble and Link
Generates `sa.o`, `sa.elf` (with DWARF debug symbols loaded at `0x10000`), and raw binary `sa.bin`:
```bash
make comp
```

### 2. Start QEMU in Debug Mode (Terminal 1)
Launches the virtual `versatilepb` board with the CPU paused (`-S`) and a GDB server listening on TCP port `1234` (`-s`):
```bash
make start
```

### 3. Connect GDB and Step Through Code (Terminal 2)
Open a second terminal in the project directory and launch GDB:
```bash
make debug
```
Inside the GDB prompt:
```gdb
target remote :1234
layout asm
layout regs
si
info registers r0 r1 r2
```

### 4. Stop QEMU and GDB
- **From GDB:** Run `kill` (confirm with `y`) to terminate QEMU, then `quit` to exit GDB.
- **From QEMU terminal:** Press `Ctrl + A`, release both keys, then press `X`.

## Disassembly Inspection

To view the generated 32-bit ARM machine code encodings alongside your assembly instructions:
```bash
arm-none-eabi-objdump -d sa.elf
```
