# HackMate — Thiết kế Cơ sở dữ liệu & Sơ đồ ERD

Tài liệu mô tả cấu trúc cơ sở dữ liệu MySQL `8.4.3` (database `hackmate`, charset `utf8mb4`, collation `utf8mb4_unicode_ci`) được quản lý qua Laravel Migrations tại [server/database/migrations](file:///e:/hackathon-platform/server/database/migrations) và xuất schema chuẩn tại [schema.sql](file:///e:/hackathon-platform/server/sql/schema.sql).

---

## 1. Sơ đồ Thực thể — Quan hệ (Mermaid `erDiagram`)

```mermaid
erDiagram
    users ||--o{ skill_user : "có kỹ năng"
    skills ||--o{ skill_user : "được gán cho"
    users ||--o{ projects : "làm chủ (owner_id)"
    projects ||--o{ project_skill : "sử dụng"
    skills ||--o{ project_skill : "thuộc tech stack"
    projects ||--o{ project_members : "có thành viên"
    users ||--o{ project_members : "tham gia"
    projects ||--o{ applications : "nhận đơn"
    users ||--o{ applications : "gửi đơn"

    users {
        bigint id PK
        varchar name
        varchar email UK
        timestamp email_verified_at
        varchar password
        varchar avatar_path
        text bio
        varchar university "IDX"
        varchar major
        varchar preferred_role "IDX"
        varchar experience_level
        varchar github_url
        varchar portfolio_url
        tinyint is_available "IDX"
        varchar remember_token
        timestamps created_at_updated_at
    }

    skills {
        bigint id PK
        varchar name UK
        varchar slug UK
        varchar category "IDX"
        timestamps created_at_updated_at
    }

    skill_user {
        bigint user_id PK,FK
        bigint skill_id PK,FK
        varchar level
        timestamps created_at_updated_at
    }

    projects {
        bigint id PK
        bigint owner_id FK
        varchar title
        varchar slug UK
        varchar tagline
        text description
        varchar hackathon_name
        varchar status "IDX"
        varchar cover_image_path
        varchar repo_url
        varchar demo_url
        tinyint max_members
        json looking_for_roles
        timestamps created_at_updated_at
    }

    project_skill {
        bigint project_id PK,FK
        bigint skill_id PK,FK
    }

    project_members {
        bigint id PK
        bigint project_id FK,UK
        bigint user_id FK,UK
        varchar role
        timestamp joined_at
        timestamps created_at_updated_at
    }

    applications {
        bigint id PK
        bigint project_id FK,UK
        bigint user_id FK,UK
        varchar desired_role
        text message
        varchar status "IDX"
        text reviewer_note
        timestamp reviewed_at
        timestamps created_at_updated_at
    }
```

> [!NOTE]
> Ngoài 7 bảng nghiệp vụ trên, MySQL còn có các bảng hạ tầng mặc định của Laravel & Sanctum: `personal_access_tokens` (lưu Bearer token API), `sessions`, `password_reset_tokens`, `cache`, `cache_locks`, `jobs`, `job_batches`, `failed_jobs` và `migrations`.

---

## 2. Chi tiết các bảng nghiệp vụ

| Bảng | Model tương ứng | Mô tả vai trò | Khóa chính & Ràng buộc nổi bật |
|---|---|---|---|
| `users` | [User.php](file:///e:/hackathon-platform/server/app/Models/User.php) | Tài khoản sinh viên/thí sinh và hồ sơ tìm đồng đội (`university`, `preferred_role`, `is_available`, link GitHub/Portfolio). | `PK(id)`, `UK(email)`, `IDX(university)`, `IDX(preferred_role)`, `IDX(is_available)` |
| `skills` | [Skill.php](file:///e:/hackathon-platform/server/app/Models/Skill.php) | Danh mục kỹ năng chuẩn hóa phục vụ chọn hồ sơ, gắn tech stack và lọc tìm kiếm. | `PK(id)`, `UK(name)`, `UK(slug)`, `IDX(category)` |
| `skill_user` | *(bảng pivot)* | Liên kết N–N giữa `users` và `skills`, lưu thêm mức độ thành thạo (`level`). | `PK(user_id, skill_id)`, `IDX(skill_id)` |
| `projects` | [Project.php](file:///e:/hackathon-platform/server/app/Models/Project.php) | Thông tin dự án hackathon: chủ sở hữu (`owner_id`), trạng thái tuyển thành viên, giới hạn `max_members`, vai trò đang tìm (`looking_for_roles`). | `PK(id)`, `UK(slug)`, `IDX(status)` |
| `project_skill` | *(bảng pivot)* | Liên kết N–N giữa `projects` và `skills` để thể hiện tech stack của dự án. | `PK(project_id, skill_id)`, `IDX(skill_id)` |
| `project_members` | [ProjectMember.php](file:///e:/hackathon-platform/server/app/Models/ProjectMember.php) | Danh sách thành viên chính thức đang tham gia dự án (bao gồm cả `owner` và các ứng viên đã được duyệt). | `PK(id)`, `UK(project_id, user_id)` |
| `applications` | [Application.php](file:///e:/hackathon-platform/server/app/Models/Application.php) | Đơn xin gia nhập dự án của sinh viên, lưu `desired_role`, lời nhắn, trạng thái duyệt và ghi chú phản hồi. | `PK(id)`, `UK(project_id, user_id)`, `IDX(status)` |

---

## 3. Khóa ngoại (`ON DELETE CASCADE`) & Ràng buộc toàn vẹn

Tất cả các khóa ngoại trong hệ thống đều cấu hình **`ON DELETE CASCADE`** để đảm bảo dữ liệu mồ côi không tồn tại khi xóa bản ghi cha:

- `skill_user.user_id` → `users.id` (`ON DELETE CASCADE`)
- `skill_user.skill_id` → `skills.id` (`ON DELETE CASCADE`)
- `projects.owner_id` → `users.id` (`ON DELETE CASCADE`)
- `project_skill.project_id` → `projects.id` (`ON DELETE CASCADE`)
- `project_skill.skill_id` → `skills.id` (`ON DELETE CASCADE`)
- `project_members.project_id` → `projects.id` (`ON DELETE CASCADE`)
- `project_members.user_id` → `users.id` (`ON DELETE CASCADE`)
- `applications.project_id` → `projects.id` (`ON DELETE CASCADE`)
- `applications.user_id` → `users.id` (`ON DELETE CASCADE`)

**Các ràng buộc duy nhất (`UNIQUE`) & Khóa chính tổ hợp:**
1. `users(email)` — Mỗi email chỉ đăng ký 1 tài khoản.
2. `skills(name)`, `skills(slug)` — Không trùng tên hoặc slug kỹ năng.
3. `projects(slug)` — Mỗi dự án có đường dẫn slug duy nhất.
4. `skill_user(user_id, skill_id)` và `project_skill(project_id, skill_id)` — Một người hoặc một dự án không thể gắn trùng cùng một kỹ năng nhiều lần.
5. `project_members(project_id, user_id)` — Một người dùng chỉ nằm trong danh sách thành viên của một dự án tối đa 1 lần.
6. `applications(project_id, user_id)` — Mỗi người dùng chỉ giữ tối đa 1 hồ sơ ứng tuyển trên mỗi dự án, tránh spam trùng lặp.

---

## 4. Quy ước giá trị chuỗi (`string`)

Hệ thống dùng chuỗi thuần (`VARCHAR`) thay cho PHP Enum để giữ backend gọn nhẹ và dễ đọc khi vấn đáp:

| Trường | Bảng | Giá trị hợp lệ | Ý nghĩa |
|---|---|---|---|
| `status` | `projects` | `recruiting`, `in_progress`, `completed` | Đang tuyển / Đang làm / Đã hoàn thành |
| `status` | `applications` | `pending`, `accepted`, `rejected`, `withdrawn` | Chờ duyệt / Đã duyệt / Từ chối / Đã rút đơn |
| `preferred_role` / `role` / `desired_role` | `users` / `project_members` / `applications` | `frontend`, `backend`, `fullstack`, `mobile`, `ui_ux`, `ai_ml`, `devops`, `pm` | Vai trò chuyên môn trong đội hackathon |
| `category` | `skills` | `language`, `framework`, `database`, `design`, `ai_ml`, `tool` | Nhóm kỹ năng phục vụ phân loại & bộ lọc |
| `experience_level` / `level` | `users` / `skill_user` | `beginner`, `intermediate`, `advanced` | Mức độ kinh nghiệm |
