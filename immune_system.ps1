# CodeGraph Healing Immune System
# This script monitors the CodeGraph installation and heals it if broken.

$globalCodeGraphPath = "$env:APPDATA\npm\codegraph.cmd"
$healScript = ".\install.ps1"

Write-Host "Starting CodeGraph Immune System Monitor..." -ForegroundColor Cyan
Write-Host "System will monitor CodeGraph health continuously." -ForegroundColor Cyan

while ($true) {
    # Check if codegraph is accessible
    $cmdStatus = Get-Command codegraph -ErrorAction SilentlyContinue
    $fileStatus = Test-Path $globalCodeGraphPath

    if (-not $cmdStatus -or -not $fileStatus) {
        Write-Host "[!] INFECTION DETECTED: CodeGraph is missing or broken!" -ForegroundColor Red
        Write-Host "[+] Initiating healing process..." -ForegroundColor Yellow
        
        try {
            & powershell.exe -ExecutionPolicy Bypass -File $healScript
            Write-Host "[+] Healing complete. CodeGraph is restored." -ForegroundColor Green
        } catch {
            Write-Host "[-] Healing failed. Please check your network and Node.js setup." -ForegroundColor Red
        }
    } else {
        # Check if it actually runs
        $output = npm list -g @colbymchenry/codegraph 2>&1
        if ($LASTEXITCODE -ne 0 -or $output -match "empty") {
            Write-Host "[!] INFECTION DETECTED: CodeGraph package is corrupted!" -ForegroundColor Red
            Write-Host "[+] Initiating healing process..." -ForegroundColor Yellow
            & powershell.exe -ExecutionPolicy Bypass -File $healScript
        }
    }

    # Sleep for 10 minutes before checking again
    Start-Sleep -Seconds 600
}
