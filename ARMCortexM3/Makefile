.PHONY: comp start debug clean

CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
CFLAGS  = -mcpu=cortex-m3 -mthumb -g -O0 -ffreestanding -nostdlib

comp:
	$(CC) $(CFLAGS) -c startup.s -o startup.o
	$(CC) $(CFLAGS) -c main.c -o main.o
	$(CC) $(CFLAGS) -T linker.ld startup.o main.o -o firmware.elf
	$(OBJCOPY) -O binary firmware.elf firmware.bin

start: comp
	qemu-system-arm -M lm3s6965evb -nographic -kernel firmware.elf -S -s

debug:
	gdb-multiarch firmware.elf \
	  -ex "set pagination off" \
	  -ex "target remote :1234" \
	  -ex "define hook-stop" \
	  -ex "list ." \
	  -ex "x/i $$pc" \
	  -ex "info registers r0 r1 r2 r3 r7 sp lr pc" \
	  -ex "end"

clean:
	rm -f *.o *.elf *.bin
