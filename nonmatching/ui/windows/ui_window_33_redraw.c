/*
 * ui_window_33_redraw -- stock 0x4003DD5C (84 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Redraws window 33 with the draw function 0x4005FF88. When anim is set the window is drawn into the offscreen buffer and then revealed into the back buffer with ui_reveal_slide_down when the byte 0x42E68A8A is set, else ui_reveal_bottom_up; otherwise it is drawn straight into the back buffer.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/draw.h"
#include "ui/screens.h"
#include "ui/windows.h"
#include "shared/framebuffer.h"
#include "state/entry_pad.h"
#include "state/ui_windows.h"

#define WIN(id)  ((volatile unsigned char *)(WREC_BASE + (id) * 14u))
#define WSTK     ((volatile unsigned char *)WSTACK_BASE)

void ui_window_33_redraw(u32 anim)
{
    if (anim)
        fb_target_offscreen();
    else
        fb_target_back();
    numpad_draw();
    if (anim) {
        fb_target_back();
        if (*(volatile unsigned char *)(NUMPAD_BASE + 2))
            ui_reveal_slide_down((volatile unsigned short *)WIN(33));
        else
            ui_reveal_bottom_up((volatile unsigned short *)WIN(33));
    }
}
