# Install and Run All Solutions
# This script installs missing programming languages and runs all solutions

Write-Host "=== Day 1 Secret Entrance - Solution Runner ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Function to install via winget
function Install-Via-Winget {
    param($PackageId, $Name)
    Write-Host "Installing $Name via winget..." -ForegroundColor Yellow
    winget install --id $PackageId -e --silent --accept-source-agreements --accept-package-agreements
}

# Results array
$results = @()

Write-Host "Checking and installing required languages..." -ForegroundColor Cyan
Write-Host ""

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "ERROR: winget is not available. Please install App Installer from Microsoft Store." -ForegroundColor Red
    Write-Host "Continuing with available languages only..." -ForegroundColor Yellow
    Write-Host ""
}

# Python (usually already installed)
if (-not (Test-Command "python")) {
    Write-Host "Python not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "Python.Python.3.12" "Python"
        refreshenv
    }
}

# Node.js (usually already installed)
if (-not (Test-Command "node")) {
    Write-Host "Node.js not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "OpenJS.NodeJS" "Node.js"
        refreshenv
    }
}

# Ruby
if (-not (Test-Command "ruby")) {
    Write-Host "Ruby not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "RubyInstallerTeam.Ruby.3.2" "Ruby"
        refreshenv
    }
}

# Java
if (-not (Test-Command "java")) {
    Write-Host "Java not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "Oracle.JDK.21" "Java JDK"
        refreshenv
    }
}

# Go
if (-not (Test-Command "go")) {
    Write-Host "Go not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "GoLang.Go" "Go"
        refreshenv
    }
}

# GCC (MinGW) - usually already available if Rust is installed
if (-not (Test-Command "gcc")) {
    Write-Host "GCC not found. Installing MinGW..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "GnuWin32.Make" "MinGW"
        refreshenv
    }
}

# Rust (rustc) - usually already installed
if (-not (Test-Command "rustc")) {
    Write-Host "Rust not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "Rustlang.Rust.MSVC" "Rust"
        refreshenv
    }
}

# PHP
if (-not (Test-Command "php")) {
    Write-Host "PHP not found. Installing..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        # Try the official PHP package
        try {
            Install-Via-Winget "PHP.PHP.8.3" "PHP"
        } catch {
            # Fallback to generic PHP.PHP if specific version fails
            Install-Via-Winget "PHP.PHP" "PHP"
        }
        # Refresh environment variables
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        
        # Verify installation
        if (Test-Command "php") {
            Write-Host "PHP installed successfully!" -ForegroundColor Green
            php --version
        } else {
            Write-Host "PHP installation may require a system restart or manual PATH configuration." -ForegroundColor Yellow
        }
    }
}

# Perl
if (-not (Test-Command "perl")) {
    Write-Host "Perl not found. Installing Strawberry Perl..." -ForegroundColor Yellow
    if (Test-Command "winget") {
        Install-Via-Winget "StrawberryPerl.StrawberryPerl" "Strawberry Perl"
        refreshenv
    }
}

Write-Host ""
Write-Host "=== Running All Solutions ===" -ForegroundColor Cyan
Write-Host ""

# Change to solutions directory
Push-Location "$PSScriptRoot\..\solutions"

# Python
if (Test-Command "python") {
    Write-Host "Running Python solution..." -ForegroundColor Green
    try {
        $output = python solution.py 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Python"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Python"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Python"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# JavaScript/Node.js
if (Test-Command "node") {
    Write-Host "Running JavaScript (Node.js) solution..." -ForegroundColor Green
    try {
        $output = node solution.js 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="JavaScript"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="JavaScript"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Ruby
if (Test-Command "ruby") {
    Write-Host "Running Ruby solution..." -ForegroundColor Green
    try {
        $output = ruby solution.rb 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Ruby"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Ruby"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Ruby"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Java
if ((Test-Command "javac") -and (Test-Command "java")) {
    Write-Host "Compiling and running Java solution..." -ForegroundColor Green
    try {
        javac solution.java 2>&1 | Out-Null
        $output = java solution 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Java"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Java"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Java"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Go
if (Test-Command "go") {
    Write-Host "Running Go solution..." -ForegroundColor Green
    try {
        $output = go run solution.go 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Go"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Go"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Go"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# C
if (Test-Command "gcc") {
    Write-Host "Compiling and running C solution..." -ForegroundColor Green
    try {
        gcc solution.c -o solution_c.exe 2>&1 | Out-Null
        $output = .\solution_c.exe 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="C"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="C"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="C"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Rust
if (Test-Command "rustc") {
    Write-Host "Compiling and running Rust solution..." -ForegroundColor Green
    try {
        rustc solution.rs -o solution_rs.exe 2>&1 | Out-Null
        $output = .\solution_rs.exe 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Rust"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Rust"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Rust"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# PHP
if (Test-Command "php") {
    Write-Host "Running PHP solution..." -ForegroundColor Green
    try {
        $output = php solution.php 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="PHP"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="PHP"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="PHP"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Bash
if (Test-Command "bash") {
    Write-Host "Running Bash solution..." -ForegroundColor Green
    try {
        $output = bash solution.sh 2>&1 | Select-String -Pattern '^\d+$' | Out-String
        $results += [PSCustomObject]@{Language="Bash"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Bash"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Bash"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

# Perl
if (Test-Command "perl") {
    Write-Host "Running Perl solution..." -ForegroundColor Green
    try {
        $output = perl solution.pl 2>&1 | Out-String
        $results += [PSCustomObject]@{Language="Perl"; Status="[SUCCESS]"; Result=$output.Trim()}
        Write-Host "  Result: $($output.Trim())" -ForegroundColor White
    } catch {
        $results += [PSCustomObject]@{Language="Perl"; Status="[FAILED]"; Result=$_.Exception.Message}
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    $results += [PSCustomObject]@{Language="Perl"; Status="[NOT AVAILABLE]"; Result="N/A"}
}

Write-Host ""
Write-Host "=== Summary ===" -ForegroundColor Cyan
Write-Host ""
$results | Format-Table -AutoSize

# Check if all successful results match
$successfulResults = $results | Where-Object { $_.Status -eq "[SUCCESS]" } | Select-Object -ExpandProperty Result
$uniqueResults = $successfulResults | Select-Object -Unique

Write-Host ""
if ($uniqueResults.Count -eq 1) {
    Write-Host "[SUCCESS] All successful solutions agree! Answer: $($uniqueResults[0])" -ForegroundColor Green
} elseif ($uniqueResults.Count -gt 1) {
    Write-Host "[WARNING] Different answers found!" -ForegroundColor Yellow
    Write-Host "Results: $($uniqueResults -join ', ')" -ForegroundColor Yellow
} else {
    Write-Host "[WARNING] No successful solutions found." -ForegroundColor Yellow
}
Write-Host ""

# Return to original directory
Pop-Location
