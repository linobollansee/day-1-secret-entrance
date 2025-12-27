# Install Rust
# This script installs Rust programming language using winget

Write-Host "=== Rust Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Rust is already installed
if (Test-Command "rustc") {
    Write-Host "[OK] Rust is already installed!" -ForegroundColor Green
    rustc --version
    cargo --version
    Write-Host ""
    Write-Host "To update Rust, run: rustup update" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Rust (MSVC toolchain)..." -ForegroundColor Yellow
Write-Host ""

# Install Rust
winget install --id Rustlang.Rust.MSVC -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "rustc") {
    Write-Host ""
    Write-Host "[SUCCESS] Rust installed successfully!" -ForegroundColor Green
    rustc --version
    cargo --version
    Write-Host ""
    Write-Host "Compile Rust programs with: rustc program.rs" -ForegroundColor Cyan
    Write-Host "Use Cargo for projects: cargo new myproject" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "⚠️  Rust was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
