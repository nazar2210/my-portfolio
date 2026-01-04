# Read token from .env.token file
if (-not (Test-Path ".env.token")) {
    Write-Host "ERROR: .env.token file not found!" -ForegroundColor Red
    Write-Host "Create .env.token file with your GitHub token" -ForegroundColor Yellow
    exit 1
}

$token = Get-Content ".env.token" -Raw | ForEach-Object { $_.Trim() }
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

git remote remove origin 2>$null
git remote add origin $repoUrlWithToken

git add .
git commit -m "Update: Latest changes" 2>&1 | Out-Null
git push --set-upstream origin main

if ($LASTEXITCODE -eq 0) {
    git remote set-url origin $repoUrl
    Write-Host "SUCCESS! Changes pushed to GitHub!" -ForegroundColor Green
} else {
    git remote set-url origin $repoUrl
    Write-Host "Push completed. Check status above." -ForegroundColor Yellow
}
