# Run All Available Part 2 Solutions (No Installation)
# This script runs all part 2 solutions for languages that are already installed

Write-Host "=== Day 1 Secret Entrance - Part 2 Quick Solution Runner ===" -ForegroundColor Cyan
Write-Host ""

# Change to solutions directory
Push-Location "$PSScriptRoot\..\solutions"

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Results array
$results = @()
$scriptStartTime = Get-Date

Write-Host "=== Running All Available Part 2 Solutions ===" -ForegroundColor Cyan
Write-Host ""

# Python
if (Test-Command "python") {
    Write-Host ">> Python..." -ForegroundColor Green
    $start = Get-Date
    $output = python solution_part2.py 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0) {
        $results += [PSCustomObject]@{Language="Python"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="Python"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Python... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Python"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# JavaScript/Node.js
if (Test-Command "node") {
    Write-Host ">> JavaScript..." -ForegroundColor Green
    $start = Get-Date
    $output = node solution_part2.js 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0) {
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> JavaScript... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="JavaScript"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Ruby
if (Test-Command "ruby") {
    Write-Host ">> Ruby..." -ForegroundColor Green
    $start = Get-Date
    $output = ruby solution_part2.rb 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0) {
        $results += [PSCustomObject]@{Language="Ruby"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="Ruby"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Ruby... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Ruby"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Java
if ((Test-Command "javac") -and (Test-Command "java")) {
    Write-Host ">> Java..." -ForegroundColor Green
    $start = Get-Date
    javac solution_part2.java 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        $output = java solution_part2 2>&1 | Out-String
        $elapsed = ((Get-Date) - $start).TotalMilliseconds
        if ($LASTEXITCODE -eq 0) {
            $results += [PSCustomObject]@{Language="Java"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
            Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
        } else {
            $results += [PSCustomObject]@{Language="Java"; Status="[FAIL]"; Result="Error"; Time="-"}
            Write-Host "  [FAIL] Failed" -ForegroundColor Red
        }
    } else {
        $results += [PSCustomObject]@{Language="Java"; Status="[FAIL]"; Result="Compilation failed"; Time="-"}
        Write-Host "  [FAIL] Compilation failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Java... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Java"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Go
if (Test-Command "go") {
    Write-Host ">> Go..." -ForegroundColor Green
    $start = Get-Date
    $output = go run solution_part2.go 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0) {
        $results += [PSCustomObject]@{Language="Go"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="Go"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Go... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Go"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# C
if (Test-Command "gcc") {
    Write-Host ">> C..." -ForegroundColor Green
    $start = Get-Date
    gcc solution_part2.c -o solution_part2_c.exe 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        $output = .\solution_part2_c.exe 2>&1 | Out-String
        $elapsed = ((Get-Date) - $start).TotalMilliseconds
        if ($LASTEXITCODE -eq 0) {
            $results += [PSCustomObject]@{Language="C"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
            Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
        } else {
            $results += [PSCustomObject]@{Language="C"; Status="[FAIL]"; Result="Error"; Time="-"}
            Write-Host "  [FAIL] Failed" -ForegroundColor Red
        }
    } else {
        $results += [PSCustomObject]@{Language="C"; Status="[FAIL]"; Result="Compilation failed"; Time="-"}
        Write-Host "  [FAIL] Compilation failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> C... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="C"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Rust
if (Test-Command "rustc") {
    Write-Host ">> Rust..." -ForegroundColor Green
    $start = Get-Date
    rustc solution_part2.rs -o solution_part2_rs.exe 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        $output = .\solution_part2_rs.exe 2>&1 | Out-String
        $elapsed = ((Get-Date) - $start).TotalMilliseconds
        if ($LASTEXITCODE -eq 0) {
            $results += [PSCustomObject]@{Language="Rust"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
            Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
        } else {
            $results += [PSCustomObject]@{Language="Rust"; Status="[FAIL]"; Result="Error"; Time="-"}
            Write-Host "  [FAIL] Failed" -ForegroundColor Red
        }
    } else {
        $results += [PSCustomObject]@{Language="Rust"; Status="[FAIL]"; Result="Compilation failed"; Time="-"}
        Write-Host "  [FAIL] Compilation failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Rust... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Rust"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# PHP
if (Test-Command "php") {
    Write-Host ">> PHP..." -ForegroundColor Green
    $start = Get-Date
    $output = php solution_part2.php 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0 -and $output -match "Password \(Part 2\): \d+" -and $output -notmatch "Warning:") {
        $results += [PSCustomObject]@{Language="PHP"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="PHP"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> PHP... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="PHP"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Bash
if (Test-Command "bash") {
    Write-Host ">> Bash..." -ForegroundColor Green
    $start = Get-Date
    # Suppress stderr to avoid line ending issues
    $output = bash solution_part2.sh 2>$null | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($output -match "Password \(Part 2\): (\d+)") {
        $cleanOutput = "Password (Part 2): $($Matches[1])"
        $results += [PSCustomObject]@{Language="Bash"; Status="[OK]"; Result=$cleanOutput; Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $cleanOutput ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="Bash"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed (line ending issues)" -ForegroundColor Yellow
    }
} else {
    Write-Host ">> Bash... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Bash"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# Perl
if (Test-Command "perl") {
    Write-Host ">> Perl..." -ForegroundColor Green
    $start = Get-Date
    $output = perl solution_part2.pl 2>&1 | Out-String
    $elapsed = ((Get-Date) - $start).TotalMilliseconds
    if ($LASTEXITCODE -eq 0) {
        $results += [PSCustomObject]@{Language="Perl"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
        Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
    } else {
        $results += [PSCustomObject]@{Language="Perl"; Status="[FAIL]"; Result="Error"; Time="-"}
        Write-Host "  [FAIL] Failed" -ForegroundColor Red
    }
} else {
    Write-Host ">> Perl... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Perl"; Status="[SKIP]"; Result="Not installed"; Time="-"}
}

# PowerShell
Write-Host ">> PowerShell..." -ForegroundColor Green
$start = Get-Date
$ErrorActionPreference = "SilentlyContinue"
$psOutput = powershell.exe -NoProfile -File .\solution_part2.ps1 2>&1 | Out-String
$ErrorActionPreference = "Stop"
$elapsed = ((Get-Date) - $start).TotalMilliseconds
if ($psOutput -match "Password \(Part 2\): (\d+)") {
    $cleanOutput = "Password (Part 2): $($Matches[1])"
    $results += [PSCustomObject]@{Language="PowerShell"; Status="[OK]"; Result=$cleanOutput; Time="$([math]::Round($elapsed))ms"}
    Write-Host "  [OK] $cleanOutput ($([math]::Round($elapsed))ms)" -ForegroundColor Green
} else {
    $results += [PSCustomObject]@{Language="PowerShell"; Status="[FAIL]"; Result="Error"; Time="-"}
    Write-Host "  [FAIL] Failed" -ForegroundColor Red
}

# Batch
Write-Host ">> Batch..." -ForegroundColor Green
$start = Get-Date
$output = cmd /c solution_part2.bat 2>&1 | Out-String
$elapsed = ((Get-Date) - $start).TotalMilliseconds
if ($LASTEXITCODE -eq 0 -and $output -match "Password \(Part 2\): \d+") {
    $results += [PSCustomObject]@{Language="Batch"; Status="[OK]"; Result=$output.Trim(); Time="$([math]::Round($elapsed))ms"}
    Write-Host "  [OK] $($output.Trim()) ($([math]::Round($elapsed))ms)" -ForegroundColor Green
} else {
    $results += [PSCustomObject]@{Language="Batch"; Status="[FAIL]"; Result="Error"; Time="-"}
    Write-Host "  [FAIL] Failed" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== Summary Table ===" -ForegroundColor Cyan
Write-Host ""
$results | Format-Table -AutoSize

# Check if all successful results match
$successfulResults = $results | Where-Object { $_.Status -eq "[OK]" }
$uniqueAnswers = $successfulResults | Group-Object -Property Result | Select-Object -ExpandProperty Name

Write-Host ""
Write-Host "=== Final Answer ===" -ForegroundColor Cyan
if ($uniqueAnswers.Count -eq 1) {
    Write-Host "[SUCCESS] All successful solutions agree!" -ForegroundColor Green
    # Extract just the number from "Password (Part 2): 6166"
    if ($uniqueAnswers[0] -match "Password \(Part 2\): (\d+)") {
        Write-Host "" 
        Write-Host "   " -NoNewline
        Write-Host $Matches[1] -ForegroundColor Yellow -BackgroundColor DarkGreen
    }
} elseif ($uniqueAnswers.Count -gt 1) {
    Write-Host "[WARNING] Different answers found!" -ForegroundColor Yellow
    foreach ($answer in $uniqueAnswers) {
        Write-Host "   - $answer" -ForegroundColor Yellow
    }
} else {
    Write-Host "[ERROR] No successful solutions found." -ForegroundColor Red
}

$successCount = ($results | Where-Object { $_.Status -eq "[OK]" }).Count
$totalCount = $results.Count
$totalElapsed = ((Get-Date) - $scriptStartTime).TotalSeconds
Write-Host ""
Write-Host "Successful: $successCount/$totalCount languages" -ForegroundColor Cyan
Write-Host "Total time: $([math]::Round($totalElapsed, 2))s" -ForegroundColor Cyan
Write-Host ""

# Return to original directory
Pop-Location
