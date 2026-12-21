@{
    ChangeDNS = @{
        Name       = 'Change DNS Provider'
        FileName   = 'SetNewDnsProvider.ps1'
        NeedsAdmin = $true
        OptionId   = '1'
        Order      = 1
    }

    DisableMPO = @{
        Name       = 'Disable Multi-Plane Overlay (MPO)'
        FileName   = 'DisableMultiPlaneOverlay.ps1'
        NeedsAdmin = $true
        OptionId   = '2'
        Order      = 2
    }

    Return = @{
        Name       = 'Return to Main Menu'
        OptionId   = 'R'
        Order      = 3
    }
}
