/*
 * sample_rate_params_set -- stock 0x4003F2F4 (1440 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu for the 24 keys of the table (see below)
 * Picks the FPGA acquisition parameters for the current time base. The stock function was split
 * by the analyser into 0x4003F2F4, 23 case blocks 0x4003F4A4..0x4003F6E8 and 0x4003F704; it is
 * one function.
 * Covers: 0x4003F2F4-0x4003F894
 *
 * key = (u64 at 0x405453A0) x (SYS+0x524 / byte SYS+0x1B1) (32-bit division); unless byte
 * SYS+0x588 (time/div index) is 11, key = key x 100 / u16 SYS+0x1C; then key is halved.
 * The stock switch (helper 0x400657FC: 24 entries of {u64 key, offset}) then sets byte +0x6E4 =
 * 64 - a, byte +0x6E5 = 64 - b, byte +0x6E6 = c, byte +0x6E7 = d and word +0x6E8 = e
 * (pushed to the FPGA by fpga_params_6e4_sync, called next by timebase_apply).
 *
 * Quirk not kept: a key outside the table takes the stock default path, which switches on a
 * stack word the function never writes and stores the caller's r4..r7. Its result is
 * undefined, so this version leaves the five fields unchanged instead.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "acquisition.h"

#define RATE_BASE (*(volatile unsigned long long *)0x405453A0u)

static const struct {
    unsigned long long key;
    unsigned char a, b, c, d;
    unsigned short e;
} rates[24] = {
    {            50000ULL, 10, 1, 0x20, 4, 49999 },
    {           125000ULL, 10, 1, 0x20, 4, 19999 },
    {           250000ULL, 10, 1, 0x20, 4,  9999 },
    {           500000ULL, 10, 1, 0x20, 4,  4999 },
    {          1250000ULL, 10, 1, 0x20, 4,  1999 },
    {          2500000ULL, 10, 1, 0x20, 4,   999 },
    {          5000000ULL, 10, 1, 0x20, 4,   499 },
    {         12500000ULL, 10, 1, 0x20, 4,   199 },
    {         25000000ULL, 10, 1, 0x20, 4,    99 },
    {         50000000ULL, 10, 1, 0x20, 4,    49 },
    {        125000000ULL, 10, 1, 0x20, 4,    19 },
    {        250000000ULL, 10, 1, 0x20, 4,     9 },
    {        500000000ULL, 10, 1, 0x20, 4,     4 },
    {       1250000000ULL, 10, 1, 0x20, 4,     1 },
    {       2500000000ULL, 10, 1, 0x20, 4,     0 },
    {       5000000000ULL, 10, 1, 0x20, 2,     0 },
    {      12500000000ULL,  8, 1, 0x20, 1,     0 },
    {      25000000000ULL,  4, 1, 0x30, 1,     0 },
    {      40000000000ULL, 10, 4, 0x38, 1,     0 },
    {      50000000000ULL,  2, 1, 0x38, 1,     0 },
    {     125000000000ULL,  4, 5, 0x3E, 1,     0 },
    {     250000000000ULL,  2, 5, 0x3F, 1,     0 },
    {     400000000000ULL,  1, 4, 0x3F, 1,     0 },
    {     500000000000ULL,  1, 5, 0x3F, 1,     0 },
};

void sample_rate_params_set(void)
{
    unsigned long long key = RATE_BASE * (u32)(SYS32(0x524) / SYS8(0x1B1));
    int i;

    if (SYS8(0x588) != 11)
        key = key * 100 / SYS16(0x1C);
    key >>= 1;
    for (i = 0; i < 24; i++) {
        if (rates[i].key == key) {
            SYS8(0x6E4) = (unsigned char)(64 - rates[i].a);
            SYS8(0x6E5) = (unsigned char)(64 - rates[i].b);
            SYS8(0x6E6) = rates[i].c;
            SYS8(0x6E7) = rates[i].d;
            SYS32(0x6E8) = rates[i].e;
            return;
        }
    }
}
