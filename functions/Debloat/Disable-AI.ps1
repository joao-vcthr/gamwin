<#
.SYNOPSIS
    Disables Windows AI features and telemetry.

.DESCRIPTION
    This function applies registry policies that disable Windows AI data analysis for both the
    current user and the local machine, prevent Recall from being enabled, stop snapshot saving.
    All values are written through Set-RegistryValue, which creates missing keys and reports errors.

.NOTES
    This function requires administrator privileges.
    Author:      joao-vcthr
    Date:        12/04/2026
#>

function Disable-AI {
    param (
        [Parameter(Mandatory)]
        [hashtable[]]$AIRegistryKeys
    )

    foreach ($key in $AIRegistryKeys.Values) {
        Set-RegistryValue -Path $key.Path -Name $key.Name -Value $key.Value -Type $key.Type
    }

    Write-Ok 'AI disabled!'
}
