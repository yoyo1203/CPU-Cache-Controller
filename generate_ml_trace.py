#!/usr/bin/env python3
"""
Generate a CSV trace (default 5000 rows) for offline ML training.
Models the same address decode as rtl/cache_controller.sv (8-bit addr):
  idx  = addr[3:2]   (4 sets)
  tag  = addr[7:4]   (4-bit tag)
Teacher label bypass_teacher = 1 on adaptive-policy misses when tag >= 3 (matches RTL bypass rule).
"""
from __future__ import annotations

import argparse
import csv
import random
from dataclasses import dataclass, field


@dataclass
class SetState:
    valid0: bool = False
    valid1: bool = False
    tag0: int = 0
    tag1: int = 0
    lru: int = 0  # 0 evict way0 next
    pressure: int = 0
    reuse0: int = 0
    reuse1: int = 0


def addr_fields(addr: int) -> tuple[int, int]:
    idx = (addr >> 2) & 0x3
    tag = (addr >> 4) & 0xF
    return idx, tag


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--rows", type=int, default=5000, help="Number of trace rows")
    p.add_argument(
        "-o",
        "--output",
        default="data/ml_trace.csv",
        help="Output CSV path",
    )
    p.add_argument("--seed", type=int, default=42)
    args = p.parse_args()
    random.seed(args.seed)

    sets: list[SetState] = [SetState() for _ in range(4)]

    rows: list[dict] = []
    cycle = 0

    # Mixed workload: 40% local burst, 40% random, 20% sequential stream
    for _ in range(args.rows):
        cycle += 1
        r = random.random()
        if r < 0.4:
            base = random.choice([0x00, 0x10, 0x20, 0x30])
            addr = (base + random.randint(0, 3) * 4) & 0xFF
        elif r < 0.8:
            addr = random.randint(0, 255)
        else:
            addr = (random.randint(0, 15) * 4) & 0xFF

        idx, tag = addr_fields(addr)
        st = sets[idx]

        way0_hit = st.valid0 and (st.tag0 == tag)
        way1_hit = st.valid1 and (st.tag1 == tag)
        hit = way0_hit or way1_hit

        # Snapshot features before state update (for ML)
        reuse0 = st.reuse0
        reuse1 = st.reuse1
        pressure = st.pressure
        lru_bit = st.lru

        # Teacher bypass: adaptive policy miss with tag >= 3
        miss = not hit
        bypass_teacher = 1 if (miss and (tag >= 3)) else 0

        rows.append(
            {
                "cycle": cycle,
                "addr": addr,
                "set_idx": idx,
                "tag": tag,
                "reuse0": reuse0,
                "reuse1": reuse1,
                "pressure": pressure,
                "lru_bit": lru_bit,
                "hit": int(hit),
                "miss": int(miss),
                "bypass_teacher": bypass_teacher,
            }
        )

        # Simplified state update on hit
        if hit:
            if way0_hit and st.reuse0 < 3:
                st.reuse0 += 1
            if way1_hit and st.reuse1 < 3:
                st.reuse1 += 1
            if pressure > 0:
                st.pressure -= 1
            st.lru = 1 if way0_hit else 0
            continue

        # Miss: cold fill or conflict (simplified)
        if not st.valid0:
            st.valid0 = True
            st.tag0 = tag
            st.lru = 1
            st.reuse0 = 1
        elif not st.valid1:
            st.valid1 = True
            st.tag1 = tag
            st.lru = 0
            st.reuse1 = 1
        else:
            if tag >= 3:
                if st.pressure < 3:
                    st.pressure += 1
            else:
                evict1 = st.lru == 1
                if evict1:
                    st.tag1 = tag
                    st.reuse1 = 1
                    if st.reuse0 > 0:
                        st.reuse0 -= 1
                else:
                    st.tag0 = tag
                    st.reuse0 = 1
                    if st.reuse1 > 0:
                        st.reuse1 -= 1
                st.lru = 0 if evict1 else 1
                if st.pressure < 3:
                    st.pressure += 1

    out_path = args.output
    import os

    os.makedirs(os.path.dirname(out_path) or ".", exist_ok=True)
    with open(out_path, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    print(f"Wrote {len(rows)} rows to {out_path}")


if __name__ == "__main__":
    main()
