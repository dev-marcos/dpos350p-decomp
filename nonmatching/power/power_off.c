/*
 * power_off -- stock 0x4004A1B4 (28 bytes, ARM)
 * Status: NONMATCHING; behaviour verified by tools/emu (FPGA writes, then it never returns)
 * Sets FPGA selector 0x03 to 1, which cuts the power supply, then waits forever for the supply
 * to drop.
 */
#include "hw/platform.h"

#include "drivers/fpga_bus.h"
#include "power.h"

void power_off(void)
{
    fpga_selector_command_write(3);
    fpga_data_byte_write(1);
    for (;;)
        ;
}
