/*
 * numpad_draw -- stock 0x4005FF88 (1376 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Draws the numeric keypad in the box at 0x42E646F4 (x, y, w, h u16): a dark frame with the title string 0x42E68A8B, then 4 rows x 4 keys of 0x5A x 0x3C, 0x5D x 0x3F apart: digits 7 8 9 / 4 5 6 / 1 2 3 / . 0 and the function keys (colour 0x202020). Each key is a touch button (records 0x42E62A18..0x42E62AAE), highlighted in the colour W32 0x409223B4 when pressed; the keypad mode byte 0x42E68A89 = 1..6 disables some keys (11, 12, 15) and picks the glyphs of keys 7, 11 and 15 and the '+-' of key 12.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/draw.h"
#include "ui/input.h"
#include "ui/screens.h"
#include "shared/access.h"
#include "state/levels_block.h"
#include "state/touch_buttons.h"
#include "ui/fonts.h"

/* Same functions, declared the way the stock code calls them (see the definitions for the
 * full interface): the C must pass exactly these registers. */
u32 number_text_width_mode0_raw(u32 lo, u32 hi, u32 dec) __asm__("number_text_width_mode0");
void glyph_alpha_draw_raw(u32 x, u32 y, u32 s) __asm__("glyph_alpha_draw");

#define BLK LEVELS_BASE
#define ADV TEXT_WIDTH_ADDR

#define REC BTN_TABLE

void numpad_draw(void)
{
    static const unsigned char lab[16] = {7, 8, 9, 100, 4, 5, 6, 100, 1, 2, 3, 100, 100, 0, 100, 100};
    static const unsigned short off[16] = {0xA66, 0xA70, 0xA7A, 0xA98, 0xA48, 0xA52, 0xA5C, 0xAA2,
                                           0xA2A, 0xA34, 0xA3E, 0xAAC, 0xA84, 0xA20, 0xA8E, 0xAB6};
    u32 x0, y0, w, h, x, ry, row, col, k, mode, lb, tw, gx, gs, dis;
    volatile unsigned char *rec;
    const char *s;
    x0 = H16(0x42E646F4u);
    y0 = H16(0x42E646F6u);
    w = H16(0x42E646F8u);
    h = H16(0x42E646FAu);
    draw_colour_set(0);
    rect_fill(x0, y0, w, h);
    y0 += 1;
    x = x0 + 1;
    font_set(DIGITS_24);
    text_spacing_set(5);
    draw_colour_set(0x202020);
    rect_fill(x & 0xFFFF, y0 & 0xFFFF, (w - 2) & 0xFFFF, 0x3C);
    draw_colour_set(0xCCCCCC);
    text_shadow_draw((x + 0x1E) & 0xFFFF, (y0 + 0x13) & 0xFFFF, (const char *)0x42E68A8Bu, 1, 2, 0);
    ry = y0 + 0x3F;
    k = 0;
    for (row = 4; row; row--) {
        for (col = 0; col < 4; col++, k++, x += 0x5D) {
            lb = lab[k];
            rec = (volatile unsigned char *)(REC + off[k]);
            draw_colour_set(lb == 100 ? 0x202020 : 0x303030);
            rect_fill(x & 0xFFFF, ry & 0xFFFF, 0x5A, 0x3C);
            mode = B8(0x42E68A89u);
            if (mode == 2 || mode == 3)
                dis = k == 11 || k == 15;
            else if (mode == 1)
                dis = k == 12;
            else if (mode == 4)
                dis = k == 15;
            else if (mode == 5)
                dis = k == 11 || k == 12 || k == 15;
            else
                dis = 0;
            if (dis) {
                touch_button_disable(rec);
            } else {
                touch_button_set_rect(x & 0xFFFF, ry & 0xFFFF, 0x5A, 0x3C, rec);
                if (rec[1]) {
                    draw_colour_set(W32(0x409223B4u));
                    rect_fill(x & 0xFFFF, ry & 0xFFFF, 0x5A, 0x3C);
                }
            }
            draw_colour_set(0xCCCCCC);
            if (lb <= 9) {
                tw = number_text_width_mode0_raw(lb, 0, 0);
                number_draw_mode0((x + ((0x5A - tw) >> 1)) & 0xFFFF, (ry + 0x12) & 0xFFFF, lb, 0, 0);
                continue;
            }
            gs = 0;
            gx = 0;
            s = 0;
            if (k == 3) {
                glyph_alpha_draw_raw((x + 0x20) & 0xFFFF, (ry + 0x15) & 0xFFFF, IMGU(40087b94));
                continue;
            } else if (k == 14) {
                s = (const char *)IMG(400604e8);
            } else if (k == 12) {
                mode = B8(0x42E68A89u);
                if (mode == 2 || mode == 3 || mode == 4)
                    s = (const char *)IMG(400604ec);
            } else if (k == 7) {
                switch (B8(0x42E68A89u)) {
                case 1: gx = 0x21; gs = IMGU(40087f10); break;
                case 2: gx = 0x21; gs = IMGU(40088094); break;
                case 3: gx = 0x10; gs = IMGU(40084e30); break;
                case 4: gx = 0x1D; gs = IMGU(400879a0); break;
                case 5: gx = 0x1F; gs = IMGU(40087d5c); break;
                case 6: gx = 0x23; gs = IMGU(4008c2b8); break;
                }
            } else if (k == 11) {
                mode = B8(0x42E68A89u);
                if (mode == 1) {
                    gx = 0x1A; gs = IMGU(40087548);
                } else if (mode == 4) {
                    gx = 0x26; gs = IMGU(4008c60c);
                }
            } else if (k == 15) {
                if (B8(0x42E68A89u) == 1) {
                    gx = 0x18; gs = IMGU(400872b4);
                }
            }
            if (s) {
                tw = text_width(s);
                text_draw((x + ((0x5A - tw) >> 1)) & 0xFFFF, (ry + 0x12) & 0xFFFF, s);
            } else if (gs) {
                glyph_alpha_draw_raw((x + gx) & 0xFFFF, (ry + 0x16) & 0xFFFF, gs);
            }
        }
        ry += 0x3F;
        x = x0 + 1;
    }
    (void)h;
}
