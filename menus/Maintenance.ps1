<#
.SYNOPSIS
    Displays an interactive menu to run maintenance scripts.

.DESCRIPTION
    Presents the MAINTENANCE menu,
    validates the user's choice against the configured menu options,
    and executes the selected maintenance script—elevating when admin rights are required.

.NOTES
    Author:      joao-vcthr
    Date:        10/04/2026
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent $PSScriptRoot

. "$PSScriptRoot\..\functions\UI\Write-Banner.ps1"
. "$PSScriptRoot\..\functions\UI\Write-Menu.ps1"
. "$PSScriptRoot\..\functions\Helpers\Write-Log.ps1"
. "$PSScriptRoot\..\functions\Helpers\Start-Elevated.ps1"

$script:ExitRequested = $false
$ScriptsRoot = Join-Path -Path $ProjectRoot -ChildPath 'scripts\maintenance'
$MenuOptions = Import-PowerShellDataFile -Path "$ProjectRoot\configs\menu\MaintenanceMenu.psd1"
$options = @($MenuOptions.Values | ForEach-Object { $_['OptionId'] } | Sort-Object)

do {
    Write-Banner
    Write-Menu -Options $MenuOptions -MenuName 'MAINTENANCE'
    $choice = (Read-Host "Enter your choice ($($options -join ','))").Trim().ToUpperInvariant()
    $selected = $MenuOptions.Values | Where-Object { $_.OptionId -eq $choice }
    $optionId = if ($selected) {
        $selected.OptionId
    } else {
        'Invalid'
    }

    try {
        switch ($OptionId) {
            'Invalid' { Write-Fail 'Invalid Option; Please try again' }
            'R' { $script:ExitRequested = $true }

            default {
                if ($selected.NeedsAdmin) {
                    Start-Elevated -ScriptsRoot $ScriptsRoot -ScriptFile $selected.FileName
                } else {
                    & (Join-Path $ScriptsRoot $selected.FileName)
                }
            }
        }
    }
    catch {
        Write-Fail "`n[ERROR] $($_.Exception.Message)"
    }

} while (-not $script:ExitRequested)
