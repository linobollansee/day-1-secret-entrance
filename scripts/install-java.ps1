# Install Java
# This script installs Java JDK 21 using winget

Write-Host "=== Java JDK Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if Java is already installed
if ((Test-Command "java") -and (Test-Command "javac")) {
    Write-Host "[OK] Java JDK is already installed!" -ForegroundColor Green
    java --version
    Write-Host ""
    Write-Host "To update Java, run: winget upgrade Oracle.JDK.21" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing Java JDK 21..." -ForegroundColor Yellow
Write-Host ""

# Install Java JDK
winget install --id Oracle.JDK.21 -e --silent --accept-source-agreements --accept-package-agreements

# Refresh environment variables
Write-Host ""
Write-Host "[INFO] Refreshing environment variables..." -ForegroundColor Yellow
$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
$env:JAVA_HOME = [System.Environment]::GetEnvironmentVariable("JAVA_HOME","Machine")

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow
Start-Sleep -Seconds 2

if ((Test-Command "java") -and (Test-Command "javac")) {
    Write-Host ""
    Write-Host "[SUCCESS] Java JDK installed successfully!" -ForegroundColor Green
    java --version
    Write-Host ""
    Write-Host "Compile with: javac Program.java" -ForegroundColor Cyan
    Write-Host "Run with: java Program" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "⚠️  Java was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or run: refreshenv" -ForegroundColor Yellow
    Write-Host "Or restart your computer to complete the installation." -ForegroundColor Yellow
}

Write-Host ""
