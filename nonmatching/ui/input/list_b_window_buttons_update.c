/*
 * list_b_window_buttons_update -- stock 0x4002FB98 (152 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * touch_button_update for the first u16 SYS+0xF9A buttons from 0x42E62838 (10 bytes each, a byte counter) and six more buttons.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "sys_info.h"
#include "state/touch_buttons.h"

#define TBU(o) touch_button_update((volatile unsigned char *)(BTN_TABLE + (o)))

void list_b_window_buttons_update(void)
{
    unsigned char i;
    for (i = 0; i < SI(list_page_size); i++)
        TBU(0x840 + i * 10);
    TBU(0x8D6);
    TBU(0x8E0);
    TBU(0x8EA);
    TBU(0x8F4);
    TBU(0x8FE);
    TBU(0x908);
}
