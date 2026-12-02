/*
 * fonts_init -- stock 0x4002CCD8 (236 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Sets up the nine font descriptors (include/ui/fonts.h, 0x4C0 bytes each): byte +0 (1 or 8) and the glyph data pointer +0x4BC (in the graphics blob), then font_metrics_build on each.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/draw.h"

#define TYPE(f) (*(volatile unsigned char *)((f) + FONT_TYPE))
#define DATA(f) (*(volatile u32 *)((f) + FONT_DATA))

void fonts_init(void)
{
    TYPE(FONT_13) = 1;
    DATA(FONT_13) = IMGU(4007da1c);
    TYPE(FONT_13W) = 1;
    DATA(FONT_13W) = IMGU(4007a4ec);
    TYPE(FONT_15) = 1;
    DATA(FONT_15) = IMGU(40076c98);
    TYPE(FONT_15W) = 1;
    DATA(FONT_15W) = IMGU(40072d78);
    TYPE(FONT_18) = 1;
    DATA(FONT_18) = IMGU(4006ddec);
    TYPE(DIGITS_17) = 8;
    DATA(DIGITS_17) = IMGU(400841f0);
    TYPE(DIGITS_20) = 8;
    DATA(DIGITS_20) = IMGU(400836e8);
    TYPE(DIGITS_24) = 8;
    DATA(DIGITS_24) = IMGU(4008279c);
    TYPE(DIGITS_33) = 8;
    DATA(DIGITS_33) = IMGU(400809d0);
    font_metrics_build((volatile unsigned char *)FONT_13);
    font_metrics_build((volatile unsigned char *)FONT_13W);
    font_metrics_build((volatile unsigned char *)FONT_15);
    font_metrics_build((volatile unsigned char *)FONT_15W);
    font_metrics_build((volatile unsigned char *)FONT_18);
    font_metrics_build((volatile unsigned char *)DIGITS_17);
    font_metrics_build((volatile unsigned char *)DIGITS_20);
    font_metrics_build((volatile unsigned char *)DIGITS_24);
    font_metrics_build((volatile unsigned char *)DIGITS_33);
}
