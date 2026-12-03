@echo off
setlocal enabledelayedexpansion

set "OUT=..\..\specimen.csv"
echo index,answer,mask_file> "%OUT%"

for %%F in (*_*.png) do (
    set "filename=%%~nF"
    set "fullfile=%%~nxF"
    
    for /f "tokens=1* delims=_" %%A in ("!filename!") do (
        set "idx=%%A"
        set "ans=%%B"
        set "ans=!ans:_= !"
        echo !idx!,!ans!,!fullfile!>> "%OUT%"
    )
)

echo Done! Generated specimen.csv in root folder.
pause
