# Install Go
# This script installs Go programming language using winget

Write-Host "=== Go Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Go is already installed
if (Test-Command "go") {
    Write-Host "[OK] Go is already installed!" -ForegroundColor Green
    go version
    Write-Host ""
    Write-Host "To update Go, run: winget upgrade GoLang.Go" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Go..." -ForegroundColor Yellow
Write-Host ""

# Install Go
winget install --id GoLang.Go -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if (Test-Command "go") {
    Write-Host ""
    Write-Host "[SUCCESS] Go installed successfully!" -ForegroundColor Green
    go version
    Write-Host ""
    Write-Host "Run Go programs with: go run program.go" -ForegroundColor Cyan
    Write-Host "Build executables with: go build program.go" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] Go was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
