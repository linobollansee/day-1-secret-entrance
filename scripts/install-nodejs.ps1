# Install Node.js
# This script installs Node.js (JavaScript runtime) using winget

Write-Host "=== Node.js Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Node.js is already installed
if (Test-Command "node") {
    Write-Host "[OK] Node.js is already installed!" -ForegroundColor Green
    node --version
    npm --version
    Write-Host ""
    Write-Host "To update Node.js, run: winget upgrade OpenJS.NodeJS" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Node.js..." -ForegroundColor Yellow
Write-Host ""

# Install Node.js
winget install --id OpenJS.NodeJS -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "node") {
    Write-Host ""
    Write-Host "[SUCCESS] Node.js installed successfully!" -ForegroundColor Green
    node --version
    npm --version
    Write-Host ""
    Write-Host "You can now run JavaScript with: node script.js" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "⚠️  Node.js was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
