. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Running network maintenance"

ipconfig /flushdns
netsh winsock reset
netsh int ip reset

Write-Step "Setting DNS client cache service to automatic"
Set-ServiceStartupSafe -Name "Dnscache" -StartupType Automatic

Write-Host "Network maintenance complete. Restart required for winsock/IP reset."
