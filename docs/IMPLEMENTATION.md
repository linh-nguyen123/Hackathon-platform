# HackMate — Kiến trúc Tinh gọn & Lộ trình Triển khai 4 Phase

> Tài liệu hướng dẫn triển khai đồ án môn **Web Development** theo hướng **tinh gọn, ít file trung gian, đọc một nơi hiểu trọn luồng** từ Giao diện (React) → API Client (Axios) → Route & Controller (Laravel) → Database (MySQL) để sinh viên nắm chắc 100% khi trả lời vấn đáp.
>
> Phạm vi v1: Auth, Profile & Skills, Tìm/Lọc Project, Chi tiết Project, Ứng tuyển & Duyệt đơn ghép nhóm (ngoài phạm vi: chat realtime, trang admin, gửi email).

---

## 1. Nguyên tắc Kiến trúc Tinh gọn (Bắt buộc)

### 1.1. Đơn giản hóa Backend (`server/`)
- **Bỏ qua hoàn toàn các tầng trung gian**: Không tạo `Enums/`, `Factories/`, `Policies/`, `Services/`, `Http/Requests/` (FormRequest) hay `Http/Resources/` (API Resource).
- **Validate & trả JSON trực tiếp trong Controller**: Dùng `$request->validate([...])` và `response()->json([...])` ngay trong từng hàm của 4 Controller chính. Mở một file Controller là nhìn thấy toàn bộ đầu vào, kiểm tra quyền, truy vấn DB và kết quả trả về.
- **Kiểm tra quyền trực tiếp trong Controller**:
  - Sửa/Xóa Project: kiểm tra trực tiếp `$project->owner_id !== $request->user()->id` → trả HTTP `403`.
  - Duyệt/Từ chối đơn ứng tuyển: kiểm tra trực tiếp `$application->project->owner_id === $request->user()->id`.
  - Rút đơn ứng tuyển: kiểm tra trực tiếp `$application->user_id === $request->user()->id`.
- **Dùng chuỗi (`string`) thuần cho các trường trạng thái & vai trò** (không dùng PHP Enum):
  - `projects.status`: `'recruiting'` (Đang tuyển), `'in_progress'` (Đang làm), `'completed'` (Hoàn thành).
  - `applications.status`: `'pending'` (Chờ duyệt), `'accepted'` (Đã duyệt), `'rejected'` (Từ chối), `'withdrawn'` (Đã rút).
  - `preferred_role` / `role` / `desired_role`: `'frontend'`, `'backend'`, `'fullstack'`, `'mobile'`, `'ui_ux'`, `'ai_ml'`, `'devops'`, `'pm'`.
  - `skills.category`: `'language'`, `'framework'`, `'database'`, `'design'`, `'ai_ml'`, `'tool'`.

### 1.2. Đơn giản hóa Frontend (`client/`)
- **Gom toàn bộ gọi API vào 1 file**: `client/src/api/client.js` chứa Axios instance, interceptor gắn `Authorization: Bearer <token>` từ `localStorage`, xử lý lỗi `401` và toàn bộ các hàm gọi API.
- **Cấu trúc component tối giản**: chỉ dùng 1 `AuthContext.jsx`, 1 `Navbar.jsx`, 1 `ProtectedRoute.jsx` và các trang `pages/*.jsx` — hạn chế chia nhỏ hooks/utils dư thừa gây rối luồng đọc.

---

## 2. Hiện trạng Hạ tầng Đã Dựng Sẵn

Dự án đã hoàn thành bước dựng khung (chưa có bảng nghiệp vụ, chưa có API nghiệp vụ và chưa có giao diện nghiệp vụ):

| Thành phần | Hiện trạng thực tế trong repo | Lưu ý kỹ thuật khi triển khai |
|---|---|---|
| **Server (`server/`)** | Laravel `13.42`, PHP `8.3.36` (Laragon), Sanctum `4.4` | PHP chạy qua `C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe`; `server/app/Models/User.php` dùng PHP Attributes `#[Fillable]` và `#[Hidden]`; `server/config/sanctum.php` (dòng 53) đang `'expiration' => null` cần nối `SANCTUM_TOKEN_TTL` ở Phase 2 |
| **Database** | MySQL `8.4.3` (data dir riêng `.mysql/data`, DB `hackmate`) | Khởi động bằng `npm run db:start`; hiện chỉ có bảng mặc định (`users`, `personal_access_tokens`, `cache`, `jobs`, `sessions`); `server/sql/schema.sql` & `seed.sql` đang là placeholder |
| **Storage** | Disk `public`, đã link `server/public/storage` | Lưu avatar vào `avatars/` và ảnh bìa project vào `project-covers/` |
| **Client (`client/`)** | React `19.3.1`, React Router DOM `7.18.5`, Vite `8.3.6`, Tailwind CSS `4.3.5`, `lucide-react`, Axios `1.21.1`, Oxlint | Vite proxy `/api` và `/storage` → `http://localhost:5000`; `client/src/App.jsx` mới là trang starter mặc định; `client/index.html` đang `<title>client</title>` |
| **Scripts gốc** | `npm run dev` (`scripts/dev.ps1`), `npm run db:start \| db:stop \| db:status` | Chạy đồng thời MySQL, Laravel (`127.0.0.1:5000`) và Vite (`localhost:5173`) |

