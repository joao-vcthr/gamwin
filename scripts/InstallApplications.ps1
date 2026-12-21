<#
.SYNOPSIS
    Installs applications from a specified list.

.DESCRIPTION
    This script installs the applications packages defined in the .psd1 file under \configs\install.

.NOTES
    Author:      joao-vcthr
    Date:        10/04/2026
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent $PSScriptRoot

. "$ProjectRoot\functions\Helpers\Write-Log.ps1"
. "$ProjectRoot\functions\Install\Install-WingetPackage.ps1"
. "$ProjectRoot\functions\Install\Install-ApplicationsBundle.ps1"

Write-Header 'APPS INSTALLATION'

Write-Running 'Updating WinGet'
winget source update

Write-Running 'Importing Data'
$applications = Import-PowerShellDataFile -Path "$ProjectRoot\configs\install\GamingApplications.psd1"

Write-Running 'Installing Gaming Applications'
Install-ApplicationsBundle -Bundle $applications

Write-Ok 'Apps installed!'

Read-Host 'Press ENTER to continue...'
