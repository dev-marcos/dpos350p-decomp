/*
 * list_b_index_create -- stock 0x400357EC (204 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Run when the index file does not open: creates the directory 0x4008FFB4, opens 0x4008E2D0 (mode 7), sets its attributes (f_chmod 2/2 and 4/4), zeroes SYS+0x756 + 2 entries and the count, and writes the empty index.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "fatfs_app.h"
#include "storage/files.h"
#include "util.h"
#include "sys_info.h"
#include "shared/storage.h"

void list_b_index_create(void)
{
    unsigned char fil[0x250];
    f_mkdir((const char *)IMG(4008ffb4));
    f_open(fil, (const char *)IMG(4008e2d0), 7);
    f_chmod((const char *)IMG(4008e2d0), 2, 2);
    f_chmod((const char *)IMG(4008e2d0), 4, 4);
    fill_u16((unsigned short *)(SYS_INFO_BASE + 0xFA6u), 0, SI(f_756) + 2);
    SI(list_count) = 0;
    f_lseek(fil, 0);
    f_write(fil, (void *)(SYS_INFO_BASE + 0xFA0u), 2, 0);
    f_lseek(fil, 2);
    f_write(fil, (void *)(SYS_INFO_BASE + 0xFA6u), SI(f_756) * 2u, 0);
    f_close(fil);
}
