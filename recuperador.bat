@echo off
title Rebuuild - Windows Backup Folder Rebuilder
color 0A
setlocal EnableDelayedExpansion

:inicio
cls
echo ===============================================
echo              REBUUILD			   |
echo   Windows Backup Folder Rebuilder		   |
echo						   |
echo   Example : " Enter backup path:              |
echo D:\ASSUSFORCE\Backup Set 2026-03-18 200046 "  | 
echo 						   |
echo ===============================================
echo.
set /p ORIGEN=Enter backup path: 

if not exist "%ORIGEN%" (
    echo.
    echo [ERROR] Path not found.
    pause
    goto inicio
)

dir /b "%ORIGEN%\Backup Files*" >nul 2>&1
if errorlevel 1 (
    echo.
    echo [ERROR] No Backup Files folders found.
    pause
    goto inicio
)

for %%D in ("%ORIGEN%") do set "DRIVE=%%~dD"
set "DESTINO=%DRIVE%\Rebuuild"

if not exist "%DESTINO%" mkdir "%DESTINO%"

cls
echo ==========================================
echo Starting rebuild...
echo.
echo Source : %ORIGEN%
echo Output : %DESTINO%
echo ==========================================
echo.

for /d %%A in ("%ORIGEN%\Backup Files*") do (
    echo Reading: %%~nxA

    for /d %%B in ("%%A\*") do (
        robocopy "%%B" "%DESTINO%\%%~nxB" /E /R:0 /W:0 /NFL /NDL /NJH /NJS >nul
    )
)

echo.
echo ==========================================
echo Rebuild complete!
echo Output folder:
echo %DESTINO%
echo ==========================================
pause