<?php

namespace Database\Seeders;

use App\Models\Application;
use App\Models\Project;
use App\Models\ProjectMember;
use App\Models\User;
use Illuminate\Database\Seeder;

class ApplicationSeeder extends Seeder
{
    /**
     * Seed 12 đơn ứng tuyển đủ trạng thái pending/accepted/rejected/withdrawn
     * và đồng bộ chặt chẽ với bảng project_members.
     */
    public function run(): void
    {
        $usersByEmail = User::query()->get()->keyBy('email');
        $projectsBySlug = Project::query()->get()->keyBy('slug');

        $applicationsData = [
            // Đơn gửi tới StudyFlow AI (owner: demo@hackmate.vn)
            [
                'project_slug' => 'studyflow-ai',
                'user_email' => 'huy.le@hackmate.vn',
                'desired_role' => 'backend',
                'message' => 'Mình có kinh nghiệm Laravel + MySQL 2 năm, có thể phụ trách phần API upload PDF và phân quyền.',
                'status' => 'accepted',
                'reviewer_note' => 'Kinh nghiệm API rất phù hợp, chào mừng bạn vào nhóm!',
                'reviewed_days_ago' => 3,
            ],
            [
                'project_slug' => 'studyflow-ai',
                'user_email' => 'nam.vo@hackmate.vn',
                'desired_role' => 'ai_ml',
                'message' => 'Mình từng dựng pipeline RAG tóm tắt tài liệu tiếng Việt bằng OpenAI API và LangChain.',
                'status' => 'pending',
                'reviewer_note' => null,
                'reviewed_days_ago' => null,
            ],
            [
                'project_slug' => 'studyflow-ai',
                'user_email' => 'linh.tran@hackmate.vn',
                'desired_role' => 'ui_ux',
                'message' => 'Mình rất thích ý tưởng StudyFlow AI, mình có thể thiết kế Figma và bộ flashcard mượt hơn.',
                'status' => 'pending',
                'reviewer_note' => null,
                'reviewed_days_ago' => null,
            ],
            [
                'project_slug' => 'studyflow-ai',
                'user_email' => 'bao.truong@hackmate.vn',
                'desired_role' => 'frontend',
                'message' => 'Mình mới học React và Tailwind CSS, muốn xin vào hỗ trợ làm giao diện phụ.',
                'status' => 'rejected',
                'reviewer_note' => 'Hiện đội đã đủ người làm Frontend và ưu tiên slot còn lại cho AI/ML và UI/UX.',
                'reviewed_days_ago' => 2,
            ],

            // Đơn gửi tới MediCheck VN (owner: huy.le@hackmate.vn)
            [
                'project_slug' => 'medicheck-vn',
                'user_email' => 'vy.nguyen@hackmate.vn',
                'desired_role' => 'mobile',
                'message' => 'Mình từng làm app Flutter quét mã vạch và chụp ảnh hóa đơn, có thể dựng bản mobile nhanh.',
                'status' => 'accepted',
                'reviewer_note' => 'Rất cần bạn phụ trách app Flutter chụp toa thuốc.',
                'reviewed_days_ago' => 4,
            ],
            [
                'project_slug' => 'medicheck-vn',
                'user_email' => 'nhi.dang@hackmate.vn',
                'desired_role' => 'ai_ml',
                'message' => 'Mình muốn phụ trách bước chuẩn hóa text OCR và đối chiếu tên thuốc qua OpenAI API.',
                'status' => 'pending',
                'reviewer_note' => null,
                'reviewed_days_ago' => null,
            ],

            // Đơn gửi tới GreenRoute Sài Gòn (owner: trang.do@hackmate.vn)
            [
                'project_slug' => 'greenroute-saigon',
                'user_email' => 'demo@hackmate.vn',
                'desired_role' => 'fullstack',
                'message' => 'Mình có thể hỗ trợ cả React/Next.js lẫn API tính toán chỉ số CO2 cho dự án GreenRoute.',
                'status' => 'pending',
                'reviewer_note' => null,
                'reviewed_days_ago' => null,
            ],
            [
                'project_slug' => 'greenroute-saigon',
                'user_email' => 'tu.hoang@hackmate.vn',
                'desired_role' => 'backend',
                'message' => 'Mình quen viết API Node.js và PostgreSQL, muốn tham gia phần quản lý tuyến xe buýt.',
                'status' => 'rejected',
                'reviewer_note' => 'Đội đang ưu tiên bạn có kinh nghiệm xử lý dữ liệu bản đồ PostGIS.',
                'reviewed_days_ago' => 1,
            ],

            // Đơn gửi tới ChiaTiềnNhanh (owner: anh.pham@hackmate.vn)
            [
                'project_slug' => 'chiatiennhanh-ocr',
                'user_email' => 'vy.nguyen@hackmate.vn',
                'desired_role' => 'mobile',
                'message' => 'Mình muốn đóng góp bản Flutter để người dùng quét bill trực tiếp trên điện thoại.',
                'status' => 'withdrawn',
                'reviewer_note' => null,
                'reviewed_days_ago' => null,
            ],

            // Đơn gửi tới SignBridge AI (owner: nam.vo@hackmate.vn)
            [
                'project_slug' => 'signbridge-ai',
                'user_email' => 'demo@hackmate.vn',
                'desired_role' => 'fullstack',
                'message' => 'Mình có thể dựng web client React + TypeScript kết nối luồng webcam với model PyTorch.',
                'status' => 'accepted',
                'reviewer_note' => 'Chào mừng Khôi vào team, cùng hoàn thiện phần demo webcam nhé.',
                'reviewed_days_ago' => 6,
            ],

            // Đơn gửi tới CampusEats (owner: vy.nguyen@hackmate.vn)
            [
                'project_slug' => 'campuseats-express',
                'user_email' => 'tu.hoang@hackmate.vn',
                'desired_role' => 'backend',
                'message' => 'Mình hỗ trợ viết API gom đơn theo giờ và kiểm tra postman collection cho cả nhóm.',
                'status' => 'accepted',
                'reviewer_note' => 'Đã duyệt, bạn phối hợp cùng Đức phần backend và cache nhé.',
                'reviewed_days_ago' => 5,
            ],

            // Đơn gửi tới FloodWatch Mekong (owner: duc.bui@hackmate.vn)
            [
                'project_slug' => 'floodwatch-mekong',
                'user_email' => 'nhi.dang@hackmate.vn',
                'desired_role' => 'ai_ml',
                'message' => 'Mình muốn phụ trách phân tích chuỗi thời gian lượng mưa và tổng hợp cảnh báo sớm.',
                'status' => 'accepted',
                'reviewer_note' => 'Rất phù hợp với module dự báo ngập của dự án.',
                'reviewed_days_ago' => 12,
            ],
        ];

        foreach ($applicationsData as $item) {
            $project = $projectsBySlug->get($item['project_slug']);
            $user = $usersByEmail->get($item['user_email']);

            if (! $project || ! $user || $user->id === $project->owner_id) {
                continue;
            }

            $reviewedAt = $item['reviewed_days_ago'] !== null
                ? now()->subDays($item['reviewed_days_ago'])
                : null;

            Application::updateOrCreate(
                [
                    'project_id' => $project->id,
                    'user_id' => $user->id,
                ],
                [
                    'desired_role' => $item['desired_role'],
                    'message' => $item['message'],
                    'status' => $item['status'],
                    'reviewer_note' => $item['reviewer_note'],
                    'reviewed_at' => $reviewedAt,
                ]
            );

            if ($item['status'] === 'accepted') {
                ProjectMember::updateOrCreate(
                    [
                        'project_id' => $project->id,
                        'user_id' => $user->id,
                    ],
                    [
                        'role' => $item['desired_role'],
                        'joined_at' => $reviewedAt ?? now(),
                    ]
                );
            }
        }
    }
}
