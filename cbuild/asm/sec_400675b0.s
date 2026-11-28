/* sec_400675b0: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400675b0, "ax", %progbits
/* ---- asm/func_40068134.s */
    .syntax unified
    .arm
    .global mmc_read_csd_cid
    .type mmc_read_csd_cid, %function
mmc_read_csd_cid:  /* 0x40068134 */
.Lstart_40068134:
    push {r4, r5, r6, r7, r8, sb, sl, fp, lr}  /* 40068134 */
    mov r5, r1  /* 40068138 */
    ldr r7, .Lp_40068de0  /* 4006813c */
    mov r4, r0  /* 40068140 */
    sub sp, sp, #0x1c  /* 40068144 */
    mov r0, #7  /* 40068148 */
    ldr r1, [r7]  /* 4006814c */
    mov r6, r2  /* 40068150 */
    str r0, [sp, #4]  /* 40068154 */
    mov r3, #9  /* 40068158 */
    mov r2, #0  /* 4006815c */
    mov r0, r4  /* 40068160 */
    str r1, [sp]  /* 40068164 */
    mov r1, r5  /* 40068168 */
    bl mmc_cmd  /* 4006816c */
    ldr r0, [r5, #0x18]  /* 40068170 */
    add r8, sp, #8  /* 40068174 */
    str r0, [sp, #8]  /* 40068178 */
    ldr r1, [r5, #0x14]  /* 4006817c */
    ldr ip, [sp, #8]  /* 40068180 */
    str r1, [r8, #4]  /* 40068184 */
    ldr r0, [r5, #0x10]  /* 40068188 */
    tst ip, #192, #8  /* 4006818c */
    str r0, [r8, #8]  /* 40068190 */
    ldr r2, [r5, #0xc]  /* 40068194 */
    str r2, [r8, #0xc]  /* 40068198 */
    beq .L400681cc  /* 4006819c */
    ldr r2, .Lp_40068de4  /* 400681a0 */
    ldr r3, [r2]  /* 400681a4 */
    cmp r3, #3  /* 400681a8 */
    beq .L400681cc  /* 400681ac */
    mov ip, #252, #18  /* 400681b0 */
    and r1, ip, r1, lsl #16  /* 400681b4 */
    orr r0, r1, r0, lsr #16  /* 400681b8 */
    add r2, r0, #1  /* 400681bc */
    lsl r0, r2, #9  /* 400681c0 */
    lsl r1, r0, #1  /* 400681c4 */
    b .L4006820c  /* 400681c8 */
.L400681cc:
    movw r3, #0xffc  /* 400681cc */
    mov r2, #1  /* 400681d0 */
    and r3, r3, r1, lsl #2  /* 400681d4 */
    lsr r1, r1, #0x10  /* 400681d8 */
    orr ip, r3, r0, lsr #30  /* 400681dc */
    lsr r0, r0, #0xf  /* 400681e0 */
    and sb, r0, #7  /* 400681e4 */
    and r3, r1, #0xf  /* 400681e8 */
    add sl, sb, #2  /* 400681ec */
    add lr, ip, #1  /* 400681f0 */
    lsl sl, r2, sl  /* 400681f4 */
    lsl r2, r2, r3  /* 400681f8 */
    mul fp, sl, lr  /* 400681fc */
    mul r1, r2, fp  /* 40068200 */
    lsr r0, r1, #0xa  /* 40068204 */
    lsr r1, r1, #9  /* 40068208 */
.L4006820c:
    str r0, [r6, #8]  /* 4006820c */
    mov r2, #7  /* 40068210 */
    str r1, [r6, #4]  /* 40068214 */
    ldr r0, .Lp_400683fc  /* 40068218 */
    str r1, [r0]  /* 4006821c */
    mov r1, #128, #30  /* 40068220 */
    str r1, [r6, #0xc]  /* 40068224 */
    mov r1, r5  /* 40068228 */
    ldr r3, [r7]  /* 4006822c */
    mov r0, r4  /* 40068230 */
    str r2, [sp, #4]  /* 40068234 */
    mov r2, #0  /* 40068238 */
    str r3, [sp]  /* 4006823c */
    mov r3, #0xa  /* 40068240 */
    bl mmc_cmd  /* 40068244 */
    ldr r0, [r5, #0x18]  /* 40068248 */
    str r0, [sp, #8]  /* 4006824c */
    ldr r2, [r5, #0x14]  /* 40068250 */
    str r2, [r8, #4]  /* 40068254 */
    mov r2, #5  /* 40068258 */
    ldr r0, [r5, #0x10]  /* 4006825c */
    str r0, [r8, #8]  /* 40068260 */
    ldr r1, [r5, #0xc]  /* 40068264 */
    ldr r0, [sp, #8]  /* 40068268 */
    str r1, [r8, #0xc]  /* 4006826c */
    add r1, r6, #0x30  /* 40068270 */
    lsr r3, r0, #0x18  /* 40068274 */
    add r0, sp, #0xc  /* 40068278 */
    strb r3, [r6, #0x10]  /* 4006827c */
.L40068280:
    ldrsb r3, [r0], #1  /* 40068280 */
    subs r2, r2, #1  /* 40068284 */
    strb r3, [r1], #1  /* 40068288 */
    bne .L40068280  /* 4006828c */
    add r0, r0, #0xa  /* 40068290 */
    add r1, r6, #0x50  /* 40068294 */
    mov r2, #4  /* 40068298 */
.L4006829c:
    ldrsb r3, [r0], #1  /* 4006829c */
    subs r2, r2, #1  /* 400682a0 */
    strb r3, [r1], #1  /* 400682a4 */
    bne .L4006829c  /* 400682a8 */
    ldr r0, .Lp_40068de8  /* 400682ac */
    bl dbg_printf  /* 400682b0 */
    ldr r1, [r6, #8]  /* 400682b4 */
    ldr r0, .Lp_40068dec  /* 400682b8 */
    bl dbg_printf  /* 400682bc */
    ldr r1, [r6, #4]  /* 400682c0 */
    ldr r0, .Lp_40068df0  /* 400682c4 */
    bl dbg_printf  /* 400682c8 */
    ldr r1, [r6, #0xc]  /* 400682cc */
    ldr r0, .Lp_40068df4  /* 400682d0 */
    bl dbg_printf  /* 400682d4 */
    add sp, sp, #0x1c  /* 400682d8 */
    pop {r4, r5, r6, r7, r8, sb, sl, fp, pc}  /* 400682dc */
    .size mmc_read_csd_cid, . - mmc_read_csd_cid
/* literals of mmc_switch_hs (linked from C) read by the assembly around it */
    .balign 4
.Lp_400683fc:
    .word 0x42e68cc0
/* literals of mmc_card_init (linked from C) read by the assembly around it */
    .balign 4
.Lp_40068de0:
    .word 0x42e68cbc
.Lp_40068de4:
    .word 0x42e68cb8
.Lp_40068de8:
    .word d_4008edfc
.Lp_40068dec:
    .word d_4008e0d8
.Lp_40068df0:
    .word d_4008db80
.Lp_40068df4:
    .word d_4008e0f4