---

## 3. Cơ chế Quản lý Hiểu biết Bắt buộc (`docs/FLOW_MAP.md`)

> **Quy tắc bắt buộc (Definition of Done của MỌI Phase):**  
> Sau khi kết thúc mỗi Phase (Phase 1 → Phase 4), Executor **bắt buộc** phải tạo (ở Phase 1) và cập nhật nối tiếp vào file **`docs/FLOW_MAP.md`** để ánh xạ đầy đủ luồng chạy và giải thích thiết kế phục vụ trả lời vấn đáp. **Chưa cập nhật `docs/FLOW_MAP.md` thì Phase đó chưa được coi là hoàn thành.**

### 3.1. Cấu trúc bảng ánh xạ 4 cột bắt buộc
Mỗi Phase trong `docs/FLOW_MAP.md` phải có bảng đúng **4 cột** theo thứ tự:

`| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |`

- Ở **Phase 1** (chưa có API và UI) và **Phase 2** (chưa có UI), các cột chưa triển khai ghi rõ `— (chưa có ở Phase X)` để Phase 3 và Phase 4 điền nối đầy đủ thành một bản đồ hoàn chỉnh.
- Ngay bên dưới bảng của mỗi Phase, **bắt buộc** có mục **"Giải thích thiết kế (phục vụ vấn đáp)"** bằng tiếng Việt ngắn gọn, giải thích *lý do chọn cách làm* (vì sao tách bảng trung gian, vì sao kiểm tra `owner_id` trong Controller, vì sao dùng `DB::transaction`, vì sao upload ảnh qua `FormData` + `_method=PUT`, cách Bearer token đi từ `localStorage` đến `auth:sanctum`).

### 3.2. Mẫu chuẩn cho `docs/FLOW_MAP.md`

```markdown
# HackMate — Bản đồ Luồng chạy UI → API → Controller → Database

## Phase 1: Cơ sở dữ liệu & Models
| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |
|---|---|---|---|
| — (chưa có ở Phase 1) | — (chưa có ở Phase 1) | — (chưa có ở Phase 1) | `users`, `skills`, `skill_user`, `projects`, `project_skill`, `project_members`, `applications` |

**Giải thích thiết kế (phục vụ vấn đáp):**
- Tách `skill_user` và `project_skill` để chuẩn hóa quan hệ nhiều-nhiều (N-N)...
- Tách `applications` và `project_members` để tách biệt trạng thái xin gia nhập và danh sách thành viên chính thức...

## Phase 2: Backend API (Routes & Controllers)
| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |
|---|---|---|---|
| — (chưa có ở Phase 2) | — (chưa có ở Phase 2) | `POST /api/login` → `AuthController@login` | `users` (đọc), `personal_access_tokens` (ghi) |
| ... | ... | ... | ... |

**Giải thích thiết kế (phục vụ vấn đáp):**
- Vì sao kiểm tra quyền trực tiếp bằng `$project->owner_id !== $request->user()->id` trong Controller...

## Phase 3: Giao diện Xem & Ứng tuyển
| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |
|---|---|---|---|
| `ProjectDetailPage`: Nút **"Ứng tuyển ngay"** | `applyProjectApi(projectId, payload)` (`client/src/api/client.js`) | `POST /api/projects/{project}/apply` → `ApplicationController@store` | `projects` (đọc), `project_members` (đọc đếm), `applications` (ghi `pending`) |

**Giải thích thiết kế (phục vụ vấn đáp):**
- Axios interceptor tự động đọc `token` từ `localStorage` gắn vào header `Authorization: Bearer ...`...

## Phase 4: Giao diện Quản lý & Duyệt đơn
| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |
|---|---|---|---|
| `ManagePage`: Nút **"Duyệt"** đơn | `updateApplicationStatusApi(id, { status: 'accepted' })` | `PATCH /api/applications/{application}` → `ApplicationController@updateStatus` | `applications` (cập nhật `accepted`), `project_members` (thêm thành viên) |

**Giải thích thiết kế (phục vụ vấn đáp):**
- Khi gửi file ảnh (`avatar`, `cover`) trong `PUT /api/profile` hoặc `PUT /api/projects/{project}`, trình duyệt/PHP không tự parse `multipart/form-data` với method `PUT`, nên Client gửi `POST` kèm `_method=PUT`...
```

