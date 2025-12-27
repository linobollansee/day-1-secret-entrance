# Install Python
# This script installs Python 3.12 using winget

Write-Host "=== Python Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Python is already installed
if (Test-Command "python") {
    Write-Host "[OK] Python is already installed!" -ForegroundColor Green
    python --version
    Write-Host ""
    Write-Host "To update Python, run: winget upgrade Python.Python.3.12" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Python 3.12..." -ForegroundColor Yellow
Write-Host ""

# Install Python
winget install --id Python.Python.3.12 -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "python") {
    Write-Host ""
    Write-Host "[SUCCESS] Python installed successfully!" -ForegroundColor Green
    python --version
    Write-Host ""
    Write-Host "You can now run Python scripts with: python script.py" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] Python was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
