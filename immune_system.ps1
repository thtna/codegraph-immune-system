# CodeGraph Healing Immune System V2
# This script monitors the CodeGraph installation and Agent configs, and heals them if broken.

$globalCodeGraphPath = "$env:APPDATA\npm\codegraph.cmd"
$codexConfigPath = "$env:USERPROFILE\.codex\config.toml"
$healScript = ".\install.ps1"

Write-Host "Starting CodeGraph Immune System Monitor V2..." -ForegroundColor Cyan
Write-Host "System will monitor CodeGraph core and Codex/Agent configs continuously." -ForegroundColor Cyan

while ($true) {
    # Check if codegraph is accessible
    $cmdStatus = Get-Command codegraph -ErrorAction SilentlyContinue
    $fileStatus = Test-Path $globalCodeGraphPath
    
    # Check if Codex config exists and has codegraph integrated
    $codexMissing = $false
    if (Test-Path "$env:USERPROFILE\.codex") {
        if (-not (Test-Path $codexConfigPath)) {
            $codexMissing = $true
        } else {
            $configContent = Get-Content $codexConfigPath -Raw -ErrorAction SilentlyContinue
            if ($configContent -ne $null -and -not ($configContent -match "codegraph")) {
                $codexMissing = $true
            }
        }
    }

    if (-not $cmdStatus -or -not $fileStatus -or $codexMissing) {
        Write-Host "[!] INFECTION DETECTED: CodeGraph core or Codex config is missing/broken!" -ForegroundColor Red
        Write-Host "[+] Initiating V2 healing process..." -ForegroundColor Yellow
        
        try {
            & powershell.exe -ExecutionPolicy Bypass -File $healScript
            Write-Host "[+] Healing complete. CodeGraph and Agent connections are restored." -ForegroundColor Green
        } catch {
            Write-Host "[-] Healing failed. Please check your network and Node.js setup." -ForegroundColor Red
        }
    } else {
        # Check if it actually runs
        $output = npm list -g @colbymchenry/codegraph 2>&1
        if ($LASTEXITCODE -ne 0 -or $output -match "empty") {
            Write-Host "[!] INFECTION DETECTED: CodeGraph package is corrupted!" -ForegroundColor Red
            Write-Host "[+] Initiating V2 healing process..." -ForegroundColor Yellow
            & powershell.exe -ExecutionPolicy Bypass -File $healScript
        }
    }

    # Sleep for 10 minutes before checking again
    Start-Sleep -Seconds 600
}
