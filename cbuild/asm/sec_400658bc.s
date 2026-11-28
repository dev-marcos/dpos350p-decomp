/* sec_400658bc: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.400658bc, "ax", %progbits
/* ---- asm/func_40065d04.s */
    .syntax unified
    .arm
    .global csi_set_fmt
    .type csi_set_fmt, %function
csi_set_fmt:  /* 0x40065d04 */
.Lstart_40065d04:
    push {r2, r4, r5, r6, r7, r8, sb, sl, fp, lr}  /* 40065d04 */
    mov fp, r0  /* 40065d08 */
    sub sp, sp, #0xb0  /* 40065d0c */
    ldrb r2, [r2, #1]  /* 40065d10 */
    mov r4, #0  /* 40065d14 */
    ldr r0, [sp, #0xb0]  /* 40065d18 */
    str r2, [sp, #0x10]  /* 40065d1c */
    ldrb r7, [r0]  /* 40065d20 */
    ldrsb r0, [r0, #0x4c]  /* 40065d24 */
    cmp r0, #4  /* 40065d28 */
    beq .L40065d40  /* 40065d2c */
    cmp r0, #8  /* 40065d30 */
    beq .L40065d40  /* 40065d34 */
    cmp r0, #9  /* 40065d38 */
    bne .L40065d48  /* 40065d3c */
.L40065d40:
    mov r0, #1  /* 40065d40 */
    b .L40065d4c  /* 40065d44 */
.L40065d48:
    mov r0, #0  /* 40065d48 */
.L40065d4c:
    ldr ip, [sp, #0xb0]  /* 40065d4c */
    mov r1, #0  /* 40065d50 */
    str r4, [sp, #0x6c]  /* 40065d54 */
    str r4, [sp, #0x5c]  /* 40065d58 */
    ldr r3, [sp, #0xb0]  /* 40065d5c */
    ldr lr, [ip, #4]  /* 40065d60 */
    ldr r2, [sp, #0xb0]  /* 40065d64 */
    str lr, [sp, #0x9c]  /* 40065d68 */
    ldr ip, [r3, #8]  /* 40065d6c */
    lsr r0, ip, r0  /* 40065d70 */
    str r0, [sp, #0x8c]  /* 40065d74 */
    mov r0, fp  /* 40065d78 */
    ldr r3, [r2, #0x28]  /* 40065d7c */
    ldr r2, [r2, #0x24]  /* 40065d80 */
    bl csi_set_offset  /* 40065d84 */
    ldr r3, [sp, #0x10]  /* 40065d88 */
    cmp r3, #0  /* 40065d8c */
    beq .L40065e44  /* 40065d90 */
    add r1, sp, #0x24  /* 40065d94 */
    add r2, sp, #0x14  /* 40065d98 */
    str r3, [sp, #8]  /* 40065d9c */
    add r8, sp, #0x8c  /* 40065da0 */
    str r4, [sp, #0xc]  /* 40065da4 */
    str r1, [sp, #0x38]  /* 40065da8 */
    str r2, [sp, #0x34]  /* 40065dac */
.L40065db0:
    cmp r7, #0  /* 40065db0 */
    mov r6, #0  /* 40065db4 */
    mov r5, #0  /* 40065db8 */
    mov sb, #0  /* 40065dbc */
    beq .L40065e10  /* 40065dc0 */
    ldr sl, [sp, #0xc]  /* 40065dc4 */
.L40065dc8:
    add r0, sp, #0x4c  /* 40065dc8 */
    add r2, sp, #0x3c  /* 40065dcc */
    ldr r1, [r0, sl, lsl #2]  /* 40065dd0 */
    add r0, sp, #0x9c  /* 40065dd4 */
    ldr r3, [r2, sl, lsl #2]  /* 40065dd8 */
    add sb, sb, #1  /* 40065ddc */
    add r6, r1, r6  /* 40065de0 */
    mov r1, sl  /* 40065de4 */
    str r6, [sp]  /* 40065de8 */
    add r5, r3, r5  /* 40065dec */
    str r5, [sp, #4]  /* 40065df0 */
    ldr r3, [r8, sl, lsl #2]  /* 40065df4 */
    ldr r2, [r0, sl, lsl #2]  /* 40065df8 */
    mov r0, fp  /* 40065dfc */
    add sl, sl, #1  /* 40065e00 */
    bl csi_set_size  /* 40065e04 */
    cmp sb, r7  /* 40065e08 */
    blo .L40065dc8  /* 40065e0c */
.L40065e10:
    ldr r1, [sp, #0x34]  /* 40065e10 */
    str r5, [r1], #4  /* 40065e14 */
    ldr r3, [sp, #0x38]  /* 40065e18 */
    str r1, [sp, #0x34]  /* 40065e1c */
    str r6, [r3], #4  /* 40065e20 */
    ldr lr, [sp, #0xc]  /* 40065e24 */
    ldr r0, [sp, #8]  /* 40065e28 */
    add lr, r7, lr  /* 40065e2c */
    str r3, [sp, #0x38]  /* 40065e30 */
    str lr, [sp, #0xc]  /* 40065e34 */
    subs r1, r0, #1  /* 40065e38 */
    str r1, [sp, #8]  /* 40065e3c */
    bne .L40065db0  /* 40065e40 */
.L40065e44:
    ldr r1, [sp, #0x10]  /* 40065e44 */
    muls r0, r7, r1  /* 40065e48 */
    beq .L40065e8c  /* 40065e4c */
    add r1, sp, #0x4c  /* 40065e50 */
    add r2, sp, #0x7c  /* 40065e54 */
    add r3, sp, #0x3c  /* 40065e58 */
    add ip, sp, #0x6c  /* 40065e5c */
    add lr, sp, #0x5c  /* 40065e60 */
.L40065e64:
    ldr r5, [r1], #4  /* 40065e64 */
    subs r0, r0, #1  /* 40065e68 */
    ldr r6, [r2], #4  /* 40065e6c */
    ldr r8, [ip], #4  /* 40065e70 */
    mla r4, r6, r5, r4  /* 40065e74 */
    ldr sb, [lr], #4  /* 40065e78 */
    ldr r7, [r3], #4  /* 40065e7c */
    add sb, sb, r8  /* 40065e80 */
    mla r4, sb, r7, r4  /* 40065e84 */
    bne .L40065e64  /* 40065e88 */
.L40065e8c:
    ldr r1, [sp, #0xb0]  /* 40065e8c */
    mov r0, #0  /* 40065e90 */
    str r4, [r1, #0x50]  /* 40065e94 */
    add sp, sp, #0xb4  /* 40065e98 */
    pop {r4, r5, r6, r7, r8, sb, sl, fp, pc}  /* 40065e9c */
    .size csi_set_fmt, . - csi_set_fmt
