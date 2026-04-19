param(
    [string]$OutDir = "results"
)

$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$simv = Join-Path $OutDir "simv.out"
$comparison = Join-Path $OutDir "policy_comparison.csv"
"policy_id,policy_name,total,hits,hit_rate_pct,avg_latency" | Out-File -FilePath $comparison -Encoding ascii

$policies = @(
    @{ Id = 0; Name = "LRU" },
    @{ Id = 1; Name = "Pseudo-LRU" },
    @{ Id = 2; Name = "Adaptive" }
)

foreach ($p in $policies) {
    $id = $p.Id
    $name = $p.Name
    $log = Join-Path $OutDir ("cache_sim_policy_" + $id + ".log")

    iverilog -g2012 -I rtl -P tb_cache_controller.POLICY=$id -P tb_cache_controller.USE_ML_BYPASS=0 -o $simv `
        rtl/cache_controller.sv `
        tb/tb_cache_controller.sv

    if ($LASTEXITCODE -ne 0) {
        Write-Error "iverilog compile failed for policy $id."
        exit 1
    }

    $simOut = vvp $simv
    if ($LASTEXITCODE -ne 0) {
        Write-Error "vvp simulation failed for policy $id."
        exit 1
    }

    $simOut | Tee-Object -FilePath $log | Out-Null

    $summary = ($simOut | Where-Object { $_ -like "summary,*" } | Select-Object -Last 1)
    if (-not $summary) {
        Write-Error "summary line missing for policy $id."
        exit 1
    }

    $parts = $summary -split ","
    $total = ($parts[2] -split "=")[1]
    $hits = ($parts[3] -split "=")[1]
    $hitRate = ($parts[4] -split "=")[1]
    $avgLat = ($parts[5] -split "=")[1]
    "$id,$name,$total,$hits,$hitRate,$avgLat" | Add-Content -Path $comparison -Encoding ascii
}

# Adaptive + offline ML bypass (same POLICY=2, USE_ML_BYPASS=1)
$logMl = Join-Path $OutDir "cache_sim_policy_adaptive_ml.log"
iverilog -g2012 -I rtl -P tb_cache_controller.POLICY=2 -P tb_cache_controller.USE_ML_BYPASS=1 -o $simv `
    rtl/cache_controller.sv `
    tb/tb_cache_controller.sv
if ($LASTEXITCODE -ne 0) {
    Write-Error "iverilog compile failed for adaptive+ML."
    exit 1
}
$simOutMl = vvp $simv
if ($LASTEXITCODE -ne 0) {
    Write-Error "vvp simulation failed for adaptive+ML."
    exit 1
}
$simOutMl | Tee-Object -FilePath $logMl | Out-Null
$summaryMl = ($simOutMl | Where-Object { $_ -like "summary,*" } | Select-Object -Last 1)
if ($summaryMl) {
    $parts = $summaryMl -split ","
    $total = ($parts[2] -split "=")[1]
    $hits = ($parts[3] -split "=")[1]
    $hitRate = ($parts[4] -split "=")[1]
    $avgLat = ($parts[5] -split "=")[1]
    "3,Adaptive+ML,$total,$hits,$hitRate,$avgLat" | Add-Content -Path $comparison -Encoding ascii
}

Write-Output "Done: $comparison"

# --- Auto-compare: rank policies (same workload for all runs) ---
$rows = Import-Csv $comparison
if ($rows.Count -ge 1) {
    $bestHit = $rows | Sort-Object { [double]$_.hit_rate_pct } -Descending | Select-Object -First 1
    $bestLat = $rows | Sort-Object { [double]$_.avg_latency } | Select-Object -First 1
    Write-Output ""
    Write-Output "=== Policy comparison (same testbench) ==="
    Write-Output ("Best hit rate:  {0} ({1}%)" -f $bestHit.policy_name, $bestHit.hit_rate_pct)
    Write-Output ("Best latency:   {0} ({1} cycles avg)" -f $bestLat.policy_name, $bestLat.avg_latency)
    # Combined: highest hit rate; tie-break lower avg_latency; then lower policy_id
    $ranked = $rows | Sort-Object @{ Expression = { [double]$_.hit_rate_pct }; Descending = $true }, @{ Expression = { [double]$_.avg_latency }; Descending = $false }, @{ Expression = { [int]$_.policy_id }; Descending = $false }
    $overall = $ranked | Select-Object -First 1
    Write-Output ("Recommended:    {0} (best hit rate; ties broken by lower avg_latency, then policy_id)" -f $overall.policy_name)
    Write-Output ""
    $rows | ForEach-Object {
        Write-Output ("  {0,-14}  hits={1}/{2}  rate={3}%  avg_lat={4}" -f $_.policy_name, $_.hits, $_.total, $_.hit_rate_pct, $_.avg_latency)
    }
}