---

## 4. Tổng quan Lộ trình 4 Phase

```text
Phase 1: Database, Models, Seeders tiếng Việt & docs/ERD.md
   └─► Phase 2: 15 API Endpoints trong routes/api.php (4 Controllers)
          └─► Phase 3: Giao diện React (Auth, Xem & Lọc Project, Chi tiết & Ứng tuyển)
                 └─► Phase 4: Giao diện Quản lý (Profile/Skills, Tạo/Sửa Project, Duyệt đơn)
```

| Phase | Lớp | Phạm vi chính | Đầu ra & Tiêu chí hoàn thành (DoD) |
|---|---|---|---|
| **Phase 1** | Database | 7 Migrations, 5 Models (quan hệ cơ bản, không Enum), 4 Seeders tiếng Việt (không Factory), `docs/ERD.md`, SQL dump | `php artisan migrate:fresh --seed` chạy sạch trên MySQL; `docs/ERD.md`, `server/sql/{schema.sql,seed.sql}` hoàn chỉnh; **tạo `docs/FLOW_MAP.md`** |
| **Phase 2** | Backend API | Nối `SANCTUM_TOKEN_TTL`; viết gọn **15 endpoints** trong `server/routes/api.php` và **4 Controllers** (`AuthController`, `ProfileController`, `ProjectController`, `ApplicationController`) | `php artisan route:list --path=api` hiển thị đúng ≤ 15 endpoints; test API trả đúng `200/201/401/403/422`; Pint sạch; **cập nhật `docs/FLOW_MAP.md`** |
| **Phase 3** | Frontend UI | `client/src/api/client.js`, `AuthContext`, `Navbar`, `ProtectedRoute`, `LoginPage`, `RegisterPage`, `ProjectsPage` (xem & lọc), `ProjectDetailPage` (chi tiết & nút ứng tuyển) | Đăng ký/đăng nhập giữ phiên; lọc project theo trạng thái/kỹ năng/từ khóa; bấm ứng tuyển ghi được vào DB; `npm run lint` & `build` pass; **cập nhật `docs/FLOW_MAP.md`** |
| **Phase 4** | Frontend Quản lý | `ProfilePage` (sửa thông tin + chọn nhiều skills + upload avatar), `ProjectFormPage` (tạo/sửa + upload cover), `ManagePage` (Dự án của tôi, Duyệt/Từ chối đơn, Rút đơn) | Chạy trọn vòng đời E2E (tạo project → user khác ứng tuyển → chủ project duyệt → hiện trong thành viên project); `npm run lint` & `build` pass; **hoàn thiện `docs/FLOW_MAP.md`** |

---

## 5. Chi tiết Phase 1 — Database, Models, Seeders & `docs/ERD.md`

### 5.1. Migrations (`server/database/migrations/`)
Tạo theo đúng thứ tự bảng cha trước, bảng con/pivot sau để không lỗi khóa ngoại:

