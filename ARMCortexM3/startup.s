.syntax unified
.cpu cortex-m3
.thumb

/* Symbols defined in linker.ld */
.extern _estack
.extern main

/* 1. Vector Table (Placed at 0x00000000 by linker.ld) */
.section .vectors, "a", %progbits
.global vector_table
vector_table:
    .word _estack               /* 0x00: Initial Main Stack Pointer (MSP) */
    .word Reset_Handler         /* 0x04: Reset Handler (loaded into PC) */
    .word Default_Handler       /* 0x08: NMI Handler */
    .word Default_Handler       /* 0x0C: HardFault Handler */

/* 2. Reset Handler (First code executed by the CPU) */
.section .text
.global Reset_Handler
.thumb_func
Reset_Handler:
    /* Jump to C main() */
    bl main

    /* Trap CPU if main() ever returns */
loop_forever:
    b loop_forever

/* 3. Default Exception Handler */
.thumb_func
Default_Handler:
    b Default_Handler
