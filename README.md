# CachePilot Project

AI-assisted L2 cache controller exploration for a RISC-V style CPU memory subsystem.

## Structure

- `docs/` - proposal text and grading alignment
- `rtl/` - SystemVerilog cache controller RTL
- `tb/` - testbench and workload driver
- `scripts/` - simulation scripts
- `results/` - logs and metrics

## Quick Start

1. Open PowerShell in `cpu_cache_project/`.
2. Run `powershell -ExecutionPolicy Bypass -File scripts/run_sv_sim.ps1`.
3. Review `results/policy_comparison.csv` (and per-policy logs under `results/`).

## RTL interface

The controller uses a simple handshake:

- Request: `req_valid` + `req_addr` when `req_ready` is high.
- Response: `resp_valid` + `hit` + `latency_cycles`; hold until `resp_ready` is high.

Misses run a **refill FSM** for `MISS_LATENCY` cycles (default 6) before `resp_valid` asserts; adaptive policy can **bypass** some high-tag misses without installing a line.

## Objective Metrics

- Cache hit rate
- Average access latency (cycles)
- Stall cycles
- Hardware proxy cost (policy state bits)

## Offline ML bypass (optional)

1. `pip install -r requirements-ml.txt`
2. `python scripts/generate_ml_trace.py --rows 5000 -o data/ml_trace.csv`
3. `python scripts/train_bypass_model.py` → writes `rtl/bypass_ml_params.sv` and `results/bypass_model.json`
4. Set `USE_ML_BYPASS=1` on `cache_controller` (testbench parameter) for **Adaptive+ML** vs heuristic `tag>=3`.

Or run everything: `powershell -ExecutionPolicy Bypass -File scripts/run_ml_pipeline.ps1`
