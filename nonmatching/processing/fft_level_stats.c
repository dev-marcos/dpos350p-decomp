/*
 * fft_level_stats -- stock 0x40061F10 (724 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu when its loops find what they look for
 * (see the quirk)
 * Level statistics of the FFT bins for the level (spectrum) view, block 0x42E68668. Returns at
 * once when byte 0x42E68BC7 is set or byte +4 of the block is clear. With n = +0xF8 points and
 * h = n / 2, for the floats W[0 .. h - 5] at 0x42D364BC (bin k + 2 of the spectrum):
 *   level(k) = 20 log10(((W[k] / n) x 6.916 / s) x A / 1000 x 80 / s),
 *   s = u16 SYS+0x20, A = u64 SYS+0x50 (in that order of operations);
 * the highest level (first bin that beats the running maximum, which starts at -32767, compared
 * as int) and its bin and amplitude (long long)W[k]; the lowest level (running minimum from
 * 32767); the mean of all levels over h - 4. Then +0x10 = max, +0x28 = min, +0x30 = max - min,
 * +0x20 = mean; threshold T = (long long)(amplitude / +0x50); the first and last bins whose
 * (long long)W[k] > T give +0x38 / +0x40 = +0x100 + (bin / h) x +0x110 and +0x48 their middle;
 * +0x08 = (int)(+0x100 + (max bin / h) x +0x110); +0x18 = 10^(max / 20).
 *
 * Quirk not kept: when a loop does not run (h - 2 <= 2) or finds nothing, the stock code uses
 * whatever its caller left in d10, d12, d13 and d15 (and an unwritten stack word for the
 * amplitude). This version uses 0 for those values instead.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "libm.h"
#include "processing.h"
#include "state/levels_block.h"

#define FFT_BINS ((volatile float *)0x42D364BCu)

void fft_level_stats(void)
{
    double sum = 0.0, maxdb = 0.0, mindb = 0.0, nd, s, a, lv, n2;
    long long amp = 0, thr;
    int n, top, bot, lvl;
    u32 k, end, imax = 0, first = 0, last = 0, found = 0;

    if (*(volatile unsigned char *)0x42E68BC7u != 0 || LEVELS(f_004) == 0)
        return;
    n = (int)LEVELS(fft_points);
    end = (u32)(n / 2 - 2);
    if (end > 2) {
        nd = (double)n;
        a = (double)SYS64(0x50);
        s = (double)SYS16(0x20);
        top = -32767;
        bot = 32767;
        k = 2;
        do {
            float f = FFT_BINS[k - 2];
            lv = log10((((double)f / nd) * 6.916 / s) * a / 1000.0 * 80.0 / s) * 20.0;
            lvl = (int)lv;
            if (top < lvl) {
                top = lvl;
                imax = k;
                maxdb = lv;
                amp = (long long)f;
            }
            if (lvl < bot) {
                bot = lvl;
                mindb = lv;
            }
            sum += lv;
        } while (++k < end);
    }
    LEVELS(max_level_dbmv) = maxdb;
    LEVELS(f_028) = mindb;
    LEVELS(level_range) = maxdb - mindb;
    LEVELS(f_020) = sum / (double)(n / 2 - 4);
    thr = (long long)((double)amp / LEVELS(amplitude_scale));

    n = (int)LEVELS(fft_points);
    end = (u32)(n / 2 - 2);
    if (end > 2) {
        for (k = 2; k < end; k++) {
            if (thr < (long long)FFT_BINS[k - 2]) {
                if (!found) {
                    found = 1;
                    first = k;
                }
                last = k;
            }
        }
    }
    n = (int)LEVELS(fft_points);
    n2 = (double)(n / 2);
    {
        double step = (double)LEVELS(f_110), base = (double)LEVELS(bin_width);
        double lo = base + ((double)(int)first / n2) * step;
        double hi = base + ((double)(int)last / n2) * step;
        LEVELS(above_last_freq) = hi;
        LEVELS(above_first_freq) = lo;
        LEVELS(f_048) = (lo + hi) * 0.5;
    }
    n = (int)LEVELS(fft_points);
    LEVELS(max_freq) = (unsigned int)(int)((double)LEVELS(bin_width) +
                                           ((double)(int)imax / (double)(n / 2)) * (double)LEVELS(f_110));
    LEVELS(max_volts) = pow(10.0, LEVELS(max_level_dbmv) / 20.0);
}
