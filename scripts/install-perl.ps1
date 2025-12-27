# Install Perl
# This script installs Strawberry Perl using winget

Write-Host "=== Perl Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Perl is already installed
if (Test-Command "perl") {
    Write-Host "[OK] Perl is already installed!" -ForegroundColor Green
    perl --version | Select-Object -First 2
    Write-Host ""
    Write-Host "To update Perl, run: winget upgrade StrawberryPerl.StrawberryPerl" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Strawberry Perl..." -ForegroundColor Yellow
Write-Host ""

# Install Strawberry Perl
winget install --id StrawberryPerl.StrawberryPerl -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "perl") {
    Write-Host ""
    Write-Host "[SUCCESS] Perl installed successfully!" -ForegroundColor Green
    perl --version | Select-Object -First 2
    Write-Host ""
    Write-Host "Run Perl scripts with: perl script.pl" -ForegroundColor Cyan
    Write-Host "Install modules with: cpan Module::Name" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] Perl was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
