<#
.SYNOPSIS
    Optimizes selected disks by trimming free space.

.DESCRIPTION
    Lists the available volumes, prompts for one or more drive letters separated by commas,
    and runs Optimize-Volume with -ReTrim on each selected drive. Verbose output shows the
    progress of each optimization.

.NOTES
    This script requires administrator privileges to run.
    Author:      joao-vcthr
    Date:        12/01/2026
#>

#Requires -RunAsAdministrator

$ProjectRoot = Split-Path -Parent $PSScriptRoot

. "$ProjectRoot\..\functions\Helpers\Write-Log.ps1"

Write-Host (Get-Volume | Format-Table -AutoSize | Out-String)

$letters = Read-Host 'Enter the drive letters to optimize, separated by ","'
$DriveLettersList = $letters -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ }

Write-Running "Optimizing Disks $DriveLettersList"
foreach ($letter in $DriveLettersList) {
    Optimize-Volume -DriveLetter $letter -ReTrim -Verbose
}

Write-Ok 'Optimization Complete!'

Read-Host 'Press ENTER to continue...'
