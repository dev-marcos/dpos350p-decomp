/* The fonts (build 2025-06-19). Formats in docs/MEMORY_MAP.md, "Fonts"; tools/font_dump.py draws
 * them. A font is selected with font_set(<descriptor>); text_draw and text_width use the current
 * one (word 0x42E68C74).
 *
 * Each descriptor is 0x4C0 bytes of RAM, filled at boot by fonts_init (type and glyph data) and
 * font_metrics_build (the rest). Names give the glyph data height; W is the wide variant of the
 * same height (same strokes, wider letter cells). DERIVED from the glyph data. */
#ifndef UI_FONTS_H
#define UI_FONTS_H

#include "rt/bits.h"

/* proportional fonts, type 1 (on/off pixels): 135 glyphs, see font_glyph_index */
#define FONT_13    0x42E64F58u
#define FONT_13W   0x42E65418u
#define FONT_15    0x42E64A98u
#define FONT_15W   0x42E658D8u    /* the usual UI font */
#define FONT_18    0x42E65D98u
/* digit fonts, type 8 (one intensity byte per pixel): 13 glyphs, see char_to_digit_glyph */
#define DIGITS_17  0x42E66258u
#define DIGITS_20  0x42E66718u
#define DIGITS_24  0x42E66BD8u
#define DIGITS_33  0x42E67098u

/* descriptor fields (offsets from the descriptor address) */
#define FONT_TYPE      0x000      /* u8: 1 proportional, 8 anti-aliased digits */
#define FONT_STRIDE    0x002      /* u16: bytes per row of the glyph data */
#define FONT_HEIGHT    0x004      /* u16: rows of the glyph data, marker row included */
#define FONT_LAST      0x006      /* u16: number of glyphs - 1 */
#define FONT_MAX_W     0x008      /* u16: widest glyph */
#define FONT_START     0x00A      /* u16[]: byte offset of each glyph in a row */
#define FONT_WIDTH     0x262      /* u16[]: width of each glyph */
#define FONT_DATA      0x4BC      /* const u8 *: glyph data (in the image) */
#define FONT_DESC_SIZE 0x4C0

/* text state (text_draw, text_width) */
#define g_font (*(volatile u32 *)0x42E68C74u)                /* current font descriptor (font_set) */
#define g_text_centred (*(volatile unsigned char *)0x42E68BE0u)   /* centre each glyph on x, fixed advance */
#define g_text_spacing (*(volatile unsigned short *)0x42E68BE2u)  /* extra pixels after each glyph */
#define TEXT_WIDTH_ADDR 0x42E68BE4u                                /* address of g_text_width */
#define g_text_width (*(volatile unsigned short *)0x42E68BE4u)    /* width + 1 of the last text_draw */

#endif
