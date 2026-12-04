/* The drawing colour (build 2025-06-19): the block 0x42E6865C that draw_colour_set fills from a
 * colour 0xAARRGGBB and pixel_put and the text functions read. docs/DRIVERS.md, "Drawing". */
#ifndef UI_COLOUR_H
#define UI_COLOUR_H

#include "rt/bits.h"

#define DRAW_COLOUR_BASE 0x42E6865Cu                               /* +0 A, +1 R, +2 G, +3 B */
#define g_colour_alpha (*(volatile unsigned char *)0x42E6865Cu)    /* pixel_put blends when non-zero */
#define g_colour565 (*(volatile unsigned short *)0x42E68660u)      /* the colour as RGB565 */
#define g_colour (*(volatile u32 *)0x42E68664u)                    /* the colour word 0xAARRGGBB */

#endif
