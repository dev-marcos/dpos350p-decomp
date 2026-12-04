/*
 * serializer_decode_field -- stock 0x40067420 (48 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Decodes size bytes at the cursor into dst, then advances the cursor. (name: Hack)
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"

#define SER_IMAGE  ((volatile unsigned char *)SER_IMAGE_BASE)   /* SYS_INFO+0x360404 */

void serializer_decode_field(volatile void *dst, u32 size)
{
    serializer_decode_scalar_be(SER_CURSOR, dst, size);
    SER_CURSOR = SER_CURSOR + size;
}
