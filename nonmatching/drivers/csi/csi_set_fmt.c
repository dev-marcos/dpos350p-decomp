/*
 * csi_set_fmt -- stock 0x40065D04 (412 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu for the defined part (see the quirk)
 * Apply a capture format (descriptor at 0x42E18074, filled by csi_init_structs): offset (0, 0)
 * from fmt +0x24 / +0x28, then one csi_set_size per channel for byte fmt[1] groups of byte fmt[0]
 * channels. Channel 0 gets width fmt +4 and height fmt +8, halved when s8 fmt[0x4C] is 4, 8 or 9
 * (interlaced fields). Returns 0 and stores the line-buffer total at fmt +0x50.
 *
 * Quirk not kept: the stock code keeps per-channel arrays on its stack (y / c buffer lengths,
 * widths, heights and three factors of the +0x50 total) but writes only element 0 of the width,
 * height and two of the factor arrays; the rest is whatever the stack held. This version uses 0
 * for every element it never writes, so the buffer lengths and the +0x50 total are 0 and later
 * channels get size 0 x 0. The firmware calls it once with one channel, where the stock result
 * depended on stale stack words that happened to be 0.
 */
#include "hw/platform.h"
#include "drivers/csi.h"

int csi_set_fmt(u32 sel, void *ifc, void *fmt)
{
    unsigned char *p = (unsigned char *)fmt;
    u32 chans = p[0], groups = p[1], g, i, ch = 0;
    signed char field = (signed char)p[0x4C];
    u32 shift = (field == 4 || field == 8 || field == 9) ? 1u : 0u;

    (void)ifc;
    csi_set_offset(sel, 0, *(u32 *)(p + 0x24), *(u32 *)(p + 0x28));
    for (g = 0; g < groups; g++) {
        for (i = 0; i < chans; i++, ch++) {
            if (ch == 0)
                csi_set_size(sel, 0, *(u32 *)(p + 4), *(u32 *)(p + 8) >> shift, 0, 0);
            else
                csi_set_size(sel, ch, 0, 0, 0, 0);
        }
    }
    *(u32 *)(p + 0x50) = 0;
    return 0;
}
