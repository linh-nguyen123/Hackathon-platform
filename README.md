# HackMate — Hackathon Platform

Nền tảng tìm teammate cho hackathon và showcase project.

## Công nghệ

| Lớp | Công nghệ |
|---|---|
| Backend | Laravel 13 (PHP 8.3) — `server/` |
| Database | MySQL 8.4 — data dir riêng `.mysql/data` |
| Xác thực | Laravel Sanctum (Bearer token) |
| Frontend | React 19 + Vite + React Router — `client/` |
| CSS | Tailwind CSS 4 + lucide-react |

Chi tiết quyết định và lưu ý môi trường: [docs/tech-stack.md](docs/tech-stack.md).

## Yêu cầu môi trường

- PHP 8.3+ (đang dùng Laragon: `C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64`)
- Composer 2.10+ (`C:\laragon\bin\composer\composer.phar`)
- MySQL 8.4 (`C:\laragon\bin\mysql\mysql-8.4.3-winx64`)
- Node.js 20+ / npm (đang dùng Node 26 / npm 11)

## Chạy dự án

```powershell
# 1. Cài dependency (lần đầu)
cd server; composer install
cd ..\client; npm install

# 2. Chạy tất cả: MySQL + Laravel (:5000) + Vite (:5173) — từ thư mục gốc
npm run dev

# 3. Nếu DB chưa có bảng/dữ liệu
cd server
php artisan migrate
php artisan db:seed
```

- Client: http://localhost:5173
- API: http://localhost:5000/api
- Health check: http://localhost:5000/up

Quản lý MySQL riêng: `npm run db:start` / `npm run db:stop` / `npm run db:status`.

## Cấu trúc

```
server/    Laravel API (routes/api.php)
client/    React SPA (Vite)
docs/      Tài liệu thiết kế, ERD, API
scripts/   Script dev (dev.ps1, mysql.ps1, init-db.sql)
```

## Tiến độ

- [x] Chốt tech stack
- [x] Dựng khung Laravel + React/Vite + MySQL + Sanctum
- [ ] ERD + migrations + seed
- [ ] API auth + profile + tìm teammate + projects
- [ ] UI client
- [ ] Tài liệu API + demo
