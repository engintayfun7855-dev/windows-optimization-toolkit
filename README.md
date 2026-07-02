# Windows Optimization Toolkit

A modular PowerShell toolkit for Windows cleanup, privacy hardening, performance settings, gaming tweaks, network maintenance, and basic helpdesk-style system preparation.

This project is designed as a portfolio-friendly IT support automation project. It does not copy WinUtil code. It implements a smaller, readable, auditable toolkit using native Windows PowerShell commands.

## Features

- Creates a system restore point before changes
- Applies privacy and telemetry reduction settings
- Disables common background consumer features
- Cleans temporary files and Windows caches
- Applies optional performance and gaming tweaks
- Provides network maintenance commands
- Removes selected built-in apps only when explicitly requested
- Includes safe and aggressive presets
- Provides a basic revert script for common changes

## Quick Start

Open PowerShell as Administrator:

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\scripts\main.ps1 -Preset .\presets\standard.json
```

Dry run:

```powershell
.\scripts\main.ps1 -Preset .\presets\standard.json -WhatIf
```

Run individual modules:

```powershell
.\scripts\restore-point.ps1
.\scripts\privacy.ps1
.\scripts\cleanup.ps1
.\scripts\performance.ps1
.\scripts\gaming.ps1
.\scripts\network.ps1
```

## Presets

`presets/standard.json` is recommended for normal PCs.

`presets/aggressive.json` disables more background behavior and removes selected inbox apps. Use it only after testing.

## Recommended GitHub Description

Windows Optimization Toolkit for IT support workflows: PowerShell automation for cleanup, privacy settings, performance tuning, gaming tweaks, network maintenance, restore points, and preset-based deployment.

## Safety Notes

This toolkit changes registry keys, service startup modes, and Windows settings. Create a restore point first. Test in a VM before using on customer or work machines.

This toolkit intentionally does not disable Windows Defender, firewall, Windows Update, BitLocker, or critical network components by default.

## Inspired by

This project is conceptually inspired by public Windows tuning utilities such as Chris Titus Tech's WinUtil, but the code here is written independently for portfolio and learning use.

WinUtil is MIT licensed. If you copy code directly from WinUtil, include its MIT license and copyright notice.
