.PHONY: comp start debug clean

comp:
	# 1. Assemble with debug symbols (-g) for ARM
	arm-none-eabi-as -mcpu=arm926ej-s -g sa.s -o sa.o

	# 2. Link into sa.elf (at address 0x10000 for the versatilepb board)
	arm-none-eabi-ld -Ttext=0x10000 sa.o -o sa.elf

	# 3. Generate the raw binary file (sa.bin)
	arm-none-eabi-objcopy -O binary sa.elf sa.bin

start:
	qemu-system-arm -M versatilepb -nographic -kernel sa.elf -S -s

debug:
	gdb-multiarch sa.elf -ex "target remote :1234" -ex "layout asm" -ex "layout regs"

clean:
	rm -f sa.o sa.elf sa.bin

# for gdb use the n for next and the quit for end
# for qemu use ctl+a after x to stop