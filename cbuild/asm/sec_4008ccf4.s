/* sec_4008ccf4: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4008ccf4, "ax", %progbits
/* ---- asm/func_4008ccf4.s */
    .syntax unified
    .arm
    .global IRQ_Handler
    .type IRQ_Handler, %function
IRQ_Handler:  /* 0x4008ccf4 */
.Lstart_4008ccf4:
    stmdb sp!, {lr}  /* 4008ccf4 */
    push {r0, r1, r2, r3, ip}  /* 4008ccf8 */
    mrs r0, spsr  /* 4008ccfc */
    stmdb sp!, {r0}  /* 4008cd00 */
    cps #0x13  /* 4008cd04 */
    stmdb sp!, {lr}  /* 4008cd08 */
    bl irq_dispatch  /* 4008cd0c */
    ldm sp!, {lr}  /* 4008cd10 */
    cps #0x12  /* 4008cd14 */
    ldm sp!, {r0}  /* 4008cd18 */
    msr spsr_fsxc, r0  /* 4008cd1c */
    pop {r0, r1, r2, r3, ip}  /* 4008cd20 */
    ldm sp!, {lr}  /* 4008cd24 */
    subs pc, lr, #4  /* 4008cd28 */
    .size IRQ_Handler, . - IRQ_Handler
