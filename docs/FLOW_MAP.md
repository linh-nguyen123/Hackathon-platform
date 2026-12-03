# HackMate — Bản đồ Luồng chạy UI → API → Controller → Database

## Phase 1: Cơ sở dữ liệu & Models

| Thành phần / Nút bấm UI | Hàm gọi API ở Client | Route & Hàm Controller | Bảng Database bị tác động |
|---|---|---|---|
| — (chưa có ở Phase 1) | — (chưa có ở Phase 1) | — (chưa có ở Phase 1) | `users`, `skills`, `skill_user`, `projects`, `project_skill`, `project_members`, `applications`, `personal_access_tokens` (Sanctum) |

**Giải thích thiết kế (phục vụ vấn đáp):**
- **Tách `skill_user` và `project_skill`:** Một sinh viên có thể có nhiều kỹ năng và một kỹ năng thuộc về nhiều sinh viên (tương tự với dự án và kỹ năng). Tách hai bảng trung gian với khóa chính tổ hợp `(user_id, skill_id)` và `(project_id, skill_id)` giúp chuẩn hóa quan hệ N–N (3NF), hỗ trợ lưu thêm `level` ở `skill_user` và lọc chính xác qua `whereHas('skills', ...)` thay vì lưu chuỗi ngăn cách dấu phẩy khó truy vấn.
- **Tách `applications` và `project_members`:** Bảng `applications` lưu toàn bộ vòng đời xét duyệt đơn xin gia nhập (`pending`, `accepted`, `rejected`, `withdrawn`, kèm `desired_role`, `message`, `reviewer_note`, `reviewed_at`), còn `project_members` chỉ lưu danh sách thành viên chính thức hiện tại (bao gồm cả chủ dự án `owner_id` và ứng viên đã được duyệt). Nhờ tách riêng, việc đếm sĩ số `withCount('members')` để so với `max_members` rất nhanh và minh bạch, đồng thời vẫn giữ nguyên lịch sử đơn từ chối/đã rút.
- **Ràng buộc `UNIQUE(project_id, user_id)` trên `applications` và `project_members`:** Ngăn tuyệt đối việc một sinh viên gửi nhiều đơn trùng vào cùng một dự án hoặc bị thêm làm thành viên hai lần khi bấm duyệt liên tiếp (race condition).
- **Khóa ngoại `ON DELETE CASCADE`:** Khi xóa một `user` hoặc `project`, toàn bộ bản ghi phụ thuộc trong `skill_user`, `project_skill`, `project_members` và `applications` tự động được MySQL dọn sạch, không sinh dữ liệu mồ côi.
- **Dùng chuỗi (`string`) thuần cho `status`, `role`, `category` thay vì PHP Enum:** Bám sát kiến trúc tinh gọn để chỉ cần đọc trực tiếp Migration, Model và Controller là thấy ngay các giá trị hợp lệ mà không phải nhảy qua file `Enums/` trung gian; đồng thời giúp bảng mở rộng thêm giá trị mới mà không cần sửa kiểu cột `ENUM` trong MySQL.
- **Vì sao `looking_for_roles` dùng kiểu `json` trong `projects`, còn `skills` lại tách bảng:** Danh sách vai trò cần tuyển chỉ dùng để hiển thị thẻ tag tham khảo trên trang chi tiết dự án nên lưu mảng JSON (`['ai_ml', 'ui_ux']`) gọn nhẹ hơn tạo thêm bảng phụ; ngược lại `skills` dùng để lọc chéo giữa người dùng và dự án theo từng kỹ năng nên cần bảng chuẩn hóa và index `skill_id`.
- **Vai trò các `INDEX` đã đánh:** Đánh index trên `users(university, preferred_role, is_available)`, `skills(category)`, `projects(status)`, `applications(status)` và `skill_id` trên hai bảng pivot để tăng tốc các truy vấn lọc tìm teammate và tìm dự án ở Phase 2–4.
