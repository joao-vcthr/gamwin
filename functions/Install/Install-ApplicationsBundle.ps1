<#
.SYNOPSIS
    Installs application packages from a categorized bundle.

.DESCRIPTION
    Iterates through bundle categories in order and installs each package
    by calling Install-WingetPackage, reporting success after each installation.

.NOTES
    Requires winget to be installed and available in PATH.
    Author:      joao-vcthr
    Date:        11/25/2026
#>

function Install-ApplicationsBundle {
    param(
        [Parameter(Mandatory = $true)]
        [hashtable[]]$Bundle
    )

    foreach ($category in $Bundle.Values | Sort-Object { $_.Order }) {
        foreach ($package in $category.Packages) {
            Install-WingetPackage -Package $package
            Write-Ok "$($package.PackageName) installed!"
            Write-Host ''
        }
    }
}
