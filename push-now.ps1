$token = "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"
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
