@echo off
REM Day 1: Secret Entrance - Part Two
REM Counts how many times the dial points at 0 during rotations (method 0x434C49434B).

setlocal enabledelayedexpansion

set position=50
set totalZeros=0

for /f "usebackq tokens=*" %%a in ("..\data\input.txt") do (
    set "line=%%a"
    if not "!line!"=="" (
        set "direction=!line:~0,1!"
        set "distance=!line:~1!"
        
        call :CountZeroCrossings !position! !direction! !distance!
        set position=!newPosition!
        set /a totalZeros+=!zeroCount!
    )
)

echo Password (Part 2^): %totalZeros%
goto :eof

:CountZeroCrossings
    setlocal
    set pos=%1
    set dir=%2
    set dist=%3
    set zeros=0
    
    if "%dir%"=="L" (
        for /l %%i in (1,1,%dist%) do (
            set /a pos=pos-1
            if !pos! lss 0 set /a pos=pos+100
            if !pos!==0 set /a zeros+=1
        )
    ) else (
        for /l %%i in (1,1,%dist%) do (
            set /a pos=pos+1
            set /a pos=pos%%100
            if !pos!==0 set /a zeros+=1
        )
    )
    
    endlocal & set newPosition=%pos% & set zeroCount=%zeros%
    goto :eof