1. `add_profile_fields_to_users_table`: thêm vào `users` các cột `avatar_path` (`string(255)`, nullable), `bio` (`text`, nullable), `university` (`string(150)`, nullable, index), `major` (`string(150)`, nullable), `preferred_role` (`string(50)`, nullable, index), `experience_level` (`string(30)`, default `'intermediate'`), `github_url` (`string(255)`, nullable), `portfolio_url` (`string(255)`, nullable), `is_available` (`boolean`, default `true`, index). Viết đầy đủ `down()` để drop các cột này.
2. `create_skills_table`: `id`, `name` (`string(80)`, unique), `slug` (`string(80)`, unique), `category` (`string(40)`, index), `timestamps()`.
3. `create_skill_user_table`: `user_id` (`foreignId` → `users`, `cascadeOnDelete`), `skill_id` (`foreignId` → `skills`, `cascadeOnDelete`), `level` (`string(30)`, nullable), `timestamps()`, khóa chính tổ hợp `['user_id', 'skill_id']`, index `skill_id`.
4. `create_projects_table`: `id`, `owner_id` (`foreignId` → `users`, `cascadeOnDelete`), `title` (`string(160)`), `slug` (`string(180)`, unique), `tagline` (`string(255)`, nullable), `description` (`text`), `hackathon_name` (`string(150)`, nullable), `status` (`string(30)`, default `'recruiting'`, index), `cover_image_path` (`string(255)`, nullable), `repo_url` (`string(255)`, nullable), `demo_url` (`string(255)`, nullable), `max_members` (`unsignedTinyInteger`, default `4`), `looking_for_roles` (`json`, nullable), `timestamps()`.
5. `create_project_skill_table`: `project_id` (`foreignId` → `projects`, `cascadeOnDelete`), `skill_id` (`foreignId` → `skills`, `cascadeOnDelete`), khóa chính tổ hợp `['project_id', 'skill_id']`, index `skill_id`.
6. `create_project_members_table`: `id`, `project_id` (`foreignId` → `projects`, `cascadeOnDelete`), `user_id` (`foreignId` → `users`, `cascadeOnDelete`), `role` (`string(50)`), `joined_at` (`timestamp`, `useCurrent()`), `timestamps()`, ràng buộc `unique(['project_id', 'user_id'])`.
7. `create_applications_table`: `id`, `project_id` (`foreignId` → `projects`, `cascadeOnDelete`), `user_id` (`foreignId` → `users`, `cascadeOnDelete`), `desired_role` (`string(50)`), `message` (`text`), `status` (`string(20)`, default `'pending'`, index), `reviewer_note` (`text`, nullable), `reviewed_at` (`timestamp`, nullable), `timestamps()`, ràng buộc `unique(['project_id', 'user_id'])`.

### 5.2. Models (`server/app/Models/`) — Quan hệ cơ bản, không dùng Enum
- `User.php`: giữ chuẩn `#[Fillable([...])]` và `#[Hidden(['password', 'remember_token'])]`, cast `is_available => 'boolean'`, `email_verified_at => 'datetime'`, `password => 'hashed'`. Quan hệ: `skills()` (`belongsToMany`), `ownedProjects()` (`hasMany`), `joinedProjects()` (`belongsToMany` qua `project_members` với `withPivot(['role', 'joined_at'])`), `applications()` (`hasMany`).
- `Skill.php`: `#[Fillable(['name', 'slug', 'category'])]`; quan hệ `users()` (`belongsToMany`), `projects()` (`belongsToMany`).
- `Project.php`: `#[Fillable([...])]`; casts `looking_for_roles => 'array'`, `max_members => 'integer'`; quan hệ `owner()` (`belongsTo`), `skills()` (`belongsToMany`), `members()` (`belongsToMany` qua `project_members` với `withPivot(['role', 'joined_at'])`), `projectMembers()` (`hasMany`), `applications()` (`hasMany`).
- `ProjectMember.php`: `#[Fillable(['project_id', 'user_id', 'role', 'joined_at'])]`; cast `joined_at => 'datetime'`; quan hệ `project()`, `user()`.
- `Application.php`: `#[Fillable([...])]`; cast `reviewed_at => 'datetime'`; quan hệ `project()`, `user()`.

### 5.3. Seeders dữ liệu mẫu tiếng Việt (`server/database/seeders/`) — Không dùng Factory
Viết trực tiếp bằng `Model::create(...)` / `Model::updateOrCreate(...)`:
- `SkillSeeder.php`: ~25 kỹ năng phổ biến cho hackathon (`React`, `Vue`, `Tailwind CSS`, `TypeScript`, `Laravel`, `PHP`, `Node.js`, `Python`, `MySQL`, `PostgreSQL`, `Docker`, `Figma`, `Flutter`, `OpenAI API`, `Git`...) với `category` dạng chuỗi (`'language'`, `'framework'`, `'database'`, `'design'`, `'ai_ml'`, `'tool'`).
- `UserSeeder.php`: 1 tài khoản demo cố định **`demo@hackmate.vn` / `password`** (để demo và kiểm thử nhanh) + 10–12 sinh viên Việt Nam (đa dạng trường ĐHBK, UIT, ĐH KHTN, FPT, PTIT và `preferred_role`), gắn 3–5 kỹ năng vào `skill_user`.
- `ProjectSeeder.php`: 8 project hackathon tiếng Việt phủ đủ 3 trạng thái `'recruiting'`, `'in_progress'`, `'completed'`, gắn `skills` vào `project_skill` và tự động thêm `owner` + 1–2 thành viên vào `project_members`.
- `ApplicationSeeder.php`: 10–12 đơn ứng tuyển đủ `'pending'`, `'accepted'`, `'rejected'` (đảm bảo ứng viên không trùng `owner_id`, không trùng `(project_id, user_id)`, và mọi đơn `'accepted'` đều có bản ghi tương ứng trong `project_members`).
- `DatabaseSeeder.php`: gọi tuần tự `SkillSeeder`, `UserSeeder`, `ProjectSeeder`, `ApplicationSeeder`.

