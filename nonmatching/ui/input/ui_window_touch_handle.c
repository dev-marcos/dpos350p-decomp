/*
 * ui_window_touch_handle -- stock 0x4002F228 (148 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * With a touch state (0x42E68BB0+0xC) pending: a touch strictly inside window id invalidates the windows from id (the stock r1 is the touch state) and clears the state; otherwise a release outside a window that is not self-contained runs ui_windows_close_untouched and clears the state.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "ui/windows.h"
#include "state/ui_windows.h"

#define WIN(id)  ((volatile unsigned char *)(WREC_BASE + (id) * 14u))
#define WH(p, o) (*(volatile unsigned short *)((p) + (o)))

void ui_window_touch_handle(u32 id)
{
    u32 st = g_touch->event;
    volatile unsigned char *p;
    int x, y, a;
    if (st == 0)
        return;
    p = WIN(id);
    x = g_touch->down_x;
    a = WH(p, 6);
    if (a < x && x < a + WH(p, 0xA)) {
        a = WH(p, 8);
        y = g_touch->down_y;
        if (a < y && y < a + WH(p, 0xC)) {
            ui_window_invalidate_from(id, st);
            g_touch->event = 0;
            return;
        }
    }
    if (st == 2 && p[2] == 0) {
        ui_windows_close_untouched();
        g_touch->event = 0;
    }
}
