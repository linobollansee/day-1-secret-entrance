#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Day 1: Secret Entrance - Part Two
.DESCRIPTION
    Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
#>

function Count-ZeroCrossings {
    <#
    .SYNOPSIS
        Count how many times the dial points at 0 during a rotation.
    .PARAMETER Position
        Current dial position (0-99)
    .PARAMETER Direction
        'L' for left or 'R' for right
    .PARAMETER Distance
        Number of clicks to rotate
    .OUTPUTS
        Hashtable with NewPosition and ZeroCount
    #>
    param(
        [int]$Position,
        [string]$Direction,
        [int]$Distance
    )
    
    $zeroCount = 0
    
    if ($Direction -eq 'L') {
        # Rotating left (decreasing numbers)
        for ($i = 0; $i -lt $Distance; $i++) {
            $Position = ($Position - 1 + 100) % 100
            if ($Position -eq 0) {
                $zeroCount++
            }
        }
    } else { # Direction -eq 'R'
        # Rotating right (increasing numbers)
        for ($i = 0; $i -lt $Distance; $i++) {
            $Position = ($Position + 1) % 100
            if ($Position -eq 0) {
                $zeroCount++
            }
        }
    }
    
    return @{
        NewPosition = $Position
        ZeroCount = $zeroCount
    }
}

function Solve-Part2 {
    <#
    .SYNOPSIS
        Solve part 2 of the secret entrance puzzle.
    .PARAMETER Filename
        Path to input file
    .OUTPUTS
        The password (total zero count)
    #>
    param(
        [string]$Filename = '../data/input.txt'
    )
    
    $position = 50  # Starting position
    $totalZeros = 0
    
    $lines = Get-Content $Filename
    foreach ($line in $lines) {
        $line = $line.Trim()
        if ([string]::IsNullOrEmpty($line)) {
            continue
        }
        
        $direction = $line[0]
        $distance = [int]$line.Substring(1)
        
        $result = Count-ZeroCrossings -Position $position -Direction $direction -Distance $distance
        $position = $result.NewPosition
        $totalZeros += $result.ZeroCount
    }
    
    return $totalZeros
}

# Main execution
if ($MyInvocation.InvocationName -ne '.') {
    $result = Solve-Part2
    Write-Host "Password (Part 2): $result"
}
