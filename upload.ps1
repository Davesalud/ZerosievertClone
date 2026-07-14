# GitHub feltöltés script
# Futtatás: powershell -ExecutionPolicy Bypass -File upload.ps1

$env:Path = "C:\Program Files\Git\bin;C:\Program Files\GitHub CLI;" + $env:Path
Set-Location $PSScriptRoot

Write-Host "=== ZERO Sievert Clone - GitHub feltöltés ===" -ForegroundColor Green

# Ellenőrzés: gh bejelentkezés
$authStatus = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "GitHub bejelentkezés szükséges..." -ForegroundColor Yellow
    gh auth login --hostname github.com --git-protocol https --web
}

# Repo létrehozása és push
Write-Host "Repo létrehozása és feltöltés..." -ForegroundColor Cyan
gh repo create Zerosievert --public --source=. --remote=origin --push --description "ZERO Sievert inspired top-down extraction shooter clone (Phaser 3)" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSiker! Repo elérhető:" -ForegroundColor Green
    gh repo view --web 2>$null
    gh repo view --json url -q .url
} else {
    Write-Host "Ha a repo már létezik, próbáld:" -ForegroundColor Yellow
    Write-Host "  git push -u origin main"
}
