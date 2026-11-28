/* sec_4006053c: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4006053c, "ax", %progbits
/* ---- asm/func_40061f10.s */
    .syntax unified
    .arm
    .global func_40061f10
    .type func_40061f10, %function
func_40061f10:  /* 0x40061f10 */
.Lstart_40061f10:
    push {r4, r5, r6, r7, r8, sb, sl, fp, lr}  /* 40061f10 */
    mvn r4, #0xfe  /* 40061f14 */
    ldr r0, .Lp_40062c88  /* 40061f18 */
    sub sp, sp, #4  /* 40061f1c */
    vpush {d8, d9, d10, d11, d12, d13, d14, d15}  /* 40061f20 */
    bic r4, r4, #0x7f00  /* 40061f24 */
    ldrb r1, [r0, #0x17]  /* 40061f28 */
    sub sp, sp, #0x18  /* 40061f2c */
    rsb r5, r4, #0  /* 40061f30 */
    cmp r1, #0  /* 40061f34 */
    bne .L400621d4  /* 40061f38 */
    ldr r6, .Lp_40062c8c  /* 40061f3c */
    ldrb r0, [r6, #4]  /* 40061f40 */
    cmp r0, #0  /* 40061f44 */
    beq .L400621d4  /* 40061f48 */
    vldr s28, [r6, #0xf8]  /* 40061f4c */
    mov r8, #2  /* 40061f50 */
    vmov r0, s28  /* 40061f54 */
    rsb r1, r8, #0  /* 40061f58 */
    vldr d11, .Lp_4006227c  /* 40061f5c */
    add r0, r0, r0, lsr #31  /* 40061f60 */
    add r7, r1, r0, asr #1  /* 40061f64 */
    cmp r7, #2  /* 40061f68 */
    bls .L40062048  /* 40061f6c */
    ldr sl, .Lp_40062b10  /* 40061f70 */
    vcvt.f64.s32 d9, s28  /* 40061f74 */
    ldrd r0, r1, [sl, #0x50]  /* 40061f78 */
    blx __aeabi_ul2d  /* 40061f7c */
    vmov d0, r0, r1  /* 40061f80 */
    ldrh r0, [sl, #0x20]  /* 40061f84 */
    vstr d0, [sp, #0x10]  /* 40061f88 */
    str r4, [sp, #4]  /* 40061f8c */
    vmov fp, s24  /* 40061f90 */
    vmov s16, r0  /* 40061f94 */
    str r5, [sp]  /* 40061f98 */
    ldr sb, .Lp_40062ee4  /* 40061f9c */
    vcvt.f64.u32 d8, s16  /* 40061fa0 */
    ldrd r4, r5, [sp, #8]  /* 40061fa4 */
.L40061fa8:
    vldr s29, [sb]  /* 40061fa8 */
    vcvt.f64.f32 d1, s29  /* 40061fac */
    vdiv.f64 d1, d1, d9  /* 40061fb0 */
    vldr d3, .Lp_4006232c  /* 40061fb4 */
    vldr d4, [sp, #0x10]  /* 40061fb8 */
    vldr d6, .Lp_40062334  /* 40061fbc */
    vldr d7, .Lp_400621e4  /* 40061fc0 */
    vmul.f64 d2, d1, d3  /* 40061fc4 */
    vdiv.f64 d2, d2, d8  /* 40061fc8 */
    vmul.f64 d4, d2, d4  /* 40061fcc */
    vdiv.f64 d5, d4, d6  /* 40061fd0 */
    vmul.f64 d0, d5, d7  /* 40061fd4 */
    vdiv.f64 d0, d0, d8  /* 40061fd8 */
    blx log10  /* 40061fdc */
    vmov.f64 d2, #2.000000e+01  /* 40061fe0 */
    ldr r1, [sp, #4]  /* 40061fe4 */
    vmul.f64 d12, d0, d2  /* 40061fe8 */
    vcvt.s32.f64 s2, d12  /* 40061fec */
    vmov sl, s2  /* 40061ff0 */
    cmp r1, sl  /* 40061ff4 */
    bge .L40062018  /* 40061ff8 */
    vmov r0, s29  /* 40061ffc */
    str sl, [sp, #4]  /* 40062000 */
    mov fp, r8  /* 40062004 */
    vmov.f64 d15, d12  /* 40062008 */
    blx __aeabi_f2lz  /* 4006200c */
    mov r4, r0  /* 40062010 */
    mov r5, r1  /* 40062014 */
.L40062018:
    ldr r0, [sp]  /* 40062018 */
    cmp sl, r0  /* 4006201c */
    bge .L4006202c  /* 40062020 */
    str sl, [sp]  /* 40062024 */
    vmov.f64 d10, d12  /* 40062028 */
.L4006202c:
    add r8, r8, #1  /* 4006202c */
    vadd.f64 d11, d11, d12  /* 40062030 */
    cmp r8, r7  /* 40062034 */
    add sb, sb, #4  /* 40062038 */
    blo .L40061fa8  /* 4006203c */
    strd r4, r5, [sp, #8]  /* 40062040 */
    vmov s24, fp  /* 40062044 */
.L40062048:
    vmov r0, s28  /* 40062048 */
    mvn r2, #3  /* 4006204c */
    vsub.f64 d1, d15, d10  /* 40062050 */
    mov r8, #2  /* 40062054 */
    add r1, r0, r0, lsr #31  /* 40062058 */
    vstr d15, [r6, #0x10]  /* 4006205c */
    vstr d10, [r6, #0x28]  /* 40062060 */
    mov sb, #0  /* 40062064 */
    add r2, r2, r1, asr #1  /* 40062068 */
    vmov s0, r2  /* 4006206c */
    vcvt.f64.s32 d0, s0  /* 40062070 */
    vdiv.f64 d0, d11, d0  /* 40062074 */
    vstr d1, [r6, #0x30]  /* 40062078 */
    vstr d0, [r6, #0x20]  /* 4006207c */
    ldrd r0, r1, [sp, #8]  /* 40062080 */
    blx __aeabi_l2d  /* 40062084 */
    vmov d0, r0, r1  /* 40062088 */
    vldr d1, [r6, #0x50]  /* 4006208c */
    vdiv.f64 d1, d0, d1  /* 40062090 */
    vmov r0, r1, d1  /* 40062094 */
    blx __aeabi_d2lz  /* 40062098 */
    ldr r2, [r6, #0xf8]  /* 4006209c */
    rsb r3, r8, #0  /* 400620a0 */
    add r2, r2, r2, lsr #31  /* 400620a4 */
    add r7, r3, r2, asr #1  /* 400620a8 */
    cmp r7, #2  /* 400620ac */
    bls .L4006210c  /* 400620b0 */
    ldr sl, .Lp_40062ee4  /* 400620b4 */
    vmov fp, s27  /* 400620b8 */
    vstr s26, [sp]  /* 400620bc */
    mov r4, r0  /* 400620c0 */
    mov r5, r1  /* 400620c4 */
.L400620c8:
    ldr r0, [sl]  /* 400620c8 */
    blx __aeabi_f2lz  /* 400620cc */
    cmp r5, r1  /* 400620d0 */
    bgt .L400620f4  /* 400620d4 */
    blt .L400620e4  /* 400620d8 */
    cmp r4, r0  /* 400620dc */
    bhs .L400620f4  /* 400620e0 */
.L400620e4:
    movs r0, sb  /* 400620e4 */
    mov fp, r8  /* 400620e8 */
    moveq sb, #1  /* 400620ec */
    streq r8, [sp]  /* 400620f0 */
.L400620f4:
    add r8, r8, #1  /* 400620f4 */
    add sl, sl, #4  /* 400620f8 */
    cmp r8, r7  /* 400620fc */
    blo .L400620c8  /* 40062100 */
    vldr s26, [sp]  /* 40062104 */
    vmov s27, fp  /* 40062108 */
.L4006210c:
    ldr r4, [r6, #0xf8]  /* 4006210c */
    add r2, r6, #68, #30  /* 40062110 */
    add r1, r4, r4, lsr #31  /* 40062114 */
    asr r0, r1, #1  /* 40062118 */
    vmov s0, r0  /* 4006211c */
    vcvt.f64.s32 d8, s0  /* 40062120 */
    ldrd r0, r1, [r2]  /* 40062124 */
    blx __aeabi_l2d  /* 40062128 */
    vmov d9, r0, r1  /* 4006212c */
    add r3, r6, #64, #30  /* 40062130 */
    ldrd r0, r1, [r3]  /* 40062134 */
    blx __aeabi_l2d  /* 40062138 */
    vcvt.f64.s32 d1, s26  /* 4006213c */
    ldr r4, [r6, #0xf8]  /* 40062140 */
    vmov d0, r0, r1  /* 40062144 */
    add r0, r6, #64, #30  /* 40062148 */
    vdiv.f64 d2, d1, d8  /* 4006214c */
    vmov.f64 d1, d0  /* 40062150 */
    vmov.f64 d4, #5.000000e-01  /* 40062154 */
    vmla.f64 d1, d2, d9  /* 40062158 */
    vcvt.f64.s32 d2, s27  /* 4006215c */
    vdiv.f64 d2, d2, d8  /* 40062160 */
    vmla.f64 d0, d2, d9  /* 40062164 */
    vstr d0, [r6, #0x40]  /* 40062168 */
    vadd.f64 d0, d1, d0  /* 4006216c */
    vstr d1, [r6, #0x38]  /* 40062170 */
    vmul.f64 d3, d0, d4  /* 40062174 */
    vstr d3, [r6, #0x48]  /* 40062178 */
    ldrd r0, r1, [r0]  /* 4006217c */
    blx __aeabi_l2d  /* 40062180 */
    vmov d8, r0, r1  /* 40062184 */
    add r1, r4, r4, lsr #31  /* 40062188 */
    vcvt.f64.s32 d0, s24  /* 4006218c */
    add r3, r6, #68, #30  /* 40062190 */
    asr r2, r1, #1  /* 40062194 */
    vmov s2, r2  /* 40062198 */
    vcvt.f64.s32 d1, s2  /* 4006219c */
    vdiv.f64 d9, d0, d1  /* 400621a0 */
    ldrd r0, r1, [r3]  /* 400621a4 */
    blx __aeabi_l2d  /* 400621a8 */
    vmov d2, r0, r1  /* 400621ac */
    vldr d0, [r6, #0x10]  /* 400621b0 */
    vmov.f64 d3, #2.000000e+01  /* 400621b4 */
    vdiv.f64 d1, d0, d3  /* 400621b8 */
    vmov.f64 d0, #1.000000e+01  /* 400621bc */
    vmla.f64 d8, d9, d2  /* 400621c0 */
    vcvt.s32.f64 s4, d8  /* 400621c4 */
    vstr s4, [r6, #8]  /* 400621c8 */
    blx pow  /* 400621cc */
    vstr d0, [r6, #0x18]  /* 400621d0 */
.L400621d4:
    add sp, sp, #0x18  /* 400621d4 */
    vpop {d8, d9, d10, d11, d12, d13, d14, d15}  /* 400621d8 */
    add sp, sp, #4  /* 400621dc */
    pop {r4, r5, r6, r7, r8, sb, sl, fp, pc}  /* 400621e0 */
.Lp_400621e4:
    .word 0x00000000  /* 400621e4 */
    .word 0x40540000  /* 400621e8 */
    .size func_40061f10, . - func_40061f10
/* literals of levels_plot_stats (linked from C) read by the assembly around it */
    .balign 4
.Lp_4006227c:
    .word 0x00000000
    .word 0x00000000
/* literals of levels_panel_a_stats (linked from C) read by the assembly around it */
    .balign 4
.Lp_4006232c:
    .word 0xe76c8b44
    .word 0x401ba9fb
.Lp_40062334:
    .word 0x00000000
    .word 0x408f4000
/* literals of levels_max_panel_draw (linked from C) read by the assembly around it */
    .balign 4
.Lp_40062b10:
    .word 0x40544e68
/* literals of levels_shade_draw (linked from C) read by the assembly around it */
    .balign 4
.Lp_40062c88:
    .word 0x42e68bb0
.Lp_40062c8c:
    .word 0x42e68668
/* literals of measure_setup (linked from C) read by the assembly around it */
    .balign 4
.Lp_40062ee4:
    .word 0x42d364bc
