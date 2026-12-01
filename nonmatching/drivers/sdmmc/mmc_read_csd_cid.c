/*
 * mmc_read_csd_cid -- stock 0x40068134 (428 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu (see the quirk)
 * CMD9 (SEND_CSD, rca 0x42E68CBC, flags 7) and the card size into the SD info block (0x42E68A18
 * from mmc_card_init). With r[0..3] = resp[3], resp[2], resp[1], resp[0]:
 *   CSD 2.0 (r[0] bits 31:30 set) unless the card type 0x42E68CB8 is 3 (MMC):
 *     C_SIZE = (r[1] & 0x3F) << 16 | r[2] >> 16, size = (C_SIZE + 1) x 1024 sectors;
 *   CSD 1.0 otherwise: C_SIZE = (r[1] & 0x3FF) << 2 | r[2] >> 30, C_SIZE_MULT = r[2] >> 15 & 7,
 *     READ_BL_LEN = r[1] >> 16 & 15, bytes = (C_SIZE + 1) << (C_SIZE_MULT + 2) << READ_BL_LEN.
 * info +8 = size in KB, +4 = sectors (also mmc_capacity 0x42E68CC0), +0xC = 512.
 * Then CMD10 (SEND_CID): info +0x10 = r[0] >> 24 (manufacturer id), info +0x30..+0x34 = the 4
 * bytes of r[1] and the low byte of r[2]; prints the size lines on the debug UART.
 *
 * Quirk not kept: the stock code then copies 4 more bytes to info +0x50 from 15 bytes further
 * on, past its 16-byte response buffer (an unwritten stack word and the caller's saved r4).
 * Nothing reads them; this version stores 0 there.
 */
#include "hw/platform.h"
#include "drivers/sdmmc.h"
#include "drivers/uart.h"
#include "shared/drivers.h"

typedef struct { unsigned short opcode, pad; u32 flags, arg, resp[4]; } mmc_cmd_t;
int mmc_cmd(u32 n, mmc_cmd_t *cmd, void *data, u32 opcode, u32 arg, u32 flags);

void mmc_read_csd_cid(u32 n, mmc_cmd_t *cmd, void *info)
{
    unsigned char *p = (unsigned char *)info;
    u32 r0, r1, r2, kb, sectors;
    int i;

    mmc_cmd(n, cmd, 0, 9, mmc_rca, 7);
    r0 = cmd->resp[3];
    r1 = cmd->resp[2];
    r2 = cmd->resp[1];
    if ((r0 & 0xC0000000u) != 0 && mmc_card_type != 3) {
        u32 c = (((r1 << 16) & 0x3F0000u) | (r2 >> 16)) + 1;
        kb = c << 9;
        sectors = c << 10;
    } else {
        u32 c = ((r1 << 2) & 0xFFCu) | (r2 >> 30);
        u32 bytes = ((1u << (((r2 >> 15) & 7) + 2)) * (c + 1)) * (1u << ((r1 >> 16) & 15));
        kb = bytes >> 10;
        sectors = bytes >> 9;
    }
    *(u32 *)(p + 8) = kb;
    *(u32 *)(p + 4) = sectors;
    mmc_capacity = sectors;
    *(u32 *)(p + 0xC) = 512;

    mmc_cmd(n, cmd, 0, 10, mmc_rca, 7);
    p[0x10] = (unsigned char)(cmd->resp[3] >> 24);
    r1 = cmd->resp[2];
    for (i = 0; i < 4; i++)
        p[0x30 + i] = (unsigned char)(r1 >> (8 * i));
    p[0x34] = (unsigned char)cmd->resp[1];
    for (i = 0; i < 4; i++)
        p[0x50 + i] = 0;
    dbg_printf(STR(4008edfc));
    dbg_printf(STR(4008e0d8), *(u32 *)(p + 8));
    dbg_printf(STR(4008db80), *(u32 *)(p + 4));
    dbg_printf(STR(4008e0f4), *(u32 *)(p + 0xC));
}
