# sync-vault.ps1
# Sync file dari Obsidian Vault ke Quartz content folder
# Jalankan dari folder dkrc-quartz: .\sync-vault.ps1

$vault   = "d:\WORKSPACE_ARKAN\02_DURAKING_RUNNING\DK Teams 5"
$content = "$PSScriptRoot\content"

Write-Host "`n== Duraking Teams Wiki — Sync =="  -ForegroundColor Cyan
Write-Host "Vault  : $vault"
Write-Host "Target : $content`n"

# ── PUBLIC FILES (langsung di content/) ──────────────────────────────────────
$publicFiles = @(
    "kpi-framework.md",
    "rewards-system.md"
)

foreach ($f in $publicFiles) {
    $src = "$vault\$f"
    $dst = "$content\$f"
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "  [PUBLIC]  $f" -ForegroundColor Green
    } else {
        Write-Host "  [SKIP]    $f (tidak ditemukan)" -ForegroundColor Yellow
    }
}

# Pembagian Tim — masuk folder tim/
$pembagianSrc = "$vault\DK Teams Batch 5 — Pembagian Tim.md"
if (Test-Path $pembagianSrc) {
    Copy-Item $pembagianSrc "$content\tim\pembagian-tim.md" -Force
    Write-Host "  [PUBLIC]  tim/pembagian-tim.md" -ForegroundColor Green
}

# ── PRIVATE FILES (content/private/ — tidak dibangun) ───────────────────────
$privateFiles = @(
    "monitoring-tracker.md",
    "budgeting.md",
    "project-overview.md",
    "product-support-matrix.md",
    "intake-questionnaire.md",
    "blast-template-onboarding.md",
    "team-segmentation.md",
    "timeline.md",
    "INDEX.md",
    "DASHBOARD.md"
)

foreach ($f in $privateFiles) {
    $src = "$vault\$f"
    $dst = "$content\private\$f"
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "  [PRIVATE] $f" -ForegroundColor DarkGray
    }
}

# Semua profil member
$profiles = Get-ChildItem "$vault\profiles\*.md" -ErrorAction SilentlyContinue
foreach ($p in $profiles) {
    Copy-Item $p.FullName "$content\private\profiles\$($p.Name)" -Force
}
if ($profiles.Count -gt 0) {
    Write-Host "  [PRIVATE] profiles/ ($($profiles.Count) files)" -ForegroundColor DarkGray
}

Write-Host "`nSync selesai." -ForegroundColor Cyan

# ── TANYA APAKAH LANGSUNG BUILD ──────────────────────────────────────────────
$build = Read-Host "`nBuild sekarang? (y/N)"
if ($build -match "^[Yy]") {
    Write-Host "`nBuilding..." -ForegroundColor Cyan
    node ./quartz/bootstrap-cli.mjs build
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nBuild berhasil! File ada di folder: public\" -ForegroundColor Green
    } else {
        Write-Host "`nBuild gagal. Cek output di atas." -ForegroundColor Red
    }
}

# ── TANYA APAKAH PUSH KE GITHUB ──────────────────────────────────────────────
$push = Read-Host "`nPush ke GitHub (deploy otomatis)? (y/N)"
if ($push -match "^[Yy]") {
    $msg = Read-Host "Commit message (Enter untuk skip pakai default)"
    if ([string]::IsNullOrWhiteSpace($msg)) {
        $msg = "update: sync vault $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    }
    git add -A
    git commit -m $msg
    git push origin main
    Write-Host "`nPushed! GitHub Actions akan build & deploy otomatis." -ForegroundColor Green
    Write-Host "Cek status di: https://github.com/[USERNAME]/dkrc-quartz/actions" -ForegroundColor Cyan
}

Write-Host ""
