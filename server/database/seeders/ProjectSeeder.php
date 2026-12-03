<?php

namespace Database\Seeders;

use App\Models\Project;
use App\Models\ProjectMember;
use App\Models\Skill;
use App\Models\User;
use Illuminate\Database\Seeder;

class ProjectSeeder extends Seeder
{
    /**
     * Seed 8 project hackathon tiếng Việt phủ đủ 3 trạng thái và thành viên ban đầu.
     */
    public function run(): void
    {
        $usersByEmail = User::query()->get()->keyBy('email');
        $skillsBySlug = Skill::query()->pluck('id', 'slug');

        $projectsData = [
            [
                'owner_email' => 'demo@hackmate.vn',
                'title' => 'StudyFlow AI — Trợ lý ôn thi thông minh',
                'slug' => 'studyflow-ai',
                'tagline' => 'Biến slide bài giảng thành lộ trình ôn tập và bộ câu hỏi trắc nghiệm cá nhân hóa.',
                'description' => 'StudyFlow AI hỗ trợ sinh viên tải lên tài liệu PDF hoặc slide bài giảng, tự động trích xuất khái niệm trọng tâm, tạo flashcard và lịch nhắc ôn theo phương pháp lặp lại ngắt quãng. Đội mình cần thêm bạn AI/ML tinh chỉnh prompt RAG và bạn UI/UX hoàn thiện giao diện.',
                'hackathon_name' => 'UIT Hackathon 2026',
                'status' => 'recruiting',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/studyflow-ai',
                'demo_url' => null,
                'max_members' => 4,
                'looking_for_roles' => ['ai_ml', 'ui_ux'],
                'skills' => ['react', 'laravel', 'mysql', 'openai-api', 'tailwind-css'],
                'extra_members' => [
                    ['email' => 'huy.le@hackmate.vn', 'role' => 'backend', 'days_ago' => 3],
                ],
            ],
            [
                'owner_email' => 'huy.le@hackmate.vn',
                'title' => 'MediCheck VN — Cảnh báo tương tác thuốc bằng OCR',
                'slug' => 'medicheck-vn',
                'tagline' => 'Chụp ảnh đơn thuốc để tra cứu liều dùng và phát hiện tương tác thuốc nguy hiểm.',
                'description' => 'Ứng dụng giúp người cao tuổi và bệnh nhân mãn tính chụp ảnh toa thuốc bằng điện thoại, nhận diện tên hoạt chất tiếng Việt và cảnh báo ngay nếu có thuốc dùng chung gây tác dụng phụ. Backend Laravel đã hoàn thành khung API, đang tuyển thêm Fullstack và AI/ML.',
                'hackathon_name' => 'Google Solution Challenge VN 2026',
                'status' => 'recruiting',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/medicheck-vn',
                'demo_url' => null,
                'max_members' => 4,
                'looking_for_roles' => ['fullstack', 'ai_ml'],
                'skills' => ['laravel', 'flutter', 'python', 'mysql', 'openai-api'],
                'extra_members' => [
                    ['email' => 'vy.nguyen@hackmate.vn', 'role' => 'mobile', 'days_ago' => 4],
                ],
            ],
            [
                'owner_email' => 'trang.do@hackmate.vn',
                'title' => 'GreenRoute Sài Gòn — Lộ trình di chuyển xanh',
                'slug' => 'greenroute-saigon',
                'tagline' => 'Gợi ý kết hợp xe buýt điện, metro và xe đạp công cộng kèm thống kê lượng CO2 tiết kiệm.',
                'description' => 'GreenRoute Sài Gòn tối ưu hành trình đi học và đi làm của sinh viên bằng cách kết nối dữ liệu tuyến buýt, metro Bến Thành – Suối Tiên và trạm xe đạp công cộng. Dự án có bảng xếp hạng sống xanh theo từng trường đại học.',
                'hackathon_name' => 'Smart City Hackathon TP.HCM',
                'status' => 'recruiting',
                'cover_image_path' => null,
                'repo_url' => null,
                'demo_url' => null,
                'max_members' => 5,
                'looking_for_roles' => ['fullstack', 'backend', 'ui_ux'],
                'skills' => ['nextjs', 'typescript', 'postgresql', 'figma', 'docker'],
                'extra_members' => [
                    ['email' => 'anh.pham@hackmate.vn', 'role' => 'frontend', 'days_ago' => 5],
                ],
            ],
            [
                'owner_email' => 'anh.pham@hackmate.vn',
                'title' => 'ChiaTiềnNhanh — Tách hóa đơn nhóm bằng AI',
                'slug' => 'chiatiennhanh-ocr',
                'tagline' => 'Quét hóa đơn ăn uống, tự nhận diện từng món và tạo mã QR chuyển khoản cho từng thành viên.',
                'description' => 'Giải quyết cảnh ngồi tính tay sau mỗi buổi liên hoan sinh viên: chỉ cần chụp hóa đơn, chọn món từng người gọi, hệ thống tự chia thuế/phí dịch vụ và xuất link thanh toán riêng. Đang tìm thêm bạn Mobile và UI/UX.',
                'hackathon_name' => 'FPT Edu Hackathon 2026',
                'status' => 'recruiting',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/chiatiennhanh-ocr',
                'demo_url' => null,
                'max_members' => 4,
                'looking_for_roles' => ['mobile', 'ui_ux', 'backend'],
                'skills' => ['react', 'nodejs', 'mongodb', 'openai-api', 'tailwind-css'],
                'extra_members' => [
                    ['email' => 'khang.huynh@hackmate.vn', 'role' => 'fullstack', 'days_ago' => 2],
                ],
            ],
            [
                'owner_email' => 'nam.vo@hackmate.vn',
                'title' => 'SignBridge AI — Phiên dịch ngôn ngữ ký hiệu Việt',
                'slug' => 'signbridge-ai',
                'tagline' => 'Nhận diện cử chỉ tay qua webcam và chuyển thành văn bản tiếng Việt thời gian thực.',
                'description' => 'SignBridge AI giúp người khiếm thính giao tiếp thuận lợi hơn trong lớp học trực tuyến và quầy dịch vụ công. Đội đang trong giai đoạn tích hợp mô hình PyTorch vào giao diện web để chuẩn bị demo vòng bán kết.',
                'hackathon_name' => 'JunctionX Vietnam 2026',
                'status' => 'in_progress',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/signbridge-ai',
                'demo_url' => 'https://signbridge-staging.hackmate.vn',
                'max_members' => 4,
                'looking_for_roles' => ['frontend'],
                'skills' => ['python', 'pytorch', 'react', 'typescript', 'docker'],
                'extra_members' => [
                    ['email' => 'demo@hackmate.vn', 'role' => 'fullstack', 'days_ago' => 6],
                    ['email' => 'linh.tran@hackmate.vn', 'role' => 'ui_ux', 'days_ago' => 6],
                ],
            ],
            [
                'owner_email' => 'vy.nguyen@hackmate.vn',
                'title' => 'CampusEats — Đặt cơm nội khu ký túc xá ĐHQG',
                'slug' => 'campuseats-express',
                'tagline' => 'Gom đơn đặt cơm trưa theo tòa nhà ký túc xá giúp giảm phí ship và chờ đợi giờ cao điểm.',
                'description' => 'Nền tảng kết nối các quán ăn quanh Làng Đại học với sinh viên ở ký túc xá theo khung giờ giao chung. Hiện đã hoàn thiện app Flutter và API đặt đơn, đang tối ưu cache Redis và kiểm thử tải.',
                'hackathon_name' => 'PTIT TechFest 2026',
                'status' => 'in_progress',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/campuseats-express',
                'demo_url' => null,
                'max_members' => 4,
                'looking_for_roles' => [],
                'skills' => ['flutter', 'dart', 'laravel', 'mysql', 'redis'],
                'extra_members' => [
                    ['email' => 'tu.hoang@hackmate.vn', 'role' => 'backend', 'days_ago' => 5],
                    ['email' => 'duc.bui@hackmate.vn', 'role' => 'devops', 'days_ago' => 4],
                ],
            ],
            [
                'owner_email' => 'duc.bui@hackmate.vn',
                'title' => 'FloodWatch Mekong — Cảnh báo ngập & triều cường',
                'slug' => 'floodwatch-mekong',
                'tagline' => 'Tổng hợp dữ liệu mực nước, lượng mưa và báo cáo cộng đồng theo thời gian thực cho ĐBSCL.',
                'description' => 'Sản phẩm đạt giải Nhì GreenTech Hackathon 2026. Hệ thống hiển thị bản đồ điểm ngập trực quan theo quận/huyện, gửi cảnh báo tuyến đường bị ngập sâu và gợi ý đường tránh an toàn.',
                'hackathon_name' => 'GreenTech Hackathon 2026',
                'status' => 'completed',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/floodwatch-mekong',
                'demo_url' => 'https://floodwatch-mekong.vercel.app',
                'max_members' => 4,
                'looking_for_roles' => [],
                'skills' => ['python', 'vue', 'postgresql', 'docker', 'git'],
                'extra_members' => [
                    ['email' => 'khang.huynh@hackmate.vn', 'role' => 'fullstack', 'days_ago' => 14],
                    ['email' => 'nhi.dang@hackmate.vn', 'role' => 'ai_ml', 'days_ago' => 12],
                    ['email' => 'trang.do@hackmate.vn', 'role' => 'pm', 'days_ago' => 14],
                ],
            ],
            [
                'owner_email' => 'demo@hackmate.vn',
                'title' => 'CVCraft — Tạo CV chuẩn ATS cho sinh viên IT',
                'slug' => 'cvcraft-sinh-vien',
                'tagline' => 'Xây dựng CV song ngữ Việt – Anh và chấm điểm mức độ phù hợp với tin tuyển dụng thực tập.',
                'description' => 'Dự án hoàn thành tại WebDev Hackathon 2026. Sinh viên chỉ cần nhập thông tin dự án đồ án môn học, hệ thống tự định dạng CV chuẩn ATS xuất PDF và gợi ý kỹ năng còn thiếu theo vị trí thực tập mong muốn.',
                'hackathon_name' => 'WebDev Hackathon 2026',
                'status' => 'completed',
                'cover_image_path' => null,
                'repo_url' => 'https://github.com/hackmate-vn/cvcraft-sinh-vien',
                'demo_url' => 'https://cvcraft-demo.hackmate.vn',
                'max_members' => 3,
                'looking_for_roles' => [],
                'skills' => ['react', 'tailwind-css', 'laravel', 'mysql', 'figma'],
                'extra_members' => [
                    ['email' => 'linh.tran@hackmate.vn', 'role' => 'ui_ux', 'days_ago' => 20],
                    ['email' => 'tu.hoang@hackmate.vn', 'role' => 'backend', 'days_ago' => 20],
                ],
            ],
        ];

        foreach ($projectsData as $item) {
            $owner = $usersByEmail->get($item['owner_email']);
            if (! $owner) {
                continue;
            }

            $skillSlugs = $item['skills'];
            $extraMembers = $item['extra_members'];
            unset($item['owner_email'], $item['skills'], $item['extra_members']);

            $project = Project::updateOrCreate(
                ['slug' => $item['slug']],
                array_merge($item, ['owner_id' => $owner->id])
            );

            $skillIds = collect($skillSlugs)
                ->map(fn (string $slug) => $skillsBySlug->get($slug))
                ->filter()
                ->values()
                ->all();
            $project->skills()->sync($skillIds);

            ProjectMember::updateOrCreate(
                ['project_id' => $project->id, 'user_id' => $owner->id],
                [
                    'role' => $owner->preferred_role ?? 'pm',
                    'joined_at' => now()->subDays(10),
                ]
            );

            foreach ($extraMembers as $memberData) {
                $memberUser = $usersByEmail->get($memberData['email']);
                if (! $memberUser || $memberUser->id === $owner->id) {
                    continue;
                }

                ProjectMember::updateOrCreate(
                    ['project_id' => $project->id, 'user_id' => $memberUser->id],
                    [
                        'role' => $memberData['role'],
                        'joined_at' => now()->subDays($memberData['days_ago']),
                    ]
                );
            }
        }
    }
}
