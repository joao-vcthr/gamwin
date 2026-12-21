@{
    AIKeys = @(
        @{
            Path = 'HKCU:\Software\Policies\Microsoft\Windows\WindowsAI'
            Name = 'DisableAIDataAnalysis'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'
            Name = 'DisableAIDataAnalysis'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'
            Name = 'AllowRecallEnablement'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'
            Name = 'TurnOffSavingSnapshots'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'
            Name = 'ShowCopilotButton'
            Value = 0
            Type = 'DWord'
        },
        @{
            Path = 'HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot'
            Name = 'TurnOffWindowsCopilot'
            Value = 0
            Type = 'DWord'
        },
        @{
            Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot'
            Name = 'TurnOffWindowsCopilot'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKCU:\Software\Policies\Microsoft\Windows\WindowsAI'
            Name = 'DisableClickToDo'
            Value = 1
            Type = 'DWord'
        },
        @{
            Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI'
            Name = 'DisableClickToDo'
            Value = 1
            Type = 'DWord'
        }
    )
}
