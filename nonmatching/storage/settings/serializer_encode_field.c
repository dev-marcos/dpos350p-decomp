/*
 * serializer_encode_field -- stock 0x40067278 (48 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Encodes size bytes from src at the cursor, then advances the cursor. (name: Hack)
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"

#define SER_IMAGE  ((volatile unsigned char *)SER_IMAGE_BASE)   /* SYS_INFO+0x360404 */

void serializer_encode_field(const volatile void *src, u32 size)
{
    serializer_encode_scalar_be(SER_CURSOR, src, size);
    SER_CURSOR = SER_CURSOR + size;
}
