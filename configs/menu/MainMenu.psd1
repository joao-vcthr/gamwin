@{
    SetupSystem = @{
        Name       = 'Setup System'
        FileName   = 'SetupSystem.ps1'
        NeedsAdmin = $true
        IsMenu     = $false
        OptionId   = '1'
        Order      = 1
    }

    DebloatSystem = @{
        Name       = 'Debloat System'
        FileName   = 'DebloatSystem.ps1'
        NeedsAdmin = $true
        IsMenu     = $false
        OptionId   = '2'
        Order      = 2
    }

    InstallDependencies = @{
        Name       = 'Install Dependencies'
        FileName   = 'InstallDependencies.ps1'
        NeedsAdmin = $true
        IsMenu     = $false
        OptionId   = '3'
        Order      = 3
    }

    InstallApplications = @{
        Name       = 'Install Applications'
        FileName   = 'InstallApplications.ps1'
        NeedsAdmin = $false
        IsMenu     = $false
        OptionId   = '4'
        Order      = 4
    }

    ConfigurePrivacy = @{
        Name       = 'Configure Privacy'
        FileName   = 'ConfigurePrivacy.ps1'
        NeedsAdmin = $true
        IsMenu     = $false
        OptionId   = '5'
        Order      = 5
    }

    ConfigureSystemBehavior = @{
        Name       = 'Configure System Behavior'
        FileName   = 'ConfigureSystemBehavior.ps1'
        NeedsAdmin = $true
        IsMenu     = $false
        OptionId   = '6'
        Order      = 6
    }

    Maintenance = @{
        Name       = 'Maintenance'
        FileName   = 'Maintenance.ps1'
        NeedsAdmin = $false
        IsMenu     = $true
        OptionId   = 'M'
        Order      = 9
    }

    Extras = @{
        Name       = 'Extras'
        FileName   = 'Extras.ps1'
        NeedsAdmin = $false
        IsMenu     = $true
        OptionId   = 'E'
        Order      = 10
    }

    Exit = @{
        Name      = 'Exit'
        OptionId  = 'X'
        Order     = 11
    }
}
