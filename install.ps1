Write-Host "Installing CodeGraph..." -ForegroundColor Cyan
npm i -g @colbymchenry/codegraph

if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to install CodeGraph using npm."
    exit $LASTEXITCODE
}

Write-Host "CodeGraph installed successfully." -ForegroundColor Green
Write-Host "Please ensure you run 'codegraph init -i' in any project directory you wish to index." -ForegroundColor Yellow
