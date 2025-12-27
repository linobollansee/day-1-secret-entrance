# Quick Run Script
# Runs the quick verification script from project root

# Enable UTF-8 encoding for proper emoji display
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

& "$PSScriptRoot\scripts\run-quick.ps1"
