/*
 * __aeabi_memset_entry -- stock 0x4005C604 (116 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu
 * Covers: 0x4005C604-0x4005C678
 * memset with the armcc run-time argument order (dst, n, value): fills [dst, dst + n) with the
 * low byte of value and returns dst. The stock code fills from the end down (unaligned bytes,
 * then 16-byte blocks) and was split by the analyser at its inner entries 0x4005C630 (block
 * loop, register interface) and 0x4005C664 (short tail); mem_clear (0x4005F914) entered it after
 * the fill-byte spreading with value 0, which is the same call.
 */
#include "hw/platform.h"

#include "util.h"

typedef u32 u32_alias __attribute__((may_alias));

void *__aeabi_memset_entry(void *d, u32 n, u32 c)
{
    unsigned char *e = (unsigned char *)d + n;
    u32 w = (c & 0xFF) * 0x01010101u;

    while (n && ((u32)e & 3)) {
        *--e = (unsigned char)c;
        n--;
    }
    while (n >= 4) {
        e -= 4;
        *(u32_alias *)e = w;
        n -= 4;
    }
    while (n) {
        *--e = (unsigned char)c;
        n--;
    }
    return d;
}
