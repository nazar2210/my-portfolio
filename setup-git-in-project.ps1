# Git setup script (reads token from .env.token)

$projectPath = "C:\Users\nazar\OneDrive\Рабочий стол\мой сайт визитка"

Write-Host "Changing to project directory..." -ForegroundColor Yellow
Set-Location $projectPath

if (-not (Test-Path ".env.token")) {
    Write-Host "ERROR: .env.token file not found!" -ForegroundColor Red
    Write-Host "Create .env.token file with your GitHub token" -ForegroundColor Yellow
    exit 1
}

$token = Get-Content ".env.token" -Raw | ForEach-Object { $_.Trim() }
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

Write-Host "Checking Git..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    git branch -M main
    Write-Host "Git repository initialized" -ForegroundColor Green
} else {
    Write-Host "Git repository already exists" -ForegroundColor Green
}

Write-Host "Checking remote..." -ForegroundColor Yellow
$remote = git remote -v 2>$null
if ([string]::IsNullOrEmpty($remote)) {
    Write-Host "Adding remote..." -ForegroundColor Yellow
    git remote add origin $repoUrlWithToken
    Write-Host "Remote added with token" -ForegroundColor Green
} else {
    Write-Host "Remote already configured. Updating with token..." -ForegroundColor Yellow
    git remote set-url origin $repoUrlWithToken
    Write-Host "Remote updated with token" -ForegroundColor Green
}

Write-Host "Adding all project files..." -ForegroundColor Yellow
git add .

Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "Update: Portfolio website" 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "Commit created successfully" -ForegroundColor Green
} else {
    Write-Host "No changes to commit (maybe already committed)" -ForegroundColor Yellow
}

Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
git push --set-upstream origin main 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "SUCCESS! Changes pushed to GitHub!" -ForegroundColor Green
    Write-Host "Repository: $repoUrl" -ForegroundColor Cyan
    
    # Remove token from URL for security
    git remote set-url origin $repoUrl
    Write-Host "Token removed from config for security" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "ERROR: Push failed." -ForegroundColor Red
    Write-Host "Check:" -ForegroundColor Yellow
    Write-Host "- Repository exists on GitHub: $repoUrl" -ForegroundColor Gray
    Write-Host "- Token has repo access permissions" -ForegroundColor Gray
    
    # Remove token from URL for security
    git remote set-url origin $repoUrl
}
