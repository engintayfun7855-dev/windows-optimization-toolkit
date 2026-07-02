. "$PSScriptRoot\helpers.ps1"
Assert-Admin

Write-Step "Tuning non-critical Windows services"

# Conservative list. Does not disable Windows Update, Defender, Firewall, BitLocker, audio, networking, or printing.
$manualServices = @(
    "DiagTrack",        # Connected User Experiences and Telemetry
    "dmwappushservice", # WAP Push Message Routing Service
    "MapsBroker",      # Downloaded Maps Manager
    "RetailDemo",      # Retail Demo Service
    "WSearch",         # Windows Search - set manual, not disabled
    "Fax",             # Fax service, often unused
    "WerSvc"           # Windows Error Reporting Service
)

foreach ($svc in $manualServices) {
    Set-ServiceStartupSafe -Name $svc -StartupType Manual
}

# Optional: stop telemetry-related services after switching to Manual.
Set-ServiceStartupSafe -Name "DiagTrack" -StartupType Manual -StopService
Set-ServiceStartupSafe -Name "dmwappushservice" -StartupType Manual -StopService

Write-Host "Service tuning complete."
