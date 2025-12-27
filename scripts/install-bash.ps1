# Install Bash (Git Bash)
# This script installs Git for Windows which includes Git Bash

Write-Host "=== Bash Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Bash is already installed
if (Test-Command "bash") {
    Write-Host "[OK] Bash is already installed!" -ForegroundColor Green
    bash --version | Select-Object -First 1
    Write-Host ""
    Write-Host "To update Git (includes Bash), run: winget upgrade Git.Git" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Git for Windows (includes Bash)..." -ForegroundColor Yellow
Write-Host ""

# Install Git which includes Bash
winget install --id Git.Git -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "bash") {
    Write-Host ""
    Write-Host "[SUCCESS] Bash installed successfully!" -ForegroundColor Green
    bash --version | Select-Object -First 1
    Write-Host ""
    Write-Host "Run Bash scripts with: bash script.sh" -ForegroundColor Cyan
    Write-Host "Open Git Bash terminal: start bash" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] Git/Bash was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Troubleshooting steps:" -ForegroundColor Cyan
    Write-Host "  1. Restart your terminal" -ForegroundColor White
    Write-Host "  2. Restart your computer" -ForegroundColor White
    Write-Host "  3. Check if Git Bash is installed at:" -ForegroundColor White
    Write-Host "     C:\Program Files\Git\bin\bash.exe" -ForegroundColor White
    Write-Host "  4. You can also use WSL (Windows Subsystem for Linux)" -ForegroundColor White
    Write-Host "     Install with: wsl --install" -ForegroundColor White
}

Write-Host ""
