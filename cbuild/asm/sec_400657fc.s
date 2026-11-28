/* sec_400657fc: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400657fc, "ax", %progbits
/* ---- asm/func_400657fc.s */
    .syntax unified
    .arm
    .global func_400657fc
    .type func_400657fc, %function
func_400657fc:  /* 0x400657fc */
.Lstart_400657fc:
    push {r4, r5}  /* 400657fc */
    bic lr, lr, #1  /* 40065800 */
.L40065804:
    ldm lr!, {r4, r5, ip}  /* 40065804 */
    cmp r0, r4  /* 40065808 */
    cmpeq r1, r5  /* 4006580c */
    beq .L40065820  /* 40065810 */
    subs r2, r2, #1  /* 40065814 */
    bne .L40065804  /* 40065818 */
    ldr ip, [lr], #4  /* 4006581c */
.L40065820:
    pop {r4, r5}  /* 40065820 */
    add lr, lr, ip  /* 40065824 */
    bx lr  /* 40065828 */
    .size func_400657fc, . - func_400657fc
