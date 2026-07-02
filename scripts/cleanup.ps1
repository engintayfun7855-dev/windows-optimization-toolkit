. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Cleaning temporary files"

$paths = @(
    "$env:TEMP\*",
    "$env:WINDIR\Temp\*",
    "$env:LOCALAPPDATA\Temp\*",
    "$env:LOCALAPPDATA\Microsoft\Windows\INetCache\*",
    "$env:LOCALAPPDATA\Microsoft\Windows\Explorer\thumbcache_*.db"
)

foreach ($path in $paths) {
    try {
        Remove-Item -Path $path -Recurse -Force -ErrorAction SilentlyContinue
    }
    catch {
        Write-Warn "Could not clean: $path"
    }
}

Write-Step "Cleaning Windows Update download cache"
try {
    Stop-Service -Name wuauserv -Force -ErrorAction SilentlyContinue
    Stop-Service -Name bits -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "$env:WINDIR\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Start-Service -Name bits -ErrorAction SilentlyContinue
    Start-Service -Name wuauserv -ErrorAction SilentlyContinue
}
catch {
    Write-Warn "Windows Update cache cleanup skipped: $($_.Exception.Message)"
}

Write-Step "Running DISM component cleanup"
try {
    DISM.exe /Online /Cleanup-Image /StartComponentCleanup
}
catch {
    Write-Warn "DISM cleanup failed: $($_.Exception.Message)"
}

Write-Step "Emptying recycle bin"
try {
    Clear-RecycleBin -Force -ErrorAction SilentlyContinue
}
catch {
    Write-Warn "Recycle bin cleanup skipped."
}

Write-Host "Cleanup complete."
