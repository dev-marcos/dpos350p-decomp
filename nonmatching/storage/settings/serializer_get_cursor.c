/*
 * serializer_get_cursor -- stock 0x40067154 (12 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Returns the serialiser cursor 0x4091F38C.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"

#define SER_IMAGE  ((volatile unsigned char *)SER_IMAGE_BASE)   /* SYS_INFO+0x360404 */

u32 serializer_get_cursor(void)
{
    return SER_CURSOR;
}
