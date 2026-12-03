# Tech stack — HackMate (Hackathon Platform)

Nền tảng tìm teammate cho hackathon và showcase project — đồ án môn Web Development.
Cập nhật: 2026-11-16. Trạng thái: **đã chốt và đã dựng khung (bước 1 hoàn thành)**.

## 1. Quyết định đã chốt

| Hạng mục | Quyết định | Phiên bản thực tế đang cài |
|---|---|---|
| Backend | **Laravel** trong `server/` | Laravel **13.42**, PHP **8.3.36** |
| Database | **MySQL** (data dir riêng của dự án: `.mysql/data`) | MySQL **8.4.3** |
| Truy cập DB | Eloquent + Query Builder/`DB::` cho query báo cáo; schema do **migration** quản lý, dump lại ra `server/sql/schema.sql` | — |
| Xác thực | **Laravel Sanctum** personal access token, gửi `Authorization: Bearer <token>`, lưu `localStorage` | Sanctum **4.4** |
| Frontend | **React + Vite + React Router** trong `client/` | React 19, Vite 8 |
| CSS/UI | **Tailwind CSS 4** (`@tailwindcss/vite`) + `lucide-react` | Tailwind 4 |
| Gọi API | **axios** (instance + interceptor gắn token, xử lý 401) | — |
| State | **Context API** (auth) + custom hooks | — |
| Upload ảnh | Laravel **Storage public disk** (`FILESYSTEM_DISK=public`, đã `storage:link`) | — |
| Tool cho AI agent | **Laravel Boost** (MCP, sinh `server/AGENTS.md`, `server/CLAUDE.md`) | Boost **2.10** |
| DB GUI | **HeidiSQL** (có sẵn trong Laragon) | — |
| Kiểm thử (tuỳ chọn) | PHPUnit (có sẵn) + Vitest (thêm sau nếu cần) | — |

## 2. Phạm vi chức năng (bản đầu tiên)

- Đăng ký / đăng nhập / đăng xuất, xem thông tin bản thân.
- Profile: thông tin cá nhân, kỹ năng (skills), vai trò mong muốn, link GitHub/portfolio.
- Tìm teammate: danh sách người dùng, lọc theo kỹ năng / vai trò / trường.
- Project & showcase: tạo project, mô tả, công nghệ dùng, ảnh, trạng thái; danh sách + trang chi tiết.
- Ứng tuyển / ghép nhóm: gửi yêu cầu tham gia project, chủ project duyệt/từ chối.

Ngoài phạm vi (mở rộng sau): chat realtime, trang admin, thông báo email.

## 3. Cấu trúc thư mục

```
hackathon-platform/
├─ server/                        # Laravel 13 (API)
│  ├─ app/Models
│  ├─ app/Http/Controllers
│  ├─ app/Http/Requests            # FormRequest validate
│  ├─ app/Policies                 # phân quyền sửa/xoá project
│  ├─ routes/api.php
│  ├─ database/migrations
│  ├─ database/seeders
│  ├─ sql/{schema.sql, seed.sql}   # dump lại cho báo cáo
│  ├─ storage/app/public/          # ảnh upload
│  ├─ AGENTS.md, CLAUDE.md         # hướng dẫn do Laravel Boost sinh ra
│  └─ .env                         # cấu hình MySQL, APP_URL...
├─ client/                        # React + Vite
│  └─ src/{api,components,pages,context,hooks,layouts,styles,utils}
├─ docs/                          # tech-stack.md, ERD, API.md, kịch bản demo
├─ scripts/
│  ├─ dev.ps1                     # chạy đồng thời API + client
│  ├─ mysql.ps1                   # start/stop MySQL của dự án
│  └─ init-db.sql                 # tạo database + user hackmate
├─ .mysql/                        # data + log MySQL local (không commit)
└─ package.json                   # npm run dev / db:start / db:stop
```

## 4. Môi trường máy đã kiểm tra

