/*
 * sys_info_restore -- stock 0x4003F064 (36 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * SYS_INFO back from 0x409223F0, then 0x4003EF1C.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "system.h"
#include "util.h"
#include "sys_info.h"

void sys_info_restore(void)
{
    memcpy((void *)SYS_INFO_BASE, SYS_BACKUP, SYS_SIZE);
    applied_state_invalidate();
}
