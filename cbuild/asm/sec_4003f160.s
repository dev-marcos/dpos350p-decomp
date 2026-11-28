/* sec_4003f160: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4003f160, "ax", %progbits
/* ---- asm/func_4003f2f4.s */
    .syntax unified
    .arm
    .global func_4003f2f4
    .type func_4003f2f4, %function
func_4003f2f4:  /* 0x4003f2f4 */
.Lstart_4003f2f4:
    push {r4, r5, r6, r7, r8, sb, sl, fp, lr}  /* 4003f2f4 */
    sub sp, sp, #8  /* 4003f2f8 */
    ldr r0, .Lp_40040110  /* 4003f2fc */
    ldrd r2, r3, [r0]  /* 4003f300 */
    ldr ip, .Lp_40040068  /* 4003f304 */
    ldrb r0, [ip, #0x1b1]  /* 4003f308 */
    ldr lr, [ip, #0x524]  /* 4003f30c */
    udiv r0, lr, r0  /* 4003f310 */
    umull r8, sb, r2, r0  /* 4003f314 */
    ldrb lr, [ip, #0x588]  /* 4003f318 */
    mla fp, r3, r0, sb  /* 4003f31c */
    mov sl, r8  /* 4003f320 */
    cmp lr, #0xb  /* 4003f324 */
    beq .L4003f34c  /* 4003f328 */
    mov r8, #0x64  /* 4003f32c */
    ldrh r2, [ip, #0x1c]  /* 4003f330 */
    umull r0, r1, sl, r8  /* 4003f334 */
    mov r3, #0  /* 4003f338 */
    mla r1, fp, r8, r1  /* 4003f33c */
    bl __aeabi_uldivmod  /* 4003f340 */
    mov sl, r0  /* 4003f344 */
    mov fp, r1  /* 4003f348 */
.L4003f34c:
    lsrs fp, fp, #1  /* 4003f34c */
    mov r2, #0x18  /* 4003f350 */
    rrx sl, sl  /* 4003f354 */
    mov r1, fp  /* 4003f358 */
    mov r0, sl  /* 4003f35c */
    bl func_400657fc  /* 4003f360 */
    andeq ip, r0, r0, asr r3  /* 4003f364 */
    andeq r0, r0, r0  /* 4003f368 */
    andeq r0, r0, r8, ror r3  /* 4003f36c */
    andeq lr, r1, r8, asr #16  /* 4003f370 */
    andeq r0, r0, r0  /* 4003f374 */
    andeq r0, r0, r0, asr r3  /* 4003f378 */
    .inst 0x0003d090  /* 4003f37c */
    andeq r0, r0, r0  /* 4003f380 */
    andeq r0, r0, r8, lsr #6  /* 4003f384 */
    andeq sl, r7, r0, lsr #2  /* 4003f388 */
    andeq r0, r0, r0  /* 4003f38c */
    andeq r0, r0, r0, lsl #6  /* 4003f390 */
    .inst 0x001312d0  /* 4003f394 */
    andeq r0, r0, r0  /* 4003f398 */
    .inst 0x000002d8  /* 4003f39c */
    eoreq r2, r6, r0, lsr #11  /* 4003f3a0 */
    andeq r0, r0, r0  /* 4003f3a4 */
    .inst 0x000002b0  /* 4003f3a8 */
    subeq r4, ip, r0, asr #22  /* 4003f3ac */
    andeq r0, r0, r0  /* 4003f3b0 */
    andeq r0, r0, r8, lsl #5  /* 4003f3b4 */
    adcseq fp, lr, r0, lsr #24  /* 4003f3b8 */
    andeq r0, r0, r0  /* 4003f3bc */
    andeq r0, r0, r0, ror #4  /* 4003f3c0 */
    .inst 0x017d7840  /* 4003f3c4 */
    andeq r0, r0, r0  /* 4003f3c8 */
    andeq r0, r0, r8, lsr r2  /* 4003f3cc */
    rscseq pc, sl, #0x80  /* 4003f3d0 */
    andeq r0, r0, r0  /* 4003f3d4 */
    andeq r0, r0, r0, lsl r2  /* 4003f3d8 */
    ldrbeq r5, [r3, -r0, asr #18]!  /* 4003f3dc */
    andeq r0, r0, r0  /* 4003f3e0 */
    andeq r0, r0, r8, ror #3  /* 4003f3e4 */
    cdpeq p2, #0xe, c11, c6, c0, #4  /* 4003f3e8 */
    andeq r0, r0, r0  /* 4003f3ec */
    andeq r0, r0, r0, asr #3  /* 4003f3f0 */
    stclne p5, c6, [sp]  /* 4003f3f4 */
    andeq r0, r0, r0  /* 4003f3f8 */
    muleq r0, r8, r1  /* 4003f3fc */
    .inst 0x4a817c80  /* 4003f400 */
    andeq r0, r0, r0  /* 4003f404 */
    andeq r0, r0, r0, ror r1  /* 4003f408 */
    strls pc, [r2, #-0x900]  /* 4003f40c */
    andeq r0, r0, r0  /* 4003f410 */
    andeq r0, r0, r4, asr r1  /* 4003f414 */
    .inst 0x2a05f200  /* 4003f418 */
    andeq r0, r0, r1  /* 4003f41c */
    andeq r0, r0, r8, lsr r1  /* 4003f420 */
    stmdb lr, {r8, sl, fp, ip, lr, pc}  /* 4003f424 */
    andeq r0, r0, r2  /* 4003f428 */
    andeq r0, r0, r0, lsl r1  /* 4003f42c */
    andsle fp, sp, #0, #20  /* 4003f430 */
    andeq r0, r0, r5  /* 4003f434 */
    andeq r0, r0, r8, ror #1  /* 4003f438 */
    eorpl sb, pc, r0  /* 4003f43c */
    andeq r0, r0, sb  /* 4003f440 */
    strheq r0, [r0], -r0  /* 4003f444 */
    ldrtge r7, [fp], #-0x400  /* 4003f448 */
    andeq r0, r0, fp  /* 4003f44c */
    andeq r0, r0, r0, asr #1  /* 4003f450 */
    .inst 0x1a94a200  /* 4003f454 */
    andeq r0, r0, sp, lsl r0  /* 4003f458 */
    andeq r0, r0, ip, ror r0  /* 4003f45c */
    strlo r4, [sb, #-0x400]!  /* 4003f460 */
    andeq r0, r0, sl, lsr r0  /* 4003f464 */
    andeq r0, r0, r4, asr r0  /* 4003f468 */
    bicshs sl, fp, r0  /* 4003f46c */
    andeq r0, r0, sp, asr r0  /* 4003f470 */
    andeq r0, r0, ip, lsr #32  /* 4003f474 */
    .inst 0x6a528800  /* 4003f478 */
    andeq r0, r0, r4, ror r0  /* 4003f47c */
    andeq r0, r0, r4  /* 4003f480 */
    andeq r0, r0, ip, ror r2  /* 4003f484 */
    mov r3, #0x3f  /* 4003f488 */
    mov r4, #1  /* 4003f48c */
    mov r5, #5  /* 4003f490 */
    mov r6, #1  /* 4003f494 */
    mov r7, #0  /* 4003f498 */
    str r3, [sp]  /* 4003f49c */
    b loc_4003f868  /* 4003f4a0 */
    .size func_4003f2f4, . - func_4003f2f4
    .balign 4
/* ---- asm/func_4003f4a4.s */
    .syntax unified
    .arm
    .global func_4003f4a4
    .type func_4003f4a4, %function
func_4003f4a4:  /* 0x4003f4a4 */
.Lstart_4003f4a4:
    mov r3, #0x3f  /* 4003f4a4 */
    mov r4, #1  /* 4003f4a8 */
    mov r5, #4  /* 4003f4ac */
    mov r6, #1  /* 4003f4b0 */
    mov r7, #0  /* 4003f4b4 */
    str r3, [sp]  /* 4003f4b8 */
    b loc_4003f868  /* 4003f4bc */
    .size func_4003f4a4, . - func_4003f4a4
    .balign 4
/* ---- asm/func_4003f4c0.s */
    .syntax unified
    .arm
    .global func_4003f4c0
    .type func_4003f4c0, %function
func_4003f4c0:  /* 0x4003f4c0 */
.Lstart_4003f4c0:
    mov r3, #0x3f  /* 4003f4c0 */
    mov r4, #2  /* 4003f4c4 */
    mov r5, #5  /* 4003f4c8 */
    mov r6, #1  /* 4003f4cc */
    mov r7, #0  /* 4003f4d0 */
    str r3, [sp]  /* 4003f4d4 */
    b loc_4003f868  /* 4003f4d8 */
    .size func_4003f4c0, . - func_4003f4c0
    .balign 4
/* ---- asm/func_4003f4dc.s */
    .syntax unified
    .arm
    .global func_4003f4dc
    .type func_4003f4dc, %function
func_4003f4dc:  /* 0x4003f4dc */
.Lstart_4003f4dc:
    mov r4, #4  /* 4003f4dc */
    mov r5, #5  /* 4003f4e0 */
    mov r6, #1  /* 4003f4e4 */
    mov r7, #0  /* 4003f4e8 */
    mov r0, #0x3e  /* 4003f4ec */
    str r0, [sp]  /* 4003f4f0 */
    b loc_4003f868  /* 4003f4f4 */
    .size func_4003f4dc, . - func_4003f4dc
    .balign 4
/* ---- asm/func_4003f4f8.s */
    .syntax unified
    .arm
    .global func_4003f4f8
    .type func_4003f4f8, %function
func_4003f4f8:  /* 0x4003f4f8 */
.Lstart_4003f4f8:
    mov r4, #0xa  /* 4003f4f8 */
    mov r5, #4  /* 4003f4fc */
    mov r6, #1  /* 4003f500 */
    .global loc_4003f504
loc_4003f504:
.L4003f504:
    mov r7, #0  /* 4003f504 */
    mov r0, #0x38  /* 4003f508 */
    str r0, [sp]  /* 4003f50c */
    b loc_4003f868  /* 4003f510 */
    .size func_4003f4f8, . - func_4003f4f8
    .balign 4
/* ---- asm/func_4003f514.s */
    .syntax unified
    .arm
    .global func_4003f514
    .type func_4003f514, %function
func_4003f514:  /* 0x4003f514 */
.Lstart_4003f514:
    mov r4, #2  /* 4003f514 */
    mov r5, #1  /* 4003f518 */
    mov r6, #1  /* 4003f51c */
    b loc_4003f504  /* 4003f520 */
    .size func_4003f514, . - func_4003f514
    .balign 4
/* ---- asm/func_4003f524.s */
    .syntax unified
    .arm
    .global func_4003f524
    .type func_4003f524, %function
func_4003f524:  /* 0x4003f524 */
.Lstart_4003f524:
    mov r4, #4  /* 4003f524 */
    mov r5, #1  /* 4003f528 */
    mov r6, #1  /* 4003f52c */
    mov r7, #0  /* 4003f530 */
    mov r0, #0x30  /* 4003f534 */
    str r0, [sp]  /* 4003f538 */
    b loc_4003f868  /* 4003f53c */
    .size func_4003f524, . - func_4003f524
    .balign 4
/* ---- asm/func_4003f540.s */
    .syntax unified
    .arm
    .global func_4003f540
    .type func_4003f540, %function
func_4003f540:  /* 0x4003f540 */
.Lstart_4003f540:
    mov r4, #8  /* 4003f540 */
    mov r5, #1  /* 4003f544 */
    mov r6, #1  /* 4003f548 */
    .global loc_4003f54c
loc_4003f54c:
.L4003f54c:
    mov r7, #0  /* 4003f54c */
    mov r0, #0x20  /* 4003f550 */
    str r0, [sp]  /* 4003f554 */
    b loc_4003f868  /* 4003f558 */
    .size func_4003f540, . - func_4003f540
    .balign 4
/* ---- asm/func_4003f55c.s */
    .syntax unified
    .arm
    .global func_4003f55c
    .type func_4003f55c, %function
func_4003f55c:  /* 0x4003f55c */
.Lstart_4003f55c:
    mov r4, #0xa  /* 4003f55c */
    mov r5, #1  /* 4003f560 */
    mov r6, #2  /* 4003f564 */
    b loc_4003f54c  /* 4003f568 */
    .size func_4003f55c, . - func_4003f55c
    .balign 4
/* ---- asm/func_4003f56c.s */
    .syntax unified
    .arm
    .global func_4003f56c
    .type func_4003f56c, %function
func_4003f56c:  /* 0x4003f56c */
.Lstart_4003f56c:
    mov r4, #0xa  /* 4003f56c */
    mov r5, #1  /* 4003f570 */
    mov r6, #4  /* 4003f574 */
    b loc_4003f54c  /* 4003f578 */
    .size func_4003f56c, . - func_4003f56c
    .balign 4
/* ---- asm/func_4003f57c.s */
    .syntax unified
    .arm
    .global func_4003f57c
    .type func_4003f57c, %function
func_4003f57c:  /* 0x4003f57c */
.Lstart_4003f57c:
    mov r0, #0x20  /* 4003f57c */
    mov r4, #0xa  /* 4003f580 */
    mov r5, #1  /* 4003f584 */
    mov r6, #4  /* 4003f588 */
    mov r7, #1  /* 4003f58c */
    str r0, [sp]  /* 4003f590 */
    b loc_4003f868  /* 4003f594 */
    .size func_4003f57c, . - func_4003f57c
    .balign 4
/* ---- asm/func_4003f598.s */
    .syntax unified
    .arm
    .global func_4003f598
    .type func_4003f598, %function
func_4003f598:  /* 0x4003f598 */
.Lstart_4003f598:
    mov r0, #0x20  /* 4003f598 */
    mov r4, #0xa  /* 4003f59c */
    mov r5, #1  /* 4003f5a0 */
    mov r7, #4  /* 4003f5a4 */
    mov r6, #4  /* 4003f5a8 */
    str r0, [sp]  /* 4003f5ac */
    b loc_4003f868  /* 4003f5b0 */
    .size func_4003f598, . - func_4003f598
    .balign 4
/* ---- asm/func_4003f5b4.s */
    .syntax unified
    .arm
    .global func_4003f5b4
    .type func_4003f5b4, %function
func_4003f5b4:  /* 0x4003f5b4 */
.Lstart_4003f5b4:
    mov r0, #0x20  /* 4003f5b4 */
    mov r4, #0xa  /* 4003f5b8 */
    mov r5, #1  /* 4003f5bc */
    mov r6, #4  /* 4003f5c0 */
    mov r7, #9  /* 4003f5c4 */
    str r0, [sp]  /* 4003f5c8 */
    b loc_4003f868  /* 4003f5cc */
    .size func_4003f5b4, . - func_4003f5b4
    .balign 4
/* ---- asm/func_4003f5d0.s */
    .syntax unified
    .arm
    .global func_4003f5d0
    .type func_4003f5d0, %function
func_4003f5d0:  /* 0x4003f5d0 */
.Lstart_4003f5d0:
    mov r0, #0x20  /* 4003f5d0 */
    mov r4, #0xa  /* 4003f5d4 */
    mov r5, #1  /* 4003f5d8 */
    mov r6, #4  /* 4003f5dc */
    mov r7, #0x13  /* 4003f5e0 */
    str r0, [sp]  /* 4003f5e4 */
    b loc_4003f868  /* 4003f5e8 */
    .size func_4003f5d0, . - func_4003f5d0
    .balign 4
/* ---- asm/func_4003f5ec.s */
    .syntax unified
    .arm
    .global func_4003f5ec
    .type func_4003f5ec, %function
func_4003f5ec:  /* 0x4003f5ec */
.Lstart_4003f5ec:
    mov r0, #0x20  /* 4003f5ec */
    mov r4, #0xa  /* 4003f5f0 */
    mov r5, #1  /* 4003f5f4 */
    mov r6, #4  /* 4003f5f8 */
    mov r7, #0x31  /* 4003f5fc */
    str r0, [sp]  /* 4003f600 */
    b loc_4003f868  /* 4003f604 */
    .size func_4003f5ec, . - func_4003f5ec
    .balign 4
/* ---- asm/func_4003f608.s */
    .syntax unified
    .arm
    .global func_4003f608
    .type func_4003f608, %function
func_4003f608:  /* 0x4003f608 */
.Lstart_4003f608:
    mov r0, #0x20  /* 4003f608 */
    mov r4, #0xa  /* 4003f60c */
    mov r5, #1  /* 4003f610 */
    mov r6, #4  /* 4003f614 */
    mov r7, #0x63  /* 4003f618 */
    str r0, [sp]  /* 4003f61c */
    b loc_4003f868  /* 4003f620 */
    .size func_4003f608, . - func_4003f608
    .balign 4
/* ---- asm/func_4003f624.s */
    .syntax unified
    .arm
    .global func_4003f624
    .type func_4003f624, %function
func_4003f624:  /* 0x4003f624 */
.Lstart_4003f624:
    mov r0, #0x20  /* 4003f624 */
    mov r4, #0xa  /* 4003f628 */
    mov r5, #1  /* 4003f62c */
    mov r6, #4  /* 4003f630 */
    mov r7, #0xc7  /* 4003f634 */
    str r0, [sp]  /* 4003f638 */
    b loc_4003f868  /* 4003f63c */
    .size func_4003f624, . - func_4003f624
    .balign 4
/* ---- asm/func_4003f640.s */
    .syntax unified
    .arm
    .global func_4003f640
    .type func_4003f640, %function
func_4003f640:  /* 0x4003f640 */
.Lstart_4003f640:
    mov r0, #0x20  /* 4003f640 */
    mov r4, #0xa  /* 4003f644 */
    mov r5, #1  /* 4003f648 */
    mov r6, #4  /* 4003f64c */
    movw r7, #0x1f3  /* 4003f650 */
    str r0, [sp]  /* 4003f654 */
    b loc_4003f868  /* 4003f658 */
    .size func_4003f640, . - func_4003f640
    .balign 4
/* ---- asm/func_4003f65c.s */
    .syntax unified
    .arm
    .global func_4003f65c
    .type func_4003f65c, %function
func_4003f65c:  /* 0x4003f65c */
.Lstart_4003f65c:
    mov r0, #0x20  /* 4003f65c */
    mov r4, #0xa  /* 4003f660 */
    mov r5, #1  /* 4003f664 */
    mov r6, #4  /* 4003f668 */
    movw r7, #0x3e7  /* 4003f66c */
    str r0, [sp]  /* 4003f670 */
    b loc_4003f868  /* 4003f674 */
    .size func_4003f65c, . - func_4003f65c
    .balign 4
/* ---- asm/func_4003f678.s */
    .syntax unified
    .arm
    .global func_4003f678
    .type func_4003f678, %function
func_4003f678:  /* 0x4003f678 */
.Lstart_4003f678:
    mov r0, #0x20  /* 4003f678 */
    mov r4, #0xa  /* 4003f67c */
    mov r5, #1  /* 4003f680 */
    mov r6, #4  /* 4003f684 */
    movw r7, #0x7cf  /* 4003f688 */
    str r0, [sp]  /* 4003f68c */
    b loc_4003f868  /* 4003f690 */
    .size func_4003f678, . - func_4003f678
    .balign 4
/* ---- asm/func_4003f694.s */
    .syntax unified
    .arm
    .global func_4003f694
    .type func_4003f694, %function
func_4003f694:  /* 0x4003f694 */
.Lstart_4003f694:
    mov r0, #0x20  /* 4003f694 */
    mov r4, #0xa  /* 4003f698 */
    mov r5, #1  /* 4003f69c */
    mov r6, #4  /* 4003f6a0 */
    movw r7, #0x1387  /* 4003f6a4 */
    str r0, [sp]  /* 4003f6a8 */
    b loc_4003f868  /* 4003f6ac */
    .size func_4003f694, . - func_4003f694
    .balign 4
/* ---- asm/func_4003f6b0.s */
    .syntax unified
    .arm
    .global func_4003f6b0
    .type func_4003f6b0, %function
func_4003f6b0:  /* 0x4003f6b0 */
.Lstart_4003f6b0:
    mov r0, #0x20  /* 4003f6b0 */
    mov r4, #0xa  /* 4003f6b4 */
    mov r5, #1  /* 4003f6b8 */
    mov r6, #4  /* 4003f6bc */
    movw r7, #0x270f  /* 4003f6c0 */
    str r0, [sp]  /* 4003f6c4 */
    b loc_4003f868  /* 4003f6c8 */
    .size func_4003f6b0, . - func_4003f6b0
    .balign 4
/* ---- asm/func_4003f6cc.s */
    .syntax unified
    .arm
    .global func_4003f6cc
    .type func_4003f6cc, %function
func_4003f6cc:  /* 0x4003f6cc */
.Lstart_4003f6cc:
    mov r0, #0x20  /* 4003f6cc */
    mov r4, #0xa  /* 4003f6d0 */
    mov r5, #1  /* 4003f6d4 */
    mov r6, #4  /* 4003f6d8 */
    movw r7, #0x4e1f  /* 4003f6dc */
    str r0, [sp]  /* 4003f6e0 */
    b loc_4003f868  /* 4003f6e4 */
    .size func_4003f6cc, . - func_4003f6cc
    .balign 4
/* ---- asm/func_4003f6e8.s */
    .syntax unified
    .arm
    .global func_4003f6e8
    .type func_4003f6e8, %function
func_4003f6e8:  /* 0x4003f6e8 */
.Lstart_4003f6e8:
    mov r0, #0x20  /* 4003f6e8 */
    mov r4, #0xa  /* 4003f6ec */
    mov r5, #1  /* 4003f6f0 */
    mov r6, #4  /* 4003f6f4 */
    movw r7, #0xc34f  /* 4003f6f8 */
    str r0, [sp]  /* 4003f6fc */
    b loc_4003f868  /* 4003f700 */
    .size func_4003f6e8, . - func_4003f6e8
    .balign 4
/* ---- asm/func_4003f704.s */
    .syntax unified
    .arm
    .global func_4003f704
    .type func_4003f704, %function
func_4003f704:  /* 0x4003f704 */
.Lstart_4003f704:
    ldr r1, [sp, #4]  /* 4003f704 */
    sub r1, r1, #2  /* 4003f708 */
    cmp r1, #0x7e  /* 4003f70c */
    bhi .L4003f868  /* 4003f710 */
    lsl r1, r1, #1  /* 4003f714 */
    ldrsh r2, [pc, r1]  /* 4003f718 */
    add pc, pc, r2, lsl #2  /* 4003f71c */
    .byte 0x3f, 0x00, 0x51, 0x00, 0x72, 0xff, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x42, 0x00, 0x51, 0x00  /* 4003f720 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x79, 0xff, 0x51, 0x00  /* 4003f730 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f740 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x84, 0xff, 0x51, 0x00  /* 4003f750 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f760 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x45, 0x00, 0x51, 0x00  /* 4003f770 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f780 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x8b, 0xff, 0x51, 0x00  /* 4003f790 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f7a0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x47, 0x00, 0x51, 0x00  /* 4003f7b0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f7c0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x4a, 0x00, 0x51, 0x00  /* 4003f7d0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f7e0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x4c, 0x00, 0x51, 0x00  /* 4003f7f0 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00  /* 4003f800 */
    .byte 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x51, 0x00, 0x4f, 0x00, 0x00, 0x00  /* 4003f810 */
    .byte 0x3f, 0x30, 0xa0, 0xe3, 0x00, 0x30, 0x8d, 0xe5, 0x0e, 0x00, 0x00, 0xea, 0x3c, 0x00, 0xa0, 0xe3  /* 4003f820 */
    .byte 0x00, 0x00, 0x8d, 0xe5, 0x0b, 0x00, 0x00, 0xea, 0x28, 0x20, 0xa0, 0xe3, 0x08, 0x00, 0x00, 0xea  /* 4003f830 */
    .byte 0x18, 0x00, 0xa0, 0xe3, 0x00, 0x00, 0x8d, 0xe5, 0x06, 0x00, 0x00, 0xea, 0x10, 0x20, 0xa0, 0xe3  /* 4003f840 */
    .byte 0x03, 0x00, 0x00, 0xea, 0x08, 0x00, 0xa0, 0xe3, 0x00, 0x00, 0x8d, 0xe5, 0x01, 0x00, 0x00, 0xea  /* 4003f850 */
    .byte 0x00, 0x20, 0xa0, 0xe3, 0x00, 0x20, 0x8d, 0xe5  /* 4003f860 */
    .global loc_4003f868
loc_4003f868:
.L4003f868:
    ldr ip, [sp]  /* 4003f868 */
    rsb r1, r4, #0x40  /* 4003f86c */
    ldr r0, .Lp_40040068  /* 4003f870 */
    rsb r2, r5, #0x40  /* 4003f874 */
    strb r1, [r0, #0x6e4]  /* 4003f878 */
    add sp, sp, #8  /* 4003f87c */
    strb r2, [r0, #0x6e5]  /* 4003f880 */
    strb ip, [r0, #0x6e6]  /* 4003f884 */
    strb r6, [r0, #0x6e7]  /* 4003f888 */
    str r7, [r0, #0x6e8]  /* 4003f88c */
    pop {r4, r5, r6, r7, r8, sb, sl, fp, pc}  /* 4003f890 */
    .size func_4003f704, . - func_4003f704
/* literals of trace_pointers_block_points_x1_3 (linked from C) read by the assembly around it */
    .balign 4
.Lp_40040068:
    .word 0x40544e68
/* literals of channel_post_process (linked from C) read by the assembly around it */
    .balign 4
.Lp_40040110:
    .word 0x405453a0
