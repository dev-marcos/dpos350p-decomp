#!/usr/bin/env python3
"""Draw the fonts of the stock image as PNG sheets (build/fonts/), for reading the glyph data.

The formats are the ones the C reads (docs/MEMORY_MAP.md, "Fonts"):
  * strip fonts (fonts_init, font_metrics_build, font_char_draw, font_char_tint_draw): big-endian
    u16 stride and u16 height, then `height` rows of `stride` bytes. Row 0 marks the glyphs: a
    non-zero byte at index i (counted from the start of the data, header included) starts a glyph
    at offset i + 1. Glyph g is start[g + 1] - start[g] - 1 bytes wide (font_metrics_build stores
    the distance minus one), and the code draws its rows 1 .. height - 1 from byte
    stride x row + start[g]. Type 1 fonts are on/off; type 8 bytes are
    intensities (anti-aliased digits).
  * the 14 x 14 bitmap font at 0x40000040 (glyph_14x14_draw): 28 bytes per glyph, 2 bytes per
    row, MSB first, glyph index hi x 94 + lo - 0x4141 (GB2312 layout).

The sheets are made from the FNIRSI image: they stay in build/ and are not committed.
"""
import struct
import sys
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = 0x40000000

# descriptor (RAM), type byte, glyph data (image), name used in include/ui/fonts.h
FONTS = [
    (0x42E64F58, 1, 0x4007DA1C, "FONT_13"),
    (0x42E65418, 1, 0x4007A4EC, "FONT_13W"),
    (0x42E64A98, 1, 0x40076C98, "FONT_15"),
    (0x42E658D8, 1, 0x40072D78, "FONT_15W"),
    (0x42E65D98, 1, 0x4006DDEC, "FONT_18"),
    (0x42E66258, 8, 0x400841F0, "DIGITS_17"),
    (0x42E66718, 8, 0x400836E8, "DIGITS_20"),
    (0x42E66BD8, 8, 0x4008279C, "DIGITS_24"),
    (0x42E67098, 8, 0x400809D0, "DIGITS_33"),
]
GB_FONT = 0x40000040
GB_GLYPHS = (0x40019AF4 - GB_FONT) // 28


def png(path, w, h, rows):
    """8-bit greyscale PNG; rows: list of bytes objects of length w"""
    raw = b"".join(b"\0" + bytes(r) for r in rows)

    def chunk(t, data):
        c = struct.pack(">I", len(data)) + t + data
        return c + struct.pack(">I", zlib.crc32(t + data) & 0xFFFFFFFF)
    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 0, 0, 0, 0))
                     + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))


def strip_font(img, addr):
    """(stride, height, starts, widths, data) of the strip font at addr"""
    p = img[addr - BASE:]
    stride, height = p[0] << 8 | p[1], p[2] << 8 | p[3]
    starts = [i + 1 for i in range(4, stride + 4) if p[i]]
    widths = [starts[k + 1] - starts[k] - 1 for k in range(len(starts) - 1)]
    return stride, height, starts, widths, p[:4 + stride * height]


def glyph(font, typ, g):
    """rows of glyph g as the stock code draws them (0..255 per pixel)"""
    stride, height, starts, widths, p = font
    out = []
    for r in range(height - 1):
        o = stride * (r + 1) + starts[g]
        row = p[o:o + widths[g]]
        out.append(bytes(row) if typ == 8 else bytes(255 if v else 0 for v in row))
    return out


def sheet(glyphs, cell_w, cell_h, cols, pad=2):
    n = len(glyphs)
    rows_n = (n + cols - 1) // cols
    W, H = cols * (cell_w + pad) + pad, rows_n * (cell_h + pad) + pad
    canvas = [bytearray(b"\x30" * W) for _ in range(H)]
    for i, g in enumerate(glyphs):
        x0, y0 = pad + (i % cols) * (cell_w + pad), pad + (i // cols) * (cell_h + pad)
        for y in range(cell_h):
            for x in range(cell_w):
                canvas[y0 + y][x0 + x] = 0
        for y, row in enumerate(g):
            canvas[y0 + y][x0:x0 + len(row)] = row
    return W, H, canvas


def main():
    img = (ROOT / "build/extract/app.bin").read_bytes()
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "build/fonts"
    out.mkdir(parents=True, exist_ok=True)
    for desc, typ, addr, name in FONTS:
        f = strip_font(img, addr)
        gs = [glyph(f, typ, g) for g in range(len(f[3]))]
        W, H, c = sheet(gs, max(f[3]), f[1] - 1, 27 if typ == 1 else 13)
        png(out / f"{name.lower()}.png", W, H, c)
        print(f"{name:10} descriptor 0x{desc:08X} data 0x{addr:08X}: type {typ}, stride {f[0]}, "
              f"height {f[1]} ({f[1] - 1} rows drawn), {len(f[3])} glyphs, widths {min(f[3])}..{max(f[3])}")
    gb = []
    for k in range(GB_GLYPHS):
        p = img[GB_FONT - BASE + 28 * k:][:28]
        gb.append([bytes(255 if p[2 * r + (c >> 3)] & (0x80 >> (c & 7)) else 0 for c in range(14)) for r in range(14)])
    W, H, c = sheet(gb, 14, 14, 94)
    png(out / "gb_14x14.png", W, H, c)
    print(f"GB 14x14   data 0x{GB_FONT:08X}: {GB_GLYPHS} glyphs of 28 bytes (94 per GB2312 row)")
    print(f"-> {out}")


if __name__ == "__main__":
    main()
