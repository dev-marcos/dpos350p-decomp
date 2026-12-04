/*
 * marker_value_remove -- stock 0x400300E8 (192 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu when v is in the list (see the quirk)
 * The counterpart of marker_value_add: removes v (negated when mode is 1) from the 24 s16
 * values at SYS+0x880. When found at slot k: the slot is cleared, the s16 at SYS+0x8AE (slot 23)
 * is cleared, slots k..23 take the value of the next slot (slot 23 takes the s16 at SYS+0x8B0,
 * one past the list, as in the stock code), and the counter SYS+0x801 (mode 1) or SYS+0x800
 * (other modes) is decremented unless it is 0. Note the stock asymmetry: marker_value_add
 * counts mode 0 in +0x800 and every other mode in +0x801.
 *
 * Quirk not kept: when v is not in the list the stock code still clears slot 23, then shifts the
 * list from an index left in ip by its caller (undefined). This version only clears slot 23.
 * The callers check marker_value_present first.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "processing.h"
#include "sys_info.h"

void marker_value_remove(u32 mode, int v)
{
    volatile short *t = (volatile short *)(SYS_INFO_BASE + 0x880u);
    int i, k;

    if (mode == 1)
        v = -v;
    for (k = 0; k < 24; k++)
        if (t[k] == v)
            break;
    if (k < 24)
        t[k] = 0;
    t[23] = 0;
    if (k >= 24)
        return;
    for (i = k; i < 24; i++)
        t[i] = t[i + 1];
    if (mode == 1) {
        if (SI(f_801) != 0)
            SI(f_801)--;
    } else if (SI(f_800) != 0) {
        SI(f_800)--;
    }
}
