.syntax unified
.global _start

_start:
    mov r0, #15         @ Load first number (15) into R0
    mov r1, #25         @ Load second number (25) into R1
    add r2, r0, r1      @ R2 = R0 + R1 (Result: 40, or 0x28 in hex)

start:
    b start             @ Infinite loop to stop execution cleanly

