<#
.SYNOPSIS
    Disables Windows telemetry, advertising, and data collection features.

.DESCRIPTION
    Iterates over a config-supplied set of registry entries and disables each telemetry and
    data-collection feature through Set-RegistryValue, which creates missing keys and reports
    errors. This covers personalized offers, advertising, speech, inking and typing, diagnostics,
    error reporting, search, and language list settings.

.NOTES
    Requires administrator privileges for HKLM entries.
    HKCU entries apply to the user running the script.
    Author:      joao-vcthr
    Date:        10/23/2026
#>

function Disable-Telemetry {
    param (
        [Parameter(Mandatory)]
        [hashtable[]]$TelemetryFeatures
    )

    foreach ($key in $TelemetryFeatures.Values) {
        Write-Running "Disabling $($key.Feature)"
        Set-RegistryValue -Path $key.Path -Name $key.Name -Value $key.Value
    }
}
