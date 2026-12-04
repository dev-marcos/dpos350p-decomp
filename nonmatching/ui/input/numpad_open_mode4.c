/*
 * numpad_open_mode4 -- stock 0x4005FA78 (68 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * numpad_reset, mode byte +1 = 4, window 0x21 position = (x, y), then ui_window_open(0x21).
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "ui/windows.h"
#include "state/entry_pad.h"
#include "state/ui_windows.h"

#define WIN21   ((volatile unsigned short *)(WREC_BASE + 0x21u * 14u))

void numpad_open_mode4(u32 x, u32 y)
{
    numpad_reset();
    NUMPAD(mode) = 4;
    WIN21[4] = y;
    WIN21[3] = x;
    ui_window_open(0x21);
}
