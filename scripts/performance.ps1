param(
    [switch]$UltimatePerformance,
    [switch]$DisableVisualEffects
)

. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Applying performance settings"

# Reduce menu delay.
Set-RegistryValueSafe -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value "100" -Type String

# Prioritize foreground apps.
Set-RegistryValueSafe -Path "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl" -Name "Win32PrioritySeparation" -Value 38

# Disable startup delay.
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Serialize" -Name "StartupDelayInMSec" -Value 0

# End task option on taskbar for Windows 11 builds that support it.
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" -Name "TaskbarEndTask" -Value 1

if ($DisableVisualEffects) {
    Write-Step "Disabling selected visual effects"
    Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 2
    Set-RegistryValueSafe -Path "HKCU:\Control Panel\Desktop" -Name "UserPreferencesMask" -Value ([byte[]](0x90,0x12,0x03,0x80,0x10,0x00,0x00,0x00)) -Type Binary
    Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\DWM" -Name "EnableAeroPeek" -Value 0
}

if ($UltimatePerformance) {
    Write-Step "Enabling Ultimate Performance power plan"
    try {
        powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null
        $plan = powercfg -list | Select-String "Ultimate Performance"
        if ($plan -match "([a-f0-9\-]{36})") {
            powercfg -setactive $matches[1]
        }
    }
    catch {
        Write-Warn "Ultimate Performance could not be enabled: $($_.Exception.Message)"
    }
}

Write-Host "Performance settings applied. Restart recommended."
