/*
 * list_a_thumbs_buttons_update -- stock 0x4002FAAC (148 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * touch_button_update for the first u16 SYS+0xF9A buttons from 0x42E62720 (10 bytes each, a byte counter) and six more buttons.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/input.h"
#include "sys_info.h"
#include "state/touch_buttons.h"

#define TBU(o) touch_button_update((volatile unsigned char *)(BTN_TABLE + (o)))

void list_a_thumbs_buttons_update(void)
{
    unsigned char i;
    for (i = 0; i < SI(list_page_size); i++)
        TBU(0x728 + i * 10);
    TBU(0x7BE);
    TBU(0x7C8);
    TBU(0x7D2);
    TBU(0x7DC);
    TBU(0x7E6);
    TBU(0x7F0);
}
