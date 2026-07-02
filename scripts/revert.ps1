. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Reverting common toolkit settings"

# Telemetry default for Windows Pro/Home is usually 1 or 3 depending policy/version; remove policy key to let Windows manage it.
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -ErrorAction SilentlyContinue

# Re-enable advertising ID and app launch tracking.
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" -Name "Enabled" -Value 1
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "Start_TrackProgs" -Value 1

# Activity history default behavior.
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" -Name "EnableActivityFeed" -ErrorAction SilentlyContinue
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" -Name "PublishUserActivities" -ErrorAction SilentlyContinue
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" -Name "UploadUserActivities" -ErrorAction SilentlyContinue

# Re-enable Game DVR policy by removing policy key.
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\GameDVR" -Name "AllowGameDVR" -ErrorAction SilentlyContinue
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR" -Name "AppCaptureEnabled" -Value 1
Set-RegistryValueSafe -Path "HKCU:\System\GameConfigStore" -Name "GameDVR_Enabled" -Value 1

# Restore visual effects default automatic selection.
Set-RegistryValueSafe -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" -Name "VisualFXSetting" -Value 0

# Set tuned services back to Manual or Automatic defaults where reasonable.
Set-ServiceStartupSafe -Name "DiagTrack" -StartupType Automatic
Set-ServiceStartupSafe -Name "WSearch" -StartupType Automatic
Set-ServiceStartupSafe -Name "WerSvc" -StartupType Manual

Write-Host "Common settings reverted. Restart recommended."