| Thành phần | Phiên bản / đường dẫn |
|---|---|
| PHP | 8.3.36 — `C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe` |
| Composer | 2.10.3 — `C:\laragon\bin\composer\composer.phar` |
| MySQL | 8.4.3 — `C:\laragon\bin\mysql\mysql-8.4.3-winx64` (bản cài Laragon **thiếu thư mục `lib/`**, xem mục 7) |
| Node / npm | v26.13.0 / 11.20.0 |
| Extension PHP | `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `gd`, `intl`, `curl` (extension `zip` đang tắt; Composer dùng `unzip` của Git) |

## 5. Cấu hình đã tạo

`server/.env` (đã cấu hình, giữ nguyên `APP_KEY`):

```dotenv
APP_NAME=HackMate
APP_URL=http://localhost:5000
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=hackmate
DB_USERNAME=hackmate
DB_PASSWORD=hackmate123
FILESYSTEM_DISK=public
CLIENT_URL=http://localhost:5173
SANCTUM_TOKEN_TTL=10080      # 7 ngày (phút)
```

`client/.env`: `VITE_API_URL=http://localhost:5000/api`

Vite proxy (dev): `/api` và `/storage` → `http://localhost:5000`.

## 6. Lệnh chạy

```powershell
# Một lần duy nhất: cài đặt nếu clone repo mới
cd server; composer install
cd ..\client; npm install

# Chạy toàn bộ (MySQL + Laravel :5000 + Vite :5173) — từ thư mục gốc
npm run dev

# Hoặc quản lý MySQL riêng
npm run db:start
npm run db:stop
npm run db:status

# Làm việc với DB
cd server
php artisan migrate
php artisan db:seed
php artisan schema:dump          # xuất database/schema/mysql-schema.sql
```

Mở http://localhost:5173 (client), http://localhost:5000/api (API), http://localhost:5000/up (health check).

## 7. Lưu ý môi trường (quan trọng)

1. **MySQL của Laragon bị thiếu thư mục `lib/`** (không có `lib/plugin/component_reference_cache.dll`) nên
   binary `mysqld` của Laragon không khởi động được khi dùng data dir mặc định.
   → Dự án dùng **data dir riêng trong repo** `.mysql/data` (đã khởi tạo bằng chính `mysqld` 8.4.3, chạy tốt).
   Chỉ cần `npm run db:start` là có MySQL, không phụ thuộc Laragon UI.
2. **PHP và Composer chưa có trên PATH** → các script trong `scripts/` dùng đường dẫn tuyệt đối.
   Nếu chạy tay, thêm vào PATH:
   `C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64;C:\laragon\bin\composer;C:\Program Files\Git\usr\bin`
3. **Extension `zip` đang tắt** → Composer cần `unzip` của Git trong PATH (đã xử lý trong lệnh cài đặt).
   Có thể bật `extension=zip` trong `php.ini` nếu muốn.
4. **Cache trong repo**: Composer dùng `.composer/`, npm dùng `.npm-cache/` (đã gitignore) để tránh lỗi
   quyền khi chạy trong môi trường sandbox.
5. **CORS**: cấu hình mặc định của Laravel cho `api/*` với `Access-Control-Allow-Origin: *`.
   Vì dùng Bearer token (không dùng cookie) nên đủ cho dev; có thể siết về `CLIENT_URL` khi cần.

## 8. Lộ trình

0. ✅ Chốt stack và phạm vi.
1. ✅ Dựng khung: Laravel 13 trong `server/`, React + Vite + Tailwind trong `client/`, Sanctum, MySQL `hackmate`, `.env`, script chạy dev.
2. ⏳ ERD + migrations + seeders dữ liệu mẫu (tiếng Việt), dump `server/sql/schema.sql` và `seed.sql`.
3. ⏳ API: auth (register/login/logout/me), profile/skills, tìm teammate, projects, ứng tuyển.
4. ⏳ Client: layout, router, AuthContext, các trang Login/Register, Profile, Discover, Projects, tạo project.
5. ⏳ Upload ảnh, polish Tailwind, seed demo.
6. ⏳ `docs/API.md`, ERD, kịch bản demo + kiểm thử.
