# Enable UTF-8 encoding for proper emoji display
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

$position = 50
$count = 0

Get-Content "../data/input.txt" | ForEach-Object {
    $direction = $_.Substring(0, 1)
    $distance = [int]$_.Substring(1)
    
    if ($direction -eq 'L') {
        $position = ($position - $distance) % 100
        if ($position -lt 0) { $position += 100 }
    } else {
        $position = ($position + $distance) % 100
    }
    
    if ($position -eq 0) {
        $count++
    }
}

Write-Host $count
