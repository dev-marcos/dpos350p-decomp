/*
 * timebase_apply -- stock 0x4003F894 (36 bytes, ARM)
 * Status: NONMATCHING; behaviour (incl. the ordered MMIO access sequence) verified by tools/emu
 * Time-base set-up (sample_rate_params_set, fpga_params_6e4_sync) and the three 0x40063xxx helpers.
 */
#include "hw/platform.h"

#include "hw/fpga.h"
#include "acquisition.h"
#include "fpga.h"
#include "stock_asm.h"

void timebase_apply(void)
{
    sample_rate_params_set();
    fpga_params_6e4_sync();
    adc_lanes_config_for_rate();
    smec_byte_params_sync();
    fpga_counter_step_all();
}
