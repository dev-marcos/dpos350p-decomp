/*
 * serializer_set_encode_mode -- stock 0x40067134 (16 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Serialiser mode byte 0x4091F390 = 0 (encode). (name: Hack)
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "storage/settings.h"
#include "shared/storage.h"

#define SER_IMAGE  ((volatile unsigned char *)SER_IMAGE_BASE)   /* SYS_INFO+0x360404 */

void serializer_set_encode_mode(void)
{
    SER_MODE = 0;
}
