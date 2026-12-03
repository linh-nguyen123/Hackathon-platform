<?php

namespace Database\Seeders;

use App\Models\Skill;
use Illuminate\Database\Seeder;

class SkillSeeder extends Seeder
{
    /**
     * Seed danh sách kỹ năng phổ biến cho hackathon.
     */
    public function run(): void
    {
        $skills = [
            // language
            ['name' => 'JavaScript', 'slug' => 'javascript', 'category' => 'language'],
            ['name' => 'TypeScript', 'slug' => 'typescript', 'category' => 'language'],
            ['name' => 'PHP', 'slug' => 'php', 'category' => 'language'],
            ['name' => 'Python', 'slug' => 'python', 'category' => 'language'],
            ['name' => 'Dart', 'slug' => 'dart', 'category' => 'language'],
            ['name' => 'SQL', 'slug' => 'sql', 'category' => 'language'],

            // framework
            ['name' => 'React', 'slug' => 'react', 'category' => 'framework'],
            ['name' => 'Vue', 'slug' => 'vue', 'category' => 'framework'],
            ['name' => 'Next.js', 'slug' => 'nextjs', 'category' => 'framework'],
            ['name' => 'Tailwind CSS', 'slug' => 'tailwind-css', 'category' => 'framework'],
            ['name' => 'Laravel', 'slug' => 'laravel', 'category' => 'framework'],
            ['name' => 'Node.js', 'slug' => 'nodejs', 'category' => 'framework'],
            ['name' => 'Flutter', 'slug' => 'flutter', 'category' => 'framework'],

            // database
            ['name' => 'MySQL', 'slug' => 'mysql', 'category' => 'database'],
            ['name' => 'PostgreSQL', 'slug' => 'postgresql', 'category' => 'database'],
            ['name' => 'MongoDB', 'slug' => 'mongodb', 'category' => 'database'],
            ['name' => 'Redis', 'slug' => 'redis', 'category' => 'database'],

            // design
            ['name' => 'Figma', 'slug' => 'figma', 'category' => 'design'],
            ['name' => 'UI/UX Design', 'slug' => 'ui-ux-design', 'category' => 'design'],
            ['name' => 'Prototyping', 'slug' => 'prototyping', 'category' => 'design'],

            // ai_ml
            ['name' => 'OpenAI API', 'slug' => 'openai-api', 'category' => 'ai_ml'],
            ['name' => 'PyTorch', 'slug' => 'pytorch', 'category' => 'ai_ml'],
            ['name' => 'LangChain', 'slug' => 'langchain', 'category' => 'ai_ml'],

            // tool
            ['name' => 'Docker', 'slug' => 'docker', 'category' => 'tool'],
            ['name' => 'Git', 'slug' => 'git', 'category' => 'tool'],
            ['name' => 'Postman', 'slug' => 'postman', 'category' => 'tool'],
        ];

        foreach ($skills as $skill) {
            Skill::updateOrCreate(
                ['slug' => $skill['slug']],
                $skill
            );
        }
    }
}
