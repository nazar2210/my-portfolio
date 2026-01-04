$token = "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"
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

Write-Host "Setting up Git..." -ForegroundColor Green

git remote remove origin 2>$null
git remote add origin $repoUrlWithToken

Write-Host "Adding files..." -ForegroundColor Yellow
git add .

Write-Host "Committing..." -ForegroundColor Yellow
git commit -m "Update: Portfolio website" 2>$null

Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
git push --set-upstream origin main

if ($LASTEXITCODE -eq 0) {
    git remote set-url origin $repoUrl
    Write-Host "Success! Code pushed to GitHub!" -ForegroundColor Green
} else {
    Write-Host "Error occurred" -ForegroundColor Red
}
