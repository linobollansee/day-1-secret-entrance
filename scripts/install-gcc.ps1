# Install GCC (C Compiler)
# This script installs MinGW-w64 GCC using winget

Write-Host "=== GCC (C Compiler) Installation Script ===" -ForegroundColor Cyan
Write-Host ""

# Function to check if a command exists
function Test-Command {
    param($Command)
    $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

# Check if GCC is already installed
if (Test-Command "gcc") {
    Write-Host "[OK] GCC is already installed!" -ForegroundColor Green
    gcc --version
    Write-Host ""
    Write-Host "To update GCC, run: winget upgrade mingw" -ForegroundColor Yellow
    exit 0
}

# Check for winget
if (-not (Test-Command "winget")) {
    Write-Host "[ERROR] winget is not available." -ForegroundColor Red
    Write-Host "Please install App Installer from Microsoft Store:" -ForegroundColor Yellow
    Write-Host "https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1" -ForegroundColor Yellow
    exit 1
}

Write-Host "[INFO] Installing MinGW-w64 (GCC)..." -ForegroundColor Yellow
Write-Host ""

# Try multiple MinGW packages
$packages = @(
    "mingw.mingw",
    "MSYS2.MSYS2"
)

$installed = $false
foreach ($pkg in $packages) {
    Write-Host "Trying package: $pkg" -ForegroundColor Yellow
    try {
        winget install --id $pkg -e --silent --accept-source-agreements --accept-package-agreements 2>&1 | Out-Null
        
        # Refresh environment variables
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        
        # Check if gcc is now available
        Start-Sleep -Seconds 2
        if (Test-Command "gcc") {
            $installed = $true
            break
        }
    } catch {
        Write-Host "  Failed, trying next option..." -ForegroundColor Yellow
    }
}

# If still not available, provide manual instructions
if (-not $installed) {
    Write-Host ""
    Write-Host "[WARNING] Automatic installation failed. Manual installation recommended:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1 - Install via MSYS2:" -ForegroundColor Cyan
    Write-Host "  1. Install MSYS2: winget install MSYS2.MSYS2" -ForegroundColor White
    Write-Host "  2. Open MSYS2 terminal" -ForegroundColor White
    Write-Host "  3. Run: pacman -S mingw-w64-x86_64-gcc" -ForegroundColor White
    Write-Host "  4. Add to PATH: C:\msys64\mingw64\bin" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2 - Download from official website:" -ForegroundColor Cyan
    Write-Host "  https://www.mingw-w64.org/" -ForegroundColor White
    Write-Host ""
    exit 1
}

# Verify installation
Write-Host ""
Write-Host "[INFO] Verifying installation..." -ForegroundColor Yellow

if (Test-Command "gcc") {
    Write-Host ""
    Write-Host "[SUCCESS] GCC installed successfully!" -ForegroundColor Green
    gcc --version
    Write-Host ""
    Write-Host "Compile C programs with: gcc program.c -o program.exe" -ForegroundColor Cyan
    Write-Host "Run compiled programs with: .\program.exe" -ForegroundColor Cyan
} else {
    Write-Host ""
    Write-Host "[WARNING] GCC was installed but may not be available in PATH yet." -ForegroundColor Yellow
    Write-Host "Please restart your terminal or add the MinGW bin directory to your PATH." -ForegroundColor Yellow
}

Write-Host ""
