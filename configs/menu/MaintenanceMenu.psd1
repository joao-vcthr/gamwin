@{
    CleanSystem = @{
        Name       = 'Clean System'
        FileName   = 'CleanSystem.ps1'
        NeedsAdmin = $true
        OptionId   = '1'
        Order      = 1
    }

    RepairSystem = @{
        Name       = 'Repair System'
        FileName   = 'RepairSystem.ps1'
        NeedsAdmin = $true
        OptionId   = '2'
        Order      = 2
    }

    OptimizeDisks = @{
        Name       = 'Optimize Disk'
        FileName   = 'OptimizeDisk.ps1'
        NeedsAdmin = $true
        OptionId   = '3'
        Order      = 3
    }

    Return = @{
        Name       = 'Return to Main Menu'
        OptionId   = 'R'
        Order      = 4
    }
}
