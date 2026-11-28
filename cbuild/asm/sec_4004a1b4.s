/* sec_4004a1b4: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.4004a1b4, "ax", %progbits
/* ---- asm/func_4004a1b4.s */
    .syntax unified
    .arm
    .global power_off
    .type power_off, %function
power_off:  /* 0x4004a1b4 */
.Lstart_4004a1b4:
    stmdb sp!, {lr}  /* 4004a1b4 */
    mov r0, #3  /* 4004a1b8 */
    sub sp, sp, #4  /* 4004a1bc */
    bl fpga_selector_command_write  /* 4004a1c0 */
    mov r0, #1  /* 4004a1c4 */
    bl fpga_data_byte_write  /* 4004a1c8 */
.L4004a1cc:
    b .L4004a1cc  /* 4004a1cc */
    .size power_off, . - power_off
