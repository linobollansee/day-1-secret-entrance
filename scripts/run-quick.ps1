# Run All Available Solutions (No Installation)
# This script runs all solutions for languages that are already installed

Write-Host "=== Day 1 Secret Entrance - Quick Solution Runner ===" -ForegroundColor Cyan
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

Write-Host "=== Running All Available Solutions ===" -ForegroundColor Cyan
Write-Host ""

# Python
if (Test-Command "python") {
    Write-Host "▶ Python..." -ForegroundColor Green
    try {
        $output = python solution.py 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Python"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Python"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Python... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Python"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# JavaScript/Node.js
if (Test-Command "node") {
    Write-Host "▶ JavaScript..." -ForegroundColor Green
    try {
        $output = node solution.js 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ JavaScript... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="JavaScript"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Ruby
if (Test-Command "ruby") {
    Write-Host "▶ Ruby..." -ForegroundColor Green
    try {
        $output = ruby solution.rb 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Ruby"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Ruby"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Ruby... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Ruby"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Java
if ((Test-Command "javac") -and (Test-Command "java")) {
    Write-Host "▶ Java..." -ForegroundColor Green
    try {
        javac solution.java 2>&1 | Out-Null
        $output = java solution 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Java"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Java"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Java... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Java"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Go
if (Test-Command "go") {
    Write-Host "▶ Go..." -ForegroundColor Green
    try {
        $output = go run solution.go 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Go"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Go"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Go... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Go"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# C
if (Test-Command "gcc") {
    Write-Host "▶ C..." -ForegroundColor Green
    try {
        gcc solution.c -o solution_c.exe 2>&1 | Out-Null
        $output = .\solution_c.exe 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="C"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="C"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ C... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="C"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Rust
if (Test-Command "rustc") {
    Write-Host "▶ Rust..." -ForegroundColor Green
    try {
        rustc solution.rs -o solution_rs.exe 2>&1 | Out-Null
        $output = .\solution_rs.exe 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Rust"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Rust"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Rust... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Rust"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# PHP
if (Test-Command "php") {
    Write-Host "▶ PHP..." -ForegroundColor Green
    try {
        $output = php solution.php 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="PHP"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="PHP"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ PHP... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="PHP"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Bash
if (Test-Command "bash") {
    Write-Host "▶ Bash..." -ForegroundColor Green
    try {
        $output = bash solution.sh 2>&1 | Select-String -Pattern '^\d+$' | Select-Object -First 1 | Out-String
        $results += [PSCustomObject]@{Language="Bash"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Bash"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Bash... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Bash"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

# Perl
if (Test-Command "perl") {
    Write-Host "▶ Perl..." -ForegroundColor Green
    try {
        $output = perl solution.pl 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Perl"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  [SUCCESS] $($output.Trim())"
    } catch {
        $results += [PSCustomObject]@{Language="Perl"; Status="[FAILED]"; Result="Error"}
        Write-Host "  [FAILED]" -ForegroundColor Red
    }
} else {
    Write-Host "▶ Perl... [NOT INSTALLED]" -ForegroundColor Yellow
    $results += [PSCustomObject]@{Language="Perl"; Status="[NOT INSTALLED]"; Result="Not installed"}
}

Write-Host ""
Write-Host "=== Summary Table ===" -ForegroundColor Cyan
Write-Host ""
$results | Format-Table -AutoSize

# Check if all successful results match
$successfulResults = $results | Where-Object { $_.Status -eq "[SUCCESS]" } | Select-Object -ExpandProperty Result
$uniqueResults = $successfulResults | Select-Object -Unique

Write-Host ""
Write-Host "=== Final Answer ===" -ForegroundColor Cyan
if ($uniqueResults.Count -eq 1) {
    Write-Host "[SUCCESS] All successful solutions agree!" -ForegroundColor Green
    Write-Host "   Answer: $($uniqueResults[0])" -ForegroundColor White -BackgroundColor DarkGreen
} elseif ($uniqueResults.Count -gt 1) {
    Write-Host "[WARNING] Different answers found!" -ForegroundColor Yellow
    Write-Host "Results: $($uniqueResults -join ', ')" -ForegroundColor Yellow
} else {
    Write-Host "[WARNING] No successful solutions found." -ForegroundColor Red
}

$successCount = ($results | Where-Object { $_.Status -eq "[SUCCESS]" }).Count
$totalCount = $results.Count
Write-Host ""
Write-Host "Successful: $successCount/$totalCount languages" -ForegroundColor Cyan
Write-Host ""

# Return to original directory
Pop-Location
