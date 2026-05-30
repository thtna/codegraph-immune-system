Write-Host "Installing CodeGraph..." -ForegroundColor Cyan
npm i -g @colbymchenry/codegraph

if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install CodeGraph using npm."
    exit $LASTEXITCODE
}

Write-Host "Configuring MCP connections for Codex and other AI agents..." -ForegroundColor Cyan
codegraph install -t auto -l global -y

Write-Host "CodeGraph installed and MCP connections secured successfully." -ForegroundColor Green
Write-Host "Please ensure you run 'codegraph init -i' in any project directory you wish to index." -ForegroundColor Yellow
