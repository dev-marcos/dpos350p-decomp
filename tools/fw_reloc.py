#!/usr/bin/env python3
"""Where every stock function went in a firmware built from C (`make firmware`, tools/mixlink.py).

  fw_reloc.py build/fw/app.elf build/fw/reloc.json

The emulator hooks some routines and starts at RESET by stock address. reloc.json lists
[stock start, stock end, delta] per stock function, found by name in the ELF: the C name
(nonmatching/ header) for a function written in C, the symbol-table name otherwise. A stock
function that is no longer in the image (a fragment the C absorbed) maps to address 1, where no
hook can fire. `node tools/sim/tests/boot.mjs --reloc` and tools/mix_check.mjs read it.
"""
import csv
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
from tools import srcindex      # noqa: E402


def main():
    elf, out = sys.argv[1], sys.argv[2]
    st = subprocess.run(["arm-none-eabi-nm", elf], capture_output=True, text=True, check=True).stdout
    val = {f[2]: int(f[0], 16) for f in (l.split() for l in st.splitlines()) if len(f) == 3}
    cname = {a: srcindex.name_of(p) for a, p in srcindex.sources().items()}
    spans, gone = [], []
    for r in csv.DictReader(open(ROOT / "symbols/symbols_2025-06-19.csv")):
        if not (r["type"].startswith("function") or r["name"] == "vectors"):
            continue
        a, n = int(r["address"], 16), int(r["size"])
        name = cname.get(a, r["name"])
        if name in val:
            # a C function is a different body: only its entry maps; assembly maps as a whole
            spans.append([a, a + (1 if a in cname else n), (val[name] & ~1) - a])
        else:
            spans.append([a, a + 1, 1 - a])
            gone.append(r["name"])
    Path(out).write_text(json.dumps(spans))
    print(f"{len(spans)} stock functions mapped, {len(gone)} not in the image: {', '.join(gone)}")


if __name__ == "__main__":
    main()