### 5.4. Tài liệu ERD, SQL Dump & `FLOW_MAP.md`
- Tạo `docs/ERD.md`: vẽ sơ đồ Mermaid `erDiagram`, giải thích ngắn gọn từng bảng, khóa ngoại (`ON DELETE CASCADE`), các ràng buộc `unique` và quy ước trạng thái chuỗi.
- Dump `server/sql/schema.sql` và `server/sql/seed.sql` từ MySQL sau khi chạy `migrate:fresh --seed`.
- **Bắt buộc**: tạo `docs/FLOW_MAP.md` với bảng 4 cột cho Phase 1 và giải thích thiết kế CSDL.

### 5.5. Lệnh kiểm chứng Phase 1
```powershell
npm run db:start
cd server
C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe artisan migrate:fresh --seed
C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysqldump.exe -u hackmate -phackmate123 -h 127.0.0.1 -P 3306 --no-data hackmate > sql\schema.sql
C:\laragon\bin\mysql\mysql-8.4.3-winx64\bin\mysqldump.exe -u hackmate -phackmate123 -h 127.0.0.1 -P 3306 --no-create-info --skip-triggers hackmate > sql\seed.sql
```

---

## 6. Chi tiết Phase 2 — Toàn bộ 15 API Endpoints trong 4 Controllers

- Nối thời hạn token trong `server/config/sanctum.php` (dòng 53):
  `'expiration' => env('SANCTUM_TOKEN_TTL') ? (int) env('SANCTUM_TOKEN_TTL') : null,`
- Xóa route mẫu `/api/user` trong `server/routes/api.php` và thay bằng đúng **15 endpoints** chia vào **4 Controllers** trong `server/app/Http/Controllers/`:

