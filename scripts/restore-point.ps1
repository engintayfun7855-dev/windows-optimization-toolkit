param([string]$Description = "Windows Optimization Toolkit")

. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Creating system restore point"
try {
    Enable-ComputerRestore -Drive "$env:SystemDrive\" -ErrorAction SilentlyContinue
    Checkpoint-Computer -Description $Description -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
    Write-Host "Restore point created."
}
catch {
    Write-Warn "Restore point could not be created. Reason: $($_.Exception.Message)"
    Write-Warn "Continue only if you already have a backup or restore point."
}
