@{
    Gaming = @{
        CategoryName = 'Gaming'
        Order        = 1

        Packages = @(
            @{
                PackageName = 'Steam'
                PackageId   = 'Valve.Steam'
                Source      = 'winget'
            }
            @{
                PackageName = 'Riot Client'
                PackageId   = 'RiotGames.Valorant.BR'
                Source      = 'winget'
            }
            @{
                PackageName = 'Epic Games Launcher'
                PackageId   = 'EpicGames.EpicGamesLauncher'
                Source      = 'winget'
            }
            @{
                PackageName = 'EA Desktop'
                PackageId   = 'ElectronicArts.EADesktop'
                Source      = 'winget'
            }
            @{
                PackageName = 'GOG Galaxy'
                PackageId   = 'GOG.Galaxy'
                Source      = 'winget'
            }
            @{
                PackageName = 'RetroArch'
                PackageId   = 'Libretro.RetroArch'
                Source      = 'winget'
            }
        )
    }

    ScreenCapture = @{
        CategoryName = 'Screen Capture'
        Order        = 2

        Packages = @(
            @{
                PackageName = 'ShareX'
                PackageId   = 'ShareX.ShareX'
                Source      = 'winget'
            }
            @{
                PackageName = 'OBS Studio'
                PackageId   = 'OBSProject.OBSStudio'
                Source      = 'winget'
            }
        )
    }


    SystemUtilities = @{
        CategoryName = 'System Utilities'
        Order        = 3

        Packages = @(
            @{
                PackageName = 'HWiNFO'
                PackageId   = 'REALiX.HWiNFO'
                Source      = 'winget'
            }
            @{
                PackageName = 'CPU-Z'
                PackageId   = 'CPUID.CPU-Z'
                Source      = 'winget'
            }
            @{
                PackageName = 'GPU-Z'
                PackageId   = 'TechPowerUp.GPU-Z'
                Source      = 'winget'
            }
            @{
                PackageName = 'Windows Memory Cleaner'
                PackageId   = 'IgorMundstein.WinMemoryCleaner'
                Source      = 'winget'
            }
        )
    }

    Communication = @{
        CategoryName = 'Communication'
        Order        = 4

        Packages = @(
            @{
                PackageName = 'Discord'
                PackageId   = 'Discord.Discord'
                Source      = 'winget'
            }
        )
    }
}
