# Regenerate trace, train bypass model, rerun RTL simulation.
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

python -m pip install -q -r requirements-ml.txt
python scripts/generate_ml_trace.py --rows 5000 -o data/ml_trace.csv
python scripts/train_bypass_model.py -i data/ml_trace.csv -o results/bypass_model.json -s rtl/bypass_ml_params.sv
powershell -ExecutionPolicy Bypass -File scripts/run_sv_sim.ps1
Write-Output "ML pipeline done. See results/bypass_model.json and results/policy_comparison.csv"
