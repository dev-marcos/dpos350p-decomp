/* The large RAM buffers (build 2025-06-19): base addresses, for tools/name_globals.py and the C.
 * What each holds is in docs/DRIVERS.md (the section named on each line); levels are DERIVED
 * from the code that fills and reads them. */
#ifndef STATE_BUFFERS_H
#define STATE_BUFFERS_H

/* acquisition and traces */
#define HIT_BUF 0x400954A4u          /* hit counts per trace, u16, 0x12BE70 bytes each (intensity view) */
#define TRACE_BUF 0x411AF3E8u        /* trace sample buffers, u16, 0x927C0 bytes each */
#define TRACE_DISP_BUF 0x413F92E8u   /* trace display buffers, u16, 0x927C0 bytes each */
#define RESAMPLE_BUF 0x416431E8u     /* resampling output (zoom, generator, Bode curves) */
#define ROLL_HIST_BUF 0x42AC7CF4u    /* roll-mode history, two buffers 0x62250 bytes apart */
#define CAPTURE_BUF 0x42C62AF4u      /* sample buffer, channels 0xC738 samples apart */
#define FFT_MAG 0x42D364B4u          /* FFT magnitudes (float) */
#define CSI_BANKS 0x42DF76D4u        /* raw ADC bytes from the CSI, banks of 0x2134 bytes */

/* views */
#define FFT_SPURS 0x42E3C000u        /* FFT spur lists (settings record C) */
#define GEN_BACKUP 0x42E428F4u       /* copy of the generator block (0x2F70 bytes) */
#define INTENSITY_PAL_A 0x42E45864u  /* RGB565 palette of the intensity view, three 1500-entry parts */
#define INTENSITY_PAL_B 0x42E47B8Cu  /* the other palette: blue - cyan - green - yellow - red */
#define SETTINGS_D 0x42E554B0u       /* settings record D: 4 words, then 300 x (word, double, double) */
#define LEVEL_RAMP_A 0x42E56C30u     /* colour ramp of the level graphs (271 entries used) */
#define LEVEL_RAMP_B 0x42E583A0u     /* the second level-graph ramp (460 words) */
#define LEVEL_PLOT 0x42E5F010u       /* u16 plot points of the level view */

#endif
