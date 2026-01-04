# Git setup and push script (reads token from .env.token)

$ErrorActionPreference = "Stop"

Write-Host "=== Git Setup and Push to GitHub ===" -ForegroundColor Green

# Read token from .env.token file
if (-not (Test-Path ".env.token")) {
    Write-Host "ERROR: .env.token file not found!" -ForegroundColor Red
    Write-Host "Create .env.token file with your GitHub token" -ForegroundColor Yellow
    exit 1
}

$token = Get-Content ".env.token" -Raw | ForEach-Object { $_.Trim() }
$repoUrl = "https://github.com/nazar2210/my-portfolio.git"
$repoUrlWithToken = "https://$token@github.com/nazar2210/my-portfolio.git"

# Check that we are in the right folder
if (-not (Test-Path "index.html")) {
    Write-Host "ERROR: index.html not found. Make sure you are in the project folder!" -ForegroundColor Red
    exit 1
}

# 1. Initialize Git repository (if needed)
Write-Host "`n1. Checking Git repository..." -ForegroundColor Yellow
if (-not (Test-Path ".git")) {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
    git branch -M main
} else {
    Write-Host "Git repository already initialized" -ForegroundColor Green
}

# 2. Setup remote
Write-Host "`n2. Setting up remote..." -ForegroundColor Yellow
$remote = git remote -v 2>$null
if ([string]::IsNullOrEmpty($remote)) {
    Write-Host "Adding remote with token..." -ForegroundColor Yellow
    git remote add origin $repoUrlWithToken
    Write-Host "Remote added!" -ForegroundColor Green
} else {
    Write-Host "Remote already configured. Updating with token..." -ForegroundColor Yellow
    git remote set-url origin $repoUrlWithToken
    Write-Host "Remote updated!" -ForegroundColor Green
}

# 3. Add all files
Write-Host "`n3. Adding all files..." -ForegroundColor Yellow
git add .
$addedFiles = git status --short
if ($addedFiles) {
    Write-Host "Added files:" -ForegroundColor Cyan
    Write-Host $addedFiles
} else {
    Write-Host "No new files to add" -ForegroundColor Gray
}

# 4. Create commit
Write-Host "`n4. Creating commit..." -ForegroundColor Yellow
$commitMessage = "Update: Portfolio website"
git commit -m $commitMessage 2>&1 | Out-Null

if ($LASTEXITCODE -eq 0) {
    Write-Host "Commit created successfully!" -ForegroundColor Green
} else {
    Write-Host "No changes to commit (maybe already committed)" -ForegroundColor Yellow
}

# 5. Push to GitHub
Write-Host "`n5. Pushing to GitHub..." -ForegroundColor Yellow
try {
    git push --set-upstream origin main 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nSUCCESS! Changes pushed to GitHub!" -ForegroundColor Green
        Write-Host "Repository: $repoUrl" -ForegroundColor Cyan
        
        # Remove token from URL for security
        git remote set-url origin $repoUrl
        Write-Host "Token removed from config for security" -ForegroundColor Green
    } else {
        throw "Error during push"
    }
} catch {
    Write-Host "`nERROR: Push failed to GitHub" -ForegroundColor Red
    Write-Host "Possible reasons:" -ForegroundColor Yellow
    Write-Host "- Repository does not exist on GitHub" -ForegroundColor Gray
    Write-Host "- Token is invalid or lacks permissions" -ForegroundColor Gray
    Write-Host "- Network problems" -ForegroundColor Gray
    
    # Remove token from URL for security
    git remote set-url origin $repoUrl
    
    exit 1
}

Write-Host "`n=== Done ===" -ForegroundColor Green
Write-Host "Your code is now on GitHub: $repoUrl" -ForegroundColor Cyan
