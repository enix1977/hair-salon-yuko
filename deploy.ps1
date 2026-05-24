$gh       = 'C:\Program Files\GitHub CLI\gh.exe'
$repoName = 'hair-salon-yuko'
$repoPath = 'C:\Users\n-tan\Desktop\HP'

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  Hair Salon Yuko - Deploy" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: GitHub Login
Write-Host "[1/3] GitHub Login..." -ForegroundColor Yellow
Write-Host "  (1) GitHub.com        -> Enter" -ForegroundColor Gray
Write-Host "  (2) HTTPS             -> Enter" -ForegroundColor Gray
Write-Host "  (3) Login with a web browser -> Enter" -ForegroundColor Gray
Write-Host "  (4) Copy the 8-digit code -> Enter" -ForegroundColor Gray
Write-Host "  (5) Paste code in browser and click Authorize" -ForegroundColor Gray
Write-Host ""

& $gh auth login --hostname github.com --git-protocol https --web

if ($LASTEXITCODE -ne 0) {
    Write-Host "Login failed. Please try again." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "  Login OK!" -ForegroundColor Green
Write-Host ""

# Step 2: Create repo and push
Write-Host "[2/3] Creating GitHub repository..." -ForegroundColor Yellow

Set-Location $repoPath

$username = & $gh api user -q .login
Write-Host "  GitHub user: $username" -ForegroundColor Gray

& $gh repo create $repoName --public --source=. --remote=origin --push

if ($LASTEXITCODE -ne 0) {
    Write-Host "Failed to create repository." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "  Upload complete!" -ForegroundColor Green
Write-Host ""

# Step 3: Enable GitHub Pages
Write-Host "[3/3] Enabling GitHub Pages..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

& $gh api "repos/$username/$repoName/pages" `
    --method POST `
    -f "source[branch]=master" `
    -f "source[path]=/" 2>&1 | Out-Null

Write-Host "  GitHub Pages enabled!" -ForegroundColor Green

# Done
Write-Host ""
Write-Host "=====================================" -ForegroundColor Green
Write-Host "  Deploy Complete!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Your site will be live in a few minutes:" -ForegroundColor White
Write-Host ""
Write-Host "  https://$username.github.io/$repoName/" -ForegroundColor Cyan
Write-Host ""
Write-Host "  (May take 5-10 minutes to appear)" -ForegroundColor Gray
Write-Host ""
Read-Host "Press Enter to exit"