| STT | Method & Endpoint | Middleware | Controller @ Method | Chức năng & Logic chính trong Controller |
|---|---|---|---|---|
| 1 | `POST /api/register` | Public | `AuthController@register` | Validate `name`, `email` (unique), `password` (confirmed); tạo `User`; cấp Sanctum token; trả `201` `{ token, user }` |
| 2 | `POST /api/login` | Public | `AuthController@login` | Validate `email`, `password`; kiểm tra `Hash::check`; trả `422/401` nếu sai; trả `200` `{ token, user }` (kèm `skills`) |
| 3 | `POST /api/logout` | `auth:sanctum` | `AuthController@logout` | `$request->user()->currentAccessToken()->delete()`; trả `200` |
| 4 | `GET /api/me` | `auth:sanctum` | `AuthController@me` | Trả `$request->user()->load('skills')` |
| 5 | `GET /api/skills` | Public | `ProfileController@skills` | Lấy danh sách toàn bộ `Skill` sắp xếp theo `category`, `name` |
| 6 | `GET /api/users` | Public | `ProfileController@index` | Danh sách teammate (`with('skills')`); hỗ trợ lọc query `?skill=`, `?role=`, `?university=`, `?available=`, `?q=` |
| 7 | `PUT /api/profile` | `auth:sanctum` | `ProfileController@update` | Validate hồ sơ + `skill_ids` + file `avatar` (tùy chọn); lưu ảnh qua `Storage::disk('public')->putFile('avatars', ...)`; `$user->update(...)`; `$user->skills()->sync($skillIds)`; trả `user` mới nhất |
| 8 | `GET /api/projects` | Public | `ProjectController@index` | Danh sách project (`with(['owner:id,name,avatar_path,university', 'skills'])`, `withCount('members')`); hỗ trợ lọc `?status=`, `?skill=`, `?q=`, `?owner_id=` |
| 9 | `GET /api/projects/{project}` | Public | `ProjectController@show` | Chi tiết project (`load(['owner', 'skills', 'members'])`), kèm cờ cho biết user đang đăng nhập (nếu gửi token hoặc kiểm tra qua `auth('sanctum')->user()`) đã ứng tuyển hay chưa |
| 10 | `POST /api/projects` | `auth:sanctum` | `ProjectController@store` | Validate thông tin project, `skill_ids`, ảnh `cover`; tạo `slug` duy nhất; upload cover vào `project-covers/`; bọc `DB::transaction` tạo `Project`, sync `skills`, thêm `owner` vào `project_members` với `role = $user->preferred_role ?? 'pm'` |
| 11 | `PUT /api/projects/{project}` | `auth:sanctum` | `ProjectController@update` | Kiểm tra `$project->owner_id !== $request->user()->id` → trả `403`; validate & cập nhật thông tin, `status`, `skill_ids`, ảnh `cover` mới (xóa ảnh cũ nếu có) |
| 12 | `DELETE /api/projects/{project}` | `auth:sanctum` | `ProjectController@destroy` | Kiểm tra `$project->owner_id !== $request->user()->id` → trả `403`; xóa project (cascade bảng con) và ảnh cover cũ |
| 13 | `POST /api/projects/{project}/apply` | `auth:sanctum` | `ApplicationController@store` | Validate `desired_role`, `message`; kiểm tra trực tiếp: không phải `owner_id` (`422`), `status === 'recruiting'` (`422`), số thành viên `< max_members` (`422`), chưa có đơn / chưa là thành viên (`422`); tạo `Application` với `status = 'pending'` |
| 14 | `GET /api/applications` | `auth:sanctum` | `ApplicationController@index` | `?type=sent` → đơn của `$user->id` (`with('project.owner')`); `?type=received` → đơn gửi vào các project có `owner_id = $user->id` (`with(['user.skills', 'project'])`), hỗ trợ thêm `?project_id=` |
| 15 | `PATCH /api/applications/{application}` | `auth:sanctum` | `ApplicationController@updateStatus` | Validate `status` (`accepted`, `rejected`, `withdrawn`) và `reviewer_note` (nullable). Kiểm tra quyền trực tiếp:<br>• Nếu `accepted` hoặc `rejected`: bắt buộc `$application->project->owner_id === $user->id` (sai → `403`) và đơn đang `'pending'`. Khi `'accepted'`, bọc `DB::transaction`: kiểm tra số thành viên `< max_members`, cập nhật đơn (`status`, `reviewer_note`, `reviewed_at`) và `ProjectMember::firstOrCreate(...)`.<br>• Nếu `withdrawn`: bắt buộc `$application->user_id === $user->id` (sai → `403`) và đơn đang `'pending'`, cập nhật `'withdrawn'`. |

> **Lưu ý upload file với `PUT` trong Laravel/PHP:**  
> Route #7 (`PUT /api/profile`) và #11 (`PUT /api/projects/{project}`) khi gọi từ Axios bằng `FormData` có đính kèm ảnh sẽ gửi HTTP `POST` kèm trường `_method=PUT` (Laravel method spoofing tự định tuyến vào `Route::put(...)`).

### 6.1. Kiểm chứng & Cập nhật `docs/FLOW_MAP.md` (Phase 2)
```powershell
cd server
C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe artisan route:list --path=api
C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe artisan test --compact
C:\laragon\bin\php\php-8.3.36-Win32-vs16-x64\php.exe vendor\bin\pint --dirty
```
- Kiểm tra `route:list --path=api` xác nhận tổng số route đúng **15 endpoints**.
- Viết/chạy kiểm thử nhanh (PHPUnit hoặc `Invoke-RestMethod`) cho các luồng: đăng ký/đăng nhập, sửa profile, tạo/sửa/xóa project (kiểm tra `403` khi user khác sửa), ứng tuyển và duyệt đơn (kiểm tra tạo `project_members`).
- **Bắt buộc**: cập nhật `docs/FLOW_MAP.md` bổ sung đủ 15 endpoints vào cột 3 & 4 + giải thích lý do thiết kế API và phân quyền.

---

## 7. Chi tiết Phase 3 — Giao diện React (Auth, Xem & Lọc Project, Chi tiết & Ứng tuyển)

### 7.1. Danh sách file cần tạo/sửa trong `client/`
1. `client/index.html`: đổi `<title>` thành `HackMate — Tìm đồng đội Hackathon`.
2. `client/src/api/client.js`:
   - Tạo `api = axios.create({ baseURL: '/api' })`.
   - Interceptor request: đọc `localStorage.getItem('token')`, gắn `config.headers.Authorization = 'Bearer ' + token`.
   - Interceptor response: nếu `401`, xóa token khỏi `localStorage` và chuyển về `/login` (trừ khi đang ở `/login` hoặc `/register`).
   - Export các hàm rõ tên: `registerApi`, `loginApi`, `logoutApi`, `getMeApi`, `getSkillsApi`, `getProjectsApi`, `getProjectDetailApi`, `applyProjectApi`.
