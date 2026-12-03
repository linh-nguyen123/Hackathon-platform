# Chay dong thoi Laravel (:5000) va Vite (:5173) tren Windows.
# Dung: npm run dev   (tu thu muc goc repo)

$ErrorActionPreference = 'Stop'

$Root     = Split-Path -Parent $PSScriptRoot
$Php      = 'C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe'
$ServerDir = Join-Path $Root 'server'
$ClientDir = Join-Path $Root 'client'

if (-not (Test-Path $Php)) { throw "Khong tim thay PHP: $Php" }

# 1. Dam bao MySQL da chay
& (Join-Path $PSScriptRoot 'mysql.ps1') start

# 2. Laravel API o cong 5000
Start-Process -FilePath $Php `
    -ArgumentList 'artisan', 'serve', '--host=127.0.0.1', '--port=5000' `
    -WorkingDirectory $ServerDir

# 3. Vite dev server o cong 5173
Start-Process -FilePath 'cmd.exe' `
    -ArgumentList '/c', 'npm run dev' `
    -WorkingDirectory $ClientDir

Write-Host ''
Write-Host 'HackMate dang chay:' -ForegroundColor Green
Write-Host '  Client : http://localhost:5173'
Write-Host '  API    : http://localhost:5000/api'
Write-Host '  DB     : 127.0.0.1:3306 (hackmate)'
Write-Host ''
Write-Host 'Tat: dong 2 cua so vua mo, hoac npm run db:stop' -ForegroundColor DarkGray
