/* sec_40000040: assembly kept in the firmware built from C. Written once by tools/mixlink.py --freeze from asm/ (tools/split.py); edit freely. */
    .section .text.40000040, "ax", %progbits
/* ---- asm/data_40000040.s */
    .syntax unified
    .arm
    .global fonts_40000040
fonts_40000040:
    .global d_40000040
d_40000040:
    .incbin "data/fonts_40000040.bin", 0, 105140  /* 40000040 */
