<#
.SYNOPSIS
    Installs packages using Windows Package Manager (winget).

.DESCRIPTION
    This function installs a package via winget, automatically accepting package and source agreements to enable unattended installation.
    It passes the provided package directly to winget install with the
    --accept-package-agreements and --accept-source-agreements flags for non-interactive operation.

.NOTES
    Requires winget to be installed and available in PATH.
    Author:      joao-vcthr
    Date:        10/23/2026
#>

function Install-WingetPackage {
    param(
        [Parameter(Mandatory = $true)]
        [hashtable[]]$Package
    )

    $options = @(
        "install"
        "--id", $Package.PackageId
        "--source", $Package.Source
        "--exact"
        "--accept-package-agreements"
        "--accept-source-agreements"
    )

    if ($Package.ContainsKey("Options")) {
        $options += $Package.Options
    }

    winget @options
}
