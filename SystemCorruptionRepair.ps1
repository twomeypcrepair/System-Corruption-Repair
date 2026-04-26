#Requires -RunAsAdministrator

#############################################################
#                                                           #
#          TWOMEY PC REPAIR  |  Toolbox                     #
#          Independent tech repair - Highland, AR           #
#          https://github.com/twomeypcrepair                #
#                                                           #
#          No adware. No sponsor offers.                    #
#          No bundled junk.                                 #
#                                                           #
#          Tool: System Corruption Repair                   #
#          Runs chkdsk /scan, sfc /scannow, DISM            #
#          RestoreHealth, then a final sfc /scannow.        #
#                                                           #
#############################################################

function Invoke-RepairStep {
    param(
        [int]$Number,
        [string]$Label,
        [scriptblock]$Action
    )

    Write-Host "Executing: Step $Number/4: $Label..." -ForegroundColor Cyan
    & $Action
    if ($LASTEXITCODE -eq 0) {
        Write-Host '[OK] Complete.' -ForegroundColor Green
    } else {
        Write-Host "[!] Step reported exit code $LASTEXITCODE. Continuing." -ForegroundColor Yellow
    }
    Write-Host ''
}

Invoke-RepairStep -Number 1 -Label 'Scanning Disk (chkdsk /scan)' -Action {
    chkdsk /scan
}

Invoke-RepairStep -Number 2 -Label 'Repairing System Files (sfc /scannow)' -Action {
    sfc /scannow
}

Invoke-RepairStep -Number 3 -Label 'DISM Restore Health' -Action {
    DISM /Online /Cleanup-Image /RestoreHealth
}

Invoke-RepairStep -Number 4 -Label 'Final Verification (sfc /scannow)' -Action {
    sfc /scannow
}

Write-Host '[+] System corruption repair finished.' -ForegroundColor Green
