<#
.SYNOPSIS
    Windows 11 Debloat Script — removes AppX packages,
    optional capabilities, Windows features
    and disable services

.DESCRIPTION
    Removes the AppX packages, optional capabilities and Windows features defined in the
    .psd1 files under .\configs. Designed to be idempotent: items that are already absent
    are silently skipped. Must be run with Windows PowerShell 5.1 (powershell.exe).

.NOTES
    This script requires administrator privileges to run.
    Author:      joao-vcthr
    Date:        10/04/2026
#>

#Requires -RunAsAdministrator

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent $PSScriptRoot

. "$ProjectRoot\functions\Helpers\Set-RegistryValue.ps1"
. "$ProjectRoot\functions\Helpers\Write-Log.ps1"
. "$ProjectRoot\functions\Debloat\Remove-AppxPackages.ps1"
. "$ProjectRoot\functions\Debloat\Remove-Capabilities.ps1"
. "$ProjectRoot\functions\Debloat\Remove-OneDrive.ps1"
. "$ProjectRoot\functions\Debloat\Disable-Features.ps1"
. "$ProjectRoot\functions\Debloat\Disable-AI.ps1"
. "$ProjectRoot\functions\Debloat\Disable-Services.ps1"

Write-Header 'SYSTEM DEBLOAT'

Write-Host ''

Write-Running 'Importing data'
$appxPackages = Import-PowerShellDataFile -Path "$ProjectRoot\configs\debloat\AppxPackages.psd1"
$capabilities = Import-PowerShellDataFile -Path "$ProjectRoot\configs\debloat\Capabilities.psd1"
$features = Import-PowerShellDataFile -Path "$ProjectRoot\configs\debloat\Features.psd1"
$services = Import-PowerShellDataFile -Path "$ProjectRoot\configs\debloat\Services.psd1"
$AI = Import-PowerShellDataFile -Path "$ProjectRoot\configs\debloat\AI.psd1"

Write-Host ''

Write-Running 'Removing AppX Packages'
Remove-AppxPackages -Packages $appxPackages.Packages
Write-Host ''

Write-Running 'Removing Optional Capabilities'
Remove-Capabilities -Capabilities $capabilities.Capabilities
Write-Host ''

Write-Running 'Disabling Optional Features'
Disable-Features -Features $features.Features
Write-Host ''

Write-Running 'Disabling Services'
Disable-Services -Services $services.Services
Write-Host ''

Write-Running 'Disable AI'
Disable-AI -AIRegistryKeys $AI
Write-Host ''

Write-Running 'Uninstalling Copilot'
winget uninstall --id 'XP9CXNGPPJ97XX' --exact --all-versions --source 'msstore' --accept-source-agreements
Write-Host ''

Write-Running 'Removing OneDrive'
Remove-OneDrive
Write-Host ''

Write-Ok 'Done. A restart may be required for some changes to take effect.'

Read-Host 'Press ENTER to continue...'
