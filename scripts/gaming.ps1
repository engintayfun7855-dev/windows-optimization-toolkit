param(
    [switch]$DisableGameDVR,
    [switch]$EnableGameMode
)

. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Applying gaming settings"

if ($DisableGameDVR) {
    Write-Step "Disabling Xbox Game DVR background recording"
    Set-RegistryValueSafe -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 0
    Set-RegistryValueSafe -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_FSEBehaviorMode" -Value 2
    Set-RegistryValueSafe -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -Value 0
    Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name "AppCaptureEnabled" -Value 0
}

if ($EnableGameMode) {
    Write-Step "Enabling Windows Game Mode"
    Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\GameBar" -Name "AllowAutoGameMode" -Value 1
    Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\GameBar" -Name "AutoGameModeEnabled" -Value 1
}

Write-Host "Gaming settings applied."
