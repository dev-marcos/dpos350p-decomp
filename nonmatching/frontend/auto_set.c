/*
 * auto_set -- stock 0x4004C7C4 (4 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * AUTO button (side_menu_buttons): auto_set_from(0x40544E68) (the stock code loads r0 and falls through).
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "frontend.h"
#include "shared/access.h"
#include "sys_info.h"

#define SYS SYS_INFO_BASE
#define TCH TOUCH_BASE
#define S8(a) (*(volatile signed char *)(a))

void auto_set(void)
{
    auto_set_from(SYS);
}
