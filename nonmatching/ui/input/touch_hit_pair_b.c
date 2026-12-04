/*
 * touch_hit_pair_b -- stock 0x40069234 (108 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Like touch_hit_pair_a for the marks at 0x42E180C8+0xAC64/+0xAC68 plus the u16 at 0x42E180C8 (32-bit sums, no truncation), limit +0x60, results +0x64/+0x68.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "state/touch_ctl.h"
#include "state/bode_block.h"

#define TS8     (*(volatile unsigned char *)TCS_BASE)   /* control code of the current touch */

void touch_hit_pair_b(void)
{
    volatile unsigned char *b = (volatile unsigned char *)BODES_BASE;
    int x = g_touch->down_x;
    u32 o = *(volatile unsigned short *)b;
    int a = (int)(*(volatile u32 *)(b + 0xAC64) + o);
    int c = (int)(*(volatile u32 *)(b + 0xAC68) + o);
    u32 d0 = x >= a ? (u32)(x - a) : (u32)(a - x);
    u32 d1 = x >= c ? (u32)(x - c) : (u32)(c - x);
    if (TCS(f_060) < d0) d0 = 0xFFFF;
    if (TCS(f_060) < d1) d1 = 0xFFFF;
    TCS(f_064) = d0;
    TCS(f_068) = d1;
}
