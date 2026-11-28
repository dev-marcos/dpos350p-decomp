/* sec_40042a60: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40042a60, "ax", %progbits
/* ---- asm/func_40042a60.s */
    .syntax unified
    .arm
    .global sys_mmu_init
    .type sys_mmu_init, %function
sys_mmu_init:  /* 0x40042a60 */
.Lstart_40042a60:
    push {r4, r6, r7, r8, sb, lr}  /* 40042a60 */
    mov r6, #128, #8  /* 40042a64 */
    sub sp, sp, #0x18  /* 40042a68 */
    mov r7, #0  /* 40042a6c */
    bl dcache_clean_inv_all  /* 40042a70 */
    bl func_400668a0  /* 40042a74 */
    bl func_40066868  /* 40042a78 */
    bl func_40066830  /* 40042a7c */
    mov r0, #0  /* 40042a80 */
    ldr r4, .Lp_40042b4c  /* 40042a84 */
    str r0, [sp, #0x10]  /* 40042a88 */
    mov r8, #0  /* 40042a8c */
    strd r6, r7, [sp, #8]  /* 40042a90 */
    mov sb, #0  /* 40042a94 */
    strd r8, sb, [sp]  /* 40042a98 */
    mov r2, #0  /* 40042a9c */
    mov r3, #0  /* 40042aa0 */
    mov r0, r4  /* 40042aa4 */
    bl mmu_map_sections  /* 40042aa8 */
    str r7, [sp, #0x10]  /* 40042aac */
    mov r8, #128, #8  /* 40042ab0 */
    strd r6, r7, [sp, #8]  /* 40042ab4 */
    mov r2, #128, #8  /* 40042ab8 */
    strd r8, sb, [sp]  /* 40042abc */
    mov r3, #0  /* 40042ac0 */
    mov r0, r4  /* 40042ac4 */
    mov r6, #0  /* 40042ac8 */
    bl mmu_map_sections  /* 40042acc */
    mov r0, #3  /* 40042ad0 */
    mov r2, #64, #18  /* 40042ad4 */
    str r0, [sp, #0x10]  /* 40042ad8 */
    mov r3, #0  /* 40042adc */
    strd r2, r3, [sp, #8]  /* 40042ae0 */
    mov r2, #0  /* 40042ae4 */
    strd r6, r7, [sp]  /* 40042ae8 */
    mov r0, r4  /* 40042aec */
    bl mmu_map_sections  /* 40042af0 */
    mov r0, #3  /* 40042af4 */
    mov r2, #64, #12  /* 40042af8 */
    str r0, [sp, #0x10]  /* 40042afc */
    mov r3, #0  /* 40042b00 */
    strd r2, r3, [sp, #8]  /* 40042b04 */
    mov r6, #64, #8  /* 40042b08 */
    strd r6, r7, [sp]  /* 40042b0c */
    mov r2, #64, #8  /* 40042b10 */
    mov r0, r4  /* 40042b14 */
    bl mmu_map_sections  /* 40042b18 */
    mov r0, r4  /* 40042b1c */
    mcr p15, #0, r0, c2, c0, #0  /* 40042b20 */
    bl func_400668bc  /* 40042b24 */
    mov r0, #3  /* 40042b28 */
    mcr p15, #0, r0, c3, c0, #0  /* 40042b2c */
    bl func_40066814  /* 40042b30 */
    bl func_40066884  /* 40042b34 */
    bl func_4006684c  /* 40042b38 */
    bl func_400632fc  /* 40042b3c */
    add sp, sp, #0x18  /* 40042b40 */
    pop {r4, r6, r7, r8, sb, lr}  /* 40042b44 */
    b func_4006330c  /* 40042b48 */
.Lp_40042b4c:
    .word 0x42e38000  /* 40042b4c */
    .size sys_mmu_init, . - sys_mmu_init
