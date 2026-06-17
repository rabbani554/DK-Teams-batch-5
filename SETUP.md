# Setup & Workflow — Duraking Teams Wiki

## Struktur Konten

```
content/
├── index.md              ← Homepage (PUBLIK)
├── kpi-framework.md      ← KPI scoring system (PUBLIK)
├── rewards-system.md     ← 3 reward bulanan (PUBLIK)
├── tim/
│   └── pembagian-tim.md  ← Road vs Trail split (PUBLIK)
└── private/              ← TIDAK dipublish (ada di .gitignore)
    ├── profiles/         ← Data pribadi 17 member
    ├── monitoring-tracker.md
    ├── budgeting.md
    └── ...
```

**Halaman publik** = bisa diakses siapa saja yang punya link.
**content/private/** = hanya ada di komputer lokal, tidak pernah masuk GitHub.

---

## Workflow Sehari-hari

### 1. Edit di Obsidian (seperti biasa)

Edit file di vault: `d:\WORKSPACE_ARKAN\02_DURAKING_RUNNING\DK Teams 5\`

### 2. Sync & Deploy (1 command)

Buka PowerShell, jalankan:

```powershell
cd "d:\WORKSPACE_ARKAN\02_DURAKING_RUNNING\dkrc-quartz"
.\sync-vault.ps1
```

Script akan:
- Copy file publik dari vault → content/
- Copy file internal → content/private/ (tidak dipublish)
- Tanya apakah mau build lokal dulu
- Tanya apakah mau push ke GitHub (auto-deploy)

### 3. GitHub Actions build otomatis

Setelah push → GitHub Actions jalan ~2 menit → site live di GitHub Pages.

---

## Setup Awal (Satu Kali)

### Langkah 1: Buat GitHub Repository

1. Buka github.com → New Repository
2. Nama repo: `dkrc-quartz` (atau sesuai selera)
3. Set ke **Public** (untuk GitHub Pages gratis)
4. Jangan tambahkan README/gitignore — biarkan kosong

### Langkah 2: Push ke GitHub

```powershell
cd "d:\WORKSPACE_ARKAN\02_DURAKING_RUNNING\dkrc-quartz"
git remote add origin https://github.com/[USERNAME]/dkrc-quartz.git
git branch -M main
git push -u origin main
```

### Langkah 3: Aktifkan GitHub Pages

1. Di GitHub repo → Settings → Pages
2. Source: **GitHub Actions**
3. Simpan

### Langkah 4: Update baseUrl di config

Edit `quartz.config.yaml` line 10:
```yaml
baseUrl: [USERNAME].github.io/dkrc-quartz
```

Push ulang → site akan live di:
`https://[USERNAME].github.io/dkrc-quartz`

---

## Menambah Halaman Publik Baru

1. Buat/edit file `.md` di vault Obsidian
2. Tambahkan file ke list `$publicFiles` di `sync-vault.ps1`
3. Jalankan `.\sync-vault.ps1`

## Menambah Halaman Private Baru

1. Buat/edit file `.md` di vault Obsidian
2. Tambahkan file ke list `$privateFiles` di `sync-vault.ps1`
3. File akan di-copy ke `content/private/` — tidak akan pernah online

---

## Build Lokal (Preview)

```powershell
cd "d:\WORKSPACE_ARKAN\02_DURAKING_RUNNING\dkrc-quartz"
node ./quartz/bootstrap-cli.mjs build --serve
```

Buka browser: `http://localhost:8080`
