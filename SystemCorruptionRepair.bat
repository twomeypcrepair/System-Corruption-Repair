@echo off
::############################################################
::#                                                          #
::#          TWOMEY PC REPAIR  ^|  Toolbox                    #
::#          Independent tech repair - Highland, AR          #
::#          https://github.com/twomeypcrepair                #
::#                                                          #
::#          No adware. No sponsor offers.                   #
::#          No bundled junk.                                #
::#                                                          #
::#          Tool: System Corruption Repair                  #
::#          Runs chkdsk /scan, sfc /scannow, DISM           #
::#          RestoreHealth, then a final sfc /scannow.       #
::#                                                          #
::############################################################

REM Require admin
net session >nul 2>&1
if errorlevel 1 (
    echo [!] This script must be run as Administrator.
    echo     Right-click SystemCorruptionRepair.bat and choose "Run as administrator".
    pause
    exit /b 1
)

echo Executing: Step 1/4: Scanning Disk ^(chkdsk /scan^)...
chkdsk /scan
if errorlevel 1 (
    echo [!] chkdsk reported a problem. Continuing.
) else (
    echo [OK] Complete.
)
echo.

echo Executing: Step 2/4: Repairing System Files ^(sfc /scannow^)...
sfc /scannow
if errorlevel 1 (
    echo [!] sfc reported a problem. Continuing.
) else (
    echo [OK] Complete.
)
echo.

echo Executing: Step 3/4: DISM Restore Health...
DISM /Online /Cleanup-Image /RestoreHealth
if errorlevel 1 (
    echo [!] DISM reported a problem. Continuing.
) else (
    echo [OK] Complete.
)
echo.

echo Executing: Step 4/4: Final Verification ^(sfc /scannow^)...
sfc /scannow
if errorlevel 1 (
    echo [!] Final sfc reported a problem.
) else (
    echo [OK] Complete.
)
echo.

echo [+] System corruption repair finished.
pause
exit /b 0
