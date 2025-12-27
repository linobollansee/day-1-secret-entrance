@echo off
setlocal enabledelayedexpansion

set position=50
set count=0

for /f "usebackq delims=" %%i in ("..\data\input.txt") do (
    set "line=%%i"
    set "direction=!line:~0,1!"
    set "distance=!line:~1!"
    
    if "!direction!"=="L" (
        set /a "position=position-distance"
        if !position! lss 0 set /a "position=position+100"
    ) else (
        set /a "position=position+distance"
    )
    
    set /a "position=position%%100"
    
    if !position! equ 0 (
        set /a "count=count+1"
    )
)

echo !count!
