/*
 * ui_text_set_lang1 -- stock 0x4004589C (48 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Text entry k, language column 1: str_copy(entry + 0x4, s), then the bytes +0x196 / +0x197 = a / b.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/text.h"
#include "util.h"
#include "state/ui_texts.h"

#define TXT(k) (UI_TEXT_BASE + (k) * 0x1A0u)   /* 141 entries of 0x1A0 bytes */
#define TB(a)   (*(volatile unsigned char *)(a))

void ui_text_set_lang1(u32 k, const unsigned char *s, u32 a, u32 b)
{
    u32 e = TXT(k);
    str_copy((unsigned char *)(e + 0x4), s);
    TB(e + 0x196) = a;
    TB(e + 0x197) = b;
}
