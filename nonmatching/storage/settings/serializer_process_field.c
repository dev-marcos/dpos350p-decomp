/*
 * serializer_process_field -- stock 0x40067450 (20 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Encodes or decodes one field, by the mode byte. (name: Hack)
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"

#define SER_IMAGE  ((volatile unsigned char *)SER_IMAGE_BASE)   /* SYS_INFO+0x360404 */

void serializer_process_field(volatile void *p, u32 size)
{
    if (SER_MODE == 0)
        serializer_encode_field(p, size);
    else
        serializer_decode_field(p, size);
}
