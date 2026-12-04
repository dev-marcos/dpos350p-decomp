/*
 * timebase_menu_buttons -- stock 0x400533A0 (1060 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Touch handler of the time-base menu: timebase_menu_buttons_update updates the records, then the first record in state 2 among 0x42E61FF8 + 0x426 (setting 0x2A) and + 0x430 + 0xA x k (setting 0x29 - k, k = 0 .. 29) is reset to 0 together with the flag byte 0x42E61FF8, and the setting is applied: timebase_index_set(v), or zoom_index_set(v) when the split-screen byte SYS+0x2AA is set; then acquisition_apply(), ui_window_invalidate_from(3) and ui_window_close(0xF).
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "acquisition.h"
#include "processing.h"
#include "ui/input.h"
#include "ui/windows.h"
#include "sys_info.h"
#include "shared/access.h"
#include "state/touch_buttons.h"

/* Same functions, declared the way the stock code calls them (see the definitions for the
 * full interface): the C must pass exactly these registers. */
void ui_window_close_raw(u32 n) __asm__("ui_window_close");
void ui_window_invalidate_from_raw(u32 n) __asm__("ui_window_invalidate_from");

#define SYS SYS_INFO_BASE
#define BTN BTN_TABLE              /* touch button records; byte 0 is the pending-touch flag */

void timebase_menu_buttons(void)
{
    u32 v, rec;
    int k;

    timebase_menu_buttons_update();
    for (k = -1; k < 30; k++) {
        rec = k < 0 ? 0x426 : 0x430 + 0xA * k;
        if (B8(BTN + rec) == 2) {
            B8(BTN + rec) = 0;
            v = 0x29 - k;
            B8(BTN) = 0;
            if (!SI(zoom_on))
                timebase_index_set(v);
            else
                zoom_index_set(v);
            acquisition_apply();
            ui_window_invalidate_from_raw(3);
            ui_window_close_raw(0xF);
            return;
        }
    }
}
