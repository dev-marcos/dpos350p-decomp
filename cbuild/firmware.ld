/* DPOS350P firmware built from C (`make firmware`). Written once by tools/mixlink.py --freeze;
 * edit freely. Loaded and run at 0x40000000; the image must end below the ZI base 0x400954A4,
 * which the scatter-load table (cbuild/asm) zeroes at boot together with the RAM above it. */
OUTPUT_FORMAT("elf32-littlearm")
OUTPUT_ARCH(arm)
ENTRY(vectors)
SECTIONS
{
    .text 0x40000000 : {
        KEEP(*(.text.40000000))          /* exception vectors: copied to the vector page at reset */
        *(.text .text.*)
        *(.rodata .rodata.*)
        *(.data .data.*)                 /* loaded in place: no copy-down */
        *(.bss .bss.* COMMON)            /* zeros inside the image */
    }
    __image_end = .;
    ASSERT(__image_end <= 0x400954A4, "the image runs into the ZI region")
    /DISCARD/ : { *(.ARM.attributes) *(.comment) *(.note*) *(.ARM.exidx*) }
}

/* Names the C uses for things that are not defined in C or in cbuild/asm:
 * RAM globals of the ZI region (fixed addresses) and old names of assembly routines. */
DirBuf = 0x42E67BC4;
FatFs = 0x42E68C6C;
Fsid = 0x42E68D14;
LfnBuf = 0x42E6805C;
g_fpga_bus_is_output = 0x42E68D18;
g_tick_count = 0x42E68CD8;
irq_disable = gic_init;
irq_enable = local_irq_enable;
ms5351m_b = ms5351_set_clk0;
