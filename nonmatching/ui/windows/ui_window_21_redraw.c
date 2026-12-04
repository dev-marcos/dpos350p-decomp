/*
 * ui_window_21_redraw -- stock 0x4003DA50 (56 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Redraws window 21 with the draw function 0x40024E38. When anim is set the window is drawn into the offscreen buffer and then revealed into the back buffer with ui_reveal_slide_down; otherwise it is drawn straight into the back buffer.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "ui/draw.h"
#include "ui/screens.h"
#include "ui/windows.h"
#include "shared/framebuffer.h"
#include "state/ui_windows.h"

#define WIN(id)  ((volatile unsigned char *)(WREC_BASE + (id) * 14u))
#define WSTK     ((volatile unsigned char *)WSTACK_BASE)

void ui_window_21_redraw(u32 anim)
{
    if (anim)
        fb_target_offscreen();
    else
        fb_target_back();
    list_a_delete_confirm_draw();
    if (anim) {
        fb_target_back();
        ui_reveal_slide_down((volatile unsigned short *)WIN(21));
    }
}