3. `client/src/context/AuthContext.jsx`: quản lý `user`, `token`, `loading`, các hàm `login`, `register`, `logout`, `refreshUser`; tự gọi `getMeApi()` khi reload trang nếu có `token` trong `localStorage`.
4. `client/src/components/Navbar.jsx`: thanh điều hướng gồm logo HackMate, link **Dự án** (`/projects`), và cụm **Đăng nhập / Đăng ký** (khi chưa đăng nhập) hoặc tên user + link **Quản lý** (`/manage`), **Hồ sơ** (`/profile`), **Đăng xuất** (khi đã đăng nhập).
5. `client/src/components/ProtectedRoute.jsx`: nếu chưa có `user` thì redirect sang `/login`.
6. `client/src/pages/LoginPage.jsx` (`/login`) & `client/src/pages/RegisterPage.jsx` (`/register`): form đăng nhập/đăng ký, hiển thị lỗi validation từ Laravel (`errors` 422), gợi ý tài khoản demo `demo@hackmate.vn` / `password` ngay trên trang Login để dễ test/vấn đáp.
7. `client/src/pages/ProjectsPage.jsx` (`/` và `/projects`):
   - Thanh tìm kiếm từ khóa `q`, dropdown lọc `status` (`Tất cả`, `Đang tuyển`, `Đang làm`, `Hoàn thành`) và lọc `skill` (lấy từ `getSkillsApi()`).
   - Lưới thẻ Project hiển thị ảnh cover (fallback đẹp nếu null), badge trạng thái, hackathon, tech stack (`skills`), số thành viên `members_count / max_members`, tên trưởng nhóm (`owner.name`), nút **Xem chi tiết**.
8. `client/src/pages/ProjectDetailPage.jsx` (`/projects/:id`):
   - Hiển thị đầy đủ mô tả project, ảnh cover, link GitHub/Demo, danh sách `skills`, vai trò đang tìm, danh sách thành viên (`members` kèm `pivot.role`).
   - Khối **Ứng tuyển tham gia**:
     - Nếu chưa đăng nhập: hiện nút chuyển tới `/login`.
     - Nếu là `owner_id`: hiện thông báo đây là dự án của bạn + nút chuyển sang trang quản lý.
     - Nếu đã từng ứng tuyển: hiện trạng thái đơn hiện tại (`pending` / `accepted` / `rejected`).
     - Nếu đang `'recruiting'` và đủ điều kiện: form chọn `desired_role`, nhập `message` và nút **"Ứng tuyển ngay"** gọi `applyProjectApi(id, data)`.
9. `client/src/App.jsx`: cấu hình `BrowserRouter`, `AuthProvider`, `Navbar` và các `<Route>`.

### 7.2. Kiểm chứng & Cập nhật `docs/FLOW_MAP.md` (Phase 3)
- Chạy `npm run dev`, thử trực tiếp trên trình duyệt: đăng nhập bằng `demo@hackmate.vn`, lọc project theo từ khóa/trạng thái/kỹ năng, vào chi tiết 1 project đang `'recruiting'`, gửi đơn ứng tuyển và xác nhận DB có bản ghi mới trong `applications`.
- Chạy kiểm tra build & lint:
  ```powershell
  cd client
  npm run lint
  npm run build
  ```
- **Bắt buộc**: cập nhật `docs/FLOW_MAP.md` điền kín cả 4 cột cho toàn bộ màn hình/nút bấm Phase 3 + giải thích luồng React → Axios interceptor → Laravel Sanctum → MySQL.

---

## 8. Chi tiết Phase 4 — Giao diện Quản lý (Profile/Skills, Tạo/Sửa Project, Duyệt đơn)

### 8.1. Bổ sung hàm API vào `client/src/api/client.js`
Thêm các hàm gọi API vào cùng file `client/src/api/client.js`:
- `updateProfileApi(formData)` → `POST /api/profile` (kèm `_method=PUT`)
- `createProjectApi(formData)` → `POST /api/projects`
- `updateProjectApi(id, formData)` → `POST /api/projects/${id}` (kèm `_method=PUT`)
- `deleteProjectApi(id)` → `DELETE /api/projects/${id}`
- `getApplicationsApi(type)` → `GET /api/applications?type=${type}`
- `updateApplicationStatusApi(id, payload)` → `PATCH /api/applications/${id}`

