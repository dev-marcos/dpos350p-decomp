/*
 * settings_b_fields -- stock 0x40043A40 (64 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Field list of record B: SYS_INFO+0x7AC (1 byte), +0x658 (4), +0 (4).
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"
#include "sys_info.h"

void settings_b_fields(void)
{
    serializer_set_cursor(0);
    serializer_process_field((volatile void *)(SYS_INFO_BASE + 0x7AC), 1);
    serializer_process_field((volatile void *)(SYS_INFO_BASE + 0x658), 4);
    serializer_process_field((volatile void *)SYS_INFO_BASE, 4);
}
