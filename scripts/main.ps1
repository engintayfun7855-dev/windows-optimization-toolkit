[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$Preset = "$PSScriptRoot\..\presets\standard.json"
)

. "$PSScriptRoot\helpers.ps1"
Assert-Admin

if (-not (Test-Path $Preset)) {
    throw "Preset file not found: $Preset"
}

$config = Get-Content $Preset -Raw | ConvertFrom-Json
$options = $config.options

Write-Host "Windows Optimization Toolkit" -ForegroundColor Green
Write-Host "Preset: $($config.name)"
Write-Host "Description: $($config.description)"
Write-Host ""

foreach ($module in $config.modules) {
    $script = Join-Path $PSScriptRoot "$module.ps1"
    if (-not (Test-Path $script)) {
        Write-Warn "Module not found: $module"
        continue
    }

    if ($PSCmdlet.ShouldProcess($module, "Run optimization module")) {
        switch ($module) {
            "performance" {
                & $script `
                    -UltimatePerformance:([bool]$options.ultimatePerformance) `
                    -DisableVisualEffects:([bool]$options.disableVisualEffects)
            }
            "gaming" {
                & $script `
                    -DisableGameDVR:([bool]$options.disableGameDVR) `
                    -EnableGameMode:([bool]$options.enableGameMode)
            }
            "apps" {
                & $script -RemoveApps:([bool]$options.removeApps)
            }
            default {
                & $script
            }
        }
    }
}

Write-Host ""
Write-Host "All selected modules completed. Restart Windows." -ForegroundColor Green
