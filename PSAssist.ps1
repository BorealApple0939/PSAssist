# Admin Check
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "This script requires Administrator privileges. Please run as Admin." -ForegroundColor Red
    exit
}

function Repair-Windows {
    Write-Host "Repair Windows option selected. This will run DISM and SFC to repair Windows system files."
    Start-Process -FilePath "dism.exe" -ArgumentList "/online /cleanup-image /restorehealth" -Wait
    Start-Process -FilePath "sfc.exe" -ArgumentList "/scannow" -Wait
}

############################################################################
#==========================================================================#
############################################################################

do {
    # Interface to be used for the script
    Write-host ""
    Write-host "Welcome to the PSAssist script. Please select an option from the menu below:"
    Write-host "1. Repair Windows"
    Write-host ""

    $choice = Read-host "Enter your choice to continue"

    switch ($choice) {
        "1" {
            Write-host "You have selected option 1" -ForegroundColor Green
            Repair-Windows
        }
        "2" {
            Write-host "You have selected option 2" -ForegroundColor Green
            # Add your code for option 2 here
        }
        "0" {
            Write-host "Exiting the script." -ForegroundColor Red
        }
        default {
            Write-host "Invalid choice. Please select a valid option." -ForegroundColor Red
        }
    }
} while ($choice -ne "0")