### 8.2. Các trang quản lý trong `client/src/pages/` (bọc `ProtectedRoute`)
1. `ProfilePage.jsx` (`/profile`):
   - Sửa `name`, `university`, `major`, `preferred_role`, `experience_level`, `bio`, `github_url`, `portfolio_url`, checkbox `is_available`.
   - Chọn nhiều kỹ năng (checkbox/tag toggle lấy từ `getSkillsApi()`) gửi mảng `skill_ids[]`.
   - Chọn file `avatar` mới (preview ảnh trước khi lưu), đóng gói `FormData` kèm `_method=PUT` gọi `updateProfileApi`, sau đó gọi `refreshUser()` để cập nhật tên/avatar trên `Navbar`.
2. `ProjectFormPage.jsx` (`/projects/new` và `/projects/:id/edit`):
   - Dùng chung 1 form cho cả **Tạo mới** và **Chỉnh sửa**: nếu có `:id` trên URL thì gọi `getProjectDetailApi(id)` để điền sẵn dữ liệu (nếu `user.id !== project.owner_id` thì báo không có quyền).
   - Các trường: `title`, `tagline`, `hackathon_name`, `status` (chỉ hiện khi sửa hoặc mặc định `'recruiting'`), `max_members`, `looking_for_roles`, `repo_url`, `demo_url`, `description`, chọn nhiều `skill_ids[]`, chọn file `cover` (preview ảnh).
   - Lưu thành công chuyển về `/projects/:id` hoặc `/manage`.
3. `ManagePage.jsx` (`/manage`):
   - Nút nổi bật **"+ Tạo dự án mới"** (`/projects/new`).
   - Chia 3 tab gọn trên cùng 1 trang:
     - **Tab 1 — Dự án của tôi**: gọi `getProjectsApi({ owner_id: user.id })`, mỗi dòng có link Xem, nút **Sửa** (`/projects/:id/edit`), nút **Xóa** (confirm trước khi gọi `deleteProjectApi`).
     - **Tab 2 — Đơn gửi tới dự án của tôi**: gọi `getApplicationsApi('received')`, hiển thị tên ứng viên, trường, skills, vai trò ứng tuyển, lời nhắn; khi `status === 'pending'` hiện ô ghi chú ngắn + nút **"Duyệt"** (`status: 'accepted'`) và **"Từ chối"** (`status: 'rejected'`).
     - **Tab 3 — Đơn tôi đã gửi**: gọi `getApplicationsApi('sent')`, hiển thị tên dự án, vai trò, lời nhắn, trạng thái (`pending`/`accepted`/`rejected`/`withdrawn`), ghi chú từ chủ dự án; khi `status === 'pending'` hiện nút **"Rút đơn"** (`status: 'withdrawn'`).
4. Cập nhật `client/src/App.jsx` và `client/src/components/Navbar.jsx` bổ sung route `/profile`, `/projects/new`, `/projects/:id/edit`, `/manage`.

### 8.3. Kiểm chứng E2E & Hoàn thiện `docs/FLOW_MAP.md` (Phase 4)
- Chạy `npm run dev` và thực hiện kiểm thử end-to-end trọn vẹn trên trình duyệt:
  1. Đăng ký tài khoản mới → vào `/profile` cập nhật thông tin, chọn kỹ năng, upload avatar → kiểm tra ảnh hiển thị qua `/storage/avatars/...`.
  2. Vào `/projects/new` tạo project mới có ảnh cover và tech stack → thấy project ở `/projects`.
  3. Đăng nhập bằng tài khoản khác (`demo@hackmate.vn`) → lọc và mở chi tiết project vừa tạo → bấm **"Ứng tuyển ngay"**.
  4. Quay lại tài khoản chủ project → vào `/manage` (tab Đơn nhận được) → bấm **"Duyệt"** → vào lại trang chi tiết project xác nhận ứng viên đã xuất hiện trong danh sách thành viên.
- Chạy kiểm tra sạch lỗi trước khi bàn giao:
  ```powershell
  cd client
  npm run lint
  npm run build
  ```
- **Bắt buộc**: hoàn thiện `docs/FLOW_MAP.md` với đầy đủ các dòng của Phase 4 + phần tổng kết ngắn gọn giúp sinh viên ôn tập nhanh trước buổi vấn đáp.
