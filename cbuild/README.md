# cbuild: the firmware built from C (branch `relink-tests`)

`make firmware` builds `build/fw/app.bin` from:

| Input | What |
|---|---|
| `nonmatching/**/*.c` | all 1,264 functions written in C, compiled with the flags of `tools/nmbuild.py` (the objects `make emutest` checks) |
| `cbuild/asm/sec_*.s` | the assembly that has no C: startup and exception vectors, CP15 cache/MMU code, the sample-rate switch `0x4003F2F4`, the 4 functions with undefined stock behaviour, the library entries with a register interface, `power_off`, and the data blobs (fonts, pictures, rodata), each placed by `.incbin` from `data/` |
| `cbuild/asm/rem_*.s` | data that lived inside a function now written in C and that something still names (`d_XXXXXXXX`) |
| `cbuild/firmware.ld` | link script: vectors first, then everything else wherever it lands; ends below the ZI base `0x400954A4`; names for the RAM globals |

Nothing here depends on the stock addresses or on an analysis of the stock image: change a C
file, run `make firmware`, and the linker places everything again. `tools/fw_reloc.py` writes
`build/fw/reloc.json` (where each stock function went) for the emulator hooks.

**This is not the matching build.** `make check` (the byte-identical ISO from `asm/`) is
unaffected. **Emulator only:** do not write an image built from this to a device until a
recovery path is known (`docs/STATUS.md`, step 5).

```bash
make firmware                                                          # inside dpos-re
node tools/mix_check.mjs --image build/fw/app.bin --reloc build/fw/reloc.json   # on the host
```

The files were written once by `python3 tools/mixlink.py --freeze cbuild` (see `docs/SPLIT.md`,
"Mixed link" and "Firmware from C"). They are sources now: edit them directly. Re-running the
freeze overwrites them.

Rules that still hold when you edit:
- the image must end below `0x400954A4` (the link asserts it; about 30 KB are free);
- RAM above that address is zeroed at boot by `__scatterload_zeroinit` and its globals keep
  their fixed addresses (`include/`, and the names at the end of `firmware.ld`);
- no NEON in the C (`-mfpu=vfpv4`): the browser emulator does not model it.
