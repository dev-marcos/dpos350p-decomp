/*
 * numpad_append_char -- stock 0x4005FB94 (32 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Text[+0x17] = c, then the length +0x17 += 1 (no bound check).
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "state/entry_pad.h"
#include "state/ui_windows.h"

#define PAD(o)  (*(volatile unsigned char *)(NUMPAD_BASE + (o)))
#define WIN21   ((volatile unsigned short *)(WREC_BASE + 0x21u * 14u))

void numpad_append_char(u32 c)
{
    PAD(3 + NUMPAD(len)) = c;
    NUMPAD(len) = NUMPAD(len) + 1;
}
