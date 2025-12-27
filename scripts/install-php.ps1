# Install PHP
# This script installs PHP using winget

Write-Host "=== PHP Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if PHP is already installed
if (Test-Command "php") {
    Write-Host "[OK] PHP is already installed!" -ForegroundColor Green
    php --version
    Write-Host ""
    Write-Host "To update PHP, run: winget upgrade PHP.PHP" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing PHP..." -ForegroundColor Yellow
Write-Host ""

# Try to install PHP 8.3 first, then fallback to generic
$installed = $false
$packages = @("PHP.PHP.8.3", "PHP.PHP")

foreach ($pkg in $packages) {
    Write-Host "Trying package: $pkg" -ForegroundColor Yellow
    try {
        winget install --id $pkg -e --silent --accept-source-agreements --accept-package-agreements
        if ($LASTEXITCODE -eq 0) {
            $installed = $true
            break
        }
    } catch {
        Write-Host "  Failed, trying next option..." -ForegroundColor Yellow
    }
}

if (-not $installed) {
    Write-Host ""
    Write-Host "[WARNING] Automatic installation failed. Manual installation recommended:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Download PHP from: https://windows.php.net/download/" -ForegroundColor Cyan
    Write-Host "Or use Chocolatey: choco install php" -ForegroundColor Cyan
    Write-Host ""
    exit 1
}

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path", "Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path", "User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 3

if (Test-Command "php") {
    Write-Host ""
    Write-Host "[SUCCESS] PHP installed successfully!" -ForegroundColor Green
    php --version
    Write-Host ""
    Write-Host "Run PHP scripts with: php script.php" -ForegroundColor Cyan
    Write-Host "Start built-in server: php -S localhost:8000" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] PHP was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Troubleshooting steps:" -ForegroundColor Cyan
    Write-Host "  1. Restart your terminal" -ForegroundColor White
    Write-Host "  2. Run: refreshenv (if you have Chocolatey)" -ForegroundColor White
    Write-Host "  3. Restart your computer" -ForegroundColor White
    Write-Host "  4. Manually add PHP to PATH:" -ForegroundColor White
    Write-Host "     - Find PHP installation directory" -ForegroundColor White
    Write-Host "     - Add it to System Environment Variables > Path" -ForegroundColor White
}

Write-Host ""
