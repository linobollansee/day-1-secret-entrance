# Install Ruby
# This script installs Ruby 3.2 using winget

Write-Host "=== Ruby Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Ruby is already installed
if (Test-Command "ruby") {
    Write-Host "[OK] Ruby is already installed!" -ForegroundColor Green
    ruby --version
    Write-Host ""
    Write-Host "To update Ruby, run: winget upgrade RubyInstallerTeam.Ruby.3.2" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Ruby 3.2..." -ForegroundColor Yellow
Write-Host ""

# Install Ruby
winget install --id RubyInstallerTeam.Ruby.3.2 -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "ruby") {
    Write-Host ""
    Write-Host "[SUCCESS] Ruby installed successfully!" -ForegroundColor Green
    ruby --version
    Write-Host ""
    Write-Host "You can now run Ruby scripts with: ruby script.rb" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] Ruby was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
