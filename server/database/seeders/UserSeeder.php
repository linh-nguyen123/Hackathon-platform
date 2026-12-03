<?php

namespace Database\Seeders;

use App\Models\Skill;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    /**
     * Seed tài khoản demo và danh sách sinh viên Việt Nam kèm kỹ năng.
     */
    public function run(): void
    {
        $skillsBySlug = Skill::query()->pluck('id', 'slug');
        $passwordHash = Hash::make('password');

        $usersData = [
            [
                'name' => 'Nguyễn Minh Khôi',
                'email' => 'demo@hackmate.vn',
                'bio' => 'Sinh viên năm 3 thích xây dựng sản phẩm web full-stack nhanh cho hackathon, từng tham gia UIT Hackathon và JunctionX.',
                'university' => 'ĐH Công nghệ Thông tin (UIT)',
                'major' => 'Kỹ thuật Phần mềm',
                'preferred_role' => 'fullstack',
                'experience_level' => 'intermediate',
                'github_url' => 'https://github.com/minhkhoi-uit',
                'portfolio_url' => 'https://minhkhoi.dev',
                'is_available' => true,
                'skills' => [
                    'react' => 'advanced',
                    'typescript' => 'intermediate',
                    'laravel' => 'intermediate',
                    'mysql' => 'intermediate',
                    'git' => 'advanced',
                ],
            ],
            [
                'name' => 'Trần Thảo Linh',
                'email' => 'linh.tran@hackmate.vn',
                'bio' => 'Thiết kế giao diện sản phẩm số, tập trung vào trải nghiệm người dùng gọn gàng và wireframe nhanh trong 48 giờ.',
                'university' => 'ĐH Khoa học Tự nhiên TP.HCM',
                'major' => 'Công nghệ Thông tin',
                'preferred_role' => 'ui_ux',
                'experience_level' => 'advanced',
                'github_url' => 'https://github.com/thaolinh-ui',
                'portfolio_url' => 'https://behance.net/thaolinh-ui',
                'is_available' => true,
                'skills' => [
                    'figma' => 'advanced',
                    'ui-ux-design' => 'advanced',
                    'prototyping' => 'intermediate',
                    'tailwind-css' => 'intermediate',
                ],
            ],
            [
                'name' => 'Lê Quang Huy',
                'email' => 'huy.le@hackmate.vn',
                'bio' => 'Chuyên thiết kế RESTful API, tối ưu truy vấn MySQL và triển khai backend ổn định cho các đội thi.',
                'university' => 'ĐH Bách khoa TP.HCM',
                'major' => 'Khoa học Máy tính',
                'preferred_role' => 'backend',
                'experience_level' => 'advanced',
                'github_url' => 'https://github.com/quanghuy-bk',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'laravel' => 'advanced',
                    'php' => 'advanced',
                    'mysql' => 'advanced',
                    'redis' => 'intermediate',
                    'docker' => 'intermediate',
                ],
            ],
            [
                'name' => 'Phạm Ngọc Ánh',
                'email' => 'anh.pham@hackmate.vn',
                'bio' => 'Frontend developer yêu thích React và Next.js, có kinh nghiệm dựng dashboard và landing page demo pitch.',
                'university' => 'ĐH FPT TP.HCM',
                'major' => 'Kỹ thuật Phần mềm',
                'preferred_role' => 'frontend',
                'experience_level' => 'intermediate',
                'github_url' => 'https://github.com/ngocanh-fpt',
                'portfolio_url' => 'https://ngocanh.vercel.app',
                'is_available' => true,
                'skills' => [
                    'react' => 'advanced',
                    'nextjs' => 'intermediate',
                    'typescript' => 'intermediate',
                    'tailwind-css' => 'advanced',
                ],
            ],
            [
                'name' => 'Võ Hoàng Nam',
                'email' => 'nam.vo@hackmate.vn',
                'bio' => 'Nghiên cứu thị giác máy tính và tích hợp LLM/RAG vào ứng dụng giáo dục và y tế.',
                'university' => 'ĐH Công nghệ Thông tin (UIT)',
                'major' => 'Trí tuệ Nhân tạo',
                'preferred_role' => 'ai_ml',
                'experience_level' => 'advanced',
                'github_url' => 'https://github.com/hoangnam-ai',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'python' => 'advanced',
                    'pytorch' => 'advanced',
                    'openai-api' => 'advanced',
                    'langchain' => 'intermediate',
                ],
            ],
            [
                'name' => 'Nguyễn Khánh Vy',
                'email' => 'vy.nguyen@hackmate.vn',
                'bio' => 'Phát triển ứng dụng di động đa nền tảng bằng Flutter, có thể kết nối camera OCR và thông báo nhanh.',
                'university' => 'Học viện Công nghệ Bưu chính Viễn thông (PTIT)',
                'major' => 'Công nghệ Đa phương tiện',
                'preferred_role' => 'mobile',
                'experience_level' => 'intermediate',
                'github_url' => 'https://github.com/khanhvy-ptit',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'flutter' => 'advanced',
                    'dart' => 'intermediate',
                    'git' => 'intermediate',
                    'postman' => 'intermediate',
                ],
            ],
            [
                'name' => 'Bùi Anh Đức',
                'email' => 'duc.bui@hackmate.vn',
                'bio' => 'Phụ trách Docker, CI/CD và vận hành server demo để đội thi không gặp sự cố lúc thuyết trình.',
                'university' => 'ĐH Bách khoa Hà Nội',
                'major' => 'Kỹ thuật Máy tính',
                'preferred_role' => 'devops',
                'experience_level' => 'advanced',
                'github_url' => 'https://github.com/anhduc-hust',
                'portfolio_url' => 'https://anhduc.ops.vn',
                'is_available' => false,
                'skills' => [
                    'docker' => 'advanced',
                    'postgresql' => 'intermediate',
                    'redis' => 'intermediate',
                    'git' => 'advanced',
                ],
            ],
            [
                'name' => 'Đỗ Thu Trang',
                'email' => 'trang.do@hackmate.vn',
                'bio' => 'Điều phối tiến độ đội thi, viết kịch bản demo và chuẩn bị slide pitch cho các vòng chung kết hackathon.',
                'university' => 'ĐH FPT Hà Nội',
                'major' => 'Hệ thống Thông tin',
                'preferred_role' => 'pm',
                'experience_level' => 'intermediate',
                'github_url' => null,
                'portfolio_url' => 'https://thutrang.notion.site',
                'is_available' => true,
                'skills' => [
                    'figma' => 'intermediate',
                    'git' => 'intermediate',
                    'postman' => 'beginner',
                    'sql' => 'intermediate',
                ],
            ],
            [
                'name' => 'Huỳnh Gia Khang',
                'email' => 'khang.huynh@hackmate.vn',
                'bio' => 'Fullstack Vue + Node.js, quen làm việc nhóm tốc độ cao và tích hợp bản đồ/API bên thứ ba.',
                'university' => 'ĐH Bách khoa TP.HCM',
                'major' => 'Kỹ thuật Phần mềm',
                'preferred_role' => 'fullstack',
                'experience_level' => 'intermediate',
                'github_url' => 'https://github.com/giakhang-bk',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'vue' => 'advanced',
                    'nodejs' => 'intermediate',
                    'mongodb' => 'intermediate',
                    'javascript' => 'advanced',
                    'docker' => 'beginner',
                ],
            ],
            [
                'name' => 'Đặng Yến Nhi',
                'email' => 'nhi.dang@hackmate.vn',
                'bio' => 'Sinh viên năm 2 đam mê xử lý dữ liệu và tích hợp OpenAI API vào các bài toán thực tế.',
                'university' => 'ĐH Khoa học Tự nhiên TP.HCM',
                'major' => 'Khoa học Dữ liệu',
                'preferred_role' => 'ai_ml',
                'experience_level' => 'beginner',
                'github_url' => 'https://github.com/yennhi-hcmus',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'python' => 'intermediate',
                    'openai-api' => 'intermediate',
                    'sql' => 'intermediate',
                    'git' => 'beginner',
                ],
            ],
            [
                'name' => 'Hoàng Anh Tú',
                'email' => 'tu.hoang@hackmate.vn',
                'bio' => 'Backend developer chuyên Node.js/TypeScript và PostgreSQL, thích viết API sạch và tài liệu Postman rõ ràng.',
                'university' => 'Học viện Công nghệ Bưu chính Viễn thông (PTIT)',
                'major' => 'An toàn Thông tin',
                'preferred_role' => 'backend',
                'experience_level' => 'intermediate',
                'github_url' => 'https://github.com/anhtu-ptit',
                'portfolio_url' => null,
                'is_available' => true,
                'skills' => [
                    'nodejs' => 'advanced',
                    'typescript' => 'intermediate',
                    'postgresql' => 'intermediate',
                    'postman' => 'advanced',
                ],
            ],
            [
                'name' => 'Trương Quốc Bảo',
                'email' => 'bao.truong@hackmate.vn',
                'bio' => 'Sinh viên năm 2 đang học React và Tailwind CSS, mong muốn tham gia hackathon đầu tiên để tích lũy kinh nghiệm.',
                'university' => 'ĐH Công nghệ Thông tin (UIT)',
                'major' => 'Hệ thống Thông tin',
                'preferred_role' => 'frontend',
                'experience_level' => 'beginner',
                'github_url' => 'https://github.com/quocbao-uit',
                'portfolio_url' => null,
                'is_available' => false,
                'skills' => [
                    'javascript' => 'intermediate',
                    'react' => 'beginner',
                    'tailwind-css' => 'intermediate',
                    'git' => 'beginner',
                ],
            ],
        ];

        foreach ($usersData as $item) {
            $skillMap = $item['skills'];
            unset($item['skills']);

            $user = User::updateOrCreate(
                ['email' => $item['email']],
                array_merge($item, [
                    'password' => $passwordHash,
                    'email_verified_at' => now(),
                ])
            );

            $syncPayload = [];
            foreach ($skillMap as $slug => $level) {
                if (isset($skillsBySlug[$slug])) {
                    $syncPayload[$skillsBySlug[$slug]] = ['level' => $level];
                }
            }

            $user->skills()->sync($syncPayload);
        }
    }
}
