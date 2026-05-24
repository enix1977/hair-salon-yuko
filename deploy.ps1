# ヘアサロン ゆうこ - GitHub Pages デプロイスクリプト

$gh       = 'C:\Program Files\GitHub CLI\gh.exe'
$repoName = 'hair-salon-yuko'
$repoPath = 'C:\Users\n-tan\Desktop\HP'

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  ヘアサロン ゆうこ  HP デプロイ開始" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# ── Step 1 : GitHubログイン ──────────────────────────
Write-Host "[1/3] GitHubにログインします" -ForegroundColor Yellow
Write-Host ""
Write-Host "  ブラウザが自動で開きます。" -ForegroundColor White
Write-Host "  画面に表示された8桁のコードをブラウザに貼り付けて" -ForegroundColor White
Write-Host "  「Authorize」をクリックしてください。" -ForegroundColor White
Write-Host ""

& $gh auth login --hostname github.com --git-protocol https --web

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ログインに失敗しました。もう一度お試しください。" -ForegroundColor Red
    Read-Host "Enterキーを押すと終了します"
    exit 1
}

Write-Host ""
Write-Host "  ログイン完了！" -ForegroundColor Green
Write-Host ""

# ── Step 2 : リポジトリ作成 & プッシュ ──────────────
Write-Host "[2/3] GitHubにリポジトリを作成してアップロードします..." -ForegroundColor Yellow

Set-Location $repoPath

$username = & $gh api user -q .login
Write-Host "      GitHubユーザー名: $username" -ForegroundColor Gray

& $gh repo create $repoName --public --source=. --remote=origin --push

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "リポジトリの作成に失敗しました。" -ForegroundColor Red
    Read-Host "Enterキーを押すと終了します"
    exit 1
}

Write-Host "  アップロード完了！" -ForegroundColor Green
Write-Host ""

# ── Step 3 : GitHub Pages 有効化 ────────────────────
Write-Host "[3/3] GitHub Pages を有効化します..." -ForegroundColor Yellow
Start-Sleep -Seconds 5

& $gh api "repos/$username/$repoName/pages" `
    --method POST `
    -f "source[branch]=master" `
    -f "source[path]=/" 2>&1 | Out-Null

Write-Host "  GitHub Pages 有効化完了！" -ForegroundColor Green

# ── 完了メッセージ ───────────────────────────────────
Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "  デプロイ完了！" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""
Write-Host "  数分後に以下のURLでホームページが公開されます：" -ForegroundColor White
Write-Host ""
Write-Host "  https://$username.github.io/$repoName/" -ForegroundColor Cyan
Write-Host ""
Write-Host "  （反映まで5〜10分かかる場合があります）" -ForegroundColor Gray
Write-Host ""
Read-Host "Enterキーを押すと終了します"
